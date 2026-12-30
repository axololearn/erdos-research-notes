// Mod-2 boundary obstruction in the neighbourhood complex of the complement.
#include <cstdio>
#include <cassert>
#include <algorithm>
#include <bit>
#include <vector>
using namespace std;
int n,g[32],t[25][8],cycle;
unsigned vis[1<<22],partner[1<<22],status[1<<22];
unsigned long long memo[1<<22],basis[64]; using U=unsigned long long;
vector<unsigned> all,ind;
void make(unsigned s, unsigned avail, unsigned reach,int k){
    if(!reach)return;
    vis[s]=cycle;all.push_back(s);partner[s]=status[s]=0;memo[s]=0;
    if(!k)return;
    for(;avail;avail&=avail-1)make(s|(avail&-avail),avail&(avail-1),reach&~g[countr_zero(avail)],k-1);
}
void init(unsigned mask,int k,unsigned s){
    if(!k){ind.push_back(s);return;}
    for(;popcount(mask)>=k;mask&=mask-1)init((mask&(mask-1))&~g[countr_zero(mask)],k-1,s|(mask&-mask));
}
// Project five-point chains to the critical cells of the matching.
U val(unsigned s){
    if(!partner[s]||status[s]==2)return memo[s];
    assert(status[s]!=1);status[s]=1;
    if(partner[s]>s)for(unsigned a=s;a;a&=a-1)memo[s]^=val(partner[s]^(a&-a));
    status[s]=2;return memo[s];
}
// Project a boundary, reducing by previously recorded boundaries.
U bd(unsigned s){
    U z=0;for(unsigned a=s;a;a&=a-1)z^=val(s^(a&-a));
    while(z&&basis[countr_zero(z)])z^=basis[countr_zero(z)];
    return z;
}
int main(){
    while(scanf("%d",&n)==1){
        assert(n>=2 && n<=22);
        for(int i=0;i<n;i++){if(scanf("%d",g+i)!=1)return 2;g[i]|=1U<<i;}
        cycle++;
        all.clear();make(0,(1U<<n)-1,(1U<<n)-1,6);
        for(int i=0;i<n;i++){
            int j=0;
            for(unsigned s:all){
                if(vis[s]!=cycle)continue;
                unsigned u=s^(1U<<i);
                if(vis[u]==cycle){vis[s]=vis[u]=0;partner[s]=u;partner[u]=s;continue;}
                all[j++]=s;
            }
            all.resize(j);
        }
        int k=0;for(unsigned s:all)if(popcount(s)==5){assert(k<63);memo[s]=1ULL<<k++;}
        fill(basis,basis+64,0);int rem=k;
        for(unsigned s:all)if(popcount(s)==6){
            U z=bd(s); if(z){basis[countr_zero(z)]=z;rem--;}
        }
        int ok=rem==0;
        if(!ok){
            ind.clear();init((1U<<n)-1,6,0);
            for(unsigned s:ind)if(!bd(s)){ok=2;break;}
        }
        if(!ok){printf("%d",n);for(int i=0;i<n;i++)printf(" %d",g[i]^(1<<i));puts("");}
        t[n][ok]++;
    }
    for(int i=19;i<=22;i++)fprintf(stderr,"%d %d %d %d\n",i,t[i][0],t[i][1],t[i][2]);
}
