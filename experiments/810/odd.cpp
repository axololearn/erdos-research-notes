// For each (L,m) exhibit a prime p>m and a primitive L-th root z mod p
// such that (1-z-1/z)^2-(m+1) is NOT a square modulo p.
// All entries and multiplications fit into signed long long.
#include <algorithm>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Int = long long;
constexpr int limit=100000, maxPrime=40000000;

Int power(Int a, int k, int p){
    Int v=1;
    for(;k;k/=2){
        if(k%2)v=v*a%p;
        a=a*a%p;
    }
    return v;
}
vector<int> factors(int k){
    vector<int> f;
    for(int r=2;r*r<=k;r++)if(k%r==0){
        f.push_back(r);
        while(k%r==0)k/=r;
    }
    if(k>1)f.push_back(k);
    return f;
}
int root(int L,int p){
    auto f=factors(L);
    for(int g=2;g<p;g++){
        int z=int(power(g,(p-1)/L,p));
        if(power(z,L,p)!=1)continue;
        bool ok=true;
        for(int q:f)if(power(z,L/q,p)==1)ok=false;
        if(ok)return z;
    }
    return 0;
}
int main(){
    vector<bool> prime(maxPrime,true);
    prime[0]=prime[1]=false;
    for(int i=2;i*i<maxPrime;i++)if(prime[i])
        for(int j=i*i;j<maxPrime;j+=i)prime[j]=false;
    Int total=0;
    int high=0, most=0;
    vector<int> remaining;
    vector<unsigned char> square;
    for(int L=5;L<=limit;L+=2){
        remaining.clear();
        for(int m=max(11,L+(3-L%4));m<=limit;m+=4)remaining.push_back(m);
        total+=remaining.size();
        int tried=0;
        for(int p=1+L*((limit+1)/L+1);!remaining.empty()&&p<maxPrime;p+=L){
            if(!prime[p])continue;
            int z=root(L,p);
            if(!z){cerr<<"no primitive root\n";return 1;}
            high=max(high,p);
            tried++;
            square.assign(p,0);
            for(Int j=0;j<=p/2;j++)square[(j*j)%p]=1;
            Int zi=power(z,L-1,p), u=1,v=1;
            for(int t=1; t<=L/2 && !remaining.empty();t++){
                u=u*z%p;v=v*zi%p;
                if(gcd(t,L)!=1)continue;
                Int a=1-u-v;
                int b=int(a*a%p),count=0;
                for(int m:remaining){
                    int r=b-m-1;
                    if(r<0)r+=p;
                    if(square[r])remaining[count++]=m;
                }
                remaining.resize(count);
                if(t>96)break; // unused roots can only save work
            }
        }
        most=max(most,tried);
        if(!remaining.empty()){
            cerr<<"unresolved "<<L<<" "<<remaining.front()<<endl;
            return 1;
        }
        if(L%10000==9999)cout<<"through "<<L<<": "<<total<<" pairs"<<endl;
    }
    cout<<"tested "<<total<<" pairs; largest prime "<<high
        <<"; most primes per length "<<most<<endl;
}
