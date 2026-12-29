// Independent forward replay, modulo 67. Build with assertions enabled.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <cstdlib>
#include <thread>
#include <vector>
#ifdef NDEBUG
#error Compile without -DNDEBUG
#endif
namespace {
using Bits=__uint128_t;
using std::vector;
constexpr int p=67;
constexpr int stations=13;
constexpr int base=5;
constexpr int all=(1<<stations)-1;
constexpr Bits unit(int i){return Bits(1)<<i;}
int top(Bits x){
 assert(x);
 auto hi=uint64_t(x>>64);
 return hi?127-__builtin_clzll(hi):63-__builtin_clzll(uint64_t(x));
}
Bits opposite(Bits x){
 Bits m=0;
 while(x){int a=top(x);x^=unit(a);m+=unit(67-a);}
 return m;
}
Bits choose(unsigned seed){
 uint32_t r=1327217885u*seed+104729u;
 Bits U=0;
 for(int i=2;i<34;++i){
  r^=r<<13;r^=r>>17;r^=r<<5;
  U+=unit((r&1)?i:68-i);
 }
 assert(!(U&3));
 for(int v=2;v<p;v++)assert(!(U&unit(v))||!(U&unit(68-v)));
 return U;
}
struct Route{
 int fuel,dir;
 int seq[p];
 bool extend(Bits x,int sum,Bits spare,int i){
  if(!(x&(x-1))){seq[i]=top(x);return true;}
  if(fuel<=0)return false;
  --fuel;
  Bits available=x&((spare>>sum)|(spare<<(p-sum)));
  while(available){
   Bits priority=available;
   if(dir){
     Bits lo=available&(unit((i*11+dir*19)%p)-1);
     if(lo)priority=lo;
   }
   int a=top(priority);
   seq[i]=a;
   int s=sum+a;if(s>=p)s-=p;
   if(extend(x^unit(a),s,spare^unit(s),i+1))return true;
   if(!fuel)return false;
   available^=unit(a);
  }
  return false;
 }
 bool verify(Bits x,Bits U,int goal,int attempts){
  for(dir=0;dir<attempts;dir++){
   fuel=dir?1800:360;
   if(goal==0)fuel=120000;
   if(!extend(x,0,U,0))continue;
   int sum=0;
   Bits used=0;
   for(int j=0;x;++j){
    assert(j<p);
    int a=seq[j];assert(a>0&&a<p&&(x&unit(a)));
    x-=unit(a);
    sum=(sum+a)%p;
    assert(!(used&unit(sum)));
    used|=unit(sum);
    if(x)assert(sum!=0&&sum!=goal&&(U&unit(sum)));
   }
   assert(sum==goal);
   return true;
  }
  return false;
 }
};
struct Sample {Bits X;int record;};
struct Worker {
 vector<Sample> deferred;
 uint64_t count=0;
 Bits U[stations];
 Route route;
 void check(Bits x){
  int k=__builtin_popcountll(uint64_t(x))+__builtin_popcountll(uint64_t(x>>64));
  if(k>32)return;
  assert(k>0);
  ++count;
  int mask=0;
  int rep=k<19?1:(k<24?3:8);
  for(int i=0;i<stations;i++){
   if(i==base){
    if(mask==(1<<base)-1)return;
    if(!mask){
     for(int j=0;j<base;j++)if(route.verify(x,U[j],1,150)){mask=1<<j;break;}
     if(!mask){
      std::fprintf(stderr,"missing at %d: %llx %llx\n",k,
           (unsigned long long)(x>>64),(unsigned long long)x);
      std::abort();
     }
    }
   }
   if(route.verify(x,U[i],1,rep))mask|=(1<<i);
  }
  deferred.push_back({x,mask});
 }
 void generate(Bits pool,int which,int threads,int family){
  for(int i=0;i<stations;i++)U[i]=choose((family?14:9)+i);
  Bits low=0;
  for(int i=0;i<17;i++){Bits m=pool&-pool;low|=m;pool^=m;}
  std::array<vector<Bits>,p> table;
  auto residue=[](Bits m){
   int s=0;
   while(m){int a=top(m);s+=a;m^=unit(a);}
   return s%p;
  };
  for(Bits t=0;;t=(t-low)&low){
   table[residue(t)].push_back(t);
   if(t==low)break;
  }
  int j=0;
  for(Bits t=0;;t=(t-pool)&pool,j++){
   if(j%threads==which){
    for(Bits y:table[(68-residue(t))%p])check(t|y);
    if(!which&&j%16384==0) {std::printf("%d %d\n",family,j);std::fflush(stdout);}
   }
   if(t==pool)break;
  }
 }
};
void run(int family,int threads){
 Bits pool=unit(1);
 for(int x=2;x<p;x++){
  int a=1;for(int k=0;k<33;k++)a=a*x%p;
  assert(a==1||a==66);
  if(a==(family?66:1))pool+=unit(x);
 }
 vector<Worker> w(threads);
 vector<std::thread> jobs;
 for(int i=0;i<threads;i++)
  jobs.emplace_back([&,i]{w[i].generate(pool,i,threads,family);});
 for(auto&j:jobs)j.join();
 vector<vector<Bits>> rows(all+1);
 uint64_t n=0,cases=0,rest=0;
 for(auto& worker:w){
  n+=worker.count;
  for(auto z:worker.deferred){rows[z.record].push_back(z.X);++rest;}
 }
 assert(n==(family?256415956:128207979));
 Route route;
 for(int i=1;i<=all;i++)if(!rows[i].empty()){
  for(int j=1;j<=all;j++)if((i&j)==0&&!rows[j].empty()){
   for(Bits x:rows[i])if(!family||!(x&unit(1)))for(Bits y:rows[j]){
    Bits z=opposite(y);
    if(x&z)continue;
    ++cases;
    assert(route.verify(x|z,unit(67)-2,0,16));
   }
  }
 }
 std::printf("family %d total %llu deferred %llu direct %llu OK\n",family,
     (unsigned long long)n,(unsigned long long)rest,(unsigned long long)cases);
 std::fflush(stdout);
}
}
int main(int argc,char**argv){
 assert(argc==2);
 int threads=std::atoi(argv[1]);
 assert(threads>=1&&threads<=4);
 run(0,threads);run(1,threads);
}
