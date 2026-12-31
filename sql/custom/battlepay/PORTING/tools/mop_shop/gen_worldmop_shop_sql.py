# -*- coding: utf-8 -*-
"""
生成 SkyFire_548 格式的 BattlePay 商城数据 SQL（来源：世界库 dump world_MOP.sql 的 battle_pay_* 表）。

输入（同目录 JSON，由 extract 步骤产出）：
  mop_shop_dump.json   - world_MOP.sql 里 7 张 battle_pay_* 表的行（含空表 product_locale）
  mop_item_zhcn.json   - world_MOP.sql 的 locales_item 中 zhCN 物品名（按 itemId 索引）
  old_e_map.json       - 上一版 E 数据已人工汉化的 zhCN 条目（按 itemId 索引，可复用）

输出：
  07_world_battlepay_worldmop_data.sql        - 基础表：group / product / product_items / entry
  08_world_battlepay_worldmop_locale_zhCN.sql - 汉化表：group_locale / product_locale / entry_locale (zhCN)

主要清洗/修正：
  1. 分组 13（魔古山-英雄）83 条 entry.title 英文丢了空格 -> 用 product.title 去掉 "Shop: " 的前缀恢复。
  2. 所有带 |cffXXXXXX 颜色码的标题补上结尾 |r（源数据 160 条全部漏了 |r）。
  3. 商品 382（Magic Rooster Egg）源数据 product_items 错配成 item 29344（哈拉迈德的链甲护腿）
     -> 改为 46778（Magic Rooster Egg，class 15 坐骑，与 49290 同物）。
  4. zhCN 汉化：
     - 已译条目（E 旧集同 itemId 的条目，165 条）直接复用之前审核过的译文；
     - 装备组 13/14（169 条）：标题 = 官方 zhCN 物品名 + 史诗品质色，描述 = "物品等级 NNN"；
     - 382 / 387 两条单独补译；
     - 源 battle_pay_product_locale 为空表 -> 全量补 335 条商品级汉化（标题 "商城：…" 风格与 04 版一致）。
"""
import io, os, re, sys, json

HERE = os.path.dirname(os.path.abspath(__file__))
DEFAULT_OUT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))  # sql/custom/battlepay

ITEM_FIXES = {
    # productId -> 正确的 itemId（源 dump 的 battle_pay_product_items 数据错误）
    382: 46778,
}

# 仅用于 382 / 387 的补充译文（其余来自 old_e_map.json 或 locales_item）
MANUAL_ENTRY = {
    382: ("|cffa335ee魔法鸡蛋|r", "特惠促销陆行坐骑"),
    387: ("净化药水", "促销"),
}
MANUAL_PRODUCT = {
    382: ("商城：魔法鸡蛋", "特惠促销陆行坐骑"),
    387: ("商城：净化药水", "促销"),
}

CJK = re.compile(r"[\u4e00-\u9fff]")
COLOR_PREFIX = re.compile(r"^\|c[0-9a-fA-F]{8}")
EPIC = "|cffa335ee"
RESTORE = "|r"


def close_color(s):
    """给带颜色码但缺 |r 的标题补结尾 |r。"""
    if s.startswith("|c") and not s.endswith("|r"):
        return s + "|r"
    return s


def strip_color(s):
    return COLOR_PREFIX.sub("", s).replace("|r", "").strip()


def sql_str(v):
    if v is None:
        return "NULL"
    if isinstance(v, (int, float)):
        return str(v)
    s = str(v)
    s = (s.replace("\\", "\\\\").replace("'", "\\'")
          .replace("\r", "\\r").replace("\n", "\\n")
          .replace("\x00", "\\0").replace("\x1a", "\\Z"))
    return "'" + s + "'"


def blen(s):
    return len(s.encode("utf-8")) if isinstance(s, str) else 0


def load_json(name):
    with io.open(os.path.join(HERE, name), "r", encoding="utf-8") as f:
        return json.load(f)


