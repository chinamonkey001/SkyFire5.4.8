import binascii
hexs = open(r"C:\Users\scnjl\AppData\Local\Doubao\User Data\Default\.doubao\agent_mode\workspace\.sessions\38462509558211586\agents\m_0cwrwERSCEO\battlepay_smsg_1abf.hex").read().strip()
d = binascii.unhexlify(hexs)
print("payload len", len(d))

class BR:
    def __init__(self, data):
        self.d=data; self.pos=0
    def bit(self):
        b=(self.d[self.pos>>3] >> (7-(self.pos&7))) & 1
        self.pos+=1; return b
    def bits(self,n):
        v=0
        for _ in range(n): v=(v<<1)|self.bit()
        return v

r=BR(d)
entries=r.bits(19); products=r.bits(19)
print("entries bit:", entries, "products bit:", products)
prods=[]
for i in range(products):
    choice=r.bits(2)
    icount=r.bits(20)
    items=[]
    for j in range(icount):
        b1=r.bit(); hasProduct=r.bit(); hasItemInfo=r.bit()
        if hasItemInfo:
            a=r.bits(10); b=r.bits(13); u1=r.bit(); u2=r.bit(); u3=r.bit(); u4=r.bit(); c=r.bits(10)
        bp=r.bit()
        if bp: r.bits(4)
        items.append((b1,hasProduct,hasItemInfo,bp))
    hasTitle=r.bit()
    tinfo=None
    if hasTitle:
        hasDisp=r.bit(); tlen=r.bits(10); dlen=r.bits(13); z=r.bits(10); hasFlagsInfo=r.bit(); u5=r.bit(); hasIcon=r.bit()
        tinfo=(hasDisp,tlen,dlen,z,hasFlagsInfo,u5,hasIcon)
    prods.append((choice,icount,items,hasTitle,tinfo))
groups=r.bits(20)
print("groups bit:", groups)
ents=[]
for i in range(entries):
    hasTitle=r.bit()
    info=None
    if hasTitle:
        tlen=r.bits(10); u6=r.bit(); z=r.bits(10); dlen=r.bits(13); hasDisp=r.bit(); hasIcon=r.bit(); u7=r.bit()
        info=(tlen,u6,z,dlen,hasDisp,hasIcon,u7)
    ents.append((hasTitle,info))
gnames=[]
for g in range(groups):
    nlen=r.bits(8)
    gnames.append(nlen)
print("group name lens:", gnames)
print("bit pos before flush:", r.pos, "=> byte offset", (r.pos+7)//8, "raw byte at flush point:", hex(d[r.pos//8]) if r.pos%8 else "(aligned)")
# FlushBits pads zeros to next byte boundary
off=(r.pos+7)//8
print("expected zero padding bits:", (8-(r.pos%8))%8)
for p in prods: print("  prod bit-info:", p)
for e in ents: print("  entry bit-info:", e)

def u8(o): return d[o]
def u32(o): return int.from_bytes(d[o:o+4],'little')
def u64(o): return int.from_bytes(d[o:o+8],'little')
def cstr(o,n): return d[o:o+n]

o=off
print("=== groups ===")
for i in range(groups):
    idx=u32(o); o+=4
    name=cstr(o, gnames[i]).decode('utf-8','replace'); o+=gnames[i]
    typ=u8(o); o+=1
    icon=u32(o); o+=4
    gid=u32(o); o+=4
    print(f"  group id={gid} idx={idx} type={typ} icon={icon} name={name!r}")
print("=== products ===")
pstart=o
for i,p in enumerate(prods):
    choice,icount,items,hasTitle,tinfo=p
    typ=u8(o); o+=1
    print(f"  product#{i} type={typ} choice={choice} items={icount}")
    for j in range(icount):
        # hasItemInfo false in our stream
        iid=u32(o); cnt=u32(o+4); rowid=u32(o+8); o+=12
        print(f"    item id={iid} count={cnt} rowid={rowid}")
    if hasTitle:
        hasDisp,tlen,dlen,z,hasFlagsInfo,u5,hasIcon=tinfo
        disp=None; icon=None
        if hasDisp: disp=u32(o); o+=4
        if hasIcon: icon=u32(o); o+=4
        s1=cstr(o, 0); o+=0
        title=cstr(o, tlen); o+=tlen
        if u5: o+=4
        if hasFlagsInfo: o+=4
        desc=cstr(o, dlen); o+=dlen
        pid=u32(o); flags=u32(o+4); price=u64(o+8); cur=u64(o+16); o+=24
        print(f"    disp={disp} icon={icon} title={title.decode('utf-8','replace')!r} desc={desc.decode('utf-8','replace')!r} id={pid} flags={flags} price={price} cur={cur}")
print("=== entries ===")
for i,e in enumerate(ents):
    hasTitle,info=e
    if hasTitle:
        tlen,u6,z,dlen,hasDisp,hasIcon,u7=info
        # if unkBit6: uint32; WriteString(""); if unkBit7: uint32
        if u6: o+=4
        if u7: o+=4
        if hasIcon: icon=u32(o); o+=4
        else: icon=None
        if hasDisp: disp=u32(o); o+=4
        else: disp=None
        desc=cstr(o, dlen); o+=dlen
        title=cstr(o, tlen); o+=tlen
        flags=u32(o); banner=u8(o+4); eid=u32(o+5); idx=u32(o+9); gid=u32(o+13); pid=u32(o+17); o+=21
        print(f"  entry id={eid} banner={banner} idx={idx} groupId={gid} productId={pid} flags={flags} icon={icon} disp={disp} title={title.decode('utf-8','replace')!r} desc={desc.decode('utf-8','replace')!r}")
print("=== tail ===")
print("remaining bytes:", len(d)-o, binascii.hexlify(d[o:o+16]).decode())
if len(d)-o>=8:
    print("currency =", u32(o), "status =", u32(o+4))
