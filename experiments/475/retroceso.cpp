#include <cstdio>
#include <cstdint>
#include <cstdlib>
#include <cassert>
#include <algorithm>
#include <array>
#include <vector>
#include <type_traits>
#ifdef NDEBUG
#error Assertions required
#endif
using namespace std;
#ifndef PRIME
#define PRIME 59
#endif
constexpr int P=PRIME,Q=(P-1)/2;
using M=conditional_t<(P<64),uint64_t,__uint128_t>;
static_assert(P==67||P==59);
M bit(int x){return M(1)<<x;}
int index_of(M x){
 if constexpr(P<64)return __builtin_ctzll(x);
 else return uint64_t(x)?__builtin_ctzll(x):64+__builtin_ctzll(uint64_t(x>>64));
}
void show(M x){
 if constexpr(P>=64)printf("%llx:",(unsigned long long)(x>>64));
 printf("%016llx",(unsigned long long)x);
}
struct DFS {
 int left;
 unsigned char order[P];
 bool path(int k,M labels,M open,int goal){
  if(k==1){order[0]=index_of(labels);return true;}
  if(!--left)return false;
  // Open consists of negatives of available intermediate sums.
  M choice=labels&((open<<goal)|(open>>(P-goal)));
  while(choice){
   int t=index_of(choice);
   int g=goal-t;if(g<0)g+=P;
   order[k-1]=t;
   if(path(k-1,labels-bit(t),open-bit(P-g),g))return true;
   if(!left)return false;
   choice-=bit(t);
  }
  return false;
 }
 bool ok(M labels,int k,M open,int goal){
  left=(goal==0?2000000:k<21?5000:k<24?35000:200000);
  if(!path(k,labels,open,goal))return false;
  int sum=0;
  M seen=0;
  for(int j=0;j<k;j++){
   int a=order[j]; assert(a>0&&a<P);
   assert(labels&bit(a));labels-=bit(a);
   sum+=a;if(sum>=P)sum-=P;
   assert(!(seen&bit(sum)));
   seen|=bit(sum);
   if(j+1<k) assert(sum!=0 && (open&bit(P-sum)));
  }
  assert(labels==0&&sum==goal);
  return true;
 }
};
M mask(unsigned seed){
 unsigned int x=seed*1327217885u+104729u;
 M r=0;
 for(int i=2;i<=Q;i++){
  x^=x<<13; x^=x>>17; x^=x<<5;
  int s=x&1?i:P+1-i;
  r|=bit(P-s);
 }
 for(int u=1;u<P;u++)if(r&bit(u))
  assert(u!=P-1 && !(r&bit(P-u-1)));
 return r;
}
struct Set {
 int n,a[P]; long long count=0;
 bool quick;
 vector<M> lists[2][P][40];
 void init(int fam){
  bool sq[P]={};
  for(int a=1;a<P;a++)sq[(a*a)%P]=true;
  n=0;
  for(int i=1;i<P;i++)if(sq[i]==(fam==0)||i==1)a[n++]=i;
  assert(n==Q+fam);
  for(int side=0;side<=1;++side){
   int start=side*n/2,end=(side+1)*n/2;
   for(int j=0;j<1<<(end-start);j++){
    int sum=0,t=0;
    M v=0;
    for(int i=start;i<end;i++)if(j>>(i-start)&1){
     ++t;sum+=a[i];v+=bit(a[i]);
    }
    lists[side][sum%P][t].push_back(v);
   }
  }
 }
 template<class F>void run(F f){
  for(int k=1;k<Q;k++){
   if(quick&&k>7&&k<Q-4)continue;
   auto c=count;
   for(int s=0;s<P;s++) for(int u=0;u<=k;u++)
    for(M x:lists[0][s][u])for(M y:lists[1][(P+1-s)%P][k-u]) {f(x+y,k);++count;}
   printf("k=%d count=%lld\n",k,count-c);fflush(stdout);
  }
 }
};

int main(){
 constexpr int b=12,full=(1<<b)-1;
 for(int fam:{0,1}){
  Set s;
  s.quick=false;
  s.init(fam);
  DFS d;
  M U[b];
  for(int i=0;i<b;i++)U[i]=mask(i+1);
  long long hist[b+1]={};
  vector<vector<M>> bucket(full+1);
  s.run([&](M x,int k){
   int good=0,t=0;
   for(int i=0;i<b;i++)if(d.ok(x,k,U[i],1)){++good;t|=1<<i;}
   if(!good){printf("empty %d ",k);show(x);puts("");fflush(stdout);}
   ++hist[good];
   if(t!=full)bucket[t].push_back(x);
  });
  printf("family %d total %lld",fam,s.count);
  for(int i=0;i<=b;i++)printf(" %lld",hist[i]);
  puts("");fflush(stdout);
  assert(!hist[0]);
  long long count=0;
  for(int u=1;u<full;u++)for(int v=full^u;v;v=(v-1)&(full^u)){
   if(bucket[u].empty()||bucket[v].empty())continue;
   for(M a:bucket[u])for(M y:bucket[v]){
    if(fam&&(a&bit(1)))continue;
    M neg=0;
    int k=0;
    for(int j=1;j<P;j++){
     if(y&bit(j)){neg|=bit(P-j);++k;}
     if(a&bit(j))++k;
    }
    if(a&neg)continue;
    ++count;
    if(!d.ok(a|neg,k,bit(P)-2,0)){
     printf("failed ");show(a);printf(" ");show(y);puts("");
     return 1;
    }
   }
  }
  printf("exceptional %lld\n",count);fflush(stdout);
 }
 puts("OK");
}
