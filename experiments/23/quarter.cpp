// Unsigned fractional cut covers for the 3/4 bound.
#include <iostream>
#include <cstdio>
#include <vector>
#include <algorithm>
#include <cmath>
#include <bit>
#include <cstdlib>
#include <cassert>
using namespace std;
using U=unsigned long long;
int n,g[32],a[70],b[70],bas[70],m;double T[70][70],p[70],d[70],x[70];
vector<U>C;
vector<int>cands[65];
U stars[32];
double solve(){
 m=0;
 for(int i=0;i<n;i++)stars[i]=0;
 for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(g[i]>>j&1){
  assert(m<63);a[m]=i;b[m]=j;stars[i]|=1ULL<<m;stars[j]|=1ULL<<m;m++;
 }
 int mx=1<<(n-1); C.resize(mx);
 for(int i=0;i<m;i++){
  bas[i]=-i-1;x[i]=1;
  for(int j=0;j<m;j++)T[i][j]=i==j;
 }
 for(int i=0;i<=m;i++)cands[i].clear();
 C[0]=(1ULL<<m)-1;
 for(int i=1;i<mx;i++){
  C[i]=C[i&(i-1)]^stars[__builtin_ctz(i)];
  cands[popcount(C[i])].push_back(i);
 }
 auto price=[&](U c,double *w){double s=0;for(;c;c&=c-1)s+=w[__builtin_ctzll(c)];return s;};
 for(int it=0;it<3000;it++){
  double ans=0;
  for(int i=0;i<m;i++){
   p[i]=0;
   for(int j=0;j<m;j++)if(bas[j]>=0)p[i]+=T[j][i];
   if(bas[i]>=0)ans+=x[i];
  }
  if(ans>=3.99999999)return ans;
  int e=-999;double best=0;
  for(int i=0;i<m;i++)if(p[i]<best-1.e-9){e=-i-1;best=p[i];}
  int seen=0;
  for(int l=0;l<m;l++){
   for(int j:cands[l]){
    double v=price(C[j],p)-1;
    if(v<best-1.e-9){e=j;best=v;}
    if(++seen>=256&&e!=-999)break;
   }
   if(seen>=256&&e!=-999)break;
  }
  if(e==-999)return ans;
  int r=-1;double ratio=1.e15;
  for(int i=0;i<m;i++){
   d[i]=e<0?T[i][-e-1]:price(C[e],T[i]);
   if(d[i]>1.e-9 && x[i]/d[i]<ratio-1.e-9){ratio=x[i]/d[i];r=i;}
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
bool certify(){
 // No auxiliary columns or tolerances in this check.
 for(int scale=1;scale<=20000;scale++){
  int w[70]={},sum=0;
  for(int i=0;i<m;i++)if(bas[i]>=0){
   if(!isfinite(x[i])||abs(x[i])>2)return false;
   w[i]=max(0,int(round(x[i]*scale)));sum+=w[i];
  }
  if(!sum || sum%4!=0)continue;
  int c[70]={};
  for(int i=0;i<m;i++)if(w[i]){
   for(int j=0;j<m;j++)if(!(((bas[i]>>a[j])^(bas[i]>>b[j]))&1))
    c[j]+=w[i];
  }
  if(4*(*max_element(c,c+m))<=sum)return true;
 }
 return false;
}
int main(){
 int row=0,errors=0;
 while(cin>>n){
  assert(n>=2&&n<=17);
  for(int i=0;i<n;i++)cin>>g[i];
  row++;
  if(n==2)continue;
  solve();
  if(!certify()){
   int r[32]={};
   for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(g[i]>>j&1)r[n-1-i]|=1<<(n-1-j);
   for(int i=0;i<n;i++)g[i]=r[i];
   solve();
   if(!certify()){cerr<<"failed "<<row<<endl;errors++;}
  }
 }
 cout<<"read "<<row<<" failures "<<errors<<endl;
 return errors!=0;
}
