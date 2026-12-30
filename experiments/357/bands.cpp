// C++17, integer check of the three-band inequality for Erdos 357.
// c++ -O3 -std=c++17 bands.cpp -o bands && ./bands
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>

namespace {
constexpr int depthLimit = 96;
struct Prefix {
    int len = 0;
    int sum[6*depthLimit+1] = {};
    int last(int end, int n) const { return sum[end] - sum[end-n]; }
    void put(int origin, int mask) {
        while (mask) {
            sum[len+1] = sum[len] + origin + __builtin_ctz(unsigned(mask));
            mask &= mask-1;
            ++len;
        }
    }
};

// Lists x and y had previously nx and ny entries. Check blocks of lengths
// i = r*a and j = r*b. Their sums increase strictly with the ending index.
bool separate(const Prefix& x, int nx, const Prefix& y, int ny, int a, int b) {
    for (int i = a, j = b; i <= x.len && j <= y.len; i += a, j += b) {
        int p = x.len, q = y.len;
        while (p >= i && q >= j && (p > nx || q > ny)) {
            int diff = x.last(p,i) - y.last(q,j);
            if (diff == 0) return false;
            if (diff > 0) --p;
            else --q;
        }
    }
    return true;
}
struct Search {
    Prefix B, M, U;
    int top, num, den;
    uint64_t total[depthLimit+1]={};
    Search(int t, int a, int b): top(t), num(a), den(b) {}
    void dfs(int t) {
        if (++total[t] == 0) throw std::overflow_error("too many nodes");
        if (t == top) return;
        const int nb = B.len, nm = M.len, nu = U.len;
        const int base = 14*(t+1) - nb - 2*nm - nu;
        const int bound = base - (num*(t+1)-1)/den;
        const auto pc = [](int i){ return __builtin_popcount(unsigned(i)); };
        // The next group needs at least 'bound' credits. Put the U-mask
        // on the outside so each B vs U check can be used for every M.
        for (int u=0; u<64; ++u) {
            int need = bound-pc(u);
            if (need>11) continue;
            U.put(6*t,u);
            unsigned opts = 0;
            for (int b=0; b<8; ++b) {
                if (pc(b)+8 < need) continue;
                B.put(3*t,b);
                if (separate(B,nb,U,nu,2,1)) opts |= (1u<<b);
                B.len = nb;
            }
            if (opts) for (int m=0; m<16; ++m) {
                if (2*pc(m)+3 < need) continue;
                M.put(4*t,m);
                if (separate(M,nm,U,nu,3,2)) {
                    for (unsigned z=opts;z;z&=z-1) {
                        int b = __builtin_ctz(z);
                        if (pc(b)+2*pc(m) < need) continue;
                        B.put(3*t,b);
                        if (separate(B,nb,M,nm,4,3)) dfs(t+1);
                        B.len = nb;
                    }
                }
                M.len = nm;
            }
            U.len = nu;
        }
    }
};
}
int main(int argc,char**argv) {
    int n=8, a=3, b=2;
    if(argc==4){n=std::stoi(argv[1]);a=std::stoi(argv[2]);b=std::stoi(argv[3]);}
    if(n<1 || n>depthLimit || a<1 || a>10000 || b<1 || b>10000)return 1;
    Search s(n,a,b);
    s.dfs(0);
    for(int i=0; i<=n; ++i) {
        std::cout<<i<<" "<<s.total[i]<<"\n";
        if(s.total[i]==0)return 0;
    }
    return 2;
}
