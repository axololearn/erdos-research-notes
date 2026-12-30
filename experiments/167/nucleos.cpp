// Small search for pair-robust graphs optionally without K5 and with two triangles per edge.
// Input: ordinary one-byte-order graph6 on 4..10 vertices (nauty geng).
// No previous graph tally is used. Checking 2*nu-tau>=h requires only
// a packing and a cover. The exact branch is on all triangles through
// a selected edge (or omitting it), resp. one of three edges to delete.
#include <cassert>
#include <iostream>
#include <vector>
#include <algorithm>
#include <string>
#include <cstdint>
using namespace std;
using M = uint64_t;
int num(M q){return __builtin_popcountll(q);}
int bit(M q){return __builtin_ctzll(q);}
M low(M q){return q&-q;}
M ed(int i,int j){if(i<j)swap(i,j);return M(1)<<(i*(i-1)/2+j);}
vector<M> tri, by[45];

int greedy(M g){
 int k=0;
 for(M t:tri)if((t&g)==t)++k,g^=t;
 return k;
}
bool pack(M g,int k){
 if(k<=0)return true;
 if(num(g)<3*k)return false;
 M e=0;int best=100;
 for(M q=g;q;q^=low(q)){
  int d=0;
  for(M t:by[bit(q)])if((t&g)==t)d++;
  if(d<best)best=d,e=low(q);
  if(!best)break;
 }
 for(M t:by[bit(e)])if((t&g)==t&&pack(g^t,k-1))return true;
 return pack(g^e,k);
}
bool cover(M g,int k){
 if(k<0||greedy(g)>k)return false;
 M t=0;int best=0;
 int freq[45]={};
 for(M w:tri)if((w&g)==w)for(M q=w;q;q^=low(q))freq[bit(q)]++;
 for(M w:tri)if((w&g)==w){
  int z=0;
  for(M q=w;q;q^=low(q))z+=freq[bit(q)];
  if(z>best)best=z,t=w;
 }
 if(!t)return true;
 for(M q=t;q;q^=low(q))if(cover(g^low(q),k-1))return true;
 return false;
}
int main(int argc,char**argv){
 int h=argc>1?stoi(argv[1]):2;
 bool k5free=argc<3||string(argv[2])!="all";
 string line;long total=0,core=0,exact=0,check=0,fail=0;
 while(cin>>line){
  total++;int n=line[0]-63; assert(4<=n&&n<=10);
  M g=0,N[10]={};int i=0;
  for(int a=1;a<n;a++)for(int b=0;b<a;b++,i++)
   if((line[1+i/6]-63)>>(5-i%6)&1)
    g|=ed(a,b),N[a]|=1<<b,N[b]|=1<<a;
  bool ok=true;
  for(int a=0;a<n&&ok;a++){
   if(num(N[a])<3)ok=false;
   for(M q=N[a];q&&ok;q^=low(q)){
    M p=N[a]&N[bit(q)];
    if(num(p)<2)ok=false;
    for(M j=p;k5free&&j&&ok;j^=low(j)){
     M u=p&N[bit(j)];
     for(M l=u;l;l^=low(l))if(u&N[bit(l)])ok=false;
    }
   }
  }
  if(!ok)continue;
  core++;tri.clear();for(auto&v:by)v.clear();
  for(int a=0;a<n;a++)for(int b=0;b<a;b++)for(int c=0;c<b;c++){
   M t=ed(a,b)|ed(b,c)|ed(a,c);
   if((t&g)==t){
    tri.push_back(t);
    for(M q=t;q;q^=low(q))by[bit(q)].push_back(t);
   }
  }
  int k=greedy(g);
  int tau=num(g)/2; // random cut
  if(2*k>=tau+h)continue;
  for(int s=0;s<(1<<(n-1));s++){
   int lost=0;
   for(int a=0;a<n;a++)if(s>>a&1)lost+=num(N[a]&~M(s));
   tau=min(tau,num(g)-lost);
  }
  if(2*k>=tau+h)continue;
  exact++;
  while(2*k<tau+h&&pack(g,k+1))k++;
  if(2*k>=tau+h||cover(g,2*k-h))continue;
  check++;
  for(M q=g;q&&ok;q^=low(q)){
   for(M p=q^low(q);p&&ok;p^=low(p))
    if(!pack(g^low(q)^low(p),k))ok=false;
  }
  if(ok){
   fail++;
   if(fail<=20)cout<<line<<" nu "<<k<<" tau> "<<2*k-h<<'\n';
  }
 }
 cout<<"h "<<h<<" total "<<total<<" core "<<core<<" search "<<exact<<" pair "<<check<<" fail "<<fail<<'\n';
}
