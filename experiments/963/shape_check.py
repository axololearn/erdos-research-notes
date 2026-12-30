"""Pipe the output of shape.cpp here to eliminate repeated coordinates."""
import sys
count=0
for line in sys.stdin:
    if not line.startswith("r "):
        print(line.strip())
        continue
    vectors=[]
    for row in line.split(":")[0].split("/")[1:]:
        *z,a,b=map(int,row.split())
        vectors.append(z+[-a-b,-b,-a,0,a,b,a+b])
    if len(set(zip(*vectors)))<13:
        continue
    assert len(vectors)==1 and sorted(vectors[0])==list(range(-6,7))
    count+=1
print("AP",count)