def build():
    d = load_json("mop_shop_dump.json")
    zh_items = load_json("mop_item_zhcn.json")
    old = load_json("old_e_map.json")

    groups = [list(r) for r in d["battle_pay_group"]]
    gloc = [list(r) for r in d["battle_pay_group_locale"]]
    prods = [list(r) for r in d["battle_pay_product"]]
    pitems = [list(r) for r in d["battle_pay_product_items"]]
    entries = [list(r) for r in d["battle_pay_entry"]]

    prod_by_id = {p[0]: p for p in prods}
    entry_prod = {}          # productId -> entryId（每个商品恰好被 1 个条目引用；product 83 被 2 个条目引用）
    entry_by_prod = {}
    for e in entries:
        entry_by_prod.setdefault(e[1], []).append(e[0])

    # ---- 1. product_items 修正 ----
    for row in pitems:
        pid = row[3]
        if pid in ITEM_FIXES:
            row[1] = ITEM_FIXES[pid]
    item_of_product = {r[3]: r[1] for r in pitems}
    entry_item = {e[0]: item_of_product[e[1]] for e in entries}

    # ---- 2. 基础表 entry 清洗 ----
    for e in entries:
        eid, pid, gid, idx, title, desc, icon, disp, banner, flags = e
        raw = strip_color(title)
        if raw and " " not in raw:
            pt = prod_by_id[pid][1]
            cand = pt[6:] if pt.startswith("Shop: ") else pt
            e[4] = ((COLOR_PREFIX.match(title).group(0) if COLOR_PREFIX.match(title) else "") + cand)
        e[4] = close_color(e[4])

    # ---- 3. 生成 zhCN locale ----
    entry_loc = []   # (id, 'zhCN', title, desc)
    product_loc = [] # (id, 'zhCN', title, desc)
    product_loc_ids = set()
    stat = {"old": 0, "gear": 0, "manual": 0}

    for e in entries:
        eid, pid, gid, idx, title, desc = e[0], e[1], e[2], e[4], e[4], e[5]
        iid = entry_item[eid]
        if eid in MANUAL_ENTRY:
            lt, ld = MANUAL_ENTRY[eid]
            stat["manual"] += 1
        elif gid in (13, 14):
            zname = zh_items[str(iid)][2]
            m = re.search(r"(\d+)", desc)
            lvl = m.group(1) if m else ""
            lt = EPIC + zname + RESTORE
            ld = "物品等级 %s" % lvl
            stat["gear"] += 1
        elif str(iid) in old and old[str(iid)].get("old_etitle"):
            lt, ld = old[str(iid)]["old_etitle"], old[str(iid)]["old_edesc"]
            lt = close_color(lt)
            stat["old"] += 1
        else:
            raise RuntimeError("no zhCN source for entry %d (item %d title %r)" % (eid, iid, title))
        if not lt or not ld:
            raise RuntimeError("empty zhCN for entry %d" % eid)
        entry_loc.append((eid, "zhCN", lt, ld))

        # product locale（每个 productId 只生成一次；product 83 被 entry 1/2 共用）
        if pid in product_loc_ids:
            continue
        if pid in MANUAL_PRODUCT:
            pt_zh, pd_zh = MANUAL_PRODUCT[pid]
        elif gid in (13, 14):
            m = re.search(r"(\d+)", prod_by_id[pid][2])
            pt_zh = "商城：" + zh_items[str(iid)][2]
            pd_zh = "物品等级 %s" % (m.group(1) if m else "")
        elif str(iid) in old and old[str(iid)].get("old_ptitle"):
            pt_zh = old[str(iid)]["old_ptitle"]
            pd_zh = old[str(iid)]["old_pdesc"]
        else:
            raise RuntimeError("no zhCN product source for product %d (entry %d)" % (pid, eid))
        product_loc.append((pid, "zhCN", pt_zh, pd_zh))
        product_loc_ids.add(pid)

    # 校验全部商品都生成了 locale
    assert len(product_loc) == len(prods), (len(product_loc), len(prods))
    # 校验 group locale 覆盖
    assert sorted(r[0] for r in gloc) == sorted(g[0] for g in groups)

    return groups, gloc, prods, pitems, entries, entry_loc, product_loc, stat


