// Search for a single regular orbit of colours and translation-invariant support.
// If the group is cyclic the arguments are n size. Optional third argument "binary"
// uses the elementary abelian group instead. Search only for a witness or exhaustion.
#include <algorithm>
#include <array>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
using namespace std;
using Mask=unsigned long long;
constexpr int MAX=62;
int n,k,d[MAX],x[MAX];
bool binary;
Mask full,D,moves[MAX][MAX];
unsigned long long calls=0,checked=0;
Mask bit(int a){return 1ULL<<a;}
int low(Mask a){return __builtin_ctzll(a);}
int pop(Mask a){return __builtin_popcountll(a);}
int add(int a,int b){return binary?a^b:(a+b)%n;}
int sub(int a,int b){return binary?a^b:(n+a-b)%n;}
Mask shift(Mask a,int s){
    if(!binary)return ((a<<s)&full)|(a>>(n-s));
    Mask b=0;
    for(;a;a&=a-1)b|=bit(low(a)^s);
    return b;
}
using Domains=array<Mask,MAX>;
bool search(Mask remaining,const Domains &f){
    calls++;
    if(!remaining)return true;
    int u=low(remaining);
    for(Mask v=remaining;v;v&=v-1)if(pop(f[low(v)])<pop(f[u]))u=low(v);
    remaining^=bit(u);
    Domains g;
    for(Mask v=f[u];v;v&=v-1){
        x[u]=low(v);
        bool good=true;
        for(Mask z=remaining;z;z&=z-1){
            int j=low(z);
            g[j]=f[j]&shift(moves[u][j],x[u]);
            if(!g[j]){good=false;break;}
        }
        if(good&&search(remaining,g))return true;
    }
    return false;
}
bool normal(){
    // Normalise the support by independent translations of columns and by units.
    if(binary){
        for(int c=0;c<k;c++)if(shift(D,d[c])<D)return false;
        return true;
    }
    for(int s=1;s<n;s++)if(gcd(s,n)==1){
        Mask a=0;for(int i=0;i<k;i++)a|=bit(s*d[i]%n);
        for(int i=0;i<k;i++)if(shift(a,(n-s*d[i]%n)%n)<D)return false;
    }
    return true;
}
bool test(){
    if(!normal())return false;
    checked++;
    // The diagonal pairs are (x_i,x_i+d_i) for the first colour.
    // If x_j-x_i=t, the two other offsets are d_j+t and d_i-t.
    for(int i=0;i<k;i++)for(int j=0;j<k;j++){
        Mask a=0;
        for(int t=0;t<n;t++)
            if(!(D&bit(add(d[j],t)))||!(D&bit(sub(d[i],t))))a|=bit(t);
        moves[i][j]=a;
    }
    Domains f{};x[0]=0;
    for(int i=1;i<k;i++)f[i]=moves[0][i];
    return search(bit(k)-2,f);
}
bool sets(int r,int first){
    if(r==k)return test();
    for(int i=first;i<=n-k+r;i++){
        d[r]=i;D|=bit(i);
        if(sets(r+1,i+1))return true;
        D^=bit(i);
    }
    return false;
}
void run(){
    full=bit(n)-1;D=1;d[0]=0;checked=calls=0;
    bool ok=sets(1,1);
    cout<<n<<" "<<k<<" "<<(ok?"YES":"NO")<<" "<<checked<<" "<<calls;
    if(ok){
        cout<<" | ";
        for(int i=0;i<k;i++)cout<<d[i]<<" ";
        cout<<"| ";
        for(int i=0;i<k;i++)cout<<x[i]<<" ";
    }
    cout<<endl;
}
int main(int argc,char **argv){
    if(argc<3)return 2;
    n=atoi(argv[1]);k=atoi(argv[2]);
    binary=argc>3&&string(argv[3])=="binary";
    if(n<2||n>MAX||k<1||k>n||(binary&&(n&(n-1))))return 2;
    run();
}
