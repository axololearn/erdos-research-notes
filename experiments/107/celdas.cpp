// Exhaustive extension test for the 32 points in Grenfell et al., Table 2.
// c++ -O3 -std=c++17 -Wall -Wextra celdas.cpp -o celdas
// ./celdas < treinta-dos.txt
#ifdef NDEBUG
#error Run this check with assertions enabled
#endif
#include <algorithm>
#include <map>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <iterator>
#include <vector>
using namespace std;
using I=__int128;
using U=uint64_t;
const int M=40,K=M*(M-1)/2;
struct Point {long long x,y;};
Point operator-(Point a,Point b){return {a.x-b.x,a.y-b.y};}
I det(Point a,Point b) {return I(a.x)*b.y-I(a.y)*b.x;}
int sign(I v){return (v>0)-(v<0);}
// Compare a/b < c/d by continued fractions, b and d positive.
bool lt(I a,I b,I c,I d) {
 if (a<0||c<0) {
  if ((a<0)!=(c<0))return a<0;
  return lt(-c,d,-a,b);
 }
 I u=a/b,v=c/d;
 if(u!=v)return u<v;
 a%=b;c%=d;
 if(!a||!c)return !a&&c;
 return lt(d,c,b,a);
}
struct Event {
 I a,b;
 int edge;
 bool operator<(Event const&o)const{return lt(a,b,o.a,o.b);}
};
int n,m,ori[M][M][M],u[K],v[K];
Point P[M];
U ok[M][M][M],ALL;
U bit(int i){return U(1)<<i;}
vector<U> poly[8];
vector<pair<int,int>> by[K];
// Keep a candidate when every quadruple it completes is convex.
void enumerate(U mask,U cand,int k) {
 if(k>=5)poly[k].push_back(mask);
 if(k>=7)return;
 for(;cand;){
  int i=__builtin_ctzll(cand);cand&=cand-1;
  U next=cand;
  for(U b=mask;b;b&=b-1)
   for(U c=b&(b-1);c;c&=c-1)
    next&=ok[i][__builtin_ctzll(b)][__builtin_ctzll(c)];
  enumerate(mask|bit(i),next,k+1);
 }
}
struct Cell {
 int cost;
 array<U,M> row;
 vector<U> cuts;
 vector<int> ext;
};
map<array<U,M>,int> cells;

void record(int side[], int value) {
 if(value>10)return;
 array<U,M> A{};
 for(int e=0;e<m;e++){
  if(side[e]>0)A[u[e]]|=bit(v[e]);
  else A[v[e]]|=bit(u[e]);
 }
 auto it=cells.emplace(A,value);assert(it.first->second==value);
}

// Record possible cuts through the extra point and old pentagons it extends.
Cell prepare(array<U,M> A,int c){
 Cell X{c,A,{},{}};
 for(int i=0;i<n;i++)for(U t:{A[i],A[i]|bit(i)}) {
  X.cuts.push_back(t);
  X.cuts.push_back(t^ALL);
 }
 sort(X.cuts.begin(),X.cuts.end());
 X.cuts.erase(unique(X.cuts.begin(),X.cuts.end()),X.cuts.end());
 assert(X.cuts.size()==2u*n);
 U good[M][M]={};
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)
  for(int k=j+1;k<n;k++)
   if(!((ori[i][j][k]>0)^bool(A[i]&bit(j))^bool(A[i]&bit(k))^bool(A[j]&bit(k))))good[i][j]|=bit(k);
 for(int a=0;a<(int)poly[5].size();a++){
  bool yes=true;
  for(U s=poly[5][a];s&&yes;s&=s-1)
   for(U t=s&(s-1);t&&yes;t&=t-1)
    if((t&(t-1))&~good[__builtin_ctzll(s)][__builtin_ctzll(t)])yes=false;
  if(yes)X.ext.push_back(a);
 }
 return X;
}

// Clipped lower bound from all cuts compatible with both cells.
int together(Cell const&A,Cell const&B){
 int best=20;
 vector<int> Z;
 set_intersection(A.ext.begin(),A.ext.end(),B.ext.begin(),B.ext.end(),back_inserter(Z));
 int possible=0;
 for(U w:A.cuts){
  if(w&1)continue; // complement cuts give the same quadruple tests
  if(!binary_search(B.cuts.begin(),B.cuts.end(),w))continue;
  possible++;
  U bad[M];
  for(int i=0;i<n;i++)bad[i]=w^((w&bit(i))? ALL:0)^A.row[i]^B.row[i];
  int count=0;
  for(int a:Z){
   U s=poly[5][a];
   for(;s;s&=s-1)if(s&bad[__builtin_ctzll(s)])break;
   if(!s&&++count>=best)break;
  }
  best=min(best,count);
 }
 return possible?best:1000;
}