def emit_data_sql(groups, prods, pitems, entries, out_path):
    L = []
    L.append("-- SkyFire_548 Battle Pay - world_MOP.sql 完整商城数据（基础表，14 组 / 335 商品 / 335 商品物品 / 336 条目）")
    L.append("-- 来源：G:\\WOW Sever\\548_MOP\\world_MOP.sql 的 battle_pay_group / battle_pay_product / battle_pay_product_items / battle_pay_entry")
    L.append("-- 按 SkyFire_548 表结构（02_world_battlepay_tables.sql）生成；相对源数据的清洗见 PORTING\\README.md 第 10 节：")
    L.append("--   * battle_pay_entry：分组 13 的 83 条英文标题补齐空格；带 |cffXXXXXX 的标题补结尾 |r")
    L.append("--   * battle_pay_product_items：商品 382（Magic Rooster Egg）错配的 item 29344 -> 46778")
    L.append("-- 前置：02_world_battlepay_tables.sql 已执行。样式与 05_world_battlepay_full_data.sql 相同（整表替换）。")
    L.append("-- 执行：mysql -uroot -p123456 --default-character-set=utf8mb4 world < 07_world_battlepay_worldmop_data.sql")
    L.append("")
    L.append("SET NAMES utf8mb4;")
    L.append("SET FOREIGN_KEY_CHECKS = 0;")
    L.append("")
    L.append("DELETE FROM `battle_pay_group`;")
    L.append("DELETE FROM `battle_pay_product`;")
    L.append("DELETE FROM `battle_pay_product_items`;")
    L.append("DELETE FROM `battle_pay_entry`;")
    L.append("")

    def block(table, cols, rows):
        L.append("-- ============ %s (%d) ============" % (table, len(rows)))
        L.append("INSERT INTO `%s` (%s) VALUES" % (table, ", ".join("`%s`" % c for c in cols)))
        for i, r in enumerate(rows):
            L.append("(" + ", ".join(sql_str(x) for x in r) + ")" + ("," if i + 1 < len(rows) else ";"))
        L.append("")

    block("battle_pay_group", ["id", "idx", "name", "icon", "type"], groups)
    block("battle_pay_product", ["id", "title", "description", "icon", "price", "discount", "displayId", "type", "choiceType", "flags", "flagsInfo"], prods)
    block("battle_pay_product_items", ["id", "itemId", "count", "productId"], pitems)
    block("battle_pay_entry", ["id", "productId", "groupId", "idx", "title", "description", "icon", "displayId", "banner", "flags"], entries)
    L.append("COMMIT;")
    L.append("")
    with io.open(out_path, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(L))


def emit_locale_sql(gloc, entry_loc, product_loc, out_path):
    L = []
    L.append("-- SkyFire_548 Battle Pay - world_MOP.sql 完整商城数据（zhCN 汉化，14 组 / 335 商品 / 336 条目）")
    L.append("-- 生成方式：")
    L.append("--   * group_locale  ：沿用 world_MOP.sql 自带的 14 条 zhCN 分组名")
    L.append("--   * entry_locale  ：165 条复用上一版 E 数据已人工汉化的同 itemId 译文；169 条装备（组 13/14）用 locales_item 官方 zhCN 物品名 +")
    L.append("--                       史诗品质色 + \"物品等级 NNN\"；2 条（382 Magic Rooster Egg / 387 净化药水）单独补译；共 336 条")
    L.append("--   * product_locale：源表为空，按 entry 产物补全 335 条（标题统一 \"商城：…\" 风格，与 04 版一致）")
    L.append("-- 执行：mysql -uroot -p123456 --default-character-set=utf8mb4 world < 08_world_battlepay_worldmop_locale_zhCN.sql")
    L.append("")
    L.append("SET NAMES utf8mb4;")
    L.append("SET FOREIGN_KEY_CHECKS = 0;")
    L.append("")
    L.append("DELETE FROM `battle_pay_group_locale`;")
    L.append("DELETE FROM `battle_pay_product_locale`;")
    L.append("DELETE FROM `battle_pay_entry_locale`;")
    L.append("")

    def block(table, cols, rows):
        L.append("-- ============ %s (%d) ============" % (table, len(rows)))
        L.append("INSERT INTO `%s` (%s) VALUES" % (table, ", ".join("`%s`" % c for c in cols)))
        for i, r in enumerate(rows):
            L.append("(" + ", ".join(sql_str(x) for x in r) + ")" + ("," if i + 1 < len(rows) else ";"))
        L.append("")

    block("battle_pay_group_locale", ["ID", "Locale", "Name"], gloc)
    block("battle_pay_product_locale", ["ID", "Locale", "Title", "Description"], product_loc)
    block("battle_pay_entry_locale", ["ID", "Locale", "Title", "Description"], entry_loc)
    L.append("COMMIT;")
    L.append("")
    with io.open(out_path, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(L))


