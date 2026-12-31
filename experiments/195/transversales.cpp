#include <iostream>
#include <cstdint>
using namespace std;
using U=uint32_t;
struct Tree {
  U need[32]{},small[16]{};
  int P[32]{},old[32]{};
  long long level[33]{};
  int limit=15;
  bool dfs(int d,U free,U avail){
    level[d]++;
    if(!free){
      for(int x:P)cout<<x<<" ";
      cout<<"\n";return true;
    }
    U choices=free;
    if(!d)choices=1;
    if(d==1)choices=6;
    while(choices){
      int b=__builtin_ctz(choices);
      choices&=choices-1;
      if(d<4){
        bool fail=false;for(int i=0;i<d;i++)if((b-P[i])%4==0)fail=true;
        if(fail)continue;
      }
      if(need[b]&free)continue;
      int r=b%16;U t=1U<<r;
      if(d<limit && !(avail&t))continue;
      U backups[32],aux[16];
      int p=16-__builtin_popcount(avail);
      if(avail&t){
        if(small[r]&avail)continue;
        old[p]=r;
        for(int i=0;i<p;i++){
          int a=old[i],c=(2*r+16-a)%16;
          aux[i]=small[c];
          small[c]|=1U<<((3*r+32-2*a)%16);
        }
      }
      P[d]=b;
      for(int i=0;i<d;i++){
        int a=P[i],c=(2*b+32-a)%32;
        backups[i]=need[c]; need[c]|=1U<<((3*b+64-2*a)%32);
      }
      if(dfs(d+1,free^(1U<<b),avail&~t)) return true;
      for(int i=0;i<d;i++)need[(2*b+32-P[i])%32]=backups[i];
      if(avail&t)for(int i=0;i<p;i++)small[(2*r+16-old[i])%16]=aux[i];
    }
    return false;
  }
};
int main(){
 for(int k:{15,14}){
  Tree s;s.limit=k;
  cout<<k<<" "<<s.dfs(0,~0U,65535)<<"\n";
  for(auto x:s.level)cout<<x<<" ";cout<<"\n";
 }
}
