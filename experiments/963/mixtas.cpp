// Mixed targets of weights 3 and 4, or 3 and 5 with MIX5.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
#ifndef SIZE_N
#define SIZE_N 11
#endif
constexpr int N=SIZE_N;
using Vec=array<int,N+1>;
struct Ray{Vec v; int mask;};
// Instead evaluate signed coefficient vector for general weight.
using Problem=vector<vector<Vec>>;
using Cone=vector<Ray>;
Problem clauses;
int pivot;
long long nodes;
int dot(const Vec& x,const Vec& y){
 int s=0; for(int i=0;i<=N;i++)s+=x[i]*y[i]; return s;
}
void generate(){
 for(int m=0;m<(1<<N);m++)if(__builtin_popcount(m)==5){
  vector<int> a;
  for(int i=0;i<N;i++)if(m>>i&1)a.push_back(i);
  vector<Vec> c;
  for(int j:a){
   Vec w{};vector<int> b;
   for(int i:a)if(i!=j){b.push_back(i);w[i]=1;}
   w[j]=-1;c.push_back(w);
   #ifdef MIX5
   w[j]=1;
#else
   w[j]=0;
#endif
   w[N]=-1;c.push_back(w);w[N]=0;w[j]=0;w[b[1]]=w[b[2]]=-1;c.push_back(w);
   for(int l:a)if(l>j){
    Vec r{};for(int i:a)if(i!=j&&i!=l)r[i]=1;
    c.push_back(r);
   }
  }
  clauses.push_back(c);
 }
}
int mask(const Vec& v){
 int m=0;
 for(int i=1;i<N;i++)if(v[i]!=v[i-1])m|=1<<i;
 if(pivot>0&&v[pivot-1]!=0)m|=1;
 if(pivot<N&&v[pivot]!=0)m|=1<<N;
 if(v[N])m|=1<<(N+1); return m;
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
   for(int i=0;i<=N;i++){
    long long val=(long long)x*b.v[i]-(long long)y*a.v[i];
    assert(-1000000000<val&&val<1000000000);
    v[i]=int(val);g=gcd(g,v[i]);
   }
   assert(g>0);
   for(auto& z:v){z/=g;assert(abs(z)<=10000000);}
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
  for(auto &a:X)for(int i=0;i<=N;i++)w[i]+=a.v[i];
  cout<<"candidate";for(int x:w)cout<<" "<<x;cout<<endl;
  return true;
 }
 for(auto &eq:best)if(branch(section(X,eq)))return true;
 return false;
}
int main(int argc, char**argv){
 generate();
 for(pivot=0;pivot<=N/2;pivot++)for(int sign:{-1,1}){
  Cone X;
  for(int i=0;i<N;i++){
   Vec w{};
   if(i<pivot)for(int j=0;j<=i;j++)w[j]=-1;
   else for(int j=i;j<N;j++)w[j]=1;
   X.push_back({w,mask(w)});
  }
  Vec r{};r[N]=sign;X.push_back({r,mask(r)});nodes=0;bool ok=branch(X);
  cout<<pivot<<" "<<nodes<<" "<<ok<<endl;
 }
}
