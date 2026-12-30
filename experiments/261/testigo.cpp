// Single-start check, constant space, no class merging.
#include <iostream>

int main() {
    constexpr int n=10000000, L=753950542;
    int s=n-2, first_zero=0, zeros=0, ones=0;
    for(int k=n+1;k<=L;++k) {
        if(s==-1 || (first_zero && s==1)) {
            std::cout<<"n "<<n<<" first_end "<<k<<" state "<<s
                     <<" first_zero "<<first_zero<<" zeros "<<zeros
                     <<" previous_positive_ones "<<ones<<std::endl;
            return k==L?0:2;
        }
        if(s==1) ++ones;
        if(s==0) {
            if(!first_zero) first_zero=k-1;
            ++zeros;
        }
        s=2*s+(s>0?-k:k);
    }
    return 1;
}
