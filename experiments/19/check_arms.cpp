// Independent extension test by naming points as they first occur.
#include <array>
#include <bit>
#include <iostream>
#include <vector>
#include <cstdint>
using namespace std;
using M=uint64_t;
M bit(int i){return M(1)<<i;}
M E[24];
int deg[48],arms[6],need,n;
long long calls;
bool add(int k,M t){
 for(M r=t;r;r&=r-1)if(deg[countr_zero(r)]>=6)return false;
 M rest[24];int h=0;
 for(int i=0;i<k;++i){
   M a=t&E[i];
   if(a&(a-1))return false;
   if(!a){
     for(int j=0;j<h;++j)if(!(rest[j]&E[i]))return false;
     rest[h++]=E[i];
   }
 }
 E[k]=t;
 for(M r=t;r;r&=r-1)++deg[countr_zero(r)];
 if(k+1>=need){
  cerr<<"Found:";
  for(int i=0;i<=k;++i)cerr<<' '<<E[i];
  cerr<<'\n';exit(1);
 }
 return true;
}
void back(int i){
 for(M r=E[i];r;r&=r-1)--deg[countr_zero(r)];
}
void cells(int k,int w,int j){
 ++calls;
 if(k+9-j<need)return;
 M t=bit(j/3)|bit(3+j%3);
 for(int i=6;i<=w&&i<n;++i)if(add(k,t|bit(i))){
   cells(k+1,w+(i==w),j+1);
   back(k);
 }
 cells(k,w,j+1);
}
void stars(int k,int w,int a,int m,int lo){
 ++calls;
 if(a==6){cells(k,w,0);return;}
 if(m==arms[a]){stars(k,w,a+1,0,6);return;}
 for(int i=lo;i<=w&&i<n;++i)
  for(int j=i+1;j<=w+(i==w)&&j<n;++j){
   M t=bit(a)|bit(i)|bit(j);
   if(add(k,t)){
     stars(k+1,max(w,j+1),a,m+1,i+1);
     back(k);
   }
  }
}
int main(){
 vector<array<int,3>> sizes;
 for(int a=0;a<=5;++a)for(int b=0;b<=a;++b)for(int c=0;c<=b;++c)
    if(a+b+c<=6 && (a<3 || b==0))sizes.push_back({a,b,c});
 int bound[]={2,5,8,9,11,13,13,14,15};
 E[0]=7;E[1]=56;for(int i=0;i<6;++i)deg[i]=1;
 for(int m=6;m<=14;++m){
   n=(m==14?34:m);need=bound[m-6]+1;calls=0;
   for(auto x:sizes)for(auto y:sizes)if(x>=y){
    int count=11;
    for(int i=0;i<3;++i){
     arms[i]=x[i];arms[3+i]=y[i];count+=x[i]+y[i];
    }
    if(count>=need)stars(2,6,0,0,6);
   }
   cout<<n<<" excludes "<<need<<" with degree <=6, nodes "<<calls<<endl;
 }
}
