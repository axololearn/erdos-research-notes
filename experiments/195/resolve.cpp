// Trace selected resolution chains from a SAT log. Discovery only.
// Independent certificate checking never trusts either CNF indices or SAT hints.
#include <algorithm>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <fstream>
#include <sstream>
#include <vector>
#include <string>
using namespace std;
struct Checker {
 int N,M; vector<int> A,at,len,units,trail,why;
 vector<vector<int>> W,proof;
 vector<signed char> val;
 vector<char> marked;
 int V(int t) const { return val[t+N]; }
 bool give(int t,int k) {
    if(V(t))return V(t)>0;
    val[t+N]=1;val[-t+N]=-1;
    trail.push_back(t);why[abs(t)]=k;
    return true;
 }
 void undo() {
    for(int t:trail)val[t+N]=val[-t+N]=0;
    trail.clear();
 }
 int append(const vector<int>& lits) {
    int k=at.size();at.push_back(A.size());len.push_back(lits.size());
    A.insert(A.end(),lits.begin(),lits.end());
    if(lits.size()>1) {
       W[N+lits[0]].push_back(k);W[N+lits[1]].push_back(k);
    } else if(lits.size()==1)units.push_back(k);
    return k;
 }
 int propagate() {
    for(int k:units) if(!give(A[at[k]],k))return k;
    for(int p=0;p<int(trail.size());++p) {
        int l=-trail[p];
        auto& w=W[l+N];
        for(int i=0;i<int(w.size());) {
            int k=w[i];
            int *c=A.data()+at[k];
            if(c[0]==l)swap(c[0],c[1]);
            assert(c[1]==l);
            if(V(c[0])>0){++i;continue;}
            int j=2;
            while(j<len[k]&&V(c[j])<0)++j;
            if(j<len[k]) {
                swap(c[1],c[j]);W[N+c[1]].push_back(k);
                w[i]=w.back();w.pop_back();
            } else {
                if(!give(c[0],k))return k;
                ++i;
            }
        }
    }
    return -1;
 }
 bool derive(const vector<int>& c) {
    undo();
    for(int l:c)if(!give(-l,-1))return false;
    int bad=propagate();
    if(bad<0)return false;
    vector<int> chain{bad},out;
    auto mark=[&](int k,int pivot){
        for(int i=at[k];i<at[k]+len[k];++i)if(A[i]!=pivot)marked[abs(A[i])]=1;
    };
    mark(bad,0);
    for(auto it=trail.rbegin();it!=trail.rend();++it) {
        int v=abs(*it);
        if(!marked[v])continue;
        marked[v]=0;
        if(why[v]<0)out.push_back(-*it);
        else {chain.push_back(why[v]);mark(why[v],*it);}
    }
    reverse(out.begin(),out.end());
    proof.emplace_back(move(chain));append(out);
    return true;
 }
 void load(const char* path) {
    ifstream in(path);string tmp;
    if(!(in>>tmp>>tmp>>N>>M))abort();
    W.resize(2*N+1);val.resize(2*N+1);why.resize(N+1);marked.resize(N+1);
    at.reserve(M+20000);len.reserve(M+20000);A.reserve(3*M+300000);
    vector<int> c;
    for(int k=0;k<M;++k) {
        c.clear();
        int l;
        while(in>>l && l)c.push_back(l);
        if(c.empty())abort();
        append(c);
    }
 }
 void save(const char* path) {
    int r=at.size();
    vector<int> id(r);id.back()=1;
    for(int i=r-1;i>=M;--i)if(id[i])for(int k:proof[i-M])id[k]=1;
    int init=0,cnt=0;
    ofstream out(path);
    for(int i=0;i<M;++i) if(id[i]) {out<<i<<' ';id[i]=++cnt;}
    out<<'\n';init=cnt;
    long long steps=0;
    for(int i=M;i<r;++i)if(id[i]) {
        for(int k:proof[i-M]){out<<id[k]<<' ';++steps;}
        out<<'\n';id[i]=++cnt;
    }
    cerr<<init<<" initial clauses, "<<cnt-init<<" chains, "<<steps<<" references.\n";
 }
};
int main(int argc,char** argv) {
 if(argc!=4)return 1;
 Checker b;b.load(argv[1]);
 ifstream f(argv[2]);string line;
 vector<int> c;
 int miss=0;
 while(getline(f,line)) {
    if(line.empty()||line[0]=='d'||line[0]=='c')continue;
    istringstream s(line);int t;
    c.clear();while(s>>t && t)c.push_back(t);
    if(!b.derive(c)){if(++miss<=3)cerr<<"not RUP at "<<b.proof.size()<<'\n';continue;}
    if(b.len.back()==0) {
        cerr<<"contradiction after "<<b.proof.size()<<" steps, "<<miss<<" skipped.\n";
        b.save(argv[3]);
        return 0;
    }
 }
 cerr<<"incomplete, "<<miss<<" skipped\n";
 return 2;
}
