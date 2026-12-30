"""Orient a small flattened block separately at each point of a fixed quotient."""
from itertools import combinations
from pathlib import Path
from zipfile import ZipFile
from math import comb
import json, sys
from testigos import area
from rotated import points


def sources(archive):
    with ZipFile(archive) as z:
        for name in sorted(z.namelist()):
            if name.endswith(".json"):
                yield Path(name).stem, [tuple(p) for p in json.loads(z.read(name))["points"]]
    def local(name):
        return [tuple(map(int,l.split())) for l in Path(__file__).with_name(name+".txt").read_text().splitlines()]
    yield "catorce", local("catorce")
    yield "rotacion", points(local("treinta-rotacion")[0][3:])

    yield "grenfell",local("treinta-dos")


def polygons(p):
    c={}
    for t in combinations(range(len(p)),3):
        a=area(*(p[i] for i in t))
        assert a
        c[t]=(a>0)
    bad={t:0 for t in c}
    for q in combinations(range(len(p)),4):
        if sum(c[t] for t in combinations(q,3))%2:
            bad[q[:3]] |= 1 << q[3]
    def grow(s,rest):
        if len(s)>=2:
            assert len(s)<=6, ("heptagon",s)
            yield s
        while rest:
            bit = rest & -rest
            rest ^= bit
            k = bit.bit_length()-1
            r = rest
            for i,j in combinations(s,2):
                r &= ~bad[i,j,k]
            yield from grow(s+(k,),r)
    return list(grow((), (1<<len(p))-1))


def patterns(p,i):
    other=set(range(len(p)))-{i}
    for j in sorted(other):
        left={k for k in other if area(p[i],p[j],p[k])>0}
        yield j,left,other-left
        yield j,left|{j},other-left-{j}


def prepare(p):
    pol=polygons(p)
    def mask(indices):
        a=bytearray((len(pol)+7)//8)
        for h in indices:a[h//8] |= 1<<(h%8)
        return int.from_bytes(a,"little")
    at=[mask(h for h,q in enumerate(pol) if i in q) for i in range(len(p))]
    full=[mask(h for h,q in enumerate(pol) if len(q)>=6-k) for k in range(6)]
    def side(i,side):
        seen=at[i]
        for k in side:seen &= ~at[k]
        return seen
    def options(i):
        for j,L,R in patterns(p,i):
            l=side(i,R)
            r=side(i,L)
            def cap(s):return next((k+1 for k in range(5) if s&full[k]),6)
            a,b=cap(l),cap(r)
            for u in range(2,a+1):
                for v in range(2,b+1):
                    mass=comb(u+v-2,u-1)
                    costs=tuple((l if d<u else 0)|(r if d<v else 0) for d in range(1,max(u,v)))
                    yield mass,(i,j,int(j in L),u,v),costs
    return [sorted(options(i),reverse=True) for i in range(len(p))],full
