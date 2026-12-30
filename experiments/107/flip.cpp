// Local signotope search. A zero here is only a candidate; coordinates are required.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cmath>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
using I=__int128_t;
using U=unsigned long long;
#ifndef NPOINTS
#define NPOINTS 33
#endif
constexpr int n=NPOINTS,m=n*(n-1)*(n-2)/6;
U bit(int i){return U(1)<<i;}
struct Triple {int a,b,c;};
Triple tri[m];
int id[n][n][n];
bool init[m],signs[m];
U allowed[m];
U mask(int a,int b,int c){return allowed[id[a][b][c]];}
struct Quad{int t[4];int p[4];};
vector<Quad> sides[m];
int ban[m],slot[m],moves[m],nm;
int rule[16];
void setmove(int i,int d){
 bool can=!ban[i];
 ban[i]+=d;
 assert(ban[i]>=0);
 if(can&&ban[i]){int j=slot[i];moves[j]=moves[--nm];slot[moves[j]]=j;}
 if(!can&&!ban[i]){slot[i]=nm;moves[nm++]=i;}
}
int code(const Quad& q){
 return signs[q.t[0]]+2*signs[q.t[1]]+4*signs[q.t[2]]+8*signs[q.t[3]];
}
vector<pair<long long,long long>> p;
void load(){
 long long x,y;
 while(cin>>x>>y)p.emplace_back(x,y);
 assert(p.size()==n);sort(p.begin(),p.end());
 int nt=0;
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++){
  assert(p[i].first<p[j].first&&p[j].first<p[k].first);
  I d=I(p[j].first-p[i].first)*(p[k].second-p[i].second)-I(p[k].first-p[i].first)*(p[j].second-p[i].second);
  assert(d!=0);
  id[i][j][k]=id[i][k][j]=id[j][i][k]=id[j][k][i]=id[k][i][j]=id[k][j][i]=nt;
  tri[nt]={i,j,k};init[nt++]=d>0;
 }
 for(int s=0;s<16;s++){
  auto valid=[](unsigned x){return popcount((x^(x>>1))&7u)<=1;};
  rule[s]=-1;
  if(valid(s)){
   rule[s]=0;
   for(int j=0;j<4;j++)if(!valid(s^(1<<j)))rule[s]|=1<<j;
  }
 }
 for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)for(int d=c+1;d<n;d++){
  Quad q={{id[b][c][d],id[a][c][d],id[a][b][d],id[a][b][c]},{a,b,c,d}};
  for(int t:q.t)sides[t].push_back(q);
 }
}
void rebuild(){
 for(int i=0;i<m;i++){
  ban[i]=0;allowed[i]=0;
  for(auto&q:sides[i]){
   int s=code(q);assert(rule[s]>=0);
   for(int j=0;j<4;j++)if(q.t[j]==i){
    ban[i]+=rule[s]>>j&1;
    if(popcount(unsigned(s))%2==0)allowed[i]|=bit(q.p[j]);
   }
  }
 }
 nm=0;
 for(int i=0;i<m;i++)if(!ban[i]){slot[i]=nm;moves[nm++]=i;}
}
void flip(int t){
 assert(!ban[t]);
 for(auto&q:sides[t]){
  int s=code(q);
  int j=0;while(q.t[j]!=t)j++;
  int a=rule[s],b=rule[s^(1<<j)];assert(a>=0&&b>=0);
  for(int u=0;u<4;u++){
   int k=q.t[u];
   allowed[k]^=bit(q.p[u]);
   if((a^b)>>u&1)setmove(k,((b>>u&1)?1:-1));
  }
 }
 signs[t]=!signs[t];assert(!ban[t]);
}
constexpr U all=bit_cast<U>((U(1)<<n)-1);
int count(int t,bool after,int limit=1000000000){
 auto [a,b,c]=tri[t];
 U s=allowed[t];if(after)s=all&~(s|bit(a)|bit(b)|bit(c));
 if(popcount(s)<4)return 0;
 U adj[n];int ans=0;
 for(U u=s;u;u&=u-1){
  int i=countr_zero(u);adj[i]=s&mask(a,b,i)&mask(a,c,i)&mask(b,c,i);
 }
 for(;s;s&=s-1){
  int i=countr_zero(s);
  for(U v=s&adj[i];v;v&=v-1){
   int j=countr_zero(v);
   U z=v&adj[j]&mask(a,i,j)&mask(b,i,j)&mask(c,i,j);
   for(;z;z&=z-1){
    int k=countr_zero(z);
    ans+=popcount(z&adj[k]&mask(a,i,k)&mask(b,i,k)&mask(c,i,k)
                     &mask(a,j,k)&mask(b,j,k)&mask(c,j,k)&mask(i,j,k));
    if(ans>limit)return ans;
   }
  }
 }
 return ans;
}
int full(){
 int ans=0;
 for(int i=0;i<m;i++)ans+=count(i,false);
 assert(ans%35==0);
 return ans/35;
}
#ifndef GEOMETRY
int main(int argc,char**argv){
 int rounds=argc>1?atoi(argv[1]):10,steps=argc>2?atoi(argv[2]):100000;
 mt19937 rnd(argc>3?atoi(argv[3]):107);
 load();
 for(int round=0;round<rounds;round++){
  copy(init,init+m,signs);
  rebuild();
  int value=full(),dist=0,far=0,accepted=0,record=1e9;
  double tmax=0.5+round%6*0.6;
  for(int s=0;s<steps;s++){
   double temp=0.02+tmax*(1.-double(s%(steps/5))/(steps/5));
   int i=moves[rnd()%nm];
   int subtract=count(i,false);
   int tol=int(-temp*log((1.+rnd())/4294967297.));
   int add=count(i,true,subtract+tol);
   if(add>subtract+tol)continue;
   dist+=(signs[i]==init[i]?1:-1);
   value+=add-subtract;
   flip(i);accepted++;
   if(value<record||value==1&&dist>far+25){
    if(value==1)far=dist;
    record=min(value,record);
    assert(full()==value);
    cout<<round<<" "<<s<<" "<<value<<" "<<dist<<" ";
    for(bool z:signs)cout<<int(z);
    cout<<endl;
   }
   if(value==0)return 0;
  }
  cerr<<round<<" value "<<value<<" record "<<record<<" distance "<<dist<<" best-at-one "<<far
      <<" active "<<nm<<" accepted "<<accepted<<endl;
  assert(value==full());
 }
}
#endif
