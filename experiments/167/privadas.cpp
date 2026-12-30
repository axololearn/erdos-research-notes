// For each graph6 from geng, enumerate all minimum edge covers of its
// triangles. Test the strength of the subfamily of private triangles.
// Input orders 3..11. No automorphism pruning, no solver.
#include <cassert>
#include <iostream>
#include <string>
#include <vector>
#include <cstdint>
#include <algorithm>
using namespace std;
using M=uint64_t;
int card(M x){return __builtin_popcountll(x);}
M bit(M x){return x&-x;}
int fst(M x){return __builtin_ctzll(x);}
M e(int a,int b){if(a<b)swap(a,b);return M(1)<<(a*(a-1)/2+b);}
vector<M> orig,pages;
bool cover(M removed,int k,const vector<M>& ts){
 if(k<0)return false;
 M t=0;
 for(M x:ts)if(!(x&removed)){t=x;break;}
 if(!t)return true;
 if(!k)return false;
 for(M q=t;q;q-=bit(q))if(cover(removed|bit(q),k-1,ts))return true;
 return false;
}
bool packing(unsigned start,M used,int k){
 if(k==0)return true;
 if(pages.size()<start+k)return false;
 for(unsigned i=start;i<pages.size();i++)
   if(!(pages[i]&used)&&packing(i+1,used|pages[i],k-1))return true;
 return false;
}
bool tight,half,every,allow_double;
M bad;
long long ways;
void visit(M chosen,M banned,int left){
 M t=0;
 for(M x:orig)if(!(x&chosen)){t=x;break;}
 if(!t){
  assert(left==0);ways++;
  pages.clear();
  for(M x:orig)if(card(x&chosen)==1 || (allow_double && card(x&chosen)==2))pages.push_back(x);
  int k=card(chosen);
  if(!tight&&!cover(0,k-1,pages))tight=true;
  if(packing(0,0,(k+1)/2))half=true;
  else every=false,bad=chosen;
  return;
 }
 if(left==0)return;
 for(M q=t&~banned;q;q-=bit(q)){
   visit(chosen|bit(q),banned,left-1);
   banned|=bit(q);
 }
}
int main(int argc,char **){
 allow_double=argc>1;
 long ng=0,nt=0,nh=0,ne=0; string line;
 while(cin>>line){
  int n=line[0]-63;assert(3<=n&&n<=11);M g=0;int j=0;
  for(int a=1;a<n;a++)for(int b=0;b<a;b++,j++)
   if(((line[1+j/6]-63)>>(5-j%6))&1)g|=e(a,b);
  orig.clear();
  for(int a=2;a<n;a++)for(int b=1;b<a;b++)for(int c=0;c<b;c++){
    M t=e(a,b)|e(a,c)|e(b,c);
    if((t&g)==t)orig.push_back(t);
  }
  int k=0;while(!cover(0,k,orig))k++;
  ways=0;tight=half=false;every=true;bad=0;
  visit(0,0,k);assert(ways>0);
  if(!tight&&!nt++)cout<<"no-preservation "<<line<<" "<<k<<" "<<ways<<"\n";
  if(!half&&!nh++)cout<<"no-half "<<line<<" "<<k<<" "<<ways<<"\n";
  if(!every&&!ne++)cout<<"bad-cover "<<line<<" "<<k<<" "<<ways<<" "<<bad<<"\n";
  ng++;
 }
 cout<<"graphs "<<ng<<" no-preservation "<<nt<<" no-half "<<nh<<" bad-cover "<<ne<<"\n";
}
