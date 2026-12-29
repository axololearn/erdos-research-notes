// Juego auxiliar: formar un K4, sin comparar cliques finales. C++17.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
using U=uint64_t;
int n,m;
FILE* trace;
long long nodes=0,hits=0,limit;
U bits[11][11];
vector<U> cliques;
constexpr int B=22;
struct Entry{U r,b; int value;};
vector<Entry> table(1<<B);
inline int sizeBits(U w){return __builtin_popcountll(w);}
inline int idx(U w){return __builtin_ctzll(w);}
inline U low(U w){return w&(-w);}
int ends[64][2];
void relabel(U &r,U &b){
 int wt[12]={},ord[12];U score[12]={};
 for(int i=0;i<n;i++)ord[i]=i;
 for(U w=r|b;w;w&=w-1){int *e=ends[idx(w)],v=w&(-w)&r?16:1;wt[e[0]]+=v;wt[e[1]]+=v;}
 for(U w=r|b;w;w&=w-1){
  int *e=ends[idx(w)];U mul=(low(w)&r)?4198991:1;
  score[e[0]]+=wt[e[1]]*mul;score[e[1]]+=wt[e[0]]*mul;
 }
 for(int i=0;i<n;i++)score[i]+=(U)wt[i]<<44;
 sort(ord,ord+n,[&](int a,int b){return score[a]!=score[b]?score[a]>score[b]:a<b;});
 int inv[12];for(int i=0;i<n;i++)inv[ord[i]]=i;
 U rr=0,bb=0;
 for(U w=r|b;w;w&=w-1){int *e=ends[idx(w)];(low(w)&r ? rr:bb)|=bits[inv[e[0]]][inv[e[1]]];}
 r=rr;b=bb;
}
int solve(U r,U b,bool alice){
 if(++nodes>limit){printf("inacabado %lld nodos, %lld aciertos\n",nodes,hits); exit(2);}
 if(sizeBits(r|b)<=14)relabel(r,b);
 U h=(r*0xa1c7587c147cdab5ull)^(b*0xc8ff719723fcba41ull);
 auto &z=table[h>>(64-B)];
 if(z.value&&z.r==r&&z.b==b){++hits;return z.value;}
 U open=0,one=0,twos=0; int sc[64]={},es[64]={},sum=0; int count=0;U twin[64]={};
 for(U t:cliques)if(!(t&b)){
  U x=t&~r; int k=sizeBits(x);
  if(!k)return 1;
  if(k==1){one|=x;if(alice||sizeBits(one)>1)return 1;}
  if(alice&&k==2){if(twos&x){int i=idx(twos&x);if(twin[i]!=x)return 1;}twin[idx(x)]=twin[idx(x&(x-1))]=x;twos|=x;}
  open|=x;++count;sum+=64>>k;
  for(U w=x;w;w&=w-1)sc[idx(w)]+=4096>>(2*k),es[idx(w)]+=64>>k;
 }
 if(sum < (alice?32:64))return -1;
 int qmax=0;for(U w=open;w;w&=w-1)qmax=max(qmax,es[idx(w)]);
 if((alice && sum+qmax<64)||(!alice&&sum-qmax<32))return -1;
 if(one)return solve(r,b|one,true);
 int ans=alice?-1:1,first=-1;
 while(open){
  int x=idx(open);
  for(U w=open&(open-1);w;w&=w-1)if(sc[idx(w)]>sc[x])x=idx(w);
  if(first<0)first=x;
  U e=1ull<<x; open^=e;
  int v=alice?solve(r|e,b,false):solve(r,b|e,true);
  if(v!=ans){ans=v;if(trace&&!alice&&first!=x)fprintf(trace,"%llx %llx %d\n",(unsigned long long)r,(unsigned long long)b,x);break;}
 }
 if(!z.value||sizeBits(z.r|z.b)>=sizeBits(r|b))z={r,b,ans};
 return ans;
}
int main(int argc,char**argv){
 n=argc>1?atoi(argv[1]):9;
 limit=argc>2?atoll(argv[2]):500000000;
 assert(n>=4&&n<=11);
 for(int i=0;i<n;i++)for(int j=0;j<i;j++)ends[m][0]=i,ends[m][1]=j,bits[i][j]=bits[j][i]=1ull<<m++;
 for(int i=0;i<n;i++)for(int j=0;j<i;j++)for(int k=0;k<j;k++)for(int l=0;l<k;l++)
 cliques.push_back(bits[i][j]|bits[i][k]|bits[i][l]|bits[j][k]|bits[j][l]|bits[k][l]);
 if(argc>3){trace=fopen(argv[3],"w");if(!trace)return 3;}
 for(int mode=0;mode<(trace?1:2);mode++){
  fill(table.begin(),table.end(),Entry{});nodes=hits=0;
  int val= mode?solve(0,1,true):solve(1,0,false);
  printf("n=%d inicia %s gana %s nodos=%lld aciertos=%lld\n",n,mode?"Breaker":"Maker",val==1?"Maker":"Breaker",nodes,hits);fflush(stdout);
 }
}
