"""Contraste independiente de tramos.cpp y de los signos en tramos.md.

Uso: python3 -I -B experiments/864/check_tramos.py
"""
from itertools import combinations_with_replacement, product
from pathlib import Path

if not __debug__:
    raise RuntimeError("Hacen falta aserciones activas")


def direct(P,signs,d,mid):
    # Enteros duplicados. Si hay centro, d es par.
    T=[s*(d+2*x) for x,A in zip(P,signs) for s in A]
    if mid:
        T.append(0)
    sums=[i+j for i,j in combinations_with_replacement(T,2) if i+j]
    return len(sums)==len(set(sums))


def masks(P,signs,mid):
    D=[]; S=[]; M=[]
    for j,y in enumerate(P):
        for i,x in enumerate(P[:j]):
            for s in signs[j]:
                if -s in signs[i]:
                    D.append((y-x,s))
        for i,x in enumerate(P[:j+1]):
            for s in signs[j]:
                if s in signs[i]:
                    S.append((x+y,s))
        if mid:
            M.extend((y,s) for s in signs[j])
    if len(set(D))!=len(D) or len(set(S))!=len(S):
        return None
    bad={x-y for (x,s),(y,t) in product(D,S) if s==t}
    bad.update(2*(x-y) for (x,s),(y,t) in product(D,M) if s==t)
    bad.update(2*(x-y) for (x,s),(y,t) in product(M,S) if s==t)
    return bad


def check_masks(m):
    choices=[(),(-1,),(1,),(-1,1)]
    number=0
    for first in choices[1:]:
        for others in product(choices,repeat=m):
            P=tuple(i for i,A in enumerate((first,)+others) if A)
            signs=tuple(A for A in (first,)+others if A)
            for mid in (0,1):
                forbidden=masks(P,signs,mid)
                for d in range(1+mid,2*m+3,1+mid):
                    assert direct(P,signs,d,mid)==(forbidden is not None and d not in forbidden)
                    number+=1
    return number


def recheck(k,kind,limit):
    # Segunda búsqueda sólo en diámetros pequeños. Prueba directamente
    # todas las magnitudes en orden, sin máscaras de prefijos.
    parity=kind%2
    mid=kind==2
    available=range(1 if parity else 2, limit+1,2)
    def visit(T,i):
        if len(T)==k:
            return True
        for j in range(i,len(available)-k+len(T)+1):
            t=T+[available[j]]
            marks=t+[-u for u in t]+([0] if mid else [])
            sums=[a+b for a,b in combinations_with_replacement(marks,2) if a+b]
            if len(set(sums))==len(sums) and visit(t,j+1):
                return True
        return False
    return visit([],0)


def check_log():
    lines=Path(__file__).with_name('tramos.txt').read_text().splitlines()
    assert len(lines)==36
    witnesses=small=0
    for (k,kind),line in zip(product(range(1,13),range(3)),lines):
        row=line.split()
        assert list(map(int,row[:2]))==[k,kind]
        if row[4].startswith('>'):
            assert len(row)==5 and int(row[4][1:])==min(250,126+k*(k-1))
            continue
        diameter,d=map(int,row[4:6])
        P=tuple(map(int,row[6].strip(',').split(',')))
        assert d>0 and d%2==kind%2 and 2*P[-1]+d==diameter
        assert len(P)==k and P[0]==0 and tuple(sorted(set(P)))==P
        assert direct(P,[(-1,1)]*k,d,kind==2)
        witnesses+=1
        if k<=6:
            assert not recheck(k,kind,diameter-1)
            small+=1
    print("testigos",witnesses,"mínimos contrastados por búsqueda directa",small)


if __name__=='__main__':
    print("comparaciones de signos",check_masks(5))
    check_log()
