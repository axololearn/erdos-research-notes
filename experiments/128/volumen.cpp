// One split vertex suffices to balance both internal edge counts.
#include <algorithm>
#include <bit>
#include <cassert>
#include <iostream>
#include <map>
#include <numeric>

using Mask=unsigned;
inline int idx(Mask x){return std::countr_zero(x);}
inline int count(Mask x){return std::popcount(x);}
inline Mask bit(int i){return Mask(1)<<i;}

struct Search {
 int n,m,d[24],v[24],threshold;
 Mask g[24],all;
 int num,den,pivot;
 Mask left;

 void init(){
   all=bit(n)-1;m=0;
   for(int i=0;i<n;++i){
     d[i]=count(g[i]);
     m+=d[i];v[i]=i;
   }
   std::sort(v,v+n,[&](int i,int j){return d[i]>d[j] || (d[i]==d[j]&&i<j);});
   m/=2;
   num=m;den=1;pivot=-1;left=0;
 }
 bool accept(Mask s,int i,int e,int gap){
   int a=e*d[i]+gap*count(g[i]&s);
   if(a*den<num*d[i]){num=a;den=d[i];pivot=i;left=s;}
   return 60*num<threshold*den;
 }
 bool greedy(int start){
   Mask s=g[start];
   int gap=m;
   for(Mask x=s;x;x&=x-1)gap-=d[idx(x)];
   assert(gap>=0);
   int e=0;
   while(e*den<num || (e==0&&num==0)){
     int best=-1,r=0;
     for(Mask x=all^s;x;x&=x-1){
       int i=idx(x),di=count(g[i]&s);
       if(best<0 || r*d[i]>di*d[best] || (r*d[i]==di*d[best]&&d[i]>d[best])){best=i;r=di;}
     }
     if(gap<=d[best])return accept(s,best,e,gap);
     e+=r;gap-=d[best];s|=bit(best);
   }
   return false;
 }
 bool solve(int j,Mask s,int e,int gap,int remaining){
   if(e*den>=num || gap>remaining+d[v[0]])return false;
   if(gap<=d[v[0]]){
     for(Mask x=all^s;x;x&=x-1){
       int i=idx(x);
       if(d[i]>=gap&&accept(s,i,e,gap))return true;
     }
   }
   if(!gap)return false;
   for(;j<n;++j){
     int i=v[j];
     remaining-=d[i];
     if(gap>=d[i]&&solve(j+1,s|bit(i),e+count(g[i]&s),gap-d[i],remaining))return true;
   }
   return false;
 }
 void run(){
   init();
   for(int i=0;i<n;++i)if(greedy(i))return;
   solve(0,0,0,m,2*m);
 }
};

int main(int argc,char**argv){
  std::ios::sync_with_stdio(false);std::cin.tie(nullptr);
  int threshold=argc>=2?std::stoi(argv[1]):0;
  Search t;
  long long cnt=0;
  while(std::cin>>t.n){
    assert(2<=t.n&&t.n<=24);
    for(int i=0;i<t.n;++i)std::cin>>t.g[i];
    t.threshold=threshold;t.run();
    int u=std::gcd(t.num,t.den);
    if(argc>2 || 60*t.num>=threshold*t.den)
      std::cout<<cnt<<' '<<t.n<<' '<<t.num/u<<' '<<t.den/u<<' '<<t.left<<' '<<t.pivot<<'\n';
    ++cnt;
  }
  std::cerr<<cnt<<" graphs\n";
}
