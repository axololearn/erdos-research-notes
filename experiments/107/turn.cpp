// Integer rotational orbits in a triangular lattice with angle 120 degrees.
#define GEOMETRY
#include "flip.cpp"
using L=long long;
struct Point{
 L x,y;
 Point next()const{return {-y,x-y};}
 Point operator-(Point p)const{return {x-p.x,y-p.y};}
 Point operator+(Point p)const{return {x+p.x,y+p.y};}
 Point operator*(L k)const{return {k*x,k*y};}
 I cross(Point p)const{return I(x)*p.y-I(y)*p.x;}
};
static_assert(n%3==0);
constexpr int M=n/3;
Point q[n],save[n];
I area(int j){
 auto [a,b,c]=tri[j];
 return (q[b]-q[a]).cross(q[c]-q[a]);
}
void place(int i,Point a){
 q[i]=a;q[i+1]=a.next();q[i+2]=q[i+1].next();
}
int score;
mt19937 src;
int pick(int k){return src()%k;}
L sym(L k){return L((U(src())<<32|src())%U(2*k+1))-k;}
vector<int> touched[M],undo;
void prepare(){
 for(int i=0;i<n;i++)p.emplace_back(i,i*i);
 load();
 for(int j=0;j<m;j++){
  auto[a,b,c]=tri[j];
  for(int k=0;k<M;k++)if(a/3==k||b/3==k||c/3==k)touched[k].push_back(j);
 }
}
void change(int j){
 for(auto &a:sides[j])for(int h=0;h<4;h++)allowed[a.t[h]]^=bit(a.p[h]);
 signs[j]=!signs[j];
}
void start(){
 fill(allowed,allowed+m,U(0));
 for(int j=0;j<m;j++){I t=area(j);assert(t);signs[j]=(t>0);}
 for(int j=0;j<m;j++)for(auto &a:sides[j])
  if(popcount(unsigned(code(a)))%2==0)for(int h=0;h<4;h++)
   if(a.t[h]==j)allowed[j]|=bit(a.p[h]);
 score=full();
}
void emit(int i,int j){
 int old=score;start();assert(old==score&&score%3==0);
 cout<<i<<' '<<j<<' '<<score;
 for(int k=0;k<n;k+=3)cout<<' '<<q[k].x<<' '<<q[k].y;
 cout<<endl;
}
bool move(int i){
 // Choose a small step spanning several lines of fixed points.
 Point d{sym(1024),sym(1024)};
 double events[n*n];int b=0;
 for(int j=0;j<n;j++)if(j/3!=i/3)for(int k=j+1;k<n;k++)if(k/3!=i/3){
  Point e=q[k]-q[j];
  I x=(q[j]-q[i]).cross(e),y=d.cross(e);
  if(y&&((x>0)==(y>0)))events[b++]=double(x)/double(y);
 }
 if(!b)return false;
 int u=pick(20),z=u<13?0:u<17?1+pick(3):pick(12);
 z=min(z,b-1);
 nth_element(events,events+z,events+b);
 double v=events[z];
 double w=2*v;
 for(int h=z+1;h<b;h++)w=min(w,events[h]);
 if(!z&&!pick(5))v=v*(pick(999)+1)/1000;
 else v+=(w-v)*(pick(999)+1)/1000;
 if(v>(1LL<<47))return false;
 auto a=q[i]+d*L(ceil(v));
 if(abs(a.x)>(1LL<<58)||abs(a.y)>(1LL<<58))return false;
 place(i,a);
 for(int j:touched[i/3]){
  I h=area(j);if(!h)return false;
  if(signs[j]!=(h>0)){
   score+=count(j,true)-count(j,false);change(j);undo.push_back(j);
  }
 }
 return true;
}
int main(int argc,char**argv){
 int nr=atoi(argv[1]),steps=atoi(argv[2]);src.seed(atoi(argv[3]));
 if(argc>4)for(int i=0;i<n;i+=3){Point a;cin>>a.x>>a.y;assert(cin);save[i]=a;}
 prepare();int record=1<<28;
 for(int i=0;i<nr;i++){
  for(int j=0;j<n;j+=3)place(j,argc>4?save[j]:Point{sym(1LL<<48),sym(1LL<<48)});
  start();
  int best=score,accept=0;
  for(int j=0;j<steps;j++){
   Point old[n];copy(q,q+n,old);
   int val=score;undo.clear();
   int batch=pick(5)?1:2+pick(3);
   bool ok=true;
   while(batch--&&ok)ok=move(3*pick(M));
   double temp=(.01+(.4+.3*(i%9))*(1.-double(j%(steps/4))/(steps/4)))*max(3.,val*.004);
   if(!ok || (score>val&&exp(-(score-val)/temp)<(1.+src())/4294967297.)){
    copy(old,old+n,q);score=val;for(int t:undo)change(t);
   }else accept++;
   if(score<best){
    best=score;
    if(best<record||best<54){emit(i,j);record=min(best,record);}
    if(!record)return 0;
   }
  }
  cerr<<i<<" best "<<best<<" final "<<score<<" accepted "<<accept<<endl;
 }
}
