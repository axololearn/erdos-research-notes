// Lower bounds on the number of odd neighbors which cannot be paid for
// by paths ending at a pure upper. The relaxation ignores all conflicts.
#include <algorithm>
#include <cstdlib>
#include <iostream>
#include <queue>
#include <vector>
using namespace std;
int main(int argc,char**argv) {
  const int n=argc>1?atoi(argv[1]):1000000;
  const int t=argc>2?atoi(argv[2]):2;
  if (n<1 || n>80000000 || t<2 || t>1000) return 1;
  vector<int> first(n+1);
  for (int p=3; p<=n; p+=2)
    if (!first[p]) for (int k=p;k<=n;k+=2*p) if(!first[k]) first[k]=p;
  auto pure=[&](int u) {return u>=t && u/first[u]<t;};
  vector<int> head(n+1,-1),to,link;
  auto join=[&](int l,int r){
    to.push_back(r); link.push_back(head[l]);head[l]=(int)to.size()-1;
  };
  vector<bool> paid(n+1);
  queue<int> todo;
  auto visit=[&](int a) { if(!paid[a]) {paid[a]=true;todo.push(a);} };
  for(int y=2;y<=n;y+=2) {
    int u=y/(y&-y);
    if(!pure(u)) continue;
    int l=y-u,r=y+u;
    if (r>n) visit(l);
    else {join(l,r);join(r,l);}
  }
  while(!todo.empty()){
    int z=todo.front();todo.pop();
    for(int j=head[z];j!=-1;j=link[j])visit(to[j]);
  }
  vector<int> cost(n/2+1),row(n/2+1);
  for(int d=t|1;d<=n/2;d+=2) {
    for(int y=2*d;y<=n;y+=2*d) {
      if(!paid[y-d]) {++cost[y/2];row[y/2]=y-d;}
      if(y+d<=n&&!paid[y+d]) {++cost[y/2];row[y/2]=y+d;}
    }
  }
  int cnt[4]={},examples=0,repeated=0;
  fill(head.begin(),head.end(),0);
  for(int y=2;y<=n;y+=2) {
    int u=y/(y&-y);
    if (u<t || pure(u)) continue;
    int c=cost[y/2];
    ++cnt[min(3,c)];
    if(c==1) repeated+=(head[row[y/2]]++>0);
    if(c<=1 && examples<8){
      cout<<" y="<<y<<" u="<<u<<" missing="<<row[y/2];
      ++examples;
    }
  }
  cout<<"\nN="<<n<<" t="<<t<<" histogram0123+";
  for(int val:cnt)cout<<" "<<val;
  cout<<" repeats="<<repeated<<"\n";
}
