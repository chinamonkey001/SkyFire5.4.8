# -*- coding: utf-8 -*-
import io, re, sys
WS = r"C:\Users\scnjl\AppData\Local\Doubao\User Data\Default\.doubao\agent_mode\workspace\.sessions\38462509558211586\agents\m_0cwrwERSCEO"
SRC = r"E:\548_MOP_Trinity\20240811_N\pandaria_5.4.8\sql\updates\world\battlepay\battle_pay_service_items.sql"
raw = io.open(SRC, "r", encoding="utf-8", errors="replace").read()

# locate the item_template INSERT statement
m = re.search(r"INSERT INTO `item_template`\s*\((.*?)\)\s*VALUES\s*", raw, re.S)
cols_e = [c.strip().strip('`') for c in m.group(1).split(',')]
start = m.end()
# statement ends at ";\n" at depth 0 outside strings
i = start; depth = 0; instr = False; esc = False; end = None
while i < len(raw):
    ch = raw[i]
    if instr:
        if esc: esc = False
        elif ch == '\\': esc = True
        elif ch == '"': instr = False
    else:
        if ch == '"': instr = True
        elif ch == '(': depth += 1
        elif ch == ')': depth -= 1
        elif ch == ';' and depth == 0: end = i; break
    i += 1
body = raw[start:end]
print("cols_e", len(cols_e), "body len", len(body))

# tokenize tuples
def parse_values(body):
    rows=[]; cur=[]; i=0; n=len(body)
    while i < n:
        ch=body[i]
        if ch in ' \r\n\t,': i+=1; continue
        if ch == '(':
            cur=[]; i+=1; continue
        if ch == ')':
            rows.append(cur); i+=1; continue
        if ch == '"':
            j=i+1; buf=[]
            while j < n:
                c=body[j]
                if c == '\\':
                    nxt=body[j+1]
                    mp={'n':'\n','t':'\t','r':'\r','0':'\0','\\':'\\','"':'"',"'":"'"}
                    buf.append(mp.get(nxt, nxt)); j+=2; continue
                if c == '"': break
                buf.append(c); j+=1
            cur.append(('s', ''.join(buf))); i=j+1; continue
        # bare token
        j=i
        while j < n and body[j] not in ',)': j+=1
        tok=body[i:j].strip()
        if tok.upper()=='NULL': cur.append(('null', None))
        else: cur.append(('n', tok))
        i=j
    return rows

rows = parse_values(body)
print("rows", len(rows), "first row ncols", len(rows[0]))
for r in rows:
    assert len(r)==len(cols_e), (len(r), len(cols_e), r[:3])

sf_cols = [x for x in io.open(WS + r"\sf_item_cols.txt", encoding="ascii").read().split("\n") if x.strip()]
print("sf cols", len(sf_cols))
e_set=set(cols_e); sf_set=set(sf_cols)
use_cols=[c for c in sf_cols if c in e_set]   # columns of item_template we will fill
print("use cols", len(use_cols), "skipped SF cols:", [c for c in sf_cols if c not in e_set])
print("E cols dropped:", [c for c in cols_e if c not in sf_set])

def esc_str(s):
    return "'" + s.replace("\\", "\\\\").replace("'", "\\'").replace("\0","\\0").replace("\n","\\n").replace("\r","\\r") + "'"

idx = {c:i for i,c in enumerate(cols_e)}
out=[]
out.append("-- Battle Pay custom items (110001-110019, 110100, 110101) imported from pandaria_5.4.8 battle_pay_service_items.sql")
out.append("-- column set adapted to SkyFire_548 item_template (dropped ScalingStatValue, RequiredDisenchantSkill)")
ids=[]
for r in rows:
    ids.append(r[idx['entry']][1])
out.append("DELETE FROM `item_template` WHERE `entry` IN (%s);" % ",".join(ids))
out.append("INSERT INTO `item_template` (%s) VALUES" % ",".join("`%s`"%c for c in use_cols))
vals=[]
for r in rows:
    vs=[]
    for c in use_cols:
        t,v = r[idx[c]]
        if t=='null': vs.append('NULL')
        elif t=='s': vs.append(esc_str(v))
        else: vs.append(v)
    vals.append("(" + ",".join(vs) + ")")
out.append(",\n".join(vals) + ";")
io.open(WS + r"\bp_import_item_template.sql","w",encoding="utf-8").write("\n".join(out)+"\n")
print("wrote bp_import_item_template.sql bytes", sum(len(x) for x in out))
print("ids:", ",".join(ids))
