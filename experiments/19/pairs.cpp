#include <iostream>
#include <string>
#include <vector>
#include <cstdlib>
#include <algorithm>
#include <bit>
#include <cstdint>
using namespace std;
int n,b;
using mask=unsigned;
int deg[16];mask H[16];long long total,forest,noFactor;
inline int pop(mask x){return popcount(x);}
inline int tr(mask x){return countr_zero(x);}
// R still requires one (in done) or two (otherwise) incident edges.
bool factor(mask R,mask done){
  if(!R)return true;
  int i=-1,d=99;
  for(mask M=R;M;M&=M-1){int v=tr(M);int t=pop(H[v]&R)-!(done>>v&1);
    if(t<1)return false;
    if(t<d)i=v,d=t;
  }
  mask A=H[i]&R;
  if(done>>i&1){
     for(mask M=A;M;M&=M-1){
        int j=tr(M); mask x=1u<<j;
        if(factor((R^(1u<<i))&~(x&done),done|x))return true;
     }
  }else{
     for(mask M=A;M;M&=M-1){
       for(mask N=M&(M-1);N;N&=N-1){
         mask x=(M&-M)|(N&-N);
         if(factor((R^(1u<<i))&~(x&done),done|x))return true;
       }
     }
  }
  return false;
}
mask all;

mask D[16]; vector<pair<int,int>> WE;
int partial[16];
long long cases[10],nodes;
bool okforest(){
    mask R=all;
    while(R){
       mask S=0;
       for(mask M=R;M;M&=M-1){int i=tr(M);if(pop(D[i]&R)<2)S|=1u<<i;}
       if(!S)return false;
       R ^= S;
    }
    return true;
}
// Coefficients are evaluated modulo 2^64. A nonzero residue is sufficient.
struct Edge { int v,slot,id,cap; };
Edge adj[15][4];
int N,ne,len[15],ranker[5][24][4],signum[5][24],expo[30];
mask ranks[5][4][8],upto[5][4][8],perms[5],opts[15];
unsigned int rng=941768123u;
unsigned int draw(){rng^=rng<<13;rng^=rng>>17;rng^=rng<<5;return rng;}
void prepare(){
    for(int d=0;d<=4;d++){
        int ord[]={0,1,2,3};int k=0;
        do {
            int s=1;
            for(int j=0;j<d;j++){
                ranker[d][k][j]=ord[j];
                ranks[d][j][ord[j]]|=1u<<k;
                for(int h=ord[j];h<8;h++)upto[d][j][h]|=1u<<k;
                for(int h=0;h<j;h++)if(ord[h]>ord[j])s=-s;
            }
            signum[d][k]=s;perms[d]|=1u<<k;
            k++;
        }while(next_permutation(ord,ord+d));
    }
}
void join(int a,int b,int c){
    adj[a][len[a]]={b,len[b],ne,c};adj[b][len[b]]={a,len[a],ne,c};
    ne++;len[a]++;len[b]++;
}
int used[15];
long long step;
// In generation mode search for endpoint ranks with sums below caps.
// In verification mode sum signs over ALL choices with the proposed sums.
template<bool gener>
uint64_t collect(mask R){
    if(!R)return 1;
    if(++step>20000)return 0;
    int i=-1,mi=99;
    for(mask A=R;A;A&=A-1){
        int v=tr(A);
        int c=pop(opts[v]); if(!c)return 0;
        if(c<mi){mi=c;i=v;if(c==1)break;}
    }
    R^=1u<<i;
    int d=len[i];
    mask saved[4];
    for(int j=0;j<d;j++)saved[j]=opts[adj[i][j].v];
    uint64_t s=0;
    for(mask A=opts[i];A;){
        int k;
        if constexpr(gener){
            int offset=draw()%pop(A);mask m=A;
            while(offset--)m&=m-1;
            k=tr(m);
        }else k=tr(A);
        A^=1u<<k;used[i]=k;
        bool ok=true;
        for(int j=0;j<d;j++){
            Edge e=adj[i][j];
            if(R>>e.v&1){
                int limit=(gener?e.cap:expo[e.id])-ranker[d][k][j];
                mask m=0;
                if(limit>=0) m=gener?upto[len[e.v]][e.slot][limit]:ranks[len[e.v]][e.slot][limit];
                opts[e.v]=saved[j]&m;
                if(!opts[e.v])ok=false;
            }
        }
        if(ok){
            uint64_t t=collect<gener>(R);
            if constexpr(gener){if(t)return t;}
            if(signum[d][k]>0)s+=t;else s-=t;
        }
        if(step>20000)return 0;
    }
    for(int j=0;j<d;j++)opts[adj[i][j].v]=saved[j];
    return s;
}
long long attempts=0,tries[256];
bool AT(const vector<pair<int,int>>& weak){
    N=n;ne=0;
    fill(len,len+15,0);
    for(int i=0;i<n;i++)for(mask M=H[i]&((1u<<i)-1);M;M&=M-1)join(i,tr(M),4);
    for(auto [i,j]:weak){join(i,N,3);join(j,N,3);N++;}
    for(int z=0;z<40;z++){
        attempts++;step=0;
        for(int i=0;i<N;i++)opts[i]=perms[len[i]];
        if(!collect<true>((1u<<N)-1))continue;
        for(int i=0;i<N;i++){
            opts[i]=perms[len[i]];
            for(int j=0;j<len[i];j++){
                Edge e=adj[i][j];
                if(e.v<i)continue;
                expo[e.id]=ranker[len[i]][used[i]][j]+ranker[len[e.v]][used[e.v]][e.slot];
                if(expo[e.id]>e.cap)abort();
            }
        }
        step=0;
        auto coeff=collect<false>((1u<<N)-1);
        nodes+=step;
        if(step<=20000&&coeff){tries[z]++;return true;}
    }
    return false;
}

