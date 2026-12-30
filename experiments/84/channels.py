"""Upper relaxation for dense clusters on unit intervals of a geodesic."""

def free(mask,d):
    forced=1
    h=mask >> 1
    i=0
    while h:
        if h & mask:
            forced |= 3<<i
        h>>=1
        i+=1
    return (1<<d)-1-forced

def matching(mask,d):
    available=free(mask,d)
    options=0
    for i in range(d):
        options+=bool(available>>i&1)
        for j in (i,d-i-1):
            if options and (mask>>j)&1:
                options-=1
    return available.bit_count()-options

def main(dmax):
    for d in range(1,dmax+1):
        best=0
        found=[]
        for mask in range(1,1<<d):
            if 2*mask.bit_count()<best:
                continue
            if free(mask,d).bit_count()<best:
                continue
            m=matching(mask,d)
            if m>best:
                best=m
                found=[]
            if m==best:
                found.append(mask)
        print(d,best,len(found),[format(x,'0%db'%d) for x in found[:4]],flush=True)

if __name__=="__main__":
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 15)
