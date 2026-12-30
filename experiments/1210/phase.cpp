// Finite checks of the centered harmonic sums over all translations of a primorial.
// Long double is diagnostic only. f(t) means gcd(t,P)=1.
#include <cmath>
#include <algorithm>
#include <vector>
#include <iostream>
using namespace std;
long double negpsi(long double x){
    long double s=-0.577215664901532860606512090082402431L;
    while(x<20){s+=1/x;x++;}
    long double y=1/(x*x);
    return s-logl(x)+0.5L/x+y*(1.L/12+y*(-1.L/120+y*(1.L/252+y*(-1.L/240+y/132))));
}
int main(){
    int P=1;
    vector<int> d{1};
    for(int p:{2,3,5,7,11,13,17}){
        P*=p;
        for(int j=d.size()-1;j>=0;--j)d.push_back(-p*d[j]);
        vector<long double> a(P);
        for(int D:d){
            int z=abs(D);
            for(int b=0;b<z;++b){
                long double v=(negpsi(1-(long double)b/z)-logl(z))/D;
                for(int j=b;j<P;j+=z)a[j]+=v;
            }
        }
        auto b=min_element(a.begin(),a.end());
        cout<<p<<" "<<P<<" "<<b-a.begin()<<" "<<(double)*b<<" "<<(double)a[1]<<" "<< (double)a[0]<<" "<<(double)(a[0]-*b)<<"\n";
    }
}
