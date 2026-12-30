// Find a cover by intervals on which k affine lines are within one.
#include <cstdio>
#include <cstdlib>
#include <algorithm>
#include <vector>
#include <numeric>
struct P {long long f; int x,d,i,j;};
struct R {int a,b;};
bool lt(R z, R w) {return 1LL*z.a*w.b < 1LL*w.a*z.b;}
int main() {
 // The checked witness does not depend on the order chosen among ties.
 const int n=1100,k=6;
 std::vector<P> v;
 for(int i=1;i<=n;i++) for(int j=1;j<i;j++) v.push_back({0,i*i+j*j,2*(i+j),i,j});
 R t={0,1};
 while (t.a<t.b) {
  for(auto& w:v) w.f=1LL*w.x*t.b+1LL*w.d*t.a;
  std::sort(v.begin(),v.end(),[](const P&u,const P&w){return u.f==w.f?u.d<w.d:u.f<w.f;});
  R best=t;int first=-1;
  for(int h=0;h+k<=(int)v.size();h++){
   if(v[h+k-1].f-v[h].f>t.b) continue;
   R ub{1,1};
   for(int l=h;l<h+k;l++) for(int m=h;m<h+k;m++) {
    R z{1+v[m].x-v[l].x,v[l].d-v[m].d};
    if(z.b>0&&lt(z,ub))ub=z;
   }
   if(lt(best,ub))best=ub,first=h;
  }
  if(first<0){std::fprintf(stderr,"Stopped at %d/%d\n",t.a,t.b);return 1;}
  int g=std::gcd(best.a,best.b);best.a/=g;best.b/=g;
  std::printf("%d/%d",best.a,best.b);
  for (int h=first;h<first+k;h++)std::printf(" %d,%d",v[h].i,v[h].j);
  std::puts("");std::fflush(stdout);t=best;
 }
}
