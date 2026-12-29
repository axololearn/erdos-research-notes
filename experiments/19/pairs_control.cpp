// Independent count for the finite reduction in pares.md.
// Cover H by successively growing vertex-disjoint cycles.
// Count the forests with prescribed degrees by removing a fixed leaf.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <iostream>
#include <map>
#include <string>
using namespace std;

using M=unsigned;
using Profile=array<int,5>;
using Count=long long;
map<Profile,Count> cache;
M adj[13];

Count forests(Profile p) {
    if (cache.count(p)) return cache.at(p);
    if (!p[1]) return p[2]+p[3]+p[4]==0;
    --p[1];
    Count total=0;
    for(int j=1;j<=4;++j) if(p[j]){
        Profile next=p;
        --next[j];
        ++next[j-1];
        total+=p[j]*forests(next);
    }
    ++p[1];
    return cache[p]=total;
}

bool cover(M remaining);
bool path(M start,M last,M unused,int length){
    M edges=adj[countr_zero(last)];
    if(length>=3 && (edges&start) && cover(unused)) return true;
    // Only the ends can still participate in the current cycle.
    M pending=unused|start|last;
    if(!(adj[countr_zero(start)]&unused)) return false;
    for(M m=unused;m;m&=m-1)
        if(popcount(adj[countr_zero(m)]&pending)<2)return false;
    for(M m=edges&unused;m;m&=m-1){
        M bit=m&-m;
        if(path(start,bit,unused^bit,length+1))return true;
    }
    return false;
}
bool cover(M remaining){
    if(!remaining) return true;
    int best=9; M start=0;
    for(M m=remaining;m;m&=m-1){
        int d=popcount(adj[countr_zero(m)]&remaining);
        if(d<2) return false;
        if(d<best){best=d;start=m&-m;}
    }
    return path(start,start,remaining^start,1);
}
int main(){
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    string line;
    int n=0;
    Count count=0,filtered=0,hard=0,total=0;
    while(cin>>line){
        n=line[0]-63;
        assert(4<=n&&n<=13);
        fill(adj,adj+n,0);
        int e=0;
        for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){
            int t=j*(j-1)/2+i;
            if(((line.at(1+t/6)-63)>>(5-t%6))&1){
                adj[i]|=1u<<j;
                adj[j]|=1u<<i;
                ++e;
            }
        }
        ++count;
        int b=2*n-e;
        assert(2<=b && b<n && n+b<=15);
        Profile p{};
        for(int i=0;i<n;++i){
            int d=popcount(adj[i]); assert(d<=4);
            ++p[4-d];
        }
        Count ways=forests(p);
        if(n-p[0]<=b||(b<4&&p[4])||(b<3&&p[3])){assert(!ways);continue;}
        ++filtered;
        if(cover((1u<<n)-1))continue;
        ++hard;
        total+=ways;
    }
    cout<<n<<" "<<count<<" "<<filtered<<" "<<hard<<" "<<total<<"\n";
}
