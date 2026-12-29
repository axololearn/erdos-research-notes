#include <cassert>
#include <iostream>
#include <bit>
#include <vector>
#include <map>
#include <algorithm>
#include <numeric>

int main(){
 int n,rank=0;
 std::map<std::pair<int,int>,int> table;
 while(std::cin>>n){
   std::vector<int> g(n);
   for(auto &x:g)std::cin>>x;
   std::vector<int> edges(1<<n);
   for(int s=1;s<(1<<n);++s){
     int i=__builtin_ctz(s);
     edges[s]=edges[s&(s-1)] + __builtin_popcount(s&g[i]);
   }
   int bestnum=edges.back(),bestden=1;
   int all=(1<<n)-1;
   int choice=0, donate=0;
   for(int s=0;s<=all;++s){
     int a=edges[s],b=edges[all^s];
     if(a>b || a*bestden>=bestnum)continue;
     for(int x=all^s;x;x&=x-1){
       int j=__builtin_ctz(x), d=__builtin_popcount(g[j]);
       int y=std::min(b-a,d);
       int num=std::max(a*d+y*__builtin_popcount(s&g[j]),b*d-y*__builtin_popcount((all^s)&g[j]));
       if(num*bestden<bestnum*d){bestnum=num;bestden=d;choice=s;donate=j;}
     }
   }
   auto c=std::gcd(bestnum,bestden);
   bestnum/=c;bestden/=c;
   bool bad=50*bestnum>n*n*bestden;
   ++table[{n,bad}];
   std::cout<<rank++<<" "<<n<<" "<<bestnum<<" "<<bestden<<" "<<double(bestnum)/bestden<<" "<<choice<<" "<<donate<<" "<<bad<<"\n";
 }
 for(auto [k,v]:table)std::cerr<<k.first<<" "<<k.second<<" "<<v<<'\n';
}
