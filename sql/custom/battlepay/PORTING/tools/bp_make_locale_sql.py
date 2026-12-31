# -*- coding: utf-8 -*-
import io, json, re, sys
sys.path.insert(0, r"C:\Users\scnjl\AppData\Local\Doubao\User Data\Default\.doubao\agent_mode\workspace\.sessions\38462509558211586\agents\m_0cwrwERSCEO")
from bp_locale_zh import GROUP_ZH, NAME_ZH, DESC_ZH

WS = r"C:\Users\scnjl\AppData\Local\Doubao\User Data\Default\.doubao\agent_mode\workspace\.sessions\38462509558211586\agents\m_0cwrwERSCEO"
d = json.load(io.open(WS + r"\bp_en_dump.json", encoding="utf-8"))
clean = lambda s: s.rstrip("\r")
LOCALE = "zhCN"


def sqlq(s):
    return "'" + s.replace("\\", "\\\\").replace("'", "''").replace("\r", "").replace("\n", "\\n") + "'"


missing = []
out = []
preview = []
# groups
grows = []
for g in d["groups"]:
    if g["id"] not in GROUP_ZH:
        missing.append(("group", g["id"], g["name"]))
        continue
    grows.append((g["id"], GROUP_ZH[g["id"]]))
if grows:
    out.append("DELETE FROM `battle_pay_group_locale` WHERE `Locale` = '%s';" % LOCALE)
    vals = ",\n".join("(%d, '%s', %s)" % (i, LOCALE, sqlq(n)) for i, n in grows)
    out.append("INSERT INTO `battle_pay_group_locale` (`ID`, `Locale`, `Name`) VALUES\n" + vals + ";")

# products
prows = []
preview.append("==== GROUPS ====")
for g in d["groups"]:
    preview.append("%2d | %s" % (g["id"], GROUP_ZH[g["id"]]))
preview.append("")
preview.append("==== PRODUCTS (id | title | desc) ====")
for p in d["products"]:
    t = clean(p["title"])
    ds = clean(p["desc"])
    if t.startswith("Shop: "):
        name = t[6:]
        pre = "商城："
    else:
        name = t
        pre = ""
    if name not in NAME_ZH:
        missing.append(("pname", p["id"], name)); continue
    if ds not in DESC_ZH:
        missing.append(("pdesc", p["id"], ds[:60])); continue
    zt = pre + NAME_ZH[name]
    zd = DESC_ZH[ds]
    prows.append((p["id"], zt, zd))
    preview.append("%3d | %s | %s" % (p["id"], zt, zd.replace("\n", " / ")))
if prows:
    out.append("DELETE FROM `battle_pay_product_locale` WHERE `Locale` = '%s';" % LOCALE)
    vals = ",\n".join("(%d, '%s', %s, %s)" % (i, LOCALE, sqlq(t), sqlq(ds)) for i, t, ds in prows)
    out.append("INSERT INTO `battle_pay_product_locale` (`ID`, `Locale`, `Title`, `Description`) VALUES\n" + vals + ";")

# entries
erows = []
preview.append("")
preview.append("==== ENTRIES (id | title | desc) ====")
for e in d["entries"]:
    t = clean(e["title"])
    ds = clean(e["desc"])
    m = re.match(r"^\|cff[0-9a-fA-F]{6}.*\|r$", t)
    if m:
        mm = re.match(r"^(\|cff[0-9a-fA-F]{6})(.*)(\|r)$", t)
        prefix, name, suffix = mm.group(1), mm.group(2), mm.group(3)
    else:
        prefix, name, suffix = "", t, ""
    if name not in NAME_ZH:
        missing.append(("ename", e["id"], name)); continue
    if ds not in DESC_ZH:
        missing.append(("edesc", e["id"], ds[:60])); continue
    zt = prefix + NAME_ZH[name] + suffix
    zd = DESC_ZH[ds]
    erows.append((e["id"], zt, zd))
    preview.append("%3d | %s | %s" % (e["id"], zt, zd.replace("\n", " / ")))
if erows:
    out.append("DELETE FROM `battle_pay_entry_locale` WHERE `Locale` = '%s';" % LOCALE)
    vals = ",\n".join("(%d, '%s', %s, %s)" % (i, LOCALE, sqlq(t), sqlq(ds)) for i, t, ds in erows)
    out.append("INSERT INTO `battle_pay_entry_locale` (`ID`, `Locale`, `Title`, `Description`) VALUES\n" + vals + ";")

if missing:
    print("MISSING TRANSLATIONS: %d" % len(missing))
    for x in missing[:50]:
        print("  ", x)
    sys.exit(1)

header = """-- SkyFire_548 Battle Pay - Simplified Chinese (zhCN) locale strings
-- Generated from world.battle_pay_group / battle_pay_product / battle_pay_entry (imported from pandaria_5.4.8)
-- Apply manually:  mysql -u root -p123456 --default-character-set=utf8mb4 world < 04_world_battlepay_locale_zhCN.sql
-- After applying, restart worldserver. Client sessions whose auth.account.locale = 4 (zhCN) will receive these strings.

SET NAMES utf8mb4;
START TRANSACTION;

"""
sql = header + "\n\n".join(out) + "\n\nCOMMIT;\n"
io.open(WS + r"\bp_locale_zhCN.sql", "w", encoding="utf-8", newline="\n").write(sql)
io.open(WS + r"\bp_locale_zhCN_preview.txt", "w", encoding="utf-8").write("\n".join(preview))

# checks
print("groups=%d products=%d entries=%d" % (len(grows), len(prows), len(erows)))
maxpt = max((len(t.encode('utf8')), i) for i, t, _ in prows)
maxpd = max((len(dd.encode('utf8')), i) for i, _, dd in prows)
maxet = max((len(t.encode('utf8')), i) for i, t, _ in erows)
maxed = max((len(dd.encode('utf8')), i) for i, _, dd in erows)
maxgn = max((len(n.encode('utf8')), i) for i, n in grows)
print("max bytes: group name", maxgn, "| prod title", maxpt, "| prod desc", maxpd, "| entry title", maxet, "| entry desc", maxed)
# char-length vs column limits (varchar counts characters in MySQL)
print("max chars: group", max(len(n) for _, n in grows), "prod title", max(len(t) for _, t, _ in prows),
      "prod desc", max(len(x) for _, _, x in prows), "entry title", max(len(t) for _, t, _ in erows))
# limits: bits in packet: group name 8 bits(<256B), product title 10 bits(<1024B), product desc 13 bits(<8192B), entry title 10 bits, entry desc 13 bits
assert maxgn[0] < 256 and maxpt[0] < 1024 and maxpd[0] < 8192 and maxet[0] < 1024 and maxed[0] < 8192
assert max(len(n) for _, n in grows) <= 16
assert max(len(t) for _, t, _ in prows) <= 55
assert max(len(x) for _, _, x in prows) <= 500
assert max(len(t) for _, t, _ in erows) <= 255
print("sql bytes:", len(sql.encode("utf-8")))