// Coefficients of shifted interval polynomials, modulo a supplied integer.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#ifdef NDEBUG
#error Assertions required
#endif
namespace {
using Word=std::int64_t;
using Wide=__int128_t;
using std::vector;
constexpr int limit=17;
constexpr Word cap=Word(1)<<56;
Word modulus;
struct Neighbour {int rank,item,sign;};
struct Layer {
 int k;
 vector<int> sum,length;
 vector<std::size_t> offset;
 vector<vector<Neighbour>> next;
 vector<Word> weight;

 int size() const {return int(sum.size());}
 Word& at(int r,int u){
  assert(0<=r&&r<size()&&0<=u&&u<length[r]);
  return weight[offset[r]+u];
 }
 static vector<int> subsets(int m,int i){
  vector<int> masks;
  for(int s=0;s<(1<<m);s++)if(__builtin_popcount(s)==i)masks.push_back(s);
  return masks;
 }
 static int total(int s){
  int a=0;
  while(s){a+=__builtin_ctz(s)+1;s&=s-1;}
  return a;
 }
 static vector<int> sorted(int m,int i){
  auto masks=subsets(m,i);
  std::stable_sort(masks.begin(),masks.end(),[](int x,int y){return total(x)>total(y);});
  return masks;
 }
 Layer(int m,int i,int marker):k(i){
  vector<int> rank(1<<m,-1);
  int count=0;
  for(int s:sorted(m,i+1))rank[s]=count++;
  for(int s:sorted(m,i)){
   int sgn=1;
   vector<Neighbour> v;
   for(int j=0;j<m;j++){
    if(s&(1<<j))sgn=-sgn;
    else v.push_back({rank[s|(1<<j)],j+1,sgn});
   }
   sum.push_back(total(s)); next.push_back(v);
  }
  std::size_t cells=0;
  int t=0;
  for(int s:sum){
   while(t<size()&&sum[t]>=s+(marker<=i&&i<m))++t;
   offset.push_back(cells);length.push_back(t);cells+=t;
  }
  weight.resize(cells);
 }
};
Word binom[82][limit+1];
Layer descend(Layer& parent,int m,int marker){
 int i=parent.k-1;
 Layer child(m,i,marker);
 vector<Word> temp(parent.size());
 for(int r=0;r<child.size();r++){
  std::fill(temp.begin(),temp.end(),0);
  for(auto p:child.next[r]){
   assert(p.rank>=0&&p.rank<parent.size());
   for(int v=0;v<parent.length[p.rank];v++)
    temp[v]+=p.sign*parent.at(p.rank,v);
  }
  for(int u=0;u<child.length[r];u++){
   int d=child.sum[u]-child.sum[r]-(marker<=i);
   assert(d>=0);
   Wide acc=0;
   for(auto p:child.next[u]){
    int t=p.item+1-(marker==i+1);
    assert(d+t<82&&p.rank>=0&&p.rank<parent.size());
    acc+=Wide(p.sign)*temp[p.rank]*binom[d+t][t];
   }
   child.at(r,u)=Word(acc%modulus);
  }
 }
 return child;
}
}
int main(int argc,char** argv){
 assert(argc==4);
 int n=std::atoi(argv[1]),k=std::atoi(argv[2]);
 modulus=std::atoll(argv[3]);
 assert(3<=n&&n<=limit&&1<=k&&k<n&&1<modulus&&modulus<=cap);
 for(int i=0;i<82;i++){
  binom[i][0]=1;
  if(i)for(int j=1;j<=limit;j++){
    Word a=binom[i-1][j],b=binom[i-1][j-1];
    assert(Wide(a)+b<(Wide(1)<<57));
    binom[i][j]=a+b;
  }
 }
 int m=n-1;
 Layer top(m,m,k);top.at(0,0)=1;
 while(top.k>k)top=descend(top,m,k);
 for(int j=1;j<=k;j++){
  Layer last=descend(top,m,j);
  while(last.k)last=descend(last,m,j);
  std::printf("%d %d %lld\n",n,j,(long long)-last.at(0,0));
 }
}
