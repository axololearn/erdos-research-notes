// Affinely dissociated septuples and lower bounds after removing whole positions.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
#include <cstdlib>
using namespace std;
using Mask=unsigned long long;
constexpr int Max=45;
array<vector<pair<int,Mask>>,Max> all;
array<int,7> A;
int n,weight;
void gen(int i,Mask m) {
 if(i<7){
  for(int a=i?A[i-1]+1:0;a<=n-7+i;++a){A[i]=a;gen(i+1,m|(1ULL<<a));}
  return;
 }
 int score[7]={};
 int minscore=100000;
 for(int j=0;j<7;j++){
  int p=A[j];score[j]=weight*p;
  for(int z:A)score[j]+=abs(p-z);
  minscore=min(minscore,score[j]);
 }
 if(minscore>84)return;
 bool seen[3*Max]={};
 for(int j=0;j<7;j++)for(int k=0;k<j;k++)for(int l=0;l<k;l++) {
  int s=A[j]+A[k]+A[l];
  if(seen[s])return;
  seen[s]=true;
 }
 for(int j=0;j<7;j++)if(score[j]<=84)all[A[j]].push_back({score[j],m});
}
int main(int argc,char**argv){
 assert(argc==2||argc==3);weight=argc==3?atoi(argv[2]):2;assert(weight==2||weight==4);
 n=atoi(argv[1]);assert(7<=n&&n<=Max);
 gen(0,0);
 for(auto& row:all)sort(row.begin(),row.end());
 int t,b,cost;
 while(cin>>t>>b>>cost){
  assert(0<t&&t<=84&&0<b&&0<cost);
  int best=100000;
  for(int h=0;h<=n&&h*cost<best;h++){
   for(Mask m=(1ULL<<h)-1;m<(1ULL<<n);){
    int val=h*cost;
    for(int i=0;i<n;i++)if(!(m>>i&1)){
     for(auto [a,s]:all[i]){
      if(a>=t)break;
      if(!(m&s)){val+=min(t-a,b);break;}
     }
     if(val>=best)break;
    }
    best=min(best,val);
    if(m==0||best==h*cost)break;
    auto x=m&-m,y=m+x;m=y|(((m^y)/x)>>2);
   }
  }
  cout<<n<<" "<<t<<" "<<b<<" "<<cost<<" "<<best<<endl;
 }
}
