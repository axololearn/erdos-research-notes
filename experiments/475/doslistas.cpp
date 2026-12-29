#include <thread>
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
#define PRIME 67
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
 int left; int mode;
 unsigned char order[P];
 bool path(int k,M labels,M open,int goal){
  if(k==1){order[0]=index_of(labels);return true;}
  if(!--left)return false;
  // Open consists of negatives of available intermediate sums.
  M choice=labels&((open<<goal)|(open>>(P-goal)));
  while(choice){
   M take=choice;
   if(mode){
    int start=(mode*23+13*k)%P;
    M b=choice&(M(-1)<<start);if(b)take=b;
   }
   int t=index_of(take);
   int g=goal-t;if(g<0)g+=P;
   order[k-1]=t;
   if(path(k-1,labels-bit(t),open-bit(P-g),g))return true;
   if(!left)return false;
   choice-=bit(t);
  }
  return false;
 }
 bool ok(M labels,int k,M open,int goal){
  mode=0;
  left=(k<21?400:k<25?800:1600);
  int mx=goal==0?32:(k<13?0:k<24?2:6);
  while(!path(k,labels,open,goal)){
   if(mode>=mx)return false;
   ++mode;left=goal==0?60000:2000;
  }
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
 template<class F>void run(int shard,int workers,F f){
  for(int k=1;k<Q;k++){
   if(quick&&k>7&&k<Q-4)continue;
   auto c=count;
   for(int s=0;s<P;s++) for(int u=0;u<=k;u++){
     auto& row=lists[0][s][u];
     for(size_t n=shard;n<row.size();n+=workers)
      for(M y:lists[1][(P+1-s)%P][k-u]) {f(row[n]+y,k);++count;}
   }
   if(!shard){printf("k=%d count=%lld\n",k,count-c);fflush(stdout);}
  }
 }
};

constexpr int base=5,b=12,full=(1<<b)-1,one=(1<<base)-1;
struct Run{
  Set s;
  vector<vector<M>> bucket=vector<vector<M>>(full+1);
  long long covered=0;
  int fam;
  void loop(int id,int workers){
    s.quick=false;s.init(fam);
    M U[b];DFS d;
    for(int i=0;i<b;i++)U[i]=mask((fam==0?40:14)+i);
    s.run(id,workers,[&](M a,int k){
      int r=0;
      for(int i=0;i<base;i++)if(d.ok(a,k,U[i],1))r|=1<<i;
      if(!r){
        for(int i=0;i<base&&!r;i++){
         d.mode=7;d.left=1000000;
         if(d.path(k,a,U[i],1)){
          M rest=a,avail=U[i];int v=0;
          for(int z=0;z<k;z++){
           int l=d.order[z];assert(rest&bit(l));rest-=bit(l);
           v=(v+l)%P;
           if(z+1<k){assert(v&&v!=1&&(avail&bit(P-v)));avail-=bit(P-v);}
          }
          assert(v==1&&!rest); r=1<<i;
         }
        }
      }
      if(r==one){++covered;return;}
      if(!r){printf("base failure, family %d, k=%d\n",fam,k);fflush(stdout);}
      for(int i=base;i<b;i++)if(d.ok(a,k,U[i],1))r|=1<<i;
      bucket[r].push_back(a);
    });
  }
};
int main(int argc,char **argv){
 assert(argc==3);
 int fam=atoi(argv[1]),workers=atoi(argv[2]);
 assert((fam==0||fam==1)&&workers>0&&workers<=4);
 vector<Run> runs(workers);vector<thread> team;
 for(int i=0;i<workers;i++){
   runs[i].fam=fam;
   team.emplace_back([&,i](){runs[i].loop(i,workers);});
 }
 for(auto &t:team)t.join();
 long long total=0,early=0;
 for(auto& x:runs){
  total+=x.s.count;early+=x.covered;
  for(int r=0;r<=full;r++)if(!(r&one))assert(x.bucket[r].empty());
 }
 printf("family %d total %lld early %lld\n",fam,total,early);fflush(stdout);
 long long count=0;
 DFS d;
 for(auto& first:runs)for(auto& second:runs)
 for(int u=1;u<full;u++)if(!first.bucket[u].empty())
 for(int v=full^u;v;v=(v-1)&(full^u))if(!second.bucket[v].empty()){
   for(M a:first.bucket[u])for(M y:second.bucket[v]){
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
 printf("direct %lld OK\n",count);
}
