#include <algorithm>
#include <iostream>
#include <cstdlib>
#include <vector>
int main(int argc, char** argv) {
    const int N=argc>1 ? std::atoi(argv[1]) : 10000000;
    if(N<3 || N>50000000) return 1;
    std::vector<int> x,y;
    x.reserve(N/2+1);y.reserve(N/2+1);
    for(int i=N%2;i<=N;i+=2) x.push_back(i);
    for(int k=N+1;k<=1000000000;k++){
        int n=int(x.size());
        if(n==1){
            int u=x.front();
            std::cout<<"all met by "<<k-1<<" u "<<u<<std::endl;
            bool choice=false;
            for(;k<=1000000000;k++){
                if(!u){std::cout<<"zero "<<k-1<<std::endl;choice=true;}
                if(u==1 && choice){
                    std::cout<<"exit "<<k<<std::endl;
                    return 0;
                }
                u=std::abs(2*u-k);
            }
            return 1;
        }
        int r=int(std::lower_bound(x.begin(),x.end(),(k+1)/2)-x.begin());
        int l=r-1;
        y.clear();
        while(l>=0 || r<n) {
            int a=l>=0?k-2*x[l]:k+1;
            int b=r<n?2*x[r]-k:k+1;
            y.push_back(std::min(a,b));
            if(a<=b)--l;
            if(b<=a)++r;
        }
        x.swap(y);
        int d=k-N;
        if((d&(d-1))==0) std::cout<<d<<" "<<x.size()<<std::endl;
    }
    return 2;
}
