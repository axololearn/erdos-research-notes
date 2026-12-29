// Independent tournament generator for the degree six computation.
// An entry P[i] contains i and every out-neighbour of i.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using Row=array<int,11>;
using Hash=array<unsigned long long,11>;
struct Tournament {
    Row P{};
    Hash key{};
};
int n;
int size_of(int mask){return __builtin_popcount((unsigned)mask);}
int map_to[11];
// Successful return supplies a bijection preserving every unordered pair.
bool same(const Tournament& a,const Tournament& b,int i,int used){
    if(i==n)return true;
    for(int j=0;j<n;++j)if(!(used>>j&1)&&a.key[i]==b.key[j]){
        int k=0;
        while(k<i && ((a.P[i]>>k)&1)==((b.P[j]>>map_to[k])&1))++k;
        if(k==i){
            map_to[i]=j;
            if(same(a,b,i+1,used|(1<<j)))return true;
        }
    }
    return false;
}
// Keys only select candidates. Arithmetic modulo 2^64 is intentional.
Hash index_of(Tournament& a){
    for(int i=0;i<n;++i){
        a.key[i]=size_of(a.P[i]);
        for(int j=0;j<n;++j)if(a.P[i]>>j&1)
            a.key[i]+=1ULL<<(4+4*size_of(a.P[i]&a.P[j]));
    }
    for(int z=0;z<3;++z){
        Hash next{};
        for(int i=0;i<n;++i){
            next[i]=a.key[i]*130604861ULL;
            for(int j=0;j<n;++j)if(a.P[i]>>j&1)
                next[i]+=a.key[j]*(a.key[j]+101);
        }
        a.key=next;
    }
    Hash out=a.key;
    sort(out.begin(),out.begin()+n);
    return out;
}
int main(){
    vector<Tournament> prev(1);
    for(n=1;n<=11;++n){
        vector<Tournament> cur;
        map<Hash,vector<int>> by_key;
        const int last=1<<(n-1);
        for(const auto& base:prev)for(int wins=0;wins<last;++wins){
            const int d=size_of(wins);
            if(d>5)continue;
            Tournament a=base;
            a.P[n-1]=last|wins;
            bool ok=true;
            for(int i=0;i<n-1;++i){
                if(!(wins>>i&1))a.P[i]|=last;
                if(size_of(a.P[i])>d+1){ok=false;break;}
            }
            if(!ok)continue;
            auto& group=by_key[index_of(a)];
            for(int id:group)if(same(a,cur[id],0,0)){ok=false;break;}
            if(!ok)continue;
            group.push_back((int)cur.size());
            cur.push_back(a);
        }
        cerr<<n<<" "<<cur.size()<<"\n";
        for(const auto& a:cur){
            cout<<n<<' ';
            for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)cout<<((a.P[i]>>j)&1);
            cout<<'\n';
        }
        prev.swap(cur);
    }
}
