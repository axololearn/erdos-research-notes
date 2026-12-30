// Independent check in the original positive remainder coordinates.
#include <algorithm>
#include <iostream>
#include <string>
#include <vector>

using Row = std::vector<long long>;

// At time k-1 each remainder is in [1,k]. Paired branches are represented
// by BOTH remainders in a separate table, or by one at its midpoint.
static void update(Row& A, Row& B, long long k, bool paired, bool& middle) {
    auto cut=std::lower_bound(A.begin(),A.end(),(k+1)/2);
    auto i=A.begin(), j=cut;
    B.clear();
    if(j!=A.end() && 2 * *j==k) ++j; // finite continuation
    if(j!=A.end() && 2 * *j==k+1) { middle=true; ++j; }
    if(paired && j!=A.end() && 2 * *j==k+2) ++j; // its mate exits
    if(paired && middle) B.push_back(1);
    while(i!=cut && j!=A.end()) {
        long long x=2 * *i, y=2 * *j-k;
        B.push_back(std::min(x,y));
        if(x<=y) ++i;
        if(y<=x) ++j;
    }
    while(i!=cut) B.push_back(2 * *i++);
    while(j!=A.end()) B.push_back(2 * *j++-k);
    if(paired && middle) B.push_back(k+1);
    A.swap(B);
}

int main(int argc,char** argv) {
    if(argc!=2) return 1;
    long long bound=std::stoll(argv[1]);
    if(bound<3 || bound>1000000000) return 1;
    Row S,P,T;
    for(long long k=3;k<=1000000000;k++) {
        bool split=false;
        update(S,T,k,false,split);
        update(P,T,k,true,split);
        if(k<=bound && (S.empty() || S.back()!=k)) S.push_back(k);
        if(k%1000000==0 && k<=bound) std::cout<<k<<" "<<S.size()<<" "<<P.size()<<std::endl;
        if(k>=bound && S.empty() && P.empty()) {
            std::cout<<"OK "<<bound<<" "<<k<<std::endl;
            return 0;
        }
    }
    return 2;
}
