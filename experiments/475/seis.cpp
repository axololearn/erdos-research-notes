// Six omissions, zero sum, up to scaling. Pair order plus cyclic adjacent repairs.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <cstdio>
#ifdef NDEBUG
#error Assertions required
#endif
namespace {
using Six=std::array<int,6>;
constexpr int lim=520;
int p,m,h,n,inv[lim];
int scale[lim][lim];
std::uint64_t visits,orbits,weight,retries,maxchain;
unsigned seed;
unsigned draw(){
 seed^=seed<<13;seed^=seed>>17;seed^=seed<<5;
 return seed;
}
int wrap(int x){return x>=p?x-p:x;}
int complement(int x){return x==1?0:p+1-x;}
void verify(const Six& b,const int* a){
 bool used[lim]={},seen[lim]={};
 for(int x:b)used[x]=true;
 int s=0;
 for(int i=0;i<n;i++){
  int x=a[i];assert(0<x&&x<p&&!used[x]);
  used[x]=true;
  s=(s+x)%p;
  assert(!seen[s]);seen[s]=true;
 }
 assert(s==0);
}
bool repair(int* a){
 int v[lim],owner[lim],collisions[lim];
 std::fill_n(owner,p,-1);
 int pending=0,s=0;
 for(int i=0;i<n;i++){
  v[i]=s;
  if(owner[s]==-1)owner[s]=i;
  else collisions[pending++]=i;
  s=wrap(s+a[i]);
 }
 assert(s==0);
 std::uint64_t steps=0;
 while(pending){
  int i=collisions[--pending];
  while(true){
   if(++steps>unsigned(10*p))return false;
   int j=i?i-1:n-1;
   std::swap(a[j],a[i]);
   int t=wrap(v[j]+a[j]);
   v[i]=t;
   std::swap(i,owner[t]);
   if(i<0)break;
  }
 }
 if(steps>maxchain)maxchain=steps;
 return true;
}
void solve(const Six& b){
 ++orbits;
 int a[lim];
 for(int attempt=0;attempt<128;attempt++){
  if(attempt)++retries;
  bool out[lim]={};
  int t=attempt==0?b[0]:1+int(draw()%(p-1));
  Six c;
  for(int i=0;i<6;i++){c[i]=scale[t][b[i]];out[c[i]]=true;}
  int count=0;
  for(int x=2;x<h;x++)if(!out[x]&&!out[complement(x)])++count;
  int index=0,r=2*count;
  for(int x=2;x<h;x++){
   int y=complement(x);
   if(!out[x]&&!out[y]){
    int q=index%2?count-1-index/2:index/2;
    a[2*q]=(index%2?x:y);
    a[2*q+1]=(index%2?y:x);
    ++index;
   }else if(!out[x])a[r++]=x;
   else if(!out[y])a[r++]=y;
  }
  if(!out[1])a[r++]=1;
  if(!out[h])a[r++]=h;
  assert(index==count&&r==n);
  if(attempt>=p/6)for(int i=n-1;i>0;i--)std::swap(a[i],a[draw()%(i+1)]);
  else if(attempt)for(int i=n-1;i>2*count;i--)
    std::swap(a[i],a[2*count+draw()%(i-2*count+1)]);
  if(repair(a)){verify(c,a);return;}
 }
 for(int x:b)std::fprintf(stderr,"%d ",x);
 std::abort();
}
void test(const Six& b){
 ++visits;
 int stab=1;
 for(int i=1;i<6;i++){
  const int* f=scale[b[i]];
  for(int j=0;j<6;j++)if(i!=j&&f[b[j]]<b[1])return;
  Six c;
  for(int j=0;j<6;j++)c[j]=f[b[j]];
  std::sort(c.begin(),c.end());
  if(c<b)return;
  if(c==b)stab++;
 }
 assert((p-1)%stab==0);
 weight+=(p-1)/stab;
 solve(b);
}
void run(){
 n=p-7;m=(p-1)/2;h=m+1;
 visits=orbits=weight=retries=maxchain=0;
 seed=uint32_t(p);
 for(int i=1;i<p;++i){
  inv[i]=0;
  for(int j=1;j<p;++j)if(i*j%p==1)inv[i]=j;
  assert(inv[i]);
  for(int j=1;j<p;j++)scale[i][j]=j*inv[i]%p;
 }
 for(int b=2;b<p;b++)for(int c=b+1;c<p;c++)
  for(int d=c+1;d<p;d++)for(int e=d+1;e<p;e++){
   int f=(5*p-1-b-c-d-e)%p;
   if(f>e)test({1,b,c,d,e,f});
  }
 std::uint64_t bin=1;
 for(int j=1;j<=6;j++)bin=bin*(p-j)/j;
 assert(p*weight==bin+p-1);
 assert(visits*(p-1)==6*weight);
 std::printf("%d %llu %llu %llu %llu %llu OK\n",p,
  (unsigned long long)visits,(unsigned long long)orbits,(unsigned long long)weight,
  (unsigned long long)retries,(unsigned long long)maxchain);
 std::fflush(stdout);
}
}
int main(int argc,char** argv){
 assert(argc==3);
 int lo=std::atoi(argv[1]),hi=std::atoi(argv[2]);
 assert(lo>=11&&hi<lim&&lo<=hi);
 for(p=lo;p<=hi;p++){
  bool prime=true;
  for(int i=2;i*i<=p;i++)if(p%i==0)prime=false;
  if(prime)run();
 }
}
