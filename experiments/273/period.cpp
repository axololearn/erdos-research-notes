// clang++ -std=c++17 -O3 experiments/273/period.cpp -o work/273/period
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>

using U = std::uint64_t;
using W = __uint128_t;

constexpr U H = 2000000;
bool composite[H+1];
std::vector<U> primes;
U bound, visited, stages, cost, gaps;

// Allowed superset. No primality assumption for values above H.
bool allowed(U d) {
    if (d<=2) return false;
    if (d<H) return !composite[d+1];
    for (U p : primes) {
        if (p>100) break;
        if ((d+1)%p==0) return false;
    }
    return true;
}

struct Cell { U d, frequency, cap; };
struct Prefix {
    U period, left;
    std::vector<Cell> cells;
    std::vector<int> exponents;
};
struct Cost { U x, count; };
struct Result { U left, slots; };

// Weighted order statistic and sum of the largest S costs.
Result advance(const Prefix& a, U m, std::vector<U> w) {
    ++stages;
    const int n = int(w.size());
    cost += n;
    int stride = 1;
    for (int e : a.exponents) {
        int span = stride*(e+1);
        for (int j=0; j<n; j+=span)
            for (int i=j+stride; i<j+span; ++i)
                w[i] += w[i-stride];
        stride = span;
    }
    std::vector<Cost> C(n);
    for (int i=0; i<n; ++i) C[i] = {w[i], a.cells[i].frequency};
    U s = a.left, h = 0;
    W bill = 0;
    int lo = 0, hi = n;
    while (true) {
        h = C[(lo+hi)/2].x;
        U above = 0, equal = 0;
        W charge = 0;
        int l = lo, r = hi;
        for (int i=lo; i<r; ) {
            auto [f,c] = C[i];
            if (f>h) {
                above += c;
                charge += W(c)*f;
                std::swap(C[i++], C[l++]);
            } else if (f<h) {
                std::swap(C[i], C[--r]);
            } else {
                equal += c;
                ++i;
            }
        }
        if (s<=above) {
            hi = l;
            continue;
        }
        bill += charge;
        s -= above;
        if (s<=equal) {
            bill += W(s)*h;
            break;
        }
        s -= equal;
        bill += W(equal)*h;
        lo = r;
    }
    U total = m*a.left;
    if (bill>=total) return {0,0};
    return {total-U(bill),m-h};
}

// Upper bound for each odd cofactor in the counterexample.
W tail(const Prefix& a, int start) {
    W weights[15] = {};
    for (auto x : a.cells)
        if (x.d%2==0) weights[x.d%15] += std::min(a.left,x.cap);
    W mass = 0;
    for (int r=0; r<15; ++r) {
        if (primes[start]>5 && (r%3==0 || r%5==0)) continue;
        W z = 0;
        for (int j=0; j<15; ++j)
            if (primes[start]<=5 || ((r*j+1)%3!=0 && (r*j+1)%5!=0)) z += weights[j];
        mass = std::max(mass,z);
    }
    return mass;
}

void search(const Prefix& a, int start) {
    ++visited;
    U limit = bound/a.period;
    if (start>=int(primes.size()) || limit<primes[start]) return;
    const W mass = tail(a,start);
    const int n = int(a.cells.size());
    for (int i=start; i<int(primes.size()) && primes[i]<=limit; ++i) {
        if (start==0 && i>0) break;
        U p = primes[i], k = 0;
        for (U l=limit; l>=p; l/=p) ++k;
        if (start && p>k && W(a.left)*(p-k)>k*mass) break;
        std::vector<U> raw(n);
        U m = 1;
        for (int b=1; m<=limit/p; ++b) {
            m *= p;
            for (int j=0; j<n; ++j)
                raw[j] = raw[j]*p+allowed(a.cells[j].d*m);
            auto [left,r] = advance(a,m,raw);
            if (!left) {
                ++gaps;
                std::cout << "gap " << a.period*m << '\n';
                continue;
            }
            if (limit/m<=p) continue;
            Prefix child{a.period*m,left,{},a.exponents};
            child.exponents.push_back(b);
            child.cells.reserve(n*(b+1));
            for (U t=1; ; t*=p) {
                U y=m/t, c=std::min(r,y), f=c-std::min(r,y/p);
                for (auto x : a.cells)
                    child.cells.push_back({x.d*t,x.frequency*f,x.cap*c});
                if (t==m) break;
            }
            search(child,i+1);
        }
    }
}

int main() {
    if (!(std::cin>>bound) || !bound || bound>10000000000000000ULL) return 2;
    for (U i=2; i<=H; ++i) if (!composite[i]) {
        primes.push_back(i);
        for (U j=i*i; j<=H; j+=i) composite[j] = true;
    }
    search({1,1,{{1,1,1}},{}},0);
    std::cout << bound << ' ' << visited << ' ' << stages << ' '
              << cost << ' ' << gaps << std::endl;
    return gaps ? 1 : 0;
}
