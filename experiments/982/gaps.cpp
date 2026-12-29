// Extreme rays of the gap cone for circle reflections in a possible counterexample.
#include <array>
#include <algorithm>
#include <iostream>
#include <vector>
#include <set>
#include <numeric>
#include <cassert>
#include <cstdint>
using namespace std;
constexpr int N=16;
using V=array<int,N>;
struct Ray{
 V g;unsigned __int128 s;
};
using Cone=vector<Ray>;
using I=long long;
unsigned __int128 mask=1U<<N;
constexpr int need=5;
uint64_t nodes[N+2],scans,tests;
set<V> sol;

int mx=0;
// The base ray contributes one copy of the minimum gap. Flags 0..15
// are the slacks on unspecified gaps. Each true sign split adds a
// coordinate, positive on the retained old rays and zero on the cut.
void answer(V g) {
 ++tests;

 V x{};int m=0;
 for(int i=0;i<N;i++){x[i]=m;m+=g[i];}
 for(int i=0;i<N;i++){
  int a=1,b=N-1,p=0;
  while(a<b){
   int u=x[(i+a)%N]-x[i], v=x[i]-x[(i+b)%N];
   if(u<0)u+=m;if(v<0)v+=m;
   if(u==v){p++;a++;b--;}else if(u<v)a++;else b--;
  }
  if(p<need)return;
 }
 V y=g;
 for(int i=0;i<2;i++){
  for(int j=0;j<N;j++){y=min(y,g);rotate(g.begin(),g.begin()+1,g.end());}
  reverse(g.begin(),g.end());
 }
 if(sol.insert(y).second){
  for(int t:y)cout<<t<<" ";cout<<m<<'\n';
 }
}
void scan(const Cone& C,int i,int a,int b,int w);
void extend(const Cone& C,int i) {
 nodes[i]++;
 mx=max(mx,(int)C.size());

 if(C.size()==1){answer(C[0].g);return;}
 assert(i<N);
 scan(C,i,1,N-1,need);
}
void scan(const Cone& C,int i,int a,int b,int w){
 ++scans;
 if(!w){extend(C,i+1);return;}
 if(b-a+1<2*w)return;
 vector<int> pos,neg,zero;
 vector<I> v;
 v.reserve(C.size());
 for(int h=0;h<(int)C.size();h++){
  auto &u=C[h].g;
  I t=0;
  for(int j=0;j<a;j++){int r=(i+j)%N;t+=u[r];}
  for(int j=b;j<N;j++){int r=(i+j)%N;t-=u[r];}
  v.push_back(t);
  if(t<0)neg.push_back(h);
  else if(t>0)pos.push_back(h);
  else zero.push_back(h);
 }
 if(neg.empty()&&pos.empty()){scan(C,i,a+1,b-1,w-1);return;}
 if(C.size()==1){answer(C[0].g);return;}
 auto o=mask;
 unsigned __int128 sflag=(unsigned __int128)1<<(N+1+i*5+min(4,N-1-(b-a+1)-2*(need-w)));
 if(neg.empty()||pos.empty()){
  if(b-a+1>2*w)scan(C,i,a+(!neg.empty()),b-(!pos.empty()),w);
 }
 Cone D;
 for(int h:zero)D.push_back(C[h]);
 for(int h:pos)for(int j:neg){
  auto s=C[h].s|C[j].s;
  bool adj=true;
  for(int r=0;r<(int)C.size();r++)
   if(r!=h&&r!=j&&(C[r].s&~s)==0){adj=false;break;}
  if(!adj)continue;
  Ray z;z.s=s;
  array<I,N> q; I f=0;
  for(int r=0;r<N;r++) {
   q[r]=v[h]*C[j].g[r]-v[j]*C[h].g[r];
   if(q[r])f=gcd(f,q[r]);
  }
  for(int r=0;r<N;r++){assert(q[r]/f < 10000000);z.g[r]=q[r]/f;}
  D.push_back(z);
 }
 auto sup=(unsigned __int128)0;
 for(auto&r:D)sup|=r.s;
 if((sup&mask)==mask)scan(D,i,a+1,b-1,w-1);
 if(!pos.empty()&&!neg.empty()&&b-a+1>2*w){
  mask|=sflag;
  size_t l=D.size();
  for(int h:neg){D.push_back(C[h]);D.back().s|=sflag;}
  scan(D,i,a+1,b,w);
  D.resize(l);
  for(int h:pos){D.push_back(C[h]);D.back().s|=sflag;}
  scan(D,i,a,b-1,w);
  mask=o;
 }
}
int jobs=0;
void run(const V& v){
 Cone C; Ray first{};first.s=1U<<N;
 // Start just to the left of a maximal run of specified gaps.
 int best=-1,t=0;
 for(int i=0;i<N;i++){
   int r=0;while(r<N&&v[(i+r)%N])r++;
   if(r>best){best=r;t=i;}
 }
 for(int i=0;i<N;i++){
  int a=v[(t+i)%N];
  first.g[i]=a?a:1;
  if(!a){Ray r{};r.g[i]=1;r.s=1U<<i;C.push_back(r);}
 }
 C.push_back(first);
 extend(C,0);
 ++jobs;
}
int main(){
 for(unsigned s=1;s<(1U<<N);s++){
  if(__builtin_popcount(s)!=6)continue;
  bool ok=true;
  for(int i=1;i<N;i++)if(((s>>i)|((s&((1U<<i)-1))<<(N-i)))<s)ok=false;
  if(!ok)continue;
  for(int b=0;b<64;b++){
   V c{};bool valid=true;
   int k=0;
   for(int i=0;i<N;i++)if(s&(1U<<i)){
    int u=1+((b>>(k++))&1);
    for(int r=0;r<3-u;r++){
     int j=(i+r)%N;
     if(c[j]&&c[j]!=u)valid=false;
     c[j]=u;
    }
   }
   if(!valid)continue;
   if(b!=63)run(c);
   else for(int i=0;i<N;i++)if(!c[i]){c[i]=1;run(c);c[i]=0;}
  }
 }
 assert(jobs==22390 && tests==228975111 && sol.size()==9301);
 for(auto z:nodes)cerr<<z<<" ";cerr<<jobs<<" scans "<<scans<<" tests "<<tests<<" sol "<<sol.size()<<" mx "<<mx<<endl;
}
