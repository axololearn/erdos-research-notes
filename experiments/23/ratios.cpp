// Searching and checking distributions on cuts. Input masks from 128/cores.cpp.
// A branch compares v*weight(i) with u*weight(j). Every common neighbour
// gives a signed column v*edge(i,x)-u*edge(j,x) of nonnegative cost there.
#include <iostream>
#include <cstdio>
#include <vector>
#include <algorithm>
#include <cmath>
#include <bit>
#include <cassert>
#include <random>
using namespace std;
using U=unsigned long long;
struct Extra {int pos,neg,u,v;};
vector<Extra> cols;
int n,g[32],idx[32][32],bas[70],m,mx;
double T[70][70],p[70],d[70],x[70];
vector<U>C;
vector<int>cands[65];
U stars[32];
int calls,depth,limit=7;
mt19937 rng(1949);
void prepare(){
 m=0;
 for(int i=0;i<n;i++)stars[i]=0;
 for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(g[i]>>j&1){
  assert(m<63);idx[i][j]=idx[j][i]=m;stars[i]|=1ULL<<m;stars[j]|=1ULL<<m;m++;
 }
 mx=1<<(n-1); C.resize(mx);
 for(int i=0;i<=m;i++)cands[i].clear();
 C[0]=(1ULL<<m)-1;
 for(int i=1;i<mx;i++){
  C[i]=C[i&(i-1)]^stars[__builtin_ctz(i)];
  cands[popcount(C[i])].push_back(i);
 }
}
double price(int j,double *w){
 if(j>=mx){auto y=cols[j-mx];return y.v*w[y.pos]-y.u*w[y.neg];}
 double s=0;for(U c=C[j];c;c&=c-1)s+=w[__builtin_ctzll(c)];return s;
}
double solve(int attempt){
 for(int i=0;i<m;i++){
  bas[i]=-i-1;x[i]=1+1.e-5*(rng()%1000)/1000;
  for(int j=0;j<m;j++)T[i][j]=i==j;
 }
 for(int it=0;it<1500;it++){
  double ans=0;
  for(int i=0;i<m;i++){
   p[i]=0;
   for(int j=0;j<m;j++)if(bas[j]>=0&&bas[j]<mx)p[i]+=T[j][i];
   if(bas[i]>=0&&bas[i]<mx)ans+=x[i];
  }
  if(ans>=3.9964)return ans;
  int e=-999;double best=0;
  for(int i=0;i<m;i++)if(p[i]<best-1.e-9){e=-i-1;best=p[i];}
  for(int j=mx;j<mx+int(cols.size());j++){
   double v=price(j,p);if(v<best-1.e-9){e=j;best=v;}
  }
  int seen=0;
  for(int l=0;l<m;l++){
   for(int j:cands[l]){
    double v=price(j,p)-1;
    if(v<best-1.e-9){e=j;best=v;}
    if(++seen>=256*(1+attempt)&&e!=-999)break;
   }
   if(seen>=256*(1+attempt)&&e!=-999)break;
  }
  if(e==-999)return ans;
  int r=-1;double ratio=1.e15;
  for(int i=0;i<m;i++){
   d[i]=e<0?T[i][-e-1]:price(e,T[i]);
   if(d[i]>1.e-9 && x[i]/d[i]<ratio){ratio=x[i]/d[i];r=i;}
  }
  if(r<0)return 100;
  x[r]/=d[r];bas[r]=e;
  for(int j=0;j<m;j++)T[r][j]/=d[r];
  for(int i=0;i<m;i++)if(i!=r){
   x[i]-=d[i]*x[r];
   for(int j=0;j<m;j++)T[i][j]-=d[i]*T[r][j];
  }
 }
 return -1;
}
// Integer verification independent of floating-point pivot choices.
// The branch sign is encoded in cols. A cut's bit at i is (j >> i) & 1.
bool certify(){
 long long cost[70]={},sum=0;
 for(int i=0;i<m;i++)if(bas[i]>=0){
  if(!isfinite(x[i])||abs(x[i])>10000)return false;
  long long w=max(0LL,llround(x[i]*10000000));
  if(!w)continue;
  if(bas[i]>=mx){
   auto e=cols[bas[i]-mx];cost[e.pos]+=w*e.v;cost[e.neg]-=w*e.u;
  }else{
   sum+=w;
   for(U z=C[bas[i]];z;z&=z-1)cost[countr_zero(z)]+=w;
  }
 }
 return sum>0&&3197LL*(*max_element(cost,cost+m))<=800LL*sum;
}
bool step(int level){
 if(++calls>(limit==7?1000:300000)||level>(limit==7?25:70))return false;
 depth=max(depth,level);
 double ans=-1;
 for(int i=0;i<3&&ans<0;i++)ans=solve(i);
 if(certify())return true;
 if(ans<0)return false;
 double score=1.e-8;
 int a=-1,b=-1,u=0,v=0;
 for(int i=0;i<n;i++)for(int j=0;j<i;j++){
  unsigned both=g[i]&g[j];
  if(popcount(both)<2)continue;
  for(int l=1;l<=limit;l++)for(int h=1;h<=limit;h++){
   double pos=0,neg=0;
   for(unsigned w=both;w;w&=w-1){
    int z=countr_zero(w);
    double t=h*p[idx[i][z]]-l*p[idx[j][z]];
    pos+=max(0.,t);neg+=max(0.,-t);
   }
   double q=min(pos,neg)/(l+h);
   if(q>score){score=q;a=i;b=j;u=l;v=h;}
  }
 }
 if(a<0)return false;
 auto size=cols.size();
 for(int k=0;k<2;k++){
  for(unsigned w=g[a]&g[b];w;w&=w-1){
   int z=countr_zero(w);
   cols.push_back({idx[a][z],idx[b][z],u,v});
  }
  bool ok=step(level+1);cols.resize(size);
  if(!ok)return false;
  swap(a,b);swap(u,v);
 }
 return true;
}
int main(){
 int row=0,count[32]={},split[32]={},errors=0,maxdepth=0,maxnodes=0;
 while(cin>>n){
  assert(n>=2&&n<=18);
  for(int i=0;i<n;i++)cin>>g[i];
  ++row;if(n==2)continue;
  prepare();calls=depth=0;limit=7;
  if(!step(0)){
   auto saved=rng;limit=12;calls=depth=0;bool ok=step(0);rng=saved;
   cerr<<"retry "<<row<<" "<<n<<" "<<depth<<" "<<calls<<endl;
   if(!ok){cerr<<"failed "<<row<<" "<<n<<" "<<depth<<" "<<calls<<endl;errors++;continue;}
  }
  ++count[n];if(depth)++split[n];
  maxdepth=max(maxdepth,depth);maxnodes=max(maxnodes,calls);
 }
 for(int i=0;i<32;i++)if(count[i])cout<<i<<' '<<count[i]<<' '<<split[i]<<endl;
 cout<<"read "<<row<<" failures "<<errors<<" maxdepth "<<maxdepth<<" maxnodes "<<maxnodes<<endl;
 return errors!=0;
}
