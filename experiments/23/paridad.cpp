// Propagate orientation signs of bases indexed by independent six-sets.
#include <bit>
#include <cstdio>
#include <cassert>
#include <algorithm>
#include <vector>
using namespace std;
int n,g[32],t[25][8],label[1<<22];
vector<unsigned> seis;
void init(unsigned mask,int k,unsigned s){
    if(!k){seis.push_back(s);label[s]=0;return;}
    for(;popcount(mask)>=k;mask&=mask-1)init((mask&(mask-1))&~g[countr_zero(mask)],k-1,s|(mask&-mask));
}
bool visit(unsigned s,int val){
    if(label[s])return label[s]!=val;
    label[s]=val;
    for(unsigned a=s;a;a&=a-1){
        int i=countr_zero(a);
        unsigned t=s^(1U<<i);
        for(unsigned j=g[i];j;j&=j-1){
            int h=countr_zero(j);
            if(g[h]&t)continue;
            unsigned between = (1U<<max(i,h))-(1U<<min(i,h));
            int sign=(popcount(t&between)&1)?-1:1;
            if(visit(t|(1U<<h),val*sign))return true;
        }
    }
    return false;
}
int main(){
    while(scanf("%d",&n)==1){
        assert(n>=2 && n<=22);
        for(int i=0;i<n;i++)if(scanf("%d",g+i)!=1)return 2;
        if(n<19)continue;
        int ok=0;
        seis.clear();init((1U<<n)-1,6,0);
        assert(!seis.empty());
        for(unsigned s:seis)if(!label[s]&&visit(s,1)){ok=1;break;}
        if(!ok){printf("%d",n);for(int i=0;i<n;i++)printf(" %d",g[i]);puts("");}
        t[n][ok]++;
    }
    for(int i=19;i<=22;i++)fprintf(stderr,"%d %d %d\n",i,t[i][0],t[i][1]);
}
