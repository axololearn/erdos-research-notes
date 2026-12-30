// Explicit integer search by moving several heights in each transition.
// Reuse the incremental parity masks, but accept only actual coordinates.
#define GEOMETRY
#include "flip.cpp"
using L=long long;
constexpr L bound=1LL<<61;
L x[n],y[n],start_y[n];
vector<int> touched;
int score,dist;
void toggle(int i){
 for(const auto&q:sides[i])for(int j=0;j<4;j++)allowed[q.t[j]]^=bit(q.p[j]);
 dist+=(signs[i]==init[i]?1:-1);signs[i]=!signs[i];
}
void change(int i){
 score+=count(i,true)-count(i,false);toggle(i);touched.push_back(i);
}
I orientation(int a,int b,int c){
 return I(x[b]-x[a])*(y[c]-y[a])-I(x[c]-x[a])*(y[b]-y[a]);
}
mt19937 randomSource;
int pick(int m){return randomSource()%m;}
bool moveOne(int i){
 int side=pick(2)?1:-1;
 struct Event{double d;int id;};
 Event event[n*n];int ne=0;
 for(int j=0;j<n;j++)if(j!=i)for(int k=j+1;k<n;k++)if(k!=i){
  I h=-side*orientation(j,k,i);
  if(h>0)event[ne++]={double(h)/double(x[k]-x[j]),id[i][j][k]};
 }
 if(!ne)return false;
 int r=pick(10);
 int jump=r<5?0:r<8?1+pick(4):pick(20);
 jump=min(jump,ne-1);
 nth_element(event,event+jump,event+ne,[](Event a,Event b){return a.d<b.d;});
 double target=event[jump].d;
 double next=target*2;
 for(int j=jump+1;j<ne;j++)next=min(next,event[j].d);
 if(pick(6)==0&&jump==0)target=target*(pick(1000)+1)/1001;
 else target+=(next-target)*(pick(1000)+1)/1001;
 if(target>=bound)return false;
 L delta=max(1LL,L(ceil(target)));
 L candidate=y[i]+side*delta;
 if(abs(candidate)>bound)return false;
 int changed[n*n],nx=0;
 y[i]=candidate;
 for(int j=0;j<ne;j++){
  int e=event[j].id;auto [a,b,c]=tri[e];I d=orientation(a,b,c);
  if(!d)return false;
  if(signs[e]!=(d>0))changed[nx++]=e;
 }
 if(nx>45)return false;
 for(int k=0;k<nx;k++)change(changed[k]);
 return true;
}
void verify(){
 for(int i=0;i<m;i++){
  auto [a,b,c]=tri[i];I d=orientation(a,b,c);
  assert(d&&signs[i]==(d>0));
 }
 rebuild();assert(full()==score);
}
int main(int argc,char**argv){
 int rounds=argc>1?atoi(argv[1]):10,steps=argc>2?atoi(argv[2]):100000;
 randomSource.seed(argc>3?atoi(argv[3]):107);
 load();
 for(int i=0;i<n;i++){
  assert(abs(p[i].first)<(1LL<<56)&&abs(p[i].second)<(1LL<<55));
  x[i]=p[i].first;start_y[i]=p[i].second*64;
 }
 for(int r=0;r<rounds;r++){
  copy(init,init+m,signs);copy(start_y,start_y+n,y);
  rebuild();score=full();dist=0;
  int far=-1,low=score,accepted=0;
  for(int j=0;j<steps;j++){
   double temp=.025+(.35+.7*(r%8))*(1.-double(j%(steps/4))/(steps/4));
   L old[n];copy(y,y+n,old);
   int ns=score;touched.clear();
   bool ok=true;
   int batch=pick(3)?1:2+pick(5);
   for(int h=0;h<batch&&ok;h++)ok=moveOne(pick(n));
   if(!ok||score>ns && exp(-(score-ns)/temp)<(1.+randomSource())/4294967297.){
    copy(old,old+n,y);score=ns;
    for(int t:touched)toggle(t);
   }else accepted++;
   if(score<low||score==1&&dist>far){
    low=min(low,score);far=dist;
    verify();
    cout<<r<<" "<<j<<" "<<score<<" "<<dist;
    for(L yy:y)cout<<' '<<yy;
    cout<<endl;
   }
   if(!score)return 0;
  }
  verify();cerr<<r<<" low "<<low<<" score "<<score<<" distance "<<dist<<" far "<<far<<" accept "<<accepted<<endl;
 }
}