string graphId;
void process(){
    cases[b]++;
    if(int(WE.size())!=b || !AT(WE)){
        cerr<<"unresolved "<<graphId;
        for(auto [i,j]:WE)cerr<<" "<<i<<" "<<j;
        cerr<<'\n';exit(1);
    }
}
// Enumerate simple forests D on the vertices of H with deficits as degrees.
void complete(int i,int j){
    while(i<n&&partial[i]==0){++i;j=i+1;}
    if(i==n){process();return;}
    for(int k=j;k<n;k++)if(partial[k]){
        D[i]|=1u<<k;D[k]|=1u<<i;
        partial[i]--;partial[k]--;WE.push_back({i,k});
        if(okforest())complete(i,k+1);
        partial[i]++;partial[k]++;WE.pop_back();
        D[i]^=1u<<k;D[k]^=1u<<i;
    }
}
int main(int argc, char** argv){
    if(argc!=2)return 2;
    const int want=atoi(argv[1]);
    if(want<4||want>13)return 2;
    prepare();
    string g;
    while(cin>>g){
        total++;
        n=g[0]-63;
        if(n!=want || int(g.size())!=1+(n*(n-1)/2+5)/6)return 2;
        for(char x:g)if(x<63||x>126)return 2;
        all=(1u<<n)-1;
        b=2*n;
        int z=0;
        for(int j=0;j<n;++j){
            H[j]=0;
            for(int i=0;i<j;++i,++z)if((g[1+z/6]-63)&(32>>(z%6))){
                H[i]|=1u<<j;H[j]|=1u<<i;b--;
            }
        }
        int pos=0,high=0;
        for(int i=0;i<n;++i){deg[i]=pop(H[i]);pos+=deg[i]<4;high=max(high,4-deg[i]);}
        if(b<2||b>=n||n+b>15)return 2;
        for(int i=0;i<n;i++)if(deg[i]>4)return 2;
        if(pos<b+1 || high>b)continue;
        forest++;
        if(factor(all,0)) continue;
        ++noFactor;
        graphId=g;
        for(int i=0;i<n;i++)partial[i]=4-deg[i];
        complete(0,1);
    }
    if(!cin.eof() || !total)return 2;
    long long sum=0;
    for(int i=2;i<=7;i++)sum+=cases[i];
    cout<<n<<" "<<total<<" "<<forest<<" "<<noFactor<<" "<<sum<<" "<<tries[0]<<'\n';
    return 0;
}
