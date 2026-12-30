// Second check of 42 prefixes. Build the three subsequences one digit at a time.
// Every key records the coefficient and constant term of an actual block.
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
namespace {
using namespace std;
constexpr int height=42;
constexpr int D[]={3,4,6};
constexpr int weight[]={1,2,1};
constexpr int coeff=36*height;
constexpr int width=6*height;
constexpr int maxsum=width*(width-1)/2;
uint8_t tab[coeff+1][maxsum+1];
int xs[3][width], len[3];
uint64_t countAt[height+1];
int layer[13], coordinate[13], up[13];

bool insert(int a,int x) {
    int &n=len[a];
    xs[a][n]=x;
    int s=0;
    for(int j=n;j>=0;--j) {
        s+=xs[a][j];
        int r=D[a]*(n-j+1);
        if(tab[r][s]) {
            for(int k=j+1;k<=n;++k) {
                s-=xs[a][k-1]; tab[D[a]*(n-k+1)][s]=0;
            }
            return false;
        }
        tab[r][s]=1;
    }
    ++n;
    return true;
}

void undo(int a) {
    int s=0;
    --len[a];
    for(int i=len[a];i>=0;--i) {
        s+=xs[a][i];
        tab[D[a]*(len[a]-i+1)][s]=0;
    }
}

void extend(int t,int i,int score) {
    if(i==13) {
        if (10*score <= 121*(t+1)) return;
        if (++countAt[t+1]==0) throw overflow_error("count");
        if (t+1<height) extend(t+1,0,score);
        return;
    }
    if (10*(score+up[i])<=121*(t+1))return;
    int a=layer[i];
    if (insert(a,t*D[a]+coordinate[i])) {
        extend(t,i+1,score+weight[a]);
        undo(a);
    }
    extend(t,i+1,score);
}
}
int main(){
    int r=0;
    for(int u=0;u<12;++u)
        for(int a : {1,0,2}) if(u*D[a]%12==0) {
            layer[r]=a;
            coordinate[r]=u*D[a]/12;
            ++r;
        }
    if(r!=13) return 1;
    for(int i=12;i>=0;--i)up[i]=weight[layer[i]]+(i==12?0:up[i+1]);
    countAt[0]=1;
    extend(0,0,0);
    for(int i=0;i<=height;++i)std::cout<<i<<" "<<countAt[i]<<"\n";
    return countAt[height]!=0;
}
