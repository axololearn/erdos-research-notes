// c++ -std=c++17 -O2 experiments/84/directas.cpp -o directas && ./directas
// One representative chord per present odd length suffices to detect a possible hole.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>

using namespace std;
struct Scan {
  int n,m;
  unsigned mask;
  vector<unsigned> g,hole,fan;
  unsigned long long tried=0,valid=0;
  explicit Scan(int N):n(N),m((N-1)/2),g(n),hole(1u<<(m-1)),fan(hole) {
    for (int i=0;i<n;++i) edge(i,(i+1)%n);
  }
  void edge(int a, int b) {
    g[a]^=1u<<b;
    g[b]^=1u<<a;
  }
  void walk(int root,int x,unsigned used,int len) {
    if (len>=3 && (g[x]>>root&1)) mask|=1u<<len;
    unsigned avail=g[x]&~used&(~0u<<(root+1));
    for (;avail;avail&=avail-1) {
      int y=__builtin_ctz(avail);
      walk(root,y,used|(1u<<y),len+1);
    }
  }
  void calc(int i,unsigned Y,bool isfan) {
    if (i<m) {
      calc(i+1,Y,isfan);
      for (int a=0;a<n;++a) {
        int b=(a+2*i)%n;
        edge(a,b);
        calc(i+1,Y|(1u<<(i-1)),isfan&&a==0);
        edge(a,b);
        if (Y==0) break; // rotate to place first chord
      }
      return;
    }
    ++tried;
    mask=0;
    for (int s=0;s<n;++s) walk(s,s,1u<<s,1);
    unsigned Z=0,E=0;
    for (int j=1;j<m;++j) {
      if (mask>>(2*j+1)&1) Z|=1u<<(j-1);
      if (!(mask>>(2*j+2)&1)) E|=1u<<(j-1);
    }
    assert((Y&Z)==Y && (mask>>n&1));
    if (isfan) {
      assert(Z==Y);
      fan[Y]=E;
    }
    if (Z!=Y) return;
    ++valid;
    hole[Y]|=E;
  }
  void run() {
    calc(1,0,true);
    cout<<n<<" "<<tried<<" "<<valid<<" "<<hole.size();
    int more=0;
    for (unsigned i=0;i<hole.size();++i) if (hole[i]!=fan[i]) ++more;
    cout<<" "<<more;
    for (int j=1;j<m;++j) {
      int x=0;
      for (unsigned h:hole) x+=(h>>(j-1))&1;
      cout<<" "<<x;
    }
    cout<<endl;
  }
};
int main() {
  for (int n=5;n<=15;n+=2) Scan(n).run();
}
