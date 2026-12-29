// PG(2,13). Exact cover search over orbits of each prescribed map.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <string>
#include <vector>
using namespace std;
constexpr int p=13, n=p*p+p+1, cap=4;
using Point=array<int,3>;
using Mask=unsigned __int128;
using Row=array<int,n>;
vector<Point> pts;
map<Point,int> id;
inline int norm(int x){return (x%p+p)%p;}
int idx(Point u){
 for(int j=2;j>=0;j--)if(norm(u[j])){
  int z=1;while(norm(u[j]*z)!=1)z++;
  for(int k=0;k<3;k++)u[k]=norm(u[k]*z);
  return id.at(u);
 }
 abort();
}
int dir(int d){return d==13?idx({1,0,0}):idx({d,1,0});}
int infdir(int v){auto [x,y,z]=pts[v];return idx({x,y,0});}
inline Mask bit(int i){return Mask(1)<<i;}
inline int pc(Mask m){return __builtin_popcountll(m)+__builtin_popcountll(m>>64);}
inline int low(Mask m){return uint64_t(m)?__builtin_ctzll(m):64+__builtin_ctzll(m>>64);}
struct Solver{
 string kind;
 vector<vector<int>> orbits;
 vector<Row> full;
 int t=0, nr=0, budget[128],csize[128];
 Mask rows[128],bad[128][5],uses[128];
 vector<pair<int,int>> delta[128];
 uint64_t nodes=0;
 int root=-1;
 Solver(string kind):kind(kind){
   auto action=[&](int i){
     auto [x,y,z]=pts[i];
     if(kind=="u")return idx({x+y,y+z,z});
     if(kind=="s")return idx({y,z,2*x});
     if(kind=="d")return idx({x,3*y,9*z});
     return idx({x,y,(kind=="2"?12:3)*z});
   };
   bool seen[n]={};
   for(int i=0;i<n;i++)if(!seen[i]){
      vector<int> orbit;
      int v=i;
      do{assert(!seen[v]);seen[v]=true;orbit.push_back(v);v=action(v);}while(v!=i);
      orbits.push_back(orbit);
   }
   t=orbits.size();assert(t<128);
   for(auto [x,y,z]:pts){
      Row row{};
      for(int i=0;i<t;i++)for(int v:orbits[i]){
         auto [a,b,c]=pts[v];
         if(norm(a*x+b*y+c*z)==0)row[i]++;
      }
      if(find(full.begin(),full.end(),row)==full.end())full.push_back(row);
   }
   nr=full.size();assert(nr<128);
   for(int i=0;i<t;i++){
      csize[i]=int(orbits[i].size());uses[i]=0;
      if(find(orbits[i].begin(),orbits[i].end(),idx({1,1,1}))!=orbits[i].end())root=i;
   }
   for(int j=0;j<nr;j++){
      budget[j]=cap; rows[j]=0;for(int r=0;r<=cap;r++)bad[j][r]=0;
      for(int i=0;i<t;i++)if(full[j][i]){
         delta[i].emplace_back(j,full[j][i]);
         rows[j]|=bit(i);uses[i]|=bit(j);
         for(int r=0;r<=cap;r++)if(full[j][i]>r)bad[j][r]|=bit(i);
      }
   }
 }
 bool search(Mask left,Mask open, Mask chosen,int sz){
    nodes++;
    if(!open){
       cout<<kind<<" solution";for(int i=0;i<t;i++)if(chosen&bit(i))for(int v:orbits[i])cout<<" "<<v;
       cout<<endl;return true;
    }
    if(sz>=37)return false;
    Mask options=0;int few=200;
    for(Mask m=open;m;m&=m-1){
       int j=low(m);
       Mask a=left&rows[j];int cnt=pc(a);
       if(!cnt)return false;
       if(cnt<few){few=cnt;options=a;}
    }
    while(options){
       int i=low(options);options&=options-1;left^=bit(i);
       Mask rem=left;
       for(auto [j,d]:delta[i])rem&=~bad[j][budget[j]-=d];
       if(search(rem, open&~uses[i],chosen|bit(i),sz+csize[i]))return true;
       for(auto [j,d]:delta[i])budget[j]+=d;
    }
    return false;
 }
 bool run(Mask fixed,Mask banned){
   Mask left=(bit(t)-1)&~(fixed|banned), open=bit(nr)-1;
   int sz=0;
   for(int j=0;j<nr;j++){budget[j]=cap;left&=~bad[j][cap];}
   for(int i=0;i<t;i++)if(fixed&bit(i)){
      sz+=csize[i];open&=~uses[i];
      for(auto [j,d]:delta[i]){
         if((budget[j]-=d)<0)return false;
         left&=~bad[j][budget[j]];
      }
   }
   return search(left,open,fixed,sz);
 }
 bool hom(int k,int last,int center){
   vector<int> axis={dir(13),dir(0),dir(1),dir(last)};axis.resize(k);
   Mask fixed=0,banned=0;
   for(int i=0;i<t;i++){
      int v=orbits[i][0];auto [x,y,z]=pts[v];
      if(z==0){if(count(axis.begin(),axis.end(),v))fixed|=bit(i);else banned|=bit(i);}
      else if(x==0&&y==0){if(center)fixed|=bit(i);else banned|=bit(i);}
   }
   // Normalize one occupied radial direction by a common scalar.
   for(int pass=0;pass<=1;pass++)for(int d=0;d<=13;d++){
      int a=dir(d);
      if(int(count(axis.begin(),axis.end(),a))!=pass)continue;
      auto [x,y,z]=pts[a];int v=idx({x,y,1}),target=-1;
      Mask group=0;
      for(int i=0;i<t;i++)if(orbits[i].size()>1&&infdir(orbits[i][0])==a){
         group|=bit(i);
         if(count(orbits[i].begin(),orbits[i].end(),v))target=i;
      }
      assert(target>=0);
      if(run(fixed|bit(target),banned))return true;
      if(!center)return false;
      banned|=group;
   }
   return false;
 }
};
int main(int argc,char**argv){
 if(argc!=2)return 1;
 for(int x=0;x<p;x++)for(int y=0;y<p;y++)pts.push_back({x,y,1});
 for(int x=0;x<p;x++)pts.push_back({x,1,0});
 pts.push_back({1,0,0});
 for(int i=0;i<n;i++)id[pts[i]]=i;
 string k=argv[1];if(k!="d"&&k!="s"&&k!="u"&&k!="2"&&k!="3")return 1;
 Solver s(k);
 cout<<"map "<<k<<" columns "<<s.t<<" rows "<<s.nr<<endl;
 if(k=="d"){if(s.run(bit(s.root),0))return 0;}
 else if(k=="u"||k=="s"){if(s.run(0,0))return 0;}
 else for(int center=0;center<2;center++)for(int a=1;a<=4;a++)for(int last=2;last<=(a==4?12:2);last++){
    auto before=s.nodes; if(s.hom(a,last,center))return 0;
    cout<<"center "<<center<<" axis "<<a<<" last "<<last<<" nodes "<<s.nodes-before<<endl;
 }
 cout<<"none "<<s.nodes<<" nodes"<<endl;
}
