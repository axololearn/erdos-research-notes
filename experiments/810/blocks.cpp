// Search by normalizing one pair of colours, with specified cycle lengths.
// c++ -std=c++17 -O3 blocks.cpp -o blocks && ./blocks 28
#define BLOCK_SEARCH
#include "signed.cpp"
#include <numeric>
#include <algorithm>

#include <cassert>

int countL,pos[N],len[N],chosen[N][N];
long long steps[N],leaves;
// The first row of each block determines all entries of that block.
struct Entry {int bits; Mask firstrow;};
vector<Entry> options[N][N];
bool getbit(int bits,int g,int k){
    bool b=bits&bit(k%g);
    return b^((g%2==0)&&((k/g)%2));
}
bool initial(int bits,int g){
    for(int r=0;r<g;r++){
        int val=0;
        for(int i=0;i<g;i++)if(getbit(bits,g,i+r))val|=bit(i);
        if(min(val,int(bit(g)-1)^val)<bits)return false;
    }
    return true;
}
void makeblock(int i,int j,int bits){
    int g=gcd(len[i],len[j]);
    for(int x=0;x<len[i];x++)for(int y=0;y<len[j];y++){
        int a=pos[i]+x,b=pos[j]+y;
        if(getbit(bits,g,x+y)){H[a]|=bit(b);H[b]&=~bit(a);}
        else{H[a]&=~bit(b);H[b]|=bit(a);}
    }
}
#ifdef PREFIX_CHECK
#include "prefix.hpp"
#endif
void row(int i);
void extendrow(int i,int j,Mask partial){
    // Earlier rows are all settled. The given prefix of the first row of
    // cycle i must be completable to a vector orthogonal to every earlier row.
    for(int r=0;r<pos[i];r++){
        int dist=pop((H[r]^partial)&(bit(pos[j])-1));
        if(dist>n/2||dist+n-pos[j]<n/2)return;
    }
    if(j==countL){
        // first-row orthogonality with the rest of its own cycle
        int k=len[i];
        for(int x=1;x<k;x++){
            int dist=pop(((partial^H[pos[i]+x])& (bit(pos[i]+k)-1)));
            for(int t=i+1;t<countL;t++){
                int g=gcd(k,len[t]), b=chosen[i][t];
                for(int y=0;y<len[t];y++)dist+=getbit(b,g,y)!=getbit(b,g,x+y);
            }
            if(dist!=n/2)return;
        }
        for(int t=i+1;t<countL;t++)makeblock(i,t,chosen[i][t]);
        // Check every row of this block (the first row tests above suffice).
        for(int a=pos[i];a<pos[j]&&a<pos[i]+k;a++)
            for(int b=0;b<a;b++)if(pop(H[a]^H[b])!=n/2)return;
        row(i+1);
        return;
    }
    for(auto opt:options[i][j]){
        if(i==0&&j>=2&&len[j]==len[j-1]&&opt.bits<chosen[i][j-1])continue;
#ifdef PREFIX_CHECK
        if(redundant(i,j,opt.bits))continue;
#endif
        chosen[i][j]=opt.bits;
        extendrow(i,j+1,partial|opt.firstrow);
    }
}
void row(int i){
    ++steps[i];
#ifdef PREFIX_CHECK
    if(i<countL&&!possible(i))return;
#endif
    if(i==countL){
        ++leaves;
        test();
        return;
    }
    extendrow(i,i+1,H[pos[i]]&(bit(pos[i+1])-1));
}
#ifdef PROJECT_THREES
#include "project.hpp"
#endif
void work(){
    pos[0]=0;
    for(int i=0;i<countL;i++){cout<<len[i]<<" ";pos[i+1]=pos[i]+len[i];}
    cout<<flush;
    H.fill(0);
    for(int i=0;i<countL;i++){
        int h=len[i];
        for(int x=0;x<h;x++)for(int y=0;y<h;y++){
            if(x==y||(x<y&&((y-x)&1))||(x>y&&!((x-y)&1)))H[pos[i]+x]|=bit(pos[i]+y);
        }
        for(int j=i+1;j<countL;j++){
            int g=gcd(len[i],len[j]);
            options[i][j].clear();
            for(int z=0;z<int(bit(g));z++){
                if(i==0&&!initial(z,g))continue;
                Mask w=0;
                for(int y=0;y<len[j];y++)if(getbit(z,g,y))w|=bit(pos[j]+y);
                options[i][j].push_back({z,w});
            }
        }
    }
    #ifdef PROJECT_THREES
    if(n==36&&countL==12&&len[0]==3){
        for(int i=0;i<countL;i++)assert(len[i]==3);
        projected_search();
        return;
    }
#endif
    fill(steps,steps+N,0);
    leaves=yes=0;hist.clear();row(0);
    cout<<"| "<<leaves<<" candidates, "<<yes<<" solutions |";
    for(int i=0;i<=countL;i++)cout<<" "<<steps[i];
    cout<<" |";
    for(auto a:hist)cout<<" "<<a.first<<"="<<a.second;
    cout<<endl;
}
void parts(int left,int mx,int v){
    if(left==0){
        if(len[0]==2)return;
        if(v==1&&countL%4)return;
        work();return;
    }
    for(int j=min(mx,left);j>=2;j--){
        if(v&&v!=(j&-j))continue;
        len[countL++]=j;len[countL++]=j;
        parts(left-j,j,j&-j);countL-=2;
    }
}
int main(int argc,char **argv){
    if(argc<2)return 2;
    n=atoi(argv[1]);if(n<12||n>44||n%4)return 2;
    all=bit(n)-1;
    if(argc>2){
        for(int i=2;i<argc;i++){
            int k=atoi(argv[i]);
            if(k<2||k>12||countL>=n/2)return 2;
            len[countL++]=k;
        }
        if(accumulate(len,len+countL,0)!=n)return 2;
        work();return 0;
    }
    // l < pi*sqrt(n)/2 < 11*sqrt(n)/7.
    int mx=1;
    while(49*(mx+1)*(mx+1)<121*n)++mx;
    parts(n/2,mx,0);
}
