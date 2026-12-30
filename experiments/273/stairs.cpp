#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>

using U = std::int64_t;
using W = __int128_t;

constexpr U H = 2000000;
bool composite[H+1];
std::vector<U> primes;
U bound, visited, gaps;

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
#include <numeric>
#include <string>
#include <utility>
using namespace std;
struct Cell { U d, coefficient; };
struct Prefix {
    U period, left;
    vector<Cell> cells;
    vector<int> exponents;
};

// Apply the divisor zeta transform and then the signed excess formula.
pair<U,U> retained(const Prefix& a,U m,vector<U> w, U bias) {
    const int n = int(w.size());
    int stride = 1;
    for (int e:a.exponents) {
        int span=stride*(e+1);
        for (int j=0; j<n; j+=span)
            for (int i=j+stride; i<j+span; ++i)
                w[i]+=w[i-stride];
        stride=span;
    }
    vector<pair<U,U>> charges;
    for (int i=0; i<n; ++i) charges.emplace_back(w[i],a.cells[i].coefficient);
    sort(charges.rbegin(),charges.rend());
    W above=0, weighted=0;
    U best=0, slots=0;
    for (auto [h,f]:charges) {
        if (h<m) {
            U r=m-h;
            W keep=W(r)*a.left+h*above-weighted;
            if (keep>W(m)*a.left) return {0,0};
            if (keep>0 && keep*(bias*m+10*slots)>W(best)*(bias*m+10*r)) {
                best=U(keep);
                slots=r;
            }
        }
        above+=f;
        weighted+=W(h)*f;
    }
    return {best,slots};
}

// The two alternatives for the seven classes at 144.
void seed(Prefix& a, bool tight) {
    U V=a.period;
    auto cap=[=](U d)->U {
        if (V%d || d%2) return 0;  // odd indices have zero cumulative charge
        U e=gcd<U>(144,d), c=144/e;
        if (tight && e==2) c=28;
        if (tight && e==4) c=27;
        if (tight && e==6) c=16;
        return c*(V/144)/(d/e);
    };
    a.left=(V/144)*(tight?49:52);
    for (auto &z:a.cells) {
        U d=z.d;
        if (144%d && allowed(d)) a.left-=cap(d);
        z.coefficient=cap(d)-cap(2*d)-cap(3*d)+cap(6*d);
    }
}

bool trial(const vector<pair<U,int>>& factors,bool tight,U bias) {
    Prefix a{1,1,{{1,1}},{}};
    for (auto [p,b]:factors) {
        const int n=int(a.cells.size());
        vector<U> w(n);
        U m=1;
        for (int k=0; k<b; ++k) {
            m*=p;
            if (p>3)
                for (int i=0; i<n; ++i)
                    w[i]=w[i]*p+allowed(a.cells[i].d*m);
        }
        auto [s,r]=p<=3?pair<U,U>{1,m}:retained(a,m,std::move(w),bias);
        if (!s) return false;
        Prefix child{a.period*m,s,{},a.exponents};
        child.exponents.push_back(b);
        child.cells.reserve(n*(b+1));
        for (U t=1; ; t*=p) {
            U f=min(r,m/t)-min(r,(m/t)/p);
            for (auto [d,c]:a.cells) child.cells.push_back({d*t,c*f});
            if (t==m) break;
        }
        if (p==3) seed(child,tight);
        if (child.left<=0) return false;
        a=std::move(child);
    }
    return true;
}

// Score stopped at V. All larger-prime extensions must be checked too.
void check(U V) {
    ++visited;
    if (V%144 || bound/V>100) {
        cout<<"unsupported "<<V<<'\n';
        ++gaps;
        return;
    }
    vector<pair<U,int>> factors;
    U M=V;
    for (U p:primes) {
        if (M==1) break;
        int e=0;
        while (M%p==0) { M/=p; ++e; }
        if (e) factors.emplace_back(p,e);
    }
    if (M!=1) { ++gaps; return; }
    for (bool tight:{true,false}) {
        bool ok=false;
        for (U bias:{10,5,15,7,3,20,1,12,25})
            if (trial(factors,tight,bias)) { ok=true; break; }
        if (!ok) {
            cout<<"gap "<<V<<' '<<tight<<'\n';
            ++gaps;
        }
    }
    for (U t=2; t<=bound/V; ++t) {
        bool good=true;
        for (U p:primes) {
            if (p>factors.back().first || p>t) break;
            if (t%p==0) { good=false; break; }
        }
        if (good) check(V*t);
    }
}

int main() {
    for (U i=2; i<=H; ++i) if (!composite[i]) {
        primes.push_back(i);
        for (U j=i*i; j<=H; j+=i) composite[j]=true;
    }
    vector<U> retry;
    string token;
    U V;
    while (cin>>token && token=="gap") {
        if (!(cin>>V) || V<=0) return 2;
        retry.push_back(V);
    }
    U n,stages,volume,total;
    if (token.empty() || !all_of(token.begin(),token.end(),[](char c){return '0'<=c && c<='9';})) return 2;
    bound=stoll(token);
    if (!(cin>>n>>stages>>volume>>total) || total!=U(retry.size()) ||
        bound<1 || bound>10000000000000000LL || (cin>>token)) return 2;
    for (U M:retry) {
        if (M>bound) return 2;
        check(M);
    }
    cout<<bound<<' '<<total<<' '<<visited<<' '<<gaps<<endl;
    return gaps?1:0;
}
