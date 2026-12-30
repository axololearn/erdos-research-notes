// Exact batched version of Yi Yu's signed orbit test. C++17.
// Bits 0,1,2 record the presence of a class with reachable set {u}, {-u},
// {u,-u}, respectively. At zero only bit 2 occurs.
// Example: c++ -std=c++17 -O3 clases.cpp -o clases && ./clases 300000
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>

struct Node { int32_t u; unsigned mask; };

static void step(const std::vector<Node>& in, std::vector<Node>& out,
                 const int K, bool start) {
    out.clear();
    const int n = int(in.size());
    int R = int(std::lower_bound(in.begin(), in.end(), (K+1)/2,
        [](Node x, int u){return x.u < u;})-in.begin());
    int L=R-1;
    while(L>=0 || R<n) {
        int a = L<0 ? K+1 : K-2*in[L].u;
        int b = R>=n ? K+1 : 2*in[R].u-K;
        unsigned mask = 0;
        if(a<=b) {
            unsigned m = in[L].mask;
            if(in[L].u==1) m &= 1; // every class containing -1 has an exit
            mask = ((m&1)<<1) | ((m&2)>>1) | (m&4);
            L--;
        }
        if(b<=a) {
            mask |= in[R].mask;
            R++;
        }
        const int u=std::min(a,b);
        if(mask) out.push_back({u,u ? mask : 4u});
    }
    if(start) {
        // Only 0 at time K-1 can yield u strictly above K-2.
        auto it=out.end();
        if(it!=out.begin() && (it-1)->u>K-2) --it;
        if(it!=out.begin() && (it-1)->u==K-2) (it-1)->mask |= 1;
        else out.insert(it,{K-2,1});
    }
}
int main(int argc,char** argv) {
    if(argc!=2) return 1;
    const int N=std::stoi(argv[1]);
    constexpr int cap=1000000000;
    if(N<3 || N>cap) return 1;
    std::vector<Node> in,out;
    uint64_t work=0;
    size_t peak=0;
    for(int K=3;K<=cap;K++) {
        work+=in.size();
        step(in,out,K,K<=N);
        peak=std::max(peak,out.size());
        in.swap(out);
        if(K==N || (K<=N && K%1000000==0) || K==2*N ||
            K%100000000==0 || (K>=N && in.empty())) {
            std::cout<<"K "<<K<<" live "<<in.size()<<" work "<<work
                <<" peak "<<peak<<std::endl;
        }
        if(K>=N && in.empty()) {
            std::cout<<"All starts 3 through "<<N<<" certified."<<std::endl;
            return 0;
        }
    }
    return 2;
}
