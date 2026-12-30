from itertools import product
from collections import Counter
S=Counter(); mins={}
rows=[(49,(31,27,16,18,12,9),7),
      (52,(40,20,24,12,12,6),0),
      (53,(39,27,24,18,12,9),12),
      (53,(40,36,16,18,12,9),8)]
for b,c,d,e in product(range(2), range(12), range(4), range(6)):
    sites = [x for x in range(144) if x%4 and x%6!=b and x%12!=c and x%16!=d and x%18!=e]
    if len(sites)>=61:continue
    for t,v in product(range(36),range(72)):
        Y=[x for x in sites if x%36!=t and x%72!=v]
        if len(Y)>=55:continue
        T=tuple(max(Counter(x%m for x in Y).values()) for m in [2,4,6,8,12,16])
        for i,(s,caps,bonus) in enumerate(rows):
            if s>len(Y) or any(a>b for a,b in zip(T,caps)):continue
            gain=5*(len(Y)-s)+sum(caps[i]-T[i] for i in [0,2,3,4])
            if gain>=bonus:
                S[i]+=1;mins[i]=min(mins.get(i,gain),gain)
                break
        else:
            raise ValueError((len(Y),T))
print(S,mins)
