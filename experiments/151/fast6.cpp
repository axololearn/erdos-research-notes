// Lower bounds on the support costs in Erdos 151, with graph6 on stdin.
// Compile with c++ -O3 -std=c++17. Arguments are canonical role strings.
#include <algorithm>
#include <array>
#include <vector>
#include <map>
#include <string>
#include <iostream>
#include <numeric>
using namespace std;
int pop(int m){return __builtin_popcount(m);}
int bit(int m){return __builtin_ctz(m);}
#define EACH(i,s) for(int k##i=(s),i; k##i && (i=bit(k##i),true);k##i&=k##i-1)
int n,a[12],b[12],type[12],sel[12],adeg;
int weight(int d){return d-4+(7-d>=1)+(7-d>=3)+(7-d>=6);}
using U=unsigned long long;
struct Red{
    struct candidate{U edges; int n; U misses[108];};
    vector<U> triangles;
    vector<candidate> reps;
    bool visit(U red,U free){
        for(U t:triangles) {
            U left=t&~red;
            if(!left)return false;
            if(!(left&(left-1)))free&=~left;
        }
        U choice=0;
        for(auto &s:reps){
            if(s.edges&red)continue;
            bool yes=true;
            for(int i=0;i<s.n;i++)if(!(red&s.misses[i])){yes=false;break;}
            if(!yes)continue;
            U cur=free&s.edges;
            if(!cur)return false;
            if(!choice || __builtin_popcountll(cur)<__builtin_popcountll(choice))choice=cur;
        }
        if(!choice)return true;
        while(choice){
            U b=choice&-choice;
            choice^=b;
            free^=b;
            if(visit(red|b,free))return true;
        }
        return false;
    }
    bool bad(int V){
        U E[12][12]={};
        int ne=0;
        vector<pair<int,U>> cl;
        // At most 55 edges. Triangles in a K4-free link of order <=11
        // number at most 3*4*4.
        EACH(x,V) EACH(y,V&a[x]&((1<<x)-1)){
            E[x][y]=E[y][x]=1ULL<<ne++;
            if(!(a[x]&a[y]&V))cl.emplace_back((1<<x)+(1<<y),E[x][y]);
            EACH(z,a[x]&a[y]&V&((1<<y)-1)){
                U t=E[x][y]+E[x][z]+E[y][z];
                triangles.push_back(t);
                cl.emplace_back((1<<x)+(1<<y)+(1<<z),t);
            }
        }
        reps.reserve(1<<pop(V));
        for(int pass=0;pass<2;pass++){
            for(int S=V;S;S=(S-1)&V){
                if(pop(S)<2)continue;
                U inside=0;
                EACH(x,S)EACH(y,S&a[x]&((1<<x)-1))inside|=E[x][y];
                if(!pass && inside)continue;
                bool feasible=true;
                for(auto [c,t]:cl)if(!(S&c)){feasible=false;break;}
                if(!pass&&feasible)return false;
                if(!pass)continue;
                candidate r{};
                r.n=0;
                r.edges=inside;
                for(auto [c,t]:cl)if(!(S&c))r.misses[r.n++]=t;
                reps.push_back(r);
            }
        }
        // Include singleton and empty extensions as well.
        for(int z=-1;z<12;z++){
            if(z>=0&&!(V>>z&1))continue;
            int S=z<0?0:1<<z;
            candidate r{};r.n=0;r.edges=0;
            for(auto [c,t]:cl)if(!(S&c))r.misses[r.n++]=t;
            reps.push_back(r);
        }
        return visit(0,(1ULL<<ne)-1);
    }
};
struct Info{
    string roles;
    int code[8],h;
    map<array<int,6>,array<int,2>> best;
    Info(const string& S):roles(S),h(S.size()){ for(int i=0;i<h;i++)code[i]=stoi(S.substr(i,1),nullptr,16)/2;}
    void test(int m){
        int all=(1<<n)-1,active=all&~m, s=pop(active);
        EACH(z,active)if(!b[z])return;
        int p[3]={0,0,0};
        int add[3]={};
        int cost=0;
        for(int i=0;i<h;i++) if(sel[i]>=0){
            int x=sel[i],r=code[i];
            EACH(y,r) p[y]|=1<<x;
            // forbid a clique of four in the link
            EACH(y,b[x]&m)if((r&type[y])==r && pop(r)==2)return;
        }
        for(int j=0;j<3;j++) {
            a[j]=((p[j]<<3)|7)^(1<<j);
            for(int k=0;k<j;k++) if(p[j]==p[k] && h==pop(m))return;
        }
        for(int i=0;i<n;i++)a[i+3]=(b[i]<<3)|type[i];
        int V=(1<<(n+3))-1;
        for(int i=0;i<n+3;i++){
            EACH(j,a[i]&((1<<i)-1)){
                if((a[i]|(1<<i))==(a[j]|(1<<j)) && !(h>pop(m)&&j<3))return;
                EACH(k,a[i]&a[j]&((1<<j)-1))
                    if(a[i]&a[j]&a[k])return;
            }
        }
        int core=V;
        bool changed=true;
        while(changed) {
            changed=false;
            EACH(i,core) if(pop(a[i]&core)<2) {core^=1<<i; changed=true;}
        }
        if(pop(core)<8)return;
        // Only inactive singleton slots are omitted.
        for(int i=0;i<h;i++) if(sel[i]>=0){
            int x=sel[i],r=code[i];
            if(pop(r)==1){
                int overlap=0;
                EACH(y,b[x]&m)if(r&type[y])overlap++;
                cost+=max(0,2*pop(b[x])-1-overlap);
            }else{
                int overlap=0;
                EACH(y,b[x]&m)if(r&type[y])overlap++;
                cost+=4*pop(b[x])-2*overlap;
            }
        }
        for(int j=0;j<3;j++){
            int v=active;
            EACH(x,p[j]) v&=~b[x];
            for(int t=v;t;t=(t-1)&v){
                if(pop(t)<=add[j]) continue;
                bool yes=true;
                EACH(y,t) if(b[y]&t){yes=false;break;}
                if(yes)add[j]=pop(t);
            }
            if(add[j]>3)return;
        }
        array<int,6> key{adeg,s,add[0],add[1],add[2],h+s};
        auto old=best.find(key);
        if(old!=best.end()&&old->second[0]<=cost)return;
        // look for eight possible core neighbours including partners,
        // for which no star with central independent set saves enough
        int options=0;
        for(int u=core>>3;;u=(u-1)&(core>>3)) {
            if(pop(u)>=5){
                int C=7|(u<<3);
                bool ok=true;
                EACH(y,C) if(pop(a[y]&C)<2){ok=false;break;}
                if(ok){
                    for(int v=C;v && ok;v=(v-1)&C){
                        if(pop(v)<3)continue;
                        int best1=-10,best2=-10,best3=-10;
                        bool ind=true;
                        EACH(y,v){if(a[y]&v){ind=false;break;}int w=weight(pop(a[y]));
                            if(w>best1)swap(best1,w);
                            if(w>best2)swap(best2,w);
                            if(w>best3)swap(best3,w);
                        }
                        if(ind&&pop(v)+best1+best2+best3>7)ok=false;
                    }
                    if(ok && (pop(C)>8 || Red{}.bad(C))) {options++;break;}
                }
            }
            if(!u)break;
        }
        if(!options)return;
        auto t=best.find(key);
        if(t==best.end()||t->second[0]>cost)best[key]={cost,1};
    }
    void go(int i,int used,int low=0){
        if(i==h){ test(used);return;}
        int r=code[i];
        int start=i>0&&r==code[i-1]?low:-1;
        for(int x=max(0,start);x<n;x++)if(!(used>>x&1)){
            sel[i]=x; type[x]=r;
            go(i+1,used|(1<<x),x+1);
            type[x]=0;
        }
    }
};
int main(int argc,char**argv){
    vector<Info> test;
    for(int i=1;i<argc;i++)test.emplace_back(argv[i]);
    string s;
    while(cin>>s){
        n=s[0]-63;
        fill(b,b+12,0);int z=0;
        for(int j=0;j<n;j++)for(int i=0;i<j;i++,z++)
            if((s[1+z/6]-63)>>(5-z%6)&1) b[i]|=1<<j,b[j]|=1<<i;
        adeg=0;for(int i=0;i<n;i++)adeg=max(adeg,pop(b[i]));
        for(auto&item:test)item.go(0,0);
    }
    for(auto&item:test) for(auto &[k,v]:item.best){
        cout<<item.roles;
        for(int x:k)cout<<" "<<x;
        cout<<" "<<v[0]<<"\n";
    }
}
