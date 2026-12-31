# -*- coding: utf-8 -*-
"""
从 655MB 的 world_MOP.sql（Navicat 导出，单行 INSERT）中抽取 BattlePay 商城源数据，
产出 gen_worldmop_shop_sql.py 需要的 3 个 JSON（写在本脚本所在目录）：

  mop_shop_dump.json  - battle_pay_{group,group_locale,product,product_items,entry,entry_locale,product_locale} 全部行
  mop_item_zhcn.json  - world_MOP.sql 的 locales_item 里这些商品的 zhCN 物品名
  old_e_map.json      - 上一版 E 数据（PORTING/05 + ../04）已人工汉化的 zhCN 文案（按 itemId 索引，供复用）

用法：
  python prepare_worldmop_shop_data.py ["G:\\WOW Sever\\548_MOP\\world_MOP.sql"]
"""
import io, os, re, sys, json, time

HERE = os.path.dirname(os.path.abspath(__file__))
DEFAULT_DUMP = r"G:\WOW Sever\548_MOP\world_MOP.sql"

TABLES = [
    "battle_pay_group", "battle_pay_group_locale", "battle_pay_product",
    "battle_pay_product_items", "battle_pay_entry", "battle_pay_entry_locale",
    "battle_pay_product_locale",
]


def parse_values(s, pos):
    """Parse one '(' ... ')' tuple; supports single/double quoted strings with backslash escapes."""
    assert s[pos] == '('
    pos += 1
    vals = []
    n = len(s)
    while True:
        while pos < n and s[pos] in ' \t\r\n':
            pos += 1
        c = s[pos]
        if c == ')':
            pos += 1
            return vals, pos
        if c in "'\"":
            q = c
            pos += 1
            buf = []
            while True:
                ch = s[pos]
                if ch == '\\':
                    nx = s[pos + 1]
                    buf.append({'n': '\n', 'r': '\r', 't': '\t', '0': '\0', 'Z': '\x1a', 'b': '\b'}.get(nx, nx))
                    pos += 2
                    continue
                if ch == q:
                    if pos + 1 < n and s[pos + 1] == q:
                        buf.append(q); pos += 2; continue
                    pos += 1
                    break
                buf.append(ch)
                pos += 1
            vals.append(''.join(buf))
        elif c == 'N' and s[pos:pos + 4].upper() == 'NULL':
            vals.append(None); pos += 4
        else:
            m = re.match(r'-?\d+(\.\d+)?', s[pos:])
            if not m:
                raise ValueError("unexpected char %r at %d: %r" % (c, pos, s[pos:pos + 40]))
            tok = m.group(0)
            vals.append(float(tok) if '.' in tok else int(tok))
            pos += len(tok)
        while pos < n and s[pos] in ' \t':
            pos += 1
        if s[pos] == ',':
            pos += 1
            continue
        if s[pos] == ')':
            pos += 1
            return vals, pos
        raise ValueError("expected , or ) at %d: %r" % (pos, s[pos:pos + 40]))


def load_sql_inserts(path, encoding="utf-8"):
    """Return dict table -> list of rows for multi-line INSERT statements (used for PORTING/05 + 04)."""
    out = {}
    cur_table = None
    buf = []
    with open(path, "r", encoding=encoding, errors="replace") as f:
        for line in f:
            if cur_table is None:
                if line.startswith("INSERT INTO "):
                    m = re.match(r"INSERT INTO `([^`]+)`(?:\s*\([^)]*\))?\s+VALUES\s*", line)
                    if not m:
                        continue
                    cur_table = m.group(1)
                    buf = [line[m.end():]]
            else:
                buf.append(line)
            if cur_table is not None and "".join(buf).rstrip().endswith(';'):
                joined = "".join(buf)
                pos = 0
                arr = out.setdefault(cur_table, [])
                n = len(joined)
                while pos < n:
                    while pos < n and joined[pos] in ' \t\r\n,':
                        pos += 1
                    if pos >= n or joined[pos] == ';':
                        break
                    if joined[pos] == '(':
                        v, pos = parse_values(joined, pos)
                        arr.append(v)
                    else:
                        raise ValueError("bad statement for %s: %r" % (cur_table, joined[pos:pos + 60]))
                cur_table = None
                buf = []
    return out


