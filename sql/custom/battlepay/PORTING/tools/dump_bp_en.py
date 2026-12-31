# -*- coding: utf-8 -*-
import subprocess, json, io
WS = r"C:\Users\scnjl\AppData\Local\Doubao\User Data\Default\.doubao\agent_mode\workspace\.sessions\38462509558211586\agents\m_0cwrwERSCEO"
MY = r"G:\WOW Sever\548_MOP\20261228\MOP\mysql-8.4.13-winx64\bin\mysql.exe"
def q(sql):
    out = subprocess.run([MY, "--host=127.0.0.1","--port=3306","--user=root","--password=123456","--default-character-set=utf8mb4","--batch","--skip-column-names","world","--execute="+sql], capture_output=True)
    text = out.stdout.decode("utf-8")
    rows=[]
    for line in text.split("\n"):
        if line=="" : continue
        parts = line.split("\t")
        rows.append(parts)
    return rows

def unesc(s):
    # mysql --batch escapes: \n \t \\ 
    res=[]; i=0
    while i < len(s):
        c=s[i]
        if c=="\\" and i+1 < len(s):
            n=s[i+1]
            res.append({"n":"\n","t":"\t","\\":"\\","0":"\0"}.get(n,n)); i+=2; continue
        res.append(c); i+=1
    return "".join(res)

groups=[{"id":int(r[0]),"name":unesc(r[1])} for r in q("SELECT id, name FROM battle_pay_group ORDER BY id")]
prods=[{"id":int(r[0]),"title":unesc(r[1]),"desc":unesc(r[2])} for r in q("SELECT id, title, description FROM battle_pay_product ORDER BY id")]
entries=[{"id":int(r[0]),"groupId":int(r[1]),"productId":int(r[2]),"title":unesc(r[3]),"desc":unesc(r[4])} for r in q("SELECT id, groupId, productId, title, description FROM battle_pay_entry ORDER BY id")]
json.dump({"groups":groups,"products":prods,"entries":entries}, io.open(WS+r"\bp_en_dump.json","w",encoding="utf-8"), ensure_ascii=False, indent=1)
print(len(groups), len(prods), len(entries))
print("sample product:", prods[12])
print("sample entry:", entries[12])
print("entry w/o color:", [e for e in entries if "|c" not in e["title"]][:8])
print("descs distinct count:", len(set(p["desc"] for p in prods)))

