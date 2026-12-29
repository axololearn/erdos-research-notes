// Independent search for 6 on 13. No pruning by first-row symmetries.
// clang++ -O3 -std=c++17 -Wall -Wextra experiments/810/check13.cpp -o /tmp/check13
#include <array>
#include <algorithm>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
using namespace std;
constexpr int n=13, N=1<<n;
constexpr int m=252; // choose five of ten off-diagonal possibilities
inline int size_of(int s) {return __builtin_popcount((unsigned)s);}
inline int least(int s) {return __builtin_ctz((unsigned)s);}
inline int flag(int i) {return 1<<i;}
struct Domain {
    uint64_t s[4];
    void add(int i){s[i/64]|=uint64_t(1)<<(i%64);}
    bool intersect(const Domain& other){
        for(int i=0;i<4;i++) s[i]&=other.s[i];
        return (s[0]|s[1]|s[2]|s[3])!=0;
    }
    int count() const {
        int c=0;for(auto t:s)c+=__builtin_popcountll(t);return c;
    }
};
using Domains=array<Domain,n>;
Domain good[n][m][n];
int gap[n],in[n][m],out[n][m],A[n],C[n][n],opened;
long long tables,success,steps;
vector<int> cycles;

// A previous row excludes ALL its colours used in common columns
// from every common cell of a new row. This includes the case of a
// single common column (ordinary proper colouring).
void paint(int done){
    if(done==N-1){++success;return;}
    int i=least((N-1)^done);
    int cells=A[i]^flag(i), ban[n]{};
    for(int d=done;d;d&=d-1){
        int j=least(d);
        int common=A[i]&A[j],mask=0;
        for(int x=common;x;x&=x-1)mask|=C[j][least(x)];
        if((common&flag(i))&&(mask&1))return;
        for(int x=common;x;x&=x-1)ban[least(x)]|=mask;
    }
    C[i][i]=1;
    int cols[5],p=0;
    for(int x=cells;x;x&=x-1)cols[p++]=least(x);
    int perm[]={2,4,8,16,32};
    do{
        bool ok=true;
        for(int k=0;k<5;k++){
            if(perm[k]&ban[cols[k]]){ok=false;break;}
            C[i][cols[k]]=perm[k];
        }
        if(ok)paint(done|flag(i));
        // Only the names of the five non-diagonal colours are arbitrary.
        if(!done)break;
    }while(next_permutation(perm,perm+5));
}

void search(int rest,const Domains &domains){
    ++steps;
    if(!rest){
        ++tables;
        paint(0);
        return;
    }
    int r=least(rest),best=domains[r].count();
    for(int i=rest;i;i&=i-1){
        int a=least(i),v=domains[a].count();
        if(v<best){best=v;r=a;}
    }
    int rem=rest^flag(r);
    for(int block=0;block<4;block++)
        for(uint64_t b=domains[r].s[block];b;b&=b-1){
            int k=64*block+__builtin_ctzll(b);
            if(rest==N-1)++opened;
            Domains child;
            bool works=true;
            for(int a=rem;a;a&=a-1){
                int j=least(a);child[j]=domains[j];
                if(!child[j].intersect(good[r][k][j])){works=false;break;}
            }
            if(works){A[r]=out[r][k];search(rem,child);}
        }
}

void test(){
    int begin=0;
    for(int l:cycles){
        printf("%d ",l);
        for(int t=0;t<l;t++)gap[begin+t]=flag(begin+(t+1)%l)|flag(begin+(t+l-1)%l);
        begin+=l;
    }
    Domains start{};
    for(int i=0;i<n;i++){
        int k=0;
        for(int v=0;v<N;v++){
            if((v&(gap[i]|flag(i)))||size_of(v)!=5)continue;
            if(k>=m)abort();
            out[i][k]=v|flag(i);
            in[i][k]=(N-1)^gap[i]^v;
            start[i].add(k++);
        }
        if(k!=m)abort();
    }
    for(int r=0;r<n;r++) for(int j=0;j<n;j++) if(j!=r){
        int cap=(gap[r]&flag(j))?2:3;
        for(int k=0;k<m;k++){
            Domain ok{};
            for(int t=0;t<m;t++){
                if(bool(out[j][t]&flag(r))!=bool(in[r][k]&flag(j)))continue;
                if(size_of(out[r][k]&out[j][t])>cap)continue;
                if(size_of(in[r][k]&in[j][t])>cap)continue;
                ok.add(t);
            }
            good[r][k][j]=ok;
        }
    }
    tables=success=steps=opened=0;
    search(N-1,start);
    printf("| open %d nodes %lld tables %lld colourings %lld\n",opened,steps,tables,success);
    fflush(stdout);
}
void parts(int left,int first){
    if(!left) {test();return;}
    for(int i=first;i<=left;i++){
        cycles.push_back(i);parts(left-i,i);cycles.pop_back();
    }
}
int main(){parts(n,3);}
