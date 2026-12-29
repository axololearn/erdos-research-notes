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

void extend(const G &g,int n,std::set<G> &next){
    int delta=n;
    for(int i=0;i<n;++i)delta=std::min(delta,std::popcount(g[i]));
    unsigned all=bit_at(n)-1;
    for(unsigned s=1;s<=all;++s){
        int d=std::popcount(s);
        if(d>delta+1)continue;
        G h=g;
        bool ok=true;
        for(int i=0;i<n;++i){
            if(s & bit_at(i))h[i]=(g[i]&~s)|bit_at(n);
            else if(!(s&g[i])){ok=false;break;}
            if(std::popcount(h[i])<d){ok=false;break;}
        }
        if(!ok)continue;
        h[n]=s;
        for(unsigned x=s;x;x&=x-1){
            int i=idx(x);
            unsigned reach=s|h[i];
            for(unsigned y=h[i]&all;y;y&=y-1)reach|=h[idx(y)];
            if((reach & all)!=all){ok=false;break;}
        }
        if(ok)next.insert(canon(h,n+1));
    }
}

int main(int argc,char**argv){
    int N=argc>=2?std::stoi(argv[1]):14;
    assert(2<=N&&N<=24);
    nauty_check(WORDSIZE,1,N,NAUTYVERSIONID);
    std::set<G> layer={{2,1}};
    for(int n=2;n<=N;++n){
        std::set<G> next;
        int ntf=0;
        for(const auto &g:layer){
            if(twinfree(g,n) || argc>2){
                ++ntf;
                std::cout<<n;
                for(int i=0;i<n;++i)std::cout<<' '<<g[i];
                std::cout<<'\n';
            }
            if(n<N)extend(g,n,next);
        }
        std::cout.flush();
        std::cerr<<n<<" maximal "<<layer.size()<<(argc>2?" emitted ":" twinfree ")<<ntf<<'\n';
        layer.swap(next);
    }
}