def main():
    out_dir = sys.argv[1] if len(sys.argv) > 1 else DEFAULT_OUT
    groups, gloc, prods, pitems, entries, entry_loc, product_loc, stat = build()

    # ---------- 约束自检（对齐 BattlePayMgr.cpp 加载器）----------
    errs = []
    # group
    gn = set()
    for g in groups:
        if blen(g[2]) > 16: errs.append("group %d name >16 bytes" % g[0])
        if g[4] >= 2: errs.append("group %d type>=2" % g[0])
        if g[2] in gn: errs.append("dup group name %r" % g[2])
        gn.add(g[2])
    # product
    pn = set()
    for p in prods:
        if p[0] in pn: errs.append("dup product id %d" % p[0])
        pn.add(p[0])
        if blen(p[1]) > 55: errs.append("product %d title >55 bytes (%d)" % (p[0], blen(p[1])))
        if blen(p[2]) > 500: errs.append("product %d desc >500 bytes (%d)" % (p[0], blen(p[2])))
        if p[5] > 99: errs.append("product %d discount >99" % p[0])
    # entry
    en = set()
    for e in entries:
        if e[0] in en: errs.append("dup entry id %d" % e[0])
        en.add(e[0])
        if e[1] not in pn: errs.append("entry %d bad product %d" % (e[0], e[1]))
        if e[2] not in set(g[0] for g in groups): errs.append("entry %d bad group %d" % (e[0], e[2]))
        if e[8] >= 4: errs.append("entry %d banner>=4" % e[0])
        if blen(e[4]) >= 1024: errs.append("entry %d title >=1024 bytes" % e[0])
        if blen(e[5]) >= 8192: errs.append("entry %d desc >=8192 bytes" % e[0])
    # locale lengths / coverage
    for r in gloc:
        if blen(r[2]) >= 256: errs.append("group_locale %d name >=256 bytes" % r[0])
    assert len(entry_loc) == len(entries)
    for r in entry_loc:
        if r[1] != "zhCN": errs.append("entry_locale %d locale %s" % (r[0], r[1]))
        if blen(r[2]) >= 1024: errs.append("entry_locale %d title too long %d" % (r[0], blen(r[2])))
        if blen(r[3]) >= 8192: errs.append("entry_locale %d desc too long %d" % (r[0], blen(r[3])))
        if not CJK.search(r[2]) and not CJK.search(r[3]): errs.append("entry_locale %d no CJK" % r[0])
    for r in product_loc:
        if r[1] != "zhCN": errs.append("product_locale %d locale %s" % (r[0], r[1]))
        if len(r[2]) > 55: errs.append("product_locale %d title >55 chars (%d)" % (r[0], len(r[2])))
        if len(r[3]) > 500: errs.append("product_locale %d desc >500 chars (%d)" % (r[0], len(r[3])))
        if blen(r[2]) >= 1024: errs.append("product_locale %d title >=1024 bytes" % r[0])
        if blen(r[3]) >= 8192: errs.append("product_locale %d desc >=8192 bytes" % r[0])
        if not CJK.search(r[2]): errs.append("product_locale %d title no CJK: %r" % (r[0], r[2]))
    print("stat:", stat)
    print("counts: group=%d group_locale=%d product=%d product_locale=%d items=%d entry=%d entry_locale=%d" % (
        len(groups), len(gloc), len(prods), len(product_loc), len(pitems), len(entries), len(entry_loc)))
    print("max bytes: group=%d product_title=%d product_desc=%d entry_title=%d entry_desc=%d | zh entry_title=%d zh entry_desc=%d zh product_title=%d zh product_desc=%d" % (
        max(blen(g[2]) for g in groups), max(blen(p[1]) for p in prods), max(blen(p[2]) for p in prods),
        max(blen(e[4]) for e in entries), max(blen(e[5]) for e in entries),
        max(blen(r[2]) for r in entry_loc), max(blen(r[3]) for r in entry_loc),
        max(blen(r[2]) for r in product_loc), max(blen(r[3]) for r in product_loc)))
    if errs:
        print("VALIDATION ERRORS (%d):" % len(errs))
        for x in errs[:40]:
            print("  ", x)
        raise SystemExit(1)
    print("validation: OK")

    os.makedirs(out_dir, exist_ok=True)
    p1 = os.path.join(out_dir, "07_world_battlepay_worldmop_data.sql")
    p2 = os.path.join(out_dir, "08_world_battlepay_worldmop_locale_zhCN.sql")
    emit_data_sql(groups, prods, pitems, entries, p1)
    emit_locale_sql(gloc, entry_loc, product_loc, p2)
    print("written:", p1, os.path.getsize(p1))
    print("written:", p2, os.path.getsize(p2))


if __name__ == "__main__":
    main()