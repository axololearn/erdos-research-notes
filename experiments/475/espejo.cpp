// Complementary paths in a prime field, modulus 59.
// Build with c++ -std=c++17 -O3, assertions enabled.
#include <array>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
#ifdef NDEBUG
#error Run with assertions enabled
#endif
#include <cstdint>
using namespace std;
using M=uint64_t;
constexpr int p=59;
constexpr M bit(int i){return M{1}<<i;}
constexpr M all=bit(p)-1;
int sizeM(M s){return __builtin_popcountll(s);}
int first(M s){assert(s);return __builtin_ctzll(s);}
M reflect(M s){M a=0;while(s){a|=bit((1+p-first(s))%p);s&=s-1;}return a;}
int sumM(M s){int a=0;while(s){a+=first(s);s&=s-1;}return a%p;}
M mix(M x){
 x^=x>>30; x*=0xbf58476d1ce4e5b9ULL;
 x^=x>>27; x*=0x94d049bb133111ebULL;
 return x^(x>>31);
}
struct Search {
 int path[p],budget;
 bool go(M rem,M avail,int s,int d){
  if(!(rem&(rem-1))){path[d]=first(rem);return true;}
  if(--budget<0)return false;
  M poss=rem&((avail>>s)|(avail<<(p-s)));
  while(poss){
   int v=first(poss),u=s+v; if(u>=p)u-=p;
   path[d]=v;
   if(go(rem^bit(v),avail^bit(u),u,d+1))return true;
   if(budget<0)return false;
   poss&=poss-1;
  }
  return false;
 }
 bool test(M a,M avail,int lim,int target=1){
  assert(a && !(a&1) && !(avail&1) && !(avail&bit(target)));
  budget=lim;
  if(!go(a,avail,0,0))return false;
  int x=0,j=0;
  while(a){
   int v=path[j++];
   assert(v>=1&&v<p&&(a&bit(v)));
   a^=bit(v); x=(x+v)%p;
   if(a){assert(avail&bit(x));avail^=bit(x);}
   else assert(x==target);
  }
  return true;
 }
};
template<class F>
void visit(M s,F f){
 M l=0;
 for(int i=sizeM(s)/2;i;--i){l|=s&-s;s&=s-1;}
 array<vector<M>,p> halves;
 for(M i=l;;i=(i-1)&l){
  halves[sumM(i)].push_back(i);
  if(!i)break;
 }
 for(M j=s;;j=(j-1)&s){
  for(M i:halves[(1+p-sumM(j))%p])f(i|j);
  if(!j)break;
 }
}
M make_mask(M seed){
 M m=0;
 for(int i=2;i<=29;i++)m|=bit((mix(seed*64+i)&1)?i:p+1-i);
 assert((m&reflect(m))==0&&(m&3)==0&&sizeM(m)==28);
 return m;
}

// Verify A joined to -B directly if the recorded masks do not meet.
int main(){
 constexpr int n=11,seed=4;
 M q=0;
 for(int i=1;i<p;++i)q|=bit(i*i%p);
 M nq=all^1^q;
 array<M,n> masks;
 for(int i=0;i<n;i++) {
  masks[i]=make_mask(seed+i);
  printf("U%d %llx\n",i,(unsigned long long)masks[i]);
 }
 for(M pool:{q,nq|2}){
  Search dfs;
  long long cnt=0;
  constexpr int N=1<<n;
  array<vector<M>,N> bad;
  long long hist[n+1]={};
  visit(pool,[&](M a){
   int k=sizeM(a);
   if(k>28)return;
   assert(a && !(a&~pool)&&sumM(a)==1);
   ++cnt;
   int r=0;
   for(int i=0;i<n;++i)
    if(dfs.test(a,masks[i],k<=20?3000:k<=23?30000:300000))r|=1<<i;
   ++hist[sizeM(r)];
   if(r!=N-1)bad[r].push_back(a);
   if(!r)printf("empty %llx\n",(unsigned long long)a);
   if(!(cnt%2000000)){printf("count %lld\n",cnt);fflush(stdout);}
  });
  printf("pool=%llx tested=%lld\n",(unsigned long long)pool,cnt);
  for(int i=0;i<=n;i++)printf("%d %lld\n",i,hist[i]);
  fflush(stdout);
  assert(hist[0]==0);
  long long total=0,real=0;
  for(int r=1;r<N;r++)for(int t=1;t<N;t++)if(!(r&t)){
   if(bad[t].empty()||bad[r].empty()) continue;
   total+=bad[r].size()*bad[t].size();
   for(M a:bad[r])for(M b:bad[t]){
    if(pool!=q && (a&2))continue;
    M neg=0;
    for(M c=b;c;c&=c-1)neg|=bit(p-first(c));
    if(a&neg)continue;
    ++real;
    assert(sumM(a|neg)==0);
    if(!dfs.test(a|neg,all^1,1000000,0)){
      printf("failure %llx %llx\n",(unsigned long long)a,(unsigned long long)b);
      return 1;
    }
   }
  }
  printf("pairs %lld, direct %lld\n",total,real);
  fflush(stdout);
 }
 puts("OK");
}
