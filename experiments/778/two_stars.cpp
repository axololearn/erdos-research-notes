// Two remaining stars on a fixed core. Counts include labelled copies whose
// red degrees occur in nondecreasing order. Compile with C++17.
#include <cstdint>
#include <iostream>
#include <vector>
#include <string>
#include <algorithm>
#include <cassert>
using namespace std;

struct Game {
    int n,M,N,k;
    int adj[10]={}, R[1024]={}, B[1024]={};
    vector<unsigned> ternary, cache;
    unsigned version=0;
    long long samples=0,ties=0,wins=0,both=0,balanced=0;
    Game(int m):n(m),M((1<<m)-1),N((1<<(2*m))-1),ternary(1<<(2*m)){
        unsigned p3=1;
        for(int i=0;i<2*n;++i){
            for(int j=0;j<(1<<i);j++) ternary[j+(1<<i)]=ternary[j]+p3;
            p3*=3;
        }
        cache.resize(p3);
    }
    int score(int x, int *table, bool link){
        int s=x&M,t=x>>n;
        return max({k,table[s]+1,table[t]+1,link?table[s&t]+2:0});
    }
    bool play(int x,int y,int* a,int* b,bool maker){
        if(score(x,a,true)>score(N^x,b,false))return true;
        if(score(N^y,a,true)<=score(y,b,false))return false;
        unsigned key=ternary[x]+2*ternary[y];
        if((cache[key]>>1)==version)return cache[key]&1;
        int left=N^(x|y);
        if((x&M)==(x>>n) && (y&M)==(y>>n))left &= M;
        for(int z=left;z;z&=z-1){
            int f=z&-z;
            bool v=maker?play(x|f,y,a,b,false):play(x,y|f,a,b,true);
            if(v==maker){
                cache[key]=2*version+v;
                return v;
            }
        }
        cache[key]=2*version+(!maker);
        return !maker;
    }
    void inspect(){
        samples++;
        for(int t=1;t<=M;++t){
            int i=__builtin_ctz((unsigned)t),z=t&(t-1);
            R[t]=max(R[z],1+R[z&adj[i]]);B[t]=max(B[z],1+B[z&~adj[i]]);
        }
        if((k=R[M])!=B[M])return;
        ties++;
        ++version;
        if(!play(0,0,R,B,false))return;
        wins++;
        ++version;
        if(play(0,0,B,R,false)){
            int s=0;for(int i=0;i<n;i++)s+=__builtin_popcount((unsigned)adj[i]);
            bool equal=(s==n*(n-1)/2);
            if(!both||(equal&&!balanced)){cout<<"witness edges="<<s/2<<" k="<<k;for(int i=0;i<n;++i)cout<<" "<<adj[i];cout<<endl;}
            both++; balanced+=equal;
        }
    }
    void visit(int v,int prev){
        if(v==n){inspect();return;}
        int avail=M^((1<<(v+1))-1);
        for(int t=avail;;t=(t-1)&avail){
            int d=__builtin_popcount((unsigned)(adj[v]|t));
            if(d>=prev){
                adj[v]^=t;
                for(int f=t;f;f&=f-1)adj[__builtin_ctz((unsigned)f)]^=1<<v;
                visit(v+1,d);
                adj[v]^=t;
                for(int f=t;f;f&=f-1)adj[__builtin_ctz((unsigned)f)]^=1<<v;
            }
            if(!t)break;
        }
    }
};
int main(int argc,char** argv){
    if(argc==2){
        int m=stoi(argv[1]);assert(m>1&&m<=8);Game h(m);string s;
        while(cin>>s){
            assert(s.size()==size_t(1+(m*(m-1)/2+5)/6)&&s[0]-63==m);
            fill(h.adj,h.adj+10,0);
            int a=0;
            for(int j=1;j<m;j++)for(int i=0;i<j;i++,a++){
                if((s[1+a/6]-63)&(1<<(5-a%6))){h.adj[i]|=1<<j;h.adj[j]|=1<<i;}
            }
            h.inspect();
        }
        cout<<m<<" input="<<h.samples<<" ties="<<h.ties<<" wins="<<h.wins<<" both="<<h.both<<" balanced="<<h.balanced<<endl;
        return 0;
    }
    for(int n=2;n<=7;n++){
        Game h(n);h.visit(0,0);
        cout<<n<<" cores="<<h.samples<<" ties="<<h.ties<<" wins="<<h.wins<<" both="<<h.both<<" balanced="<<h.balanced<<endl;
    }
}
