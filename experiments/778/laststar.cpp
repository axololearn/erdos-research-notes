// c++ -O3 -std=c++17 laststar.cpp -o /tmp/laststar && /tmp/laststar
// Explore partial K_(n+1) games with a completely free star and a fixed,
// arbitrarily coloured K_n. Count labelled graphs with nondecreasing degrees.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
struct Search {
  const int n, full;
  int adj[10]{}, size[512]{};
  int red[512]{}, blue[512]{};
  int mark[1<<18]{}, serial=0;
  bool value[1<<18]{};
  long long graphs=0, ties=0, both=0;
  Search(int order) : n(order), full((1<<order)-1){
    for (int x=1;x<=full;x++) size[x]=1+size[x&(x-1)];
  }
  // Own and other are maximum clique sizes on the subset indexed by the mask.
  bool force(int a, int b, const int* own, const int* other) {
    int k=own[full];
    if(own[a]==k && other[full^a]<k) return true;
    if(own[full^b]<k || other[b]==k) return false;
    const int key=(a<<n)|b;
    if(mark[key]==serial) return value[key];
    mark[key]=serial;
    bool turn=size[a]==size[b];
    for(int left=full^a^b;left;left&=left-1){
      int x=left&-left;
      bool ok=turn ? force(a|x,b,own,other) : force(a,b|x,own,other);
      if(ok==turn) return value[key]=turn;
    }
    return value[key]=!turn;
  }
  void inspect(){
    graphs++;
    for(int m=1;m<=full;m++){
      int v=__builtin_ctz((unsigned)m), t=m&(m-1);
      red[m]=max(red[t],1+red[t&adj[v]]);
      blue[m]=max(blue[t],1+blue[t&~adj[v]]);
    }
    if(red[full]!=blue[full]) return;
    ties++; serial++;
    if(!force(0,0,red,blue)) return;
    serial++;
    if(!force(0,0,blue,red)) return;
    both++;
    if(both==1){
      cout<<"witness k="<<red[full]<<" rows";
      for(int i=0;i<n;i++)cout<<' '<<adj[i];
      cout<<'\n';
    }
  }
  void row(int i,int previous){
    if(i==n){inspect();return;}
    const int freebits=full^((1<<(i+1))-1);
    for(int mask=freebits;;mask=(mask-1)&freebits){
      const int d=size[mask]+size[adj[i]];
      if(d>=previous){
        adj[i]^=mask;
        for(int t=mask;t;t&=t-1) adj[__builtin_ctz((unsigned)t)]^=1<<i;
        row(i+1,d);
        for(int t=mask;t;t&=t-1) adj[__builtin_ctz((unsigned)t)]^=1<<i;
        adj[i]^=mask;
      }
      if(!mask)break;
    }
  }
};
int main(){
  for(int n=2;n<=8;n++){
    Search s(n);
    s.row(0,0);
    cout<<n<<" graphs="<<s.graphs<<" ties="<<s.ties<<" both="<<s.both<<endl;
  }
  // 0 = x, 1..2 and 3..4 = R1,R2, 5..6 and 7..8 = B1,B2.
  Search s(9);
  for(int i=0;i<9;i++) for(int j=i+1;j<9;j++){
    int a=(i-1)/2,b=(j-1)/2;
    bool red=i==0 ? j<=4 : b<2 ? a!=b : a>=2 ? a==b : a==b-2;
    if(red){s.adj[i]|=1<<j; s.adj[j]|=1<<i;}
  }
  s.inspect();
  assert(s.both==1);
}
