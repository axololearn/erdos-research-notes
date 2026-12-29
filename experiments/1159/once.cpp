// Exhaustive search in PG(2,11) after moving a 4-secant to infinity.
// On the first four directions some empty affine lines are prescribed.
// Other lines of those directions may also be empty.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
using Set=__uint128_t;
constexpr int q=11, side=121, need=88, total=132;
constexpr Set universe=(Set(1)<<side)-1, required=(Set(1)<<need)-1;
Set line[total], pencil[side], allowed[4][1<<q];
int idx[side][12], cap[total], occ[total];
int chosen[17], top=16, lambda;
uint64_t roots, large, pass, nodes;

inline int sizeOf(Set x){return __builtin_popcountll(x)+__builtin_popcountll(x>>64);}
inline int lowest(Set x){
    assert(x);
    return uint64_t(x)?__builtin_ctzll(x):64+__builtin_ctzll(x>>64);
}

void setup(){
    // Lines in the eight required directions come first.
    vector<int> slopes;
    for(int t=2;t<q;++t) if(t!=lambda) slopes.push_back(t);
    slopes.insert(slopes.end(),{q,0,1,lambda});
    for(int j=0;j<total;++j){line[j]=0;cap[j]=j<need?4:3;}
    for(int k=0;k<side;++k){
        int x=k/q,y=k%q;
        pencil[k]=0;
        for(int i=0;i<12;++i){
            int t=slopes[i];
            int j=i*q+(t==q?x:(y-t*x+q*q)%q);
            idx[k][i]=j;
            line[j]|=Set(1)<<k;
            if(j<need)pencil[k]|=Set(1)<<j;
        }
    }
    for(int j=0;j<total;++j)assert(sizeOf(line[j])==q);
    for(int i=0;i<4;++i)for(int mask=0;mask<(1<<q);++mask){
        Set a=universe;
        for(int j=0;j<q;++j)if((mask>>j)&1)a&=~line[need+q*i+j];
        allowed[i][mask]=a;
    }
}

void search(Set freeSet,Set uncovered,int depth){
    ++nodes;
    if(!uncovered){
        printf("found lambda=%d depth=%d",lambda,depth);
        for(int i=0;i<depth;++i) printf(" %d",chosen[i]);
        puts("");exit(1);
    }
    if(depth==top)return;
    Set options=0;
    int best=q+1;
    for(Set m=uncovered;m;m&=m-1){
        Set w=freeSet&line[lowest(m)];
        if(!w)return;
        int count=sizeOf(w);
        if(count<best){best=count;options=w;}
    }
    // Branch on the first chosen point on one uncovered line.
    for(;options;options&=options-1){
        int k=lowest(options);
        freeSet&=~(Set(1)<<k);
        Set child=freeSet;
        chosen[depth]=k;
        for(int j:idx[k]){
            assert(occ[j]<cap[j]);
            if(++occ[j]==cap[j])child&=~line[j];
        }
        search(child,uncovered&~pencil[k],depth+1);
        for(int j:idx[k])--occ[j];
    }
}

vector<int> masks[q+1];
vector<pair<int,int>> reps[q+1][q+1];

int translateAndScale(int mask,int ratio){
    // Smallest translate of ratio times this mask.
    int best=1<<q;
    for(int b=0;b<q;++b){
        int value=0;
        for(int j=0;j<q;++j)if((mask>>j)&1)value|=1<<((ratio*j+b)%q);
        best=min(best,value);
    }
    return best;
}

void representatives(){
    vector<int> trans[q+1];
    for(int x=1;x<(1<<q);++x){
        int s=__builtin_popcount(x);
        masks[s].push_back(x);
        if(translateAndScale(x,1)==x)trans[s].push_back(x);
    }
    for(int a=1;a<=6;++a)for(int b=1;b<=a;++b)
    for(int u:trans[a])for(int v:trans[b]){
        bool first=true;
        for(int r=1;r<q;++r){
            int x=translateAndScale(u,r),y=translateAndScale(v,r);
            if(x<u||(x==u&&y<v)){first=false;break;}
        }
        if(first)reps[a][b].emplace_back(u,v);
    }
}

void check(int a,int b,int c,int d){
    roots=large=pass=nodes=0;
    for(lambda=2;lambda<q;++lambda){
        setup();
        for(auto [u,v]:reps[a][b]){
            Set xy=allowed[0][u]&allowed[1][v];
            for(int w:masks[c]){
                Set xyz=xy&allowed[2][w];
                for(int z:masks[d]){
                    ++roots;
                    Set cand=xyz&allowed[3][z];
                    if(sizeOf(cand)<13)continue;
                    ++large;
                    Set reached=0;
                    for(Set m=cand;m;m&=m-1)reached|=pencil[lowest(m)];
                    if(reached!=required)continue;
                    ++pass;
                    search(cand,required,0);
                }
            }
        }
    }
    printf("%d%d%d%d pairs=%zu roots=%llu large=%llu pass=%llu nodes=%llu\n",
          a,b,c,d,reps[a][b].size(),(unsigned long long)roots,
          (unsigned long long)large,(unsigned long long)pass,(unsigned long long)nodes);
    fflush(stdout);
}
int main(int argc,char **argv){
    representatives();
    if(argc==2&&atoi(argv[1])==21){
        top=17;check(4,4,4,4);
        return 2;
    }
    assert(argc==1);
    // A sorted profile with sum >=17 and entries <=5 dominates one
    // of the first three. With sum >=19 and entries <=6, truncating
    // entries to 5 loses at most two unless the first three are sixes.
    check(5,5,5,2);check(5,5,4,3);check(5,4,4,4);
    check(6,6,5,1);
    puts("no solution");
}
