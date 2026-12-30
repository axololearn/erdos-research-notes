// Tests for the intersection of coefficient-sum-three representations.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
#ifndef SIZE_N
#define SIZE_N 10
#endif
constexpr int N=SIZE_N;
using Vec=array<int,N>;
struct Ray{Vec v; int mask;};
// Instead evaluate signed coefficient vector for general weight.
using Problem=vector<vector<Vec>>;
using Cone=vector<Ray>;
Problem clauses;
int pivot;
long long nodes;
int dot(const Vec& x,const Vec& y){
 int s=0; for(int i=0;i<N;i++)s+=x[i]*y[i]; return s;
}
void generate(){
 for(int m=0;m<(1<<N);m++)if(__builtin_popcount(m)==5){
  vector<int> a;
  for(int i=0;i<N;i++)if(m>>i&1)a.push_back(i);
  vector<Vec> c;
  for(int j:a){
   Vec w{};vector<int> b;
   for(int i:a)if(i!=j){b.push_back(i);w[i]=1;}
   w[j]=-1;c.push_back(w);
   w[j]=0;w[b[1]]=w[b[2]]=-1;c.push_back(w);
   for(int l:a)if(l>j){
    Vec r{};for(int i:a)if(i!=j&&i!=l)r[i]=1;
    c.push_back(r);
   }
  }
  clauses.push_back(c);
 }
}
int mask(const Vec& v){
 int m=0;
 for(int i=1;i<N;i++)if(v[i]!=v[i-1])m|=1<<i;
 if(pivot>0&&v[pivot-1]!=0)m|=1;
 if(pivot<N&&v[pivot]!=0)m|=1<<N;
 return m;
}
Cone section(const Cone &X,const Vec &eq) {
 Cone Y;
 for(const auto& a:X){
  int x=dot(a.v,eq);
  if(x==0)Y.push_back(a);
  if(x<=0)continue;
  for(const auto& b:X){
   int y=dot(b.v,eq);if(y>=0)continue;
   int m=a.mask|b.mask;
   // Two extreme rays are adjacent iff no third lies in their minimal face.
   bool edge=true;
   for(const auto& c:X)
    if(&c!=&a && &c!=&b && !(c.mask&~m)){edge=false;break;}
   if(!edge)continue;
   Vec v{};int g=0;
   for(int i=0;i<N;i++){
    long long val=(long long)x*b.v[i]-(long long)y*a.v[i];
    assert(-1000000000<val&&val<1000000000);
    v[i]=int(val);g=gcd(g,v[i]);
   }
   assert(g>0);
   for(auto& z:v){z/=g;assert(abs(z)<=10000);}
   assert(mask(v)==m);Y.push_back({v,m});
  }
 }
 return Y;
}
int limit;
bool verify(const Cone& X) {
 vector<Vec> forms;
 for(auto& clause:clauses){
  bool bad=false;
  for(auto& f:clause)if(accumulate(f.begin(),f.end(),0)==0){
   bool ok=true;for(auto& a:X)if(dot(a.v,f)){ok=false;break;}
   if(ok){bad=true;break;}
  }
  if(bad)continue;
  for(auto& f:clause)if(accumulate(f.begin(),f.end(),0)==0){
   int flags=0,zero=0;
   for(auto& a:X){int val=dot(a.v,f); if(!val)zero|=a.mask; else flags|=val>0?1:2;}
   if(flags==3||(zero&((1<<N)-2))==(1<<N)-2)if(verify(section(X,f)))return true;
  }
  for(auto& f:clause)if(accumulate(f.begin(),f.end(),0)==3){
   bool dup=false;
   for(auto& g:forms){
    bool eq=true;for(auto& a:X)if(dot(a.v,f)!=dot(a.v,g)){eq=false;break;}
    if(eq){dup=true;break;}
   }
   if(!dup)forms.push_back(f);
  }
  break;
 }
 assert(!forms.empty());
 if(forms.size()<=limit)return false;
 int bound=forms.size();
 for(auto& f:forms){
  for(auto& clause:clauses){
   bool ok=false;
   vector<Vec> options;
   for(auto g:clause){
    if(accumulate(g.begin(),g.end(),0)==3)for(int j=0;j<N;j++)g[j]-=f[j];
    int flags=0,zero=0;
    for(auto& a:X){
     int val=dot(a.v,g);
     if(!val)zero|=a.mask;
     else flags|=val>0?1:2;
    }
    if(!flags){ok=true;break;}
    if(flags==3 || (zero&((1<<N)-2))==(1<<N)-2)options.push_back(g);
   }
   if(ok)continue;
   for(auto& g:options)if(verify(section(X,g)))return true;
   if(--bound<=limit)return false;
   break;
  }
 }
 return true;
}
bool branch(const Cone& X){
 ++nodes;
 int m=0;
 for(auto& a:X)m|=a.mask;
 if((m&((1<<N)-2))!=(1<<N)-2)return false;
 vector<Vec> best;
 for(auto& clause:clauses){
  bool holds=false;
  vector<Vec> matches;
  for(auto& eq:clause){
   int s=0,zero=0;
   for(const auto& a:X){
    int y=dot(a.v,eq);
    if(y==0)zero|=a.mask;
    else s|=y<0?1:2;
    if(s==3)break;
   }
   if(s==0){holds=true;break;}
   if(s==3||(zero&((1<<N)-2))==(1<<N)-2)matches.push_back(eq);
   if(!best.empty()&&matches.size()>=best.size()){holds=true;break;}
  }
  if(holds)continue;
  if(matches.empty())return false;
  best=matches;
  if(best.size()==1)break;
 }
 if(best.empty()){ if(!verify(X))return false;
  Vec w{};
  for(auto &a:X)for(int i=0;i<N;i++)w[i]+=a.v[i];
  cout<<"candidate";for(int x:w)cout<<" "<<x;cout<<endl;
  return true;
 }
 for(auto &eq:best)if(branch(section(X,eq)))return true;
 return false;
}
int main(int argc, char**argv){limit=atoi(argv[1]);
 generate();
 for(pivot=0;pivot<=N/2;pivot++){
  Cone X;
  for(int i=0;i<N;i++){
   Vec w{};
   if(i<pivot)for(int j=0;j<=i;j++)w[j]=-1;
   else for(int j=i;j<N;j++)w[j]=1;
   X.push_back({w,mask(w)});
  }
  nodes=0;bool ok=branch(X);
  cout<<pivot<<" "<<nodes<<" "<<ok<<endl;
 }
}
