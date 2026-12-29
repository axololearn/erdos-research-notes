"""CNF for a finite window of a positive-supported split tail."""
from itertools import combinations
class Window:
    def __init__(self,m,R,cycles=0,full=False):
        self.names={}
        self.clauses=[]
        self.R=R
        self.m=m
        E=self.E
        P=self.pref
        O=self.before
        # At the root a fixed nonpreferred occupied m, or the full 0..9.
        if full:
            for v in range(10):self.add(E(v))
        else:
            self.add(E(m))
            self.add(-P(m,m^1))
        # Upper bound m on the normalised position in every late child.
        for x in range(R+1):
            q=1
            while x//q>m:
                self.add(-E(x),P(x,x^q))
                q*=2
        for x,y in combinations(range(R+1),2):
            t=P(x,y)
            f=O(x,y)
            # Prefix before the rest. On the unused ray take the tree order.
            self.add(-E(x),E(y),f)
            self.add(-E(y),E(x),-f)
            self.add(E(x),E(y),-t,f)
            self.add(E(x),E(y),t,-f)
            h=y-x
            # In a decreasing progression, one or two negative terms come last.
            if x-h<0:
                self.add(-t,f)
            elif x-2*h<0:
                self.add(f,O(x-h,x))
            # Four nonnegative terms, both directions.
            if y+2*h<=R:
                a,b=O(y,y+h),O(y+h,y+2*h)
                self.add(-f,-a,-b)
                self.add(f,a,b)
        if cycles:
            for a,b,c in combinations(range(R+1),3):
                if c-a<=cycles:self.cycle(a,b,c)
    def cycle(self,a,b,c):
        O=self.before
        self.add(-O(a,b),-O(b,c),-O(c,a))
        self.add(O(a,b),O(b,c),O(c,a))
    def lit(self,name):
        return self.names.setdefault(name,len(self.names)+1)
    def E(self,x):return self.lit(('e',x))
    def pref(self,x,y):
        q=(x-y)&(y-x)
        return (1-2*(x//q%2))*self.lit(('t',q,x%q))
    def before(self,x,y):
        return (1 if x<y else -1)*self.lit(('o',min(x,y),max(x,y)))
    def add(self,*c):
        self.clauses.append(c)
