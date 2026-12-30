// graph6 on 3..10 vertices, all two-colourings, cut on vertices
// Try to retain the triangle cover number using just crossing triangles.
#include <cassert>
#include <iostream>
#include <vector>
#include <string>
#include <algorithm>
#include <cstdint>
using namespace std;
using M=uint64_t;
M bit(M x){return x&-x;}
int pc(M x){return __builtin_popcountll(x);}
M e(int a,int b){if(a<b)swap(a,b);return M(1)<<(a*(a-1)/2+b);}
bool cover(M removed,int k,const vector<M>&ts){
 if(k<0)return false; M pivot=0,used=removed; int j=0;
 for(M t:ts)if(!(t&used)){
  if(!pivot)pivot=t;
  if(++j>k)return false;
  used|=t;
 }
 if(!pivot)return true;
 for(M w=pivot;w;w-=bit(w))if(cover(removed|bit(w),k-1,ts))return true;
 return false;
}
int main(int argc,char**argv){
 string s;int ng=0,fail=0;
 while(cin>>s){
  int n=s[0]-63;assert(3<=n&&n<=10); M g=0,star[11]={};int j=0;
  for(int a=1;a<n;a++)for(int b=0;b<a;b++,j++)
    if(((s[1+j/6]-63)>>(5-j%6))&1)g|=e(a,b),star[a]|=e(a,b),star[b]|=e(a,b);
  vector<M> tri,pages;
  for(int a=2;a<n;a++)for(int b=1;b<a;b++)for(int c=0;c<b;c++){
    M t=e(a,b)|e(a,c)|e(b,c); if((g&t)==t)tri.push_back(t);
  }
  int k=0;while(!cover(0,k,tri))k++;
  vector<pair<int,M>> cuts;
  for(int i=0;i<(1<<(n-1));i++){
   M m=0;for(int x=i;x;x&=x-1)m^=star[__builtin_ctz(x)];
   int z=0;for(M t:tri)z+=bool(t&m);
   cuts.emplace_back(-z,m);
  }
  sort(cuts.begin(),cuts.end());
  bool ok=false;
  for(auto [unused,m]:cuts){
    pages.clear();for(M t:tri)if(t&m)pages.push_back(t);
    if(!cover(0,k-1,pages)){ok=true;break;}
  }
  if(!ok){fail++;if(fail<=10)cout<<s<<" tau="<<k<<" triangles="<<tri.size()<<endl;}
  ng++;
 }
 cout<<"graphs "<<ng<<" failures "<<fail<<endl;
}
