// Reuse the canonical labelling and twin test of 128/cores.cpp.
// Canonical maximal triangle-free graphs.  Build with nauty2_8_9 W1 objects.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <string>
#define WORDSIZE 32
#define MAXN 32
#include "nauty.h"

using G = std::array<unsigned,24>;
unsigned bit_at(int i){return 1u<<i;}
int idx(unsigned x){return std::countr_zero(x);}

G canon(const G &g,int n){
    graph x[32]={},y[32]={};
    int lab[32],ptn[32],orbit[32];
    static DEFAULTOPTIONS_GRAPH(opt);
    opt.getcanon=TRUE;
    statsblk stats;
    for(int i=0;i<n;++i)
        for(unsigned t=g[i];t;t&=t-1)
            ADDONEARC(x,i,idx(t),1);
    densenauty(x,lab,ptn,orbit,&opt,&stats,1,n,y);
    assert(!stats.errstatus);
    G h{};
    for(int i=0;i<n;++i)
        for(int j=0;j<n;++j)if(ISELEMENT(y+i,j))h[i]|=bit_at(j);
    return h;
}

bool twinfree(const G &g,int n){
    for(int i=0;i<n;++i)for(int j=0;j<i;++j)
        if(g[i]==g[j])return false;
    return true;
}

bool indep(const G& g,unsigned mask,int r){
 if(!r)return true;
 for(;std::popcount(mask)>=r;mask&=mask-1)
  if(indep(g,(mask&(mask-1))&~g[idx(mask)],r-1))return true;
 return false;
}
void add(const G &g,int n,std::set<G> &next){
 unsigned all=bit_at(n)-1;
 int lim=6;
 for(int i=0;i<n;i++)lim=std::min(lim,std::popcount(g[i])+1);
 auto rec=[&](auto&& self,unsigned avail,unsigned s,unsigned need,unsigned d)->void{
 if(!need){
    G h=g;
    for(int i=0;i<n;++i){
       if(s & bit_at(i))h[i]=(g[i]&~s)|bit_at(n);
       if(std::popcount(h[i])<d || std::popcount(h[i])>6)goto children;
    }
    h[n]=s;
    for(unsigned x=s;x;x&=x-1){
        int i=idx(x);
        unsigned reach=s|h[i];
        for(unsigned y=h[i]&all;y;y&=y-1)reach|=h[idx(y)];
        if((reach & all)!=all)goto children;
    }
    if(!indep(h,all|bit_at(n),7))next.insert(canon(h,n+1));
 }
 children:
 if(d==lim)return;
 unsigned options=avail;
 if(need){
   int i=idx(need);options&=g[i]|bit_at(i);
 }
 for(;options;options&=options-1){
    int j=idx(options);avail^=bit_at(j);
    self(self,avail,s|bit_at(j),need&~(g[j]|bit_at(j)),d+1);
 }
 };
 rec(rec,all,0,all,0);
}
int main(){
 nauty_check(WORDSIZE,1,23,NAUTYVERSIONID);
 std::set<G> layer={{2,1}};
 for(int n=2;n<=23;n++){
 std::set<G> next; int k=0;
 if(n==23)assert(layer.empty());
 for(const G& g:layer){
 if(twinfree(g,n)){k++;std::cout<<n;for(int i=0;i<n;i++)std::cout<<" "<<g[i];std::cout<<"\n";}
 if(n<23)add(g,n,next);
 }
 std::cerr<<n<<' '<<layer.size()<<' '<<k<<'\n';std::cout.flush(); layer.swap(next);
 }
}