def scan_dump(dump_path):
    """Pass 1: collect battle_pay_* rows. Pass 2: collect zhCN item names for the shop item ids."""
    t0 = time.time()
    rows = {t: [] for t in TABLES}
    prefixes = {("INSERT INTO `%s`" % t): t for t in TABLES}
    with io.open(dump_path, "r", encoding="utf-8", errors="replace") as f:
        for line in f:
            if not line.startswith("INSERT INTO `"):
                continue
            i = line.index("`", 12)
            # table name between first backtick pair
            j = line.index("`", 13)
            tname = line[13:j]
            if tname not in rows:
                continue
            m = re.search(r"\bVALUES\s*", line)
            pos = m.end()
            n = len(line)
            arr = rows[tname]
            while pos < n:
                while pos < n and line[pos] in ' \t\r\n,':
                    pos += 1
                if pos >= n or line[pos] == ';':
                    break
                if line[pos] == '(':
                    v, pos = parse_values(line, pos)
                    arr.append(v)
                else:
                    raise ValueError("bad INSERT line for %s: %r" % (tname, line[pos:pos + 60]))
    for t in TABLES:
        print("  %-28s %d rows" % (t, len(rows[t])))

    item_ids = set(r[1] for r in rows["battle_pay_product_items"] if r[1])
    zh = {}
    pref = "INSERT INTO `locales_item` VALUES ("
    with io.open(dump_path, "r", encoding="utf-8", errors="replace") as f:
        for line in f:
            if not line.startswith(pref) or "'zhCN'" not in line:
                continue
            rest = line[len(pref):]
            try:
                iid = int(rest[:rest.index(",")])
            except Exception:
                continue
            if iid in item_ids:
                vals, _ = parse_values("(" + rest, 0)
                zh[iid] = vals
    print("  locales_item zhCN matched: %d / %d (%.1fs)" % (len(zh), len(item_ids), time.time() - t0))
    return rows, zh


def build_old_e_map():
    porting = os.path.abspath(os.path.join(HERE, "..", ".."))
    battlepay = os.path.abspath(os.path.join(porting, ".."))
    old_data = load_sql_inserts(os.path.join(porting, "05_world_battlepay_full_data.sql"))
    old_loc = load_sql_inserts(os.path.join(battlepay, "04_world_battlepay_locale_zhCN.sql"))
    pitem = {r[3]: r[1] for r in old_data["battle_pay_product_items"]}
    ploc = {r[0]: (r[2], r[3]) for r in old_loc.get("battle_pay_product_locale", [])}
    eloc = {r[0]: (r[2], r[3]) for r in old_loc.get("battle_pay_entry_locale", [])}
    out = {}
    for e in old_data["battle_pay_entry"]:
        eid, pid = e[0], e[1]
        iid = pitem.get(pid)
        et, ed = eloc.get(eid, (None, None))
        pt, pd = ploc.get(pid, (None, None))
        out[str(iid)] = dict(old_eid=eid, old_pid=pid, old_ename=e[4], old_etitle=et, old_edesc=ed,
                             old_ptitle=pt, old_pdesc=pd)
    return out


def main():
    dump_path = sys.argv[1] if len(sys.argv) > 1 else DEFAULT_DUMP
    print("scanning:", dump_path)
    rows, zh = scan_dump(dump_path)
    old = build_old_e_map()
    print("old E map items:", len(old))
    for name, obj in (("mop_shop_dump.json", rows), ("mop_item_zhcn.json", {str(k): v for k, v in zh.items()}), ("old_e_map.json", old)):
        with io.open(os.path.join(HERE, name), "w", encoding="utf-8") as f:
            json.dump(obj, f, ensure_ascii=False)
        print("written:", name, os.path.getsize(os.path.join(HERE, name)))


if __name__ == "__main__":
    main()