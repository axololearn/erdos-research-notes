// Integer or half-integer affine windows. Discovery, requires a SAT solver.
// Args: radius, numerator, denominator, denominator-2 shift, same-sign-only,
// one-sided (0 or 1), max triple rim (0=all). Zero forced first only if shift=0.
#include <algorithm>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <array>
#include <cassert>
using namespace std;
int main(int argc,char**argv) {
 if(argc<4)return 1;
 int N=atoi(argv[1]),P=atoi(argv[2]),Q=atoi(argv[3]),shift=argc>4?atoi(argv[4]):0;
 int same=argc>5?atoi(argv[5]):0,one=argc>6?atoi(argv[6]):0,rim=argc>7?atoi(argv[7]):0;
 int K=one?N+1:2*N+1-shift;
 int truev=100000000;
 vector<int> val,absv;
 for(int i=one?0:-N;i<=(one?N:N-shift);++i) {
    val.push_back(i*2+shift);
    absv.push_back(abs(val.back()));
 }
 vector<vector<int>> ord(K,vector<int>(K,0));
 int num=0;
 for(int i=0;i<K;++i)for(int j=i+1;j<K;++j) {
    int s=0;
    if(!same || val[i]*val[j]>=0) {
      if(absv[i]*P<absv[j]*Q)s=truev;
      if(absv[j]*P<absv[i]*Q)s=-truev;
    }
    if(!one&&val[i]==-(shift?1:2)&&val[j]==-val[i])s=truev;
    if(s==0)s=++num;
    ord[i][j]=s; ord[j][i]=-s;
 }
 vector<array<int,3>> cnf;
 auto add=[&](int a,int b,int c) {
    if(a==truev||b==truev||c==truev)return;
    if(a==-truev)swap(a,c);
    if(b==-truev)swap(b,c);
    if(a==-truev)swap(a,b);
    cnf.push_back({a==-truev?0:a,b==-truev?0:b,c==-truev?0:c});
 };
 for(int i=0;i<K;++i)for(int j=i+1;j<K;++j) {
    int k=2*j-i,l=3*j-2*i;
    if(l>=K)break;
    add(ord[j][i],ord[k][j],ord[l][k]);
    add(ord[i][j],ord[j][k],ord[k][l]);
 }
 for(int i=0;i<K;++i)for(int j=i+1;j<K;++j)for(int k=j+1;k<K;++k) {
    if(rim&&min({absv[i],absv[j],absv[k]})>2*rim)continue;
    add(ord[i][j],ord[j][k],ord[k][i]);
    add(ord[j][i],ord[k][j],ord[i][k]);
 }
 printf("p cnf %d %lu\n",num,cnf.size());
 for(auto c:cnf){
    for(int v:c)if(v)printf("%d ",v);
    puts("0");
 }
 return 0;
}
