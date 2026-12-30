// Enumerate choice words at the two zero states, counting terms.
#include <iostream>
int main() {
    constexpr int n=10000000, L=753950542;
    for(int w=0;w<4;w++) {
        int s=n-2,c=0,j=0;
        for(int k=n+1;k<L;k++) {
            if(s==-1) return 1;
            bool take=s>0;
            if(s==0) {
                if(j>=2) return 2;
                take=((w>>j)&1)!=0;
                ++j;
                std::cout<<"zero "<<k-1<<" bit "<<take<<" ";
            }
            c+=take;
            s=2*s+(take?-k:k);
        }
        if(j!=2) return 3;
        std::cout<<"word "<<w<<" preterminal "<<s;
        if(s==-1) std::cout<<" terms "<<c+1;
        std::cout<<std::endl;
    }
}
