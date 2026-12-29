// Independent exhaustive search for a perfect B-colouring, d=6, m=12.
// c++ -std=c++17 -O3 experiments/810/independent12.cpp -o /tmp/independent12
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <vector>

using namespace std;
constexpr int n = 12, allbits=(1<<n)-1;
constexpr int bit(int i){return 1<<i;}
int pop(int m){return __builtin_popcount(m);}
int first(int m){return __builtin_ctz(m);}
int row[n], col[n];
int choices[n][1<<n][256], nch[n][1<<n];
using Domains=array<int,n>;
using Perm=array<int,n>;
Perm chosen[5];
unsigned long long nodes[n+1], fact[6], branches[6];

// For a fixed row r, the orientations against the earlier rows are forced.
// Index the possible masks by that known lower part.
void initialise(){
    for(int r=0;r<n;r++) for(int mask=0;mask<=allbits;mask++){
        if(pop(mask)!=6 || !(mask&bit(r)) || (mask&bit(r^1))) continue;
        int z=mask&(bit(r)-1);
        choices[r][z][nch[r][z]++]=mask;
    }
}
void output(){
    puts("FOUND");
    for(int i=0;i<n;i++){
        for(int j=0;j<n;j++){
            int c=(i==j);
            for(int k=0;k<5;k++) if(chosen[k][i]==j) c=k+2;
            printf("%d",c);
        }
        puts("");
    }
    exit(0);
}

// Find five disjoint permutations in the non-diagonal support. Give
// the next colour the least unused column in row 0 to avoid permutations
// of the five colours. A row already matched can only forbid choices.
void colour(int k, const Domains &left);
void matching(int k, const Domains &left, int todo, const Domains &can){
    branches[k]++;
    if(!todo){
        Domains rest=left;
        for(int i=0;i<n;i++) rest[i]^=bit(chosen[k][i]);
        colour(k+1,rest);
        return;
    }
    int r=first(todo);
    for(int m=todo;m;m&=m-1){
        int i=first(m);
        if(pop(can[i])<pop(can[r])) r=i;
    }
    todo^=bit(r);
    for(int m=can[r];m;m&=m-1){
        int j=first(m);
        chosen[k][r]=j;
        Domains next=can;
        bool ok=true;
        for(int u=todo;u;u&=u-1){
            int a=first(u);
            next[a]&=~bit(j);
            if(row[a]&bit(j)) next[a]&=~row[r];
            if(!next[a]) {ok=false; break;}
        }
        if(ok) matching(k,left,todo,next);
    }
}
void colour(int k, const Domains &left){
    fact[k]++;
    if(k==5) output();
    Domains can=left;
    #ifndef FREE_COLOURS
    can[0]&=-can[0];
    #endif
    matching(k,left,allbits,can);
}

// Orient the complement of the six matched pairs. Future pairs may be
// interchanged, and their ends swapped, when the old rows do not see
// a difference. Put this row's bits in nondecreasing order on each
// such orbit of ends, and then its pairs in numeric (two-bit) order within
// each orbit of ordered pairs.
void orient(int r){
    nodes[r]++;
    if(r==n){
        Domains left;
        for(int i=0;i<n;i++) left[i]=row[i]^bit(i);
        colour(0,left);
        return;
    }
    int known=0;
    for(int i=0;i<r;i++) if(i!=(r^1) && !(row[i]&bit(r))) known |= bit(i);
    int free0=(r|1)+1;
    int prefix[n]={};
    for(int i=free0;i<n;i++)
        for(int a=0;a<r;a++)
            if(row[a]&bit(i)) prefix[i]|=bit(a);
    int possible=nch[r][known];
    for(int k=0;k<possible;k++){
        const int w=choices[r][known][k];
        bool ok=true;
        #ifndef ALL_LABELS
        for(int i=free0;i<n;i+=2){
            int v=(w>>i)&3;
            if(prefix[i]==prefix[i+1] && v==1){ok=false;break;}
            if(i>free0 && prefix[i-2]==prefix[i] && prefix[i-1]==prefix[i+1]
               && ((w>>(i-2))&3)>v){ok=false;break;}
        }
        #endif
        if(!ok) continue;
        row[r]=w;
        col[r]=(allbits^w^bit(r^1))|bit(r);
        for(int i=0;i<r;i++){
            #ifdef WEAK
            int bound=3;
#else
            int bound=3-((r^1)==i);
#endif
            if(pop(row[i]&w)>bound || pop(col[i]&col[r])>bound){
                ok=false;break;
            }
        }
        if(ok) orient(r+1);
    }
}

int main(){
    initialise();
    orient(0);
    puts("EXHAUSTED");
    for(int i=0;i<=n;i++) printf("rows %d: %llu\n",i,nodes[i]);
    for(int i=0;i<=5;i++) printf("extra colours %d: %llu, partial %llu\n",i,fact[i],branches[i]);
}
