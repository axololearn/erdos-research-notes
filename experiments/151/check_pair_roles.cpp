// Independent relaxation for the critical pair-only supports, reading
// graph6 from geng -qkD5 in orders 5..8. Only roles 248 and 2248.
// c++ -std=c++17 -O3 check_pair_roles.cpp
#include <algorithm>
#include <array>
#include <iostream>
#include <map>
#include <string>

using namespace std;
using Row = array<int,5>; // role size, max degree ceiling, three additions
map<Row,int> costs;

int size_of(int subset) { return __builtin_popcount(subset); }
int single(int i){return 1<<i;}

#include <unordered_map>
#include <vector>
using Mask=unsigned;
static unordered_map<unsigned,bool> cache;
struct Obstruction {
    array<Mask,256> internal{};
    vector<Mask> triangles;
    vector<int> cliques;
    vector<int> candidates;
    int frame[8];
    int adj[8]{};
    Mask edges=0;
    Obstruction(int V,int G[]){
        for(int i=0;V;++i,V&=V-1)frame[i]=__builtin_ctz(V);
        for(int j=1;j<8;++j)for(int i=0;i<j;++i)if(G[frame[i]]&single(frame[j])){
            adj[i]|=single(j);adj[j]|=single(i);
            edges|=single((j*(j-1))/2+i);
        }
    }
    bool search(Mask red,Mask forbidden){
        for(Mask t:triangles){
            auto need=t&~red;
            if(!need)return false;
            if(size_of(need)==1)forbidden|=need;
        }
        Mask forced=0;
        for(int S:candidates){
            if(internal[S]&red)continue;
            bool hits=true;
            for(int C:cliques)if(!(S&C)&&!(internal[C]&red)){
                hits=false;
                break;
            }
            if(!hits)continue;
            Mask ways=internal[S]&~forbidden;
            if(ways==0)return false;
            if(!forced||size_of(ways)<size_of(forced))forced=ways;
        }
        if(!forced)return true;
        Mask step=forced&-forced;
        if(search(red|step,forbidden))return true;
        return search(red,forbidden|step);
    }
    bool check(){
        if(cache.count(edges))return cache.at(edges);
        for(int S=1;S<256;++S){
            int common=255;
            for(int i=0;i<8;++i)if(S&single(i)){
                common&=adj[i];
                for(int j=0;j<i;++j)if(S&single(j))
                    internal[S]|=edges&single((i*(i-1))/2+j);
            }
            int t=size_of(S);
            if(2*size_of(internal[S])==t*(t-1)){
                if(t==3)triangles.push_back(internal[S]);
                if(!common)cliques.push_back(S);
            }
        }
        // A universal extension, independent of all edge choices, suffices.
        for(int S=0;S<256;++S){
            bool hits=true;
            for(int C:cliques)if(!(S&C))hits=false;
            if(hits&&!internal[S])return cache[edges]=false;
            candidates.push_back(S);
        }
        stable_sort(candidates.begin(),candidates.end(),[&](int x,int y){
            return size_of(internal[x])<size_of(internal[y]);
        });
        return cache[edges]=search(0,0);
    }
};

int main(){
    string s;
    while(cin>>s){
        int n = s.front() - 63;
        int F[11]{};
        for(int j=1;j<n;++j) for(int i=0;i<j;++i){
            int q=(j*(j-1))/2+i;
            if(((s.at(1+q/6)-63) & (32>>(q%6)))>0){
                F[i]+=single(j);
                F[j]+=single(i);
            }
        }
        const int universe=single(n)-1;
        int isolated=0, degree=0;
        for(int i=0;i<n;++i){
            degree=max(degree,size_of(F[i]));
            if(!F[i])isolated|=single(i);
        }
        int ind[256]{};
        for(int S=1;S<=universe;++S){
            int i=__builtin_ctz(S);
            int remainder=S-single(i);
            ind[S]=max(ind[remainder],1+ind[remainder&~F[i]]);
        }
        // Pick the positions with the three possible extra anchors.
        for(int A=1;A<=universe;++A) if(size_of(A)<=2)
        for(int y=0;y<n;++y) if(!(A&single(y)))
        for(int z=0;z<n;++z) if(y!=z && !(A&single(z))){
            const int pos=A|single(y)|single(z);
            const int active=universe^pos;
            if(isolated&active)continue;
            Row row{size_of(pos),degree,0,0,0};
            int roles[3]={A,single(y),single(z)};
            int used=size_of(active);
            int G[11];
            copy(F,F+n,G);
            for(int j=0;j<3;++j){
                int candidates=active;
                G[n+j]=roles[j]|(7<<n);
                G[n+j]^=single(n+j);
                for(int i=0;i<n;++i)if(roles[j]&single(i)){
                    G[i]|=single(n+j);
                    candidates&=~F[i];
                    int neighbors=2*size_of(F[i])-size_of(F[i]&roles[j]);
                    if(neighbors)used+=neighbors-1;
                }
                row[2+j]=ind[candidates];
            }
            if(max({row[2],row[3],row[4]})>3)continue;
            bool cheaper=false;
            for(int limit=max(degree,3);limit<=5;++limit){
                row[1]=limit;
                if(!costs.count(row)||costs.at(row)>used)cheaper=true;
            }
            if(!cheaper)continue;
            // Adjacent twins in the full link.
            bool valid=true;
            for(int i=0;i<n+3;++i)for(int j=0;j<i;++j)
                if((G[i]|single(i))==(G[j]|single(j)))valid=false;
            if(!valid)continue;
            // Require an induced core that
            // has order at least eight and satisfies the star bound.
            bool found=false;
            for(int S=universe;S&&!found;S=(S-1)&universe){
                if(size_of(S)<5)continue;
                int V=S|(7<<n);
                bool ok=true;
                for(int i=0;i<n;++i)if((S&single(i))&&size_of(G[i]&V)<2)ok=false;
                if(!ok)continue;
                for(int i=0;i<n+3&&ok;++i)if(V&single(i))
                for(int j=0;j<i&&ok;++j)if((V&single(j))&&!(G[i]&single(j)))
                for(int k=0;k<j&&ok;++k)if((V&single(k))&&!((G[i]|G[j])&single(k))){
                    int residual=V&~(G[i]|G[j]|G[k])&~(single(i)|single(j)|single(k));
                    int a=ind[residual&universe];
                    for(int t=n;t<n+3;++t)if(residual&single(t))
                        a=max(a,1+ind[residual&universe&~G[t]]);
                    int w=3+a;
                    for(int t:{i,j,k}){
                        int d=size_of(G[t]);
                        w+=d-4+(d<7)+(d<5)+(d<2);
                    }
                    if(w>=8)ok=false;
                }
                if(ok && (size_of(V)>8||Obstruction(V,G).check()))found=true;
            }
            if(!found)continue;
            for(int limit=max(degree,3);limit<=5;++limit){
                row[1]=limit;
                if(!costs.count(row)||costs.at(row)>used)costs[row]=used;
            }
        }
    }
    for(auto [key,value]:costs){
        for(int x:key)cout<<x<<" ";
        cout<<value<<"\n";
    }
}
