// Enumerate normalized skew Hadamard matrices by splitting equal column
// prefixes, then exact-cover their off-diagonal positions by skewings.
// c++ -std=c++17 -O3 signed.cpp -o signed && ./signed 12
#include <array>
#include <iostream>
#include <cstdlib>
#include <map>
#include <vector>
using namespace std;
using Mask=unsigned long long;
constexpr int N=62;
using Matrix=array<Mask,N>;
using Match=array<int,N>;
int n;
Mask all;
Mask bit(int i){return 1ull<<i;}
int pop(Mask a){return __builtin_popcountll(a);}
int first(Mask a){return __builtin_ctzll(a);}
Matrix H{};
vector<Match> choices;
vector<int> indexCell[N][N],sol;
long long nodes[N+1],tries[N+1],covers[N+1],yes;
map<int,long long> hist;
bool stop;
int signH(int i,int j){return H[i]&bit(j)?1:-1;}

bool cover(int depth,const Matrix &used){
    ++covers[depth];
    if(depth==n-1)return true;
    int r=-1,c=-1;
    size_t lim=choices.size()+1;
    for(int i=0;i<n;i++)for(Mask z=all&~used[i];z;z&=z-1){
        int j=first(z);
        if(indexCell[i][j].size()<lim){
            r=i;c=j;lim=indexCell[i][j].size();
            if(!lim)return false;
        }
    }
    for(int k:indexCell[r][c]){
        Matrix B=used;
        bool ok=true;
        for(int i=0;i<n;i++){
            Mask b=bit(choices[k][i]);
            if(B[i]&b){ok=false;break;}
            B[i]|=b;
        }
        if(!ok)continue;
        sol.push_back(k);
        if(cover(depth+1,B))return true;
        sol.pop_back();
    }
    return false;
}

void assign(int depth,Mask left,const Matrix& avail, Match& cur){
    ++tries[depth];
    if(!left){choices.push_back(cur);return;}
    int r=first(left);
    for(Mask t=left;t;t&=t-1){
        int i=first(t);
        if(pop(avail[i])<pop(avail[r]))r=i;
    }
    left^=bit(r);
    for(Mask z=avail[r];z;z&=z-1){
        int j=first(z);
        cur[r]=j;
        Matrix B=avail;
        bool ok=true;
        for(Mask t=left;t;t&=t-1){
            int u=first(t);
            // The products of signs in rows r,u at the chosen columns
            // must be opposite. A repeated column is automatically excluded.
            Mask different=H[r]^H[u];
            B[u]&=different&bit(j)?~different:different;
            if(!B[u]){ok=false;break;}
        }
        if(ok)assign(depth+1,left,B,cur);
    }
}

void test(){
    choices.clear();
    Matrix used{},avail{};
    for(int i=0;i<n;i++){
        used[i]=bit(i);avail[i]=all^bit(i);
        for(int j=0;j<n;j++)indexCell[i][j].clear();
    }
    Match cur{};
    assign(0,all,avail,cur);
    hist[choices.size()]++;
    if((int)choices.size()<n-1)return;
    for(int k=0;k<(int)choices.size();k++)for(int i=0;i<n;i++)
        indexCell[i][choices[k][i]].push_back(k);
    sol.clear();
    if(!cover(0,used))return;
    if(++yes==1){
        cout<<"witness "<<n<<endl;
        for(int i=0;i<n;i++){
            for(int j=0;j<n;j++)cout<<(signH(i,j)>0?'+':'-');
            cout<<endl;
        }
        for(int k:sol){
            for(int i=0;i<n;i++)cout<<choices[k][i]<<" ";
            cout<<endl;
        }
        cout<<"end"<<endl;
        if(stop)exit(0);
    }
}

// H has + diagonal, negative transpose elsewhere, and first row all +.
// For each unprocessed group of columns having identical entries in all
// earlier rows, choose how many initial ones in the new row. This is a
// simultaneous relabelling of the rows and columns yet to be processed.
void rec(int r);
void segments(int r,int j,Mask row){
    if(j==n){
        for(int i=0;i<r;i++)if(pop(row^H[i])!=n/2)return;
        H[r]=row;
        rec(r+1);
        return;
    }
    int b=j+1;
    for(;b<n;b++){
        bool same=true;
        for(int i=0;i<r;i++)if(signH(i,j)!=signH(i,b)){same=false;break;}
        if(!same)break;
    }
    for(int k=j;k<=b;k++){
        for(int i=0;i<r;i++){
            int diff=pop((row^H[i])&(bit(b)-1));
            if(diff>n/2||diff+n-b<n/2)goto skip;
        }
        segments(r,b,row);
        skip:
        row|=bit(k);
    }
}
void rec(int r){
    ++nodes[r];
    if(r==n){test();return;}
    Mask row=bit(r);
    for(int i=0;i<r;i++)if(!(H[i]&bit(r)))row|=bit(i);
    segments(r,r+1,row);
}
#ifndef BLOCK_SEARCH
int main(int argc,char**argv){
    if(argc<2)return 2;
    n=atoi(argv[1]);if(n<4||n>N||n%4)return 2;
    stop=argc>=3;
    all=bit(n)-1;H[0]=all;
    rec(1);
    cout<<"order "<<n<<" reached "<<nodes[n]<<" feasible "<<yes<<endl;
    for(auto a:hist)cout<<a.first<<" additional permutations: "<<a.second<<endl;
    for(auto v:{nodes,tries,covers}){
        for(int i=0;i<=n;i++)cout<<v[i]<<" ";
        cout<<endl;
    }
}
#endif
