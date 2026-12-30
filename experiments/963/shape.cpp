// Classify thirteen integer points without six affinely dissociated elements.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int N=8;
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
void generate(){
 for(int m=0;m<64;m++)if(__builtin_popcount(m)==5){
  vector<Vec> c;
  for(int j=0;j<6;j++)if(m>>j&1){
    vector<int> b;
    for(int i=0;i<6;i++)if((m>>i&1)&&i!=j)b.push_back(i);
    Vec w{};w[b[0]]=w[b[3]]=1;w[b[1]]=w[b[2]]=-1;c.push_back(w);
  }
  clauses.push_back(c);
 }
 int a[]={-1,0,-1,0,1,0,1};
 int b[]={-1,-1,0,0,0,1,1};
 for(int m=0;m<64;m++)if(__builtin_popcount(m)==3)
 for(int h=0;h<128;h++)if(__builtin_popcount(h)==3){
  vector<Vec> c;
  for(int j=0;j<6;j++)if(m>>j&1)
  for(int i=0;i<j;i++)if(m>>i&1)
  for(int k=0;k<7;k++)if(h>>k&1)
  for(int l=0;l<k;l++)if(h>>l&1)
  for(int t:{1,-1}){
   Vec w{};w[j]=1;w[i]=t;w[6]=-a[k]-t*a[l];w[7]=-b[k]-t*b[l];c.push_back(w);
  }
  clauses.push_back(c);
 }
 for(int m=0;m<(1<<13);m++)if(__builtin_popcount(m)==6&&(__builtin_popcount(m&63)==2||__builtin_popcount(m&63)==4)){
  vector<Vec> c;
  for(int u=m;u;u=(u-1)&m)if(2<=__builtin_popcount(u)&&__builtin_popcount(u)<=3)
  for(int v=m^u;v;v=(v-1)&(m^u))if(u<v&&__builtin_popcount(u)==__builtin_popcount(v)){
   Vec w{};
   for(int j=0;j<13;j++){
    int t=((u>>j)&1)-((v>>j)&1);
    if(j<6)w[j]=t;else{w[6]+=t*a[j-6];w[7]+=t*b[j-6];}
   }
   c.push_back(w);
  }
  clauses.push_back(c);
 }

}
int mask(const Vec& v){
 int m=0;
 for(int i=1;i<6;i++)if(v[i]!=v[i-1])m|=1<<i;
 if(pivot>0&&v[pivot-1]!=0)m|=1;
 if(pivot<6&&v[pivot]!=0)m|=1<<8;
 if(v[6])m|=1<<6;
 if(v[6]!=v[7])m|=1<<7;
 return m;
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
int main(){
 generate();
 for(pivot=0;pivot<=3;pivot++){
  Cone X;
  for(int i=0;i<N;i++){
   Vec w{};
   if(i>=6)for(int j=i;j<8;j++)w[j]=1;else if(i<pivot)for(int j=0;j<=i;j++)w[j]=-1;
   else for(int j=i;j<6;j++)w[j]=1;
   X.push_back({w,mask(w)});
  }
  nodes=0;bool ok=branch(X);
  cout<<pivot<<" "<<nodes<<" "<<ok<<endl;
 }
}