void maincheck(){
 vector<Cell> X;
 for(auto const&it:cells)X.push_back(prepare(it.first,it.second));
 int N=X.size();
 vector<vector<int>>cost(N,vector<int>(N));
 map<int,int> counts;
 for(int i=0;i<N;i++) {
  counts[X[i].cost]++;
  for(int j=0;j<=i;j++)cost[i][j]=cost[j][i]=together(X[i],X[j]);
 }
 for(auto [c,t]:counts)cout<<"cost "<<c<<" cells "<<t<<endl;
 assert(N==135 && counts[1]==81 && counts[5]==12 && counts[6]==11
        && counts[7]==9 && counts[9]==8 && counts[10]==14);
 // All multisets of up to four cells, allowing coincidences.
 int b3=100000,b4=100000;
 for(int i=0;i<N;i++)for(int j=0;j<=i;j++)for(int k=0;k<=j;k++){
  int c3=X[i].cost+X[j].cost+X[k].cost+cost[i][j]+cost[j][k]+cost[k][i];
  b3=min(b3,c3);
  for(int l=0;l<=k;l++)
   b4=min(b4,c3+X[l].cost+cost[i][l]+cost[j][l]+cost[k][l]);
 }
 cout<<"minimum lower sums "<<b3<<" "<<b4<<endl;
 assert(b3>=9 && b4>=20);
 // Search for a five-tuple in which every point has contribution <= 10.
 // Each partial tuple violating this condition prunes all extensions.
 int z[5]={};
 auto search=[&](auto&& rec,int len,int start)->void{
  assert(len<5);
  for(int i=start;i<N;i++){
   z[len]=i;
   bool bad=true;
   for(int a=0;a<=len;a++){
    int c=X[z[a]].cost;
    for(int b=0;b<=len;b++)if(a!=b)c+=cost[z[a]][z[b]];
    if(c>=11){bad=false;break;}
   }
   if(bad)rec(rec,len+1,i);
  }
 };
 search(search,0,0);
 cout<<"every five have a contribution of at least 11"<<endl;
}

int main(){
 while(cin>>P[n].x>>P[n].y){
  assert(abs(P[n].x)<(1LL<<58)&&abs(P[n].y)<(1LL<<58));
  n++;assert(n<M);
 }
 assert(n==32);
 ALL=bit(n)-1;
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
  u[m]=i;v[m]=j;m++;
  for(int k=0;k<n;k++)if(k!=i&&k!=j){
   int s=sign(det(P[j]-P[i],P[k]-P[i]));assert(s);
   ori[i][j][k]=s;ori[j][i][k]=-s;
  }
 }
 for(int i=0;i<n;i++)for(int j=0;j<n;j++)for(int k=0;k<n;k++)
  for(int l=0;l<n;l++)if(ori[i][j][k]*ori[i][j][l]*ori[i][k][l]*ori[j][k][l]==1)
   ok[i][j][k]|=bit(l);
 enumerate(0,ALL,0);
 cerr<<n<<" hex "<<poly[6].size()<<" hep "<<poly[7].size()<<endl;
 assert(poly[7].empty() && poly[6].size()==21833);
 int T=poly[6].size();
 for(int a=0;a<T;a++){
  int d=0;
  for(int e=0;e<m;e++)if((bit(u[e])&poly[6][a])&&(bit(v[e])&poly[6][a])){
   int s=0;
   for(U b=poly[6][a]&~(bit(u[e])|bit(v[e]));b;b&=b-1)s+=ori[u[e]][v[e]][__builtin_ctzll(b)];
   if(abs(s)==4){d++;by[e].push_back({a,sign(s)});}
  }
  assert(d==6);
 }
 int best=T;
 long long intervals=0;
 vector<int8_t> visible(T);
 for(int h=0;h<m;h++){
  int side[K];
  vector<Event> ev;
  for(int e=0;e<m;e++)if(e!=h){
   Point dir=P[v[e]]-P[u[e]];
   I a=det(dir,P[u[h]]-P[u[e]]),b=det(dir,P[v[h]]-P[u[h]]);
   side[e]=b?-sign(b):sign(a);
   assert(side[e]);
   if(b)ev.push_back({b>0?-a:a,b>0?b:-b,e});
  }
  sort(ev.begin(),ev.end());
  for(int s:{-1,1}){
   if(s==1)for(auto t:ev)side[t.edge]*=-1;
   side[h]=s;
   fill(visible.begin(),visible.end(),0);
   for(int e=0;e<m;e++)for(auto [a,b]:by[e])if(side[e]!=b)visible[a]++;

   int val=0;
   for(int i=0;i<T;i++)if(visible[i]==1){
    val++;

   }
   auto tab=[&](){
    intervals++;
    best=min(best,val);
    record(side,val);
   };
   tab();
   int pos=0;
   while(pos<(int)ev.size()){
    int start=pos;
    do{
     int e=ev[pos++].edge;
     side[e]*=-1;
     for(auto [a,b]:by[e]){
      int t=visible[a];visible[a]+=side[e]==b?-1:1;
      int inc=(visible[a]==1)-(t==1);
      val+=inc;
     }
    }while(pos<(int)ev.size()&&!(ev[start]<ev[pos]));
    tab();
   }
  }
 }
 cout<<"intervals "<<intervals<<" best "<<best<<endl;
 assert(best==1 && intervals==434496);
 maincheck();
}
