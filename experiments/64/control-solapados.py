"""Independent forward-clock verification of the return tables in solapados.md."""
from itertools import combinations, permutations, product
from collections import defaultdict
adj=defaultdict(set)
for walk in ('012340','axbvuawzb','ohHIKko','oiI','HK'):
    for a,b in zip(walk,walk[1:]):adj[a].add(b);adj[b].add(a)
ports='01234xuvwzihk'
typ=dict()
for a,b in permutations(ports[:5],2):typ[a,b]='S' if b in adj[a] else 'L'
for c,es in zip('MABC',('xu xv xw xz','uv wz','uw vz','uz vw')):
    for a,b in es.split():typ[a,b]=typ[b,a]=c
def lengths(path,b):
    if path[-1]==b:yield len(path)
    else:
        for t in adj[path[-1]]-set(path):yield from lengths(path+t,b)
allow={}
for p,q in typ:
    v=set(lengths(p,q))
    assert allow.setdefault(typ[p,q],v)==v
for a,b in permutations("ihk",2):
    assert set(lengths(a,b))==set(range(3,8))
    typ[a,b]='M'
assert len(typ)==46
print(allow)
# Ordinary polynomial product positive, base exceeds 4**8
base=2**18
poly={c:sum(base**i for i in allow[c]) for c in allow}
def safe(f):return all((f//base**i)%base==0 for i in [4,8,16,32])
def bad(word):
    f=1
    for c in word:f*=poly[c]
    return safe(f)
out=defaultdict(set)
def sweep(k,d,word,f):
    if len(word)>=8:return
    nk=(k+1)%d
    for c in ('LMB' if nk==0 else 'SMA'):
        nd=(4 if c=='L' else 3) if nk==0 else d
        nxt=f*poly[c]
        if safe(nxt):out[nk].add(c+word)
        sweep(nk,nd,c+word,nxt)
for d in (3,4):
    for k in range(d):
        for c in ('SL' if not k and d==4 else 'MABC' if not k else 'SLMABC'):
            sweep(k,d,c,poly[c])
for k in range(4):print(k,sorted(out[k],key=lambda w:(len(w),w)))
def exits(k):
    for u,v,w in ('102' if k else '134','xuv','hik','uxw' if not k else 'uxv'):
        for r,s in ((v,w),(w,v)):yield typ[u,r],typ[u,s],typ[r,s]
third=defaultdict(set)
for k in range(4):
    for p,r in product(out[k],repeat=2):
        if len(r)<len(p) or p[1:-1]!=r[1:len(p)-1]:continue
        for i,j,t in exits(k):
            if (p[0],r[0])!=(i,j):continue
            for a,b,c in permutations(ports,3):
                if typ.get((a,b))!=p[-1]:continue
                if typ.get((a,c))!=r[len(p)-1]:continue
                v=t+typ[b,c]+r[len(p):]
                third[k,p,r].add(v)
                assert not bad(v), (k,p,r,v)
for key,val in sorted(third.items()):
    if len(key[1])<len(key[2]):print(key,val)
print('equal',sorted({tuple(sorted(v)) for k,v in third.items() if len(k[1])==len(k[2])}))
