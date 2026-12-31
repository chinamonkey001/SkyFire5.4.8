# -*- coding: utf-8 -*-
import subprocess, json, io, re
WS = r"C:\Users\scnjl\AppData\Local\Doubao\User Data\Default\.doubao\agent_mode\workspace\.sessions\38462509558211586\agents\m_0cwrwERSCEO"
MY = r"G:\WOW Sever\548_MOP\20261228\MOP\mysql-8.4.13-winx64\bin\mysql.exe"
def q(sql):
    out = subprocess.run([MY,"--host=127.0.0.1","--port=3306","--user=root","--password=123456","--default-character-set=utf8mb4","--batch","--skip-column-names","world","--execute="+sql],capture_output=True)
    res=[]
    for line in out.stdout.decode("utf-8").split("\n"):
        line=line.rstrip("\r")
        if line=="": continue
        res.append(line.split("\t"))
    return res
en = json.load(io.open(WS+r"\bp_en_dump.json",encoding="utf-8"))
clean=lambda s:s.rstrip("\r")
# fetch locale tables
g = q("SELECT ID, Locale, HEX(Name), Name FROM battle_pay_group_locale")
p = q("SELECT ID, Locale, Title, Description FROM battle_pay_product_locale")
# for entries, newlines are escaped in batch output -> parse: we need original newlines; use HEX? simpler: replace '\n' escape sequences
def unesc(s):
    return s.replace("\\n","\n").replace("\\t","\t").replace("\\\\","\\")
e = q("SELECT ID, Locale, Title, Description FROM battle_pay_entry_locale")
print("counts", len(g), len(p), len(e), "locales", set(x[1] for x in g+p+e))
gmap={int(x[0]):x[3] for x in g}
pmap={int(x[0]):(x[2], unesc(x[3])) for x in p}
emap={int(x[0]):(x[2], unesc(x[3])) for x in e}
print("id sets equal:", set(gmap)==set(x["id"] for x in en["groups"]), set(pmap)==set(x["id"] for x in en["products"]), set(emap)==set(x["id"] for x in en["entries"]))
# color code / newline structure preservation
col_bad=[]; nl_bad=[]
for x in en["entries"]:
    t=clean(x["title"]); zt=emap[x["id"]][0]
    pc = re.match(r"^(\|cff[0-9a-fA-F]{6})", t)
    zc = re.match(r"^(\|cff[0-9a-fA-F]{6})", zt)
    if (pc.group(1) if pc else None) != (zc.group(1) if zc else None): col_bad.append(x["id"])
    if t.endswith("|r") != zt.endswith("|r"): col_bad.append(x["id"])
    if clean(x["desc"]).count("\n") != emap[x["id"]][1].count("\n"): nl_bad.append(("e",x["id"]))
for x in en["products"]:
    if clean(x["desc"]).count("\n") != pmap[x["id"]][1].count("\n"): nl_bad.append(("p",x["id"]))
print("color mismatches:", col_bad, "newline mismatches:", nl_bad)
# any row without CJK?
cjk=re.compile(r"[\u4e00-\u9fff]")
print("no-CJK groups:", [i for i,n in gmap.items() if not cjk.search(n)])
print("no-CJK products:", [i for i,(t,d) in pmap.items() if not (cjk.search(t) and cjk.search(d))])
print("no-CJK entries:", [i for i,(t,d) in emap.items() if not (cjk.search(t) and cjk.search(d))])
# max lengths
print("max group chars", max(len(n) for n in gmap.values()))
print("max prod title chars", max(len(t) for t,_ in pmap.values()), "desc chars", max(len(d) for _,d in pmap.values()))
print("max entry title chars", max(len(t) for t,_ in emap.values()), "desc chars", max(len(d) for _,d in emap.values()))
print("entry ids sorted sample:", sorted(emap)[-5:], "83 in entries:", 83 in emap); print("entry168:", emap.get(168)); print("entry124:", emap.get(124)); print("entry108:", emap.get(108))

