// A necessary SAT condition for m orbits of order three in general position.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
constexpr int N=39;
int n,O,nt=0;
int t[N][N][N],dp[N][N][N][6];
vector<vector<int>> clauses;
void add(initializer_list<int> a){clauses.emplace_back(a);}
int rot(int i){
 if(i==O)return O;
 return i%3==2?i-2:i+1;
}
void fillt(int a,int b,int c){
 if(t[a][b][c])return;
 int v=++nt;
 for(int k=0;k<3;k++){
  t[a][b][c]=t[b][c][a]=t[c][a][b]=v;
  t[b][a][c]=t[a][c][b]=t[c][b][a]=-v;
  a=rot(a);b=rot(b);c=rot(c);
 }
}
int sign(int i,int j,int k){assert(t[i][j][k]);return t[i][j][k];}
int radius(int i,int j){return sign(O,i,j);}
int prod(int x,int y){
 int u=++nt;
 for(int a:{-1,1})for(int b:{-1,1})add({-a*x,-b*y,a*b*u});
 return u;
}
void transit(int x,int y,int z){
 add({-x,-y,-z});add({x,y,z});
}
void init(){
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<=n;k++)fillt(i,j,k);
 for(int i=0;i<n;i+=3){
  add({sign(i,i+1,i+2)});add({radius(i,i+1)});
  if(i){add({radius(0,i)});add({radius(i,1)});}
 }
 // A ray and its rotations. Comparisons with the centre.
 for(int i=0;i<n;i+=3)for(int j=0;j<n;j++)if(i/3!=j/3){
  add({radius(i,j),radius(i+1,j),radius(i+2,j)});
  add({-radius(i,j),-radius(i+1,j),-radius(i+2,j)});
 }
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)
  for(int a:{-1,1})add({-a*radius(i,j),-a*radius(j,k),-a*radius(k,i),a*sign(i,j,k)});
 // At a root x in the current largest orbit the directions to all
 // remaining points lie in an open semicircle centred on the inward normal.
 for(int x=0;x<n;x+=3){
  for(int i=x+1;i<n;i++)for(int j=i+1;j<n;j++){
   transit(sign(x,i,j),radius(x,j),-radius(x,i));
   for(int k=j+1;k<n;k++)transit(sign(x,i,j),sign(x,j,k),sign(x,k,i));
  }
 }
}
void local(){
 // Reorient every ray toward a common half-plane. Transitivity of normalized
 // angular comparisons at each point including O.
 for(int x=0;x<=n;x+=3){
  int y=x==O?0:O;
  static int v[N][N];
  for(int i=0;i<=n;i++)if(i!=x&&i!=y)
   for(int j=i+1;j<=n;j++)if(j!=x&&j!=y){
    v[i][j]=prod(sign(x,i,j),prod(sign(x,y,i),sign(x,y,j)));
    v[j][i]=-v[i][j];
   }
  for(int i=0;i<=n;i++)if(i!=x&&i!=y)
   for(int j=i+1;j<=n;j++)if(j!=x&&j!=y)
    for(int k=j+1;k<=n;k++)if(k!=x&&k!=y)transit(v[i][j],v[j][k],v[k][i]);
 }
}
int chain(int x,int i,int j,int r){
 if(r==2)return sign(x,i,j);
 assert(r>=3&&r<=5);
 auto &k=dp[x][i][j][r];
 if(!k)k=++nt;
 return k;
}
void forbid(){
 // If i,j are consecutive heads of a convex chain from x with r heads,
 // k extends exactly when j precedes k and i,j,k turn left.
 for(int x=0;x+6<n;x+=3)
  for(int i=x+1;i<n;i++)for(int j=x+1;j<n;j++)if(j!=i)
   for(int k=x+1;k<n;k++)if(k!=i&&k!=j){
    for(int r=2;r<=4;r++)
     add({-chain(x,i,j,r),-sign(x,j,k),-sign(i,j,k),chain(x,j,k,r+1)});
    add({-chain(x,i,j,5),-sign(x,j,k),-sign(i,j,k)});
   }
}
void area(){
 // Oriented area identity in paired orbit triangles.
 for(int i=0;i<n;i+=3)for(int j=i+3;j<n;j+=3){
  int ex[3],ey[3];
  for(int z=0;z<3;z++){
   int a=j+z,b=j+(z+2)%3;
   ex[z]=sign(i,i+1,a);ey[z]=sign(b,a,i);
   add({ex[z],-ey[z]});
   int w=radius(i,a),v=radius(a,i+1);
   add({ex[z],w});add({ex[z],v});
   add({ey[z],w,v});add({-ey[z],-w,-v});
  }
  add({-ey[0],-ey[1],-ey[2]});
  for(int x=0;x<3;x++)for(int y=0;y<3;y++)if(x!=y){
   add({ex[x],ex[y]});add({ex[x],ey[y]});
  }
 }
 // Every translate of one point has centroid O. The determinants on the
 // three antidiagonals of a triple of orbits sum to zero.
 for(int i=0;i<n;i+=3)for(int j=i+3;j<n;j+=3)for(int k=j+3;k<n;k+=3)
  for(int x=0;x<3;x++){
   int a=j+x;
   transit(sign(i,a,k),sign(i,rot(a),k+2),sign(i,rot(rot(a)),k+1));
  }
 for(int i=0;i<n;i+=3)for(int j=i+1;j<n;j++)for(int k=0;k<n;k+=3)if(k/3!=i/3&&k/3!=j/3)
  for(int x:{-1,1})add({-x*radius(i,j),x*sign(i,j,k),x*sign(i,j,k+1),x*sign(i,j,k+2)});
 // Three vertices in a single 120 degree arc cannot repeat convexly.
 for(int i=0;i<n;i+=3)for(int j=0;j<n;j++)if(j/3!=i/3)
  for(int k=0;k<n;k++)if(k/3!=i/3&&k/3!=j/3){
   add({-radius(i,j),-radius(j,i+1),-radius(i,k),-radius(k,i+1),-radius(j,k),
    -sign(i,j,k),-sign(j,k,i+1),-sign(k,i+1,rot(j))});
  }
}
int main(int argc,char**argv){
 n=3*atoi(argv[1]);O=n;assert(n<N);
 init();local();forbid();if(argc>2)area();
 printf("p cnf %d %zu\n",nt,clauses.size());
 for(auto&a:clauses){for(int l:a)printf("%d ",l);puts("0");}
}
