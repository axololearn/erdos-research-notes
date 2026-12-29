from local import *
limit=int(sys.argv[1]) if len(sys.argv)>1 else 64
density=int(sys.argv[2]) if len(sys.argv)>2 else 300
M,jumps,rectangles=problem(limit)
X=grid(rectangles,density)
print(D,M,len(jumps))
for r,w in jumps: print(r,w)
print(len(X)-1,len(rectangles))
print(*X)
for r,s,m,a in rectangles:print(r,s,m*a)
