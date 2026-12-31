// Enumerate cones for eleven integers without six affinely dissociated elements.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int N=11;
using Vec=array<int,N>;
struct Ray{Vec v; int mask;};
// Instead evaluate signed coefficient vector for general weight.
using Problem=vector<vector<Vec>>;
using Cone=vector<Ray>;
Problem clauses;
int pivot;
long long nodes;
int dot(const Vec& x,const Vec& y){
 int s=0; for(int i=0;i<N;i++)s+=x[i]*y[i]; return s;
}
int p;
int mask(const Vec& v){
 int m=0;
 for(int i=1;i<N;i++)if(v[i]!=(i==p?0:v[i-1]))m|=1<<i;
 return m;
}
void generate(){
 for(int count:{5,6})for(int m=0;m<(1<<N);m++)if(__builtin_popcount(m)==count){
  int left=__builtin_popcount(m&((1<<p)-1));
  if(count==5&&left>0&&left<5)continue;
  if(count==6&&(left==0||left==6||left==1||left==5))continue;
  vector<Vec> c;
  for(int u=m;u;u=(u-1)&m)if(2<=__builtin_popcount(u)&&__builtin_popcount(u)<=3)
  for(int v=m^u;v;v=(v-1)&(m^u))if(u<v&&__builtin_popcount(u)==__builtin_popcount(v)){
    if(__builtin_popcount((u|v)&((1<<p)-1))%2)continue;
    Vec w{};
    for(int j=0;j<N;j++)w[j]=((u>>j)&1)-((v>>j)&1);
    if(count==5){int i=__builtin_ctz(u|v),j=31-__builtin_clz(u|v);if(w[i]!=w[j])continue;}
    c.push_back(w);
  }
  clauses.push_back(c);
 }
}
Cone section(const Cone &X,const Vec &eq) {
 Cone Y;
 for(const auto& a:X){
  int x=dot(a.v,eq);
  if(x==0)Y.push_back(a);
  if(x<=0)continue;
  for(const auto& b:X){
   int y=dot(b.v,eq);if(y>=0)continue;
   int m=a.mask|b.mask;
   // Two extreme rays are adjacent iff no third lies in their minimal face.
   bool edge=true;
   for(const auto& c:X)
    if(&c!=&a && &c!=&b && !(c.mask&~m)){edge=false;break;}
   if(!edge)continue;
   Vec v{};int g=0;
   for(int i=0;i<N;i++){
    long long val=(long long)x*b.v[i]-(long long)y*a.v[i];
    assert(-1000000000<val&&val<1000000000);
    v[i]=int(val);g=gcd(g,v[i]);
   }
   assert(g>0);
   for(auto& z:v){z/=g;assert(abs(z)<=10000);}
   assert(mask(v)==m);Y.push_back({v,m});
  }
 }
 return Y;
}
bool branch(const Cone& X){
 ++nodes;
 int m=0;
 for(auto& a:X)m|=a.mask;
 if((m&((1<<N)-2))!=(1<<N)-2)return false;
 vector<Vec> best;
 for(auto& clause:clauses){
  bool holds=false;
  vector<Vec> matches;
  for(auto& eq:clause){
   int s=0,zero=0;
   for(const auto& a:X){
    int y=dot(a.v,eq);
    if(y==0)zero|=a.mask;
    else s|=y<0?1:2;
    if(s==3)break;
   }
   if(s==0){holds=true;break;}
   if(s==3||(zero&((1<<N)-2))==(1<<N)-2)matches.push_back(eq);
   if(!best.empty()&&matches.size()>=best.size()){holds=true;break;}
  }
  if(holds)continue;
  if(matches.empty())return false;
  best=matches;
  if(best.size()==1)break;
 }
 if(best.empty()){
  Vec w{};
  for(auto &a:X)for(int i=0;i<N;i++)w[i]+=a.v[i];
  cout<<"r "<<X.size();for(auto& a:X){cout<<" /";for(int z:a.v)cout<<" "<<z;}cout<<" :";for(int x:w)cout<<" "<<x;cout<<endl;
  return true;
 }
 for(auto &eq:best)branch(section(X,eq));
 return false;
}
int main(){ for (p=4;p<=7;p++){clauses.clear();nodes=0;
 generate();
 Cone X;
 for(int i=1;i<N;i++){
    Vec v{};for(int j=i;j<(i<p?p:N);j++)v[j]=1;
    X.push_back({v,mask(v)});
 }
 branch(X);
 cerr<<p<<" "<<nodes<<endl;}
}
