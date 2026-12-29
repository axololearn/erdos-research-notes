#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
using namespace std;
int n, P[11], f, S[2048], R[2048], cov[2049], cnt[11], chosen[11];
int basis[2048];
unsigned long long nT, nC, nQ, top, nodes;
const unsigned long long scale=1000000000;
unsigned long long cost[26];
inline int pc(int x){return __builtin_popcount(x);}
inline int first(int b){return __builtin_ctz(b);}
// Consider nondecreasing multisets of column types. sat marks full rows.
void dfs(int l,int k,int sat,int covered) {
    nodes++;
    if(k>=n && covered==f) {
        ++nQ;
        // Compute the loss separately for each occupied red position.
        unsigned long long total=0;
        for(int i=0;i<k;i++){
            int t=chosen[i];
            int lost[11]={0};
            for(int j=0;j<k;j++) if(i!=j){
                int common=S[t]&S[chosen[j]];
                int w=pc(common)-1;
                for(int h=common&R[t];h;h&=h-1) lost[first(h)]+=w;
            }
            for(int h=R[t];h;h&=h-1) total+=cost[lost[first(h)]];
        }
        if(total>top){
            top=total;
        }
    }
    if(k==11)return;
    for(int j=l;j<(int)nC;j++){
        if((covered|cov[j])!=f)break;
        if(S[j]&sat)continue;
        int mask=sat;
        for(int h=S[j];h;h&=h-1) if (++cnt[first(h)]==6)mask|=h&-h;
        chosen[k]=j;
        dfs(j,k+1,mask,covered|R[j]);
        for(int h=S[j];h;h&=h-1) --cnt[first(h)];
    }
}
int main(int argc,char**argv){
    assert(argc==2);
    n=stoi(argv[1]);assert(n>=1&&n<=11);f=(1<<n)-1;
    // Round upwards in units of 10^(-9). Conflict degrees below 45 are ignored.
    for(int l=0;l<=25;l++) cost[l]=l>15?0:(180*scale+61*(20+3*l)-1)/(61*(20+3*l));
    string s;
    while(getline(cin,s)){
        nT++;assert((int)s.size()==n*(n-1)/2);
        for(int i=0;i<n;i++)P[i]=1<<i;
        int z=0;
        for(int i=0;i<n;i++) for(int j=i+1;j<n;j++)
            if(s[z++]=='1')P[i]|=1<<j;else P[j]|=1<<i;
        for(int i=0;i<n;i++)assert(pc(P[i])<=6);
        // P[i] is the closed out-neighbourhood. For an owner set h,
        // basis[h] is the union of P[i] over its members.
        nC=0;
        for(int h=1;h<=f;h++){
            basis[h]=basis[h&(h-1)]|P[first(h)];
            if(pc(basis[h])>6)continue;
            int owners=0;
            for(int j=0;j<n;j++)if((P[j]&~basis[h])==0)owners|=1<<j;
            if(owners==h){S[nC]=basis[h];R[nC++]=owners;}
        }
        cov[nC]=0;
        for(int i=(int)nC-1;i>=0;i--)cov[i]=cov[i+1]|R[i];
        dfs(0,0,0,0);
    }
    assert(nT>0 && top<2000000000ULL);
    cout<<n<<" "<<nT<<" "<<nodes<<" "<<nQ<<" "<<top<<endl;
}
