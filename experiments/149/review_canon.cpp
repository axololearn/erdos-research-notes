#include <array>
#include <set>
#include <string>
#include <cassert>
#include <iostream>
using namespace std;
using Word=unsigned long long;
using List=array<unsigned,11>;
List out;
Word canon(const List &L,unsigned m, Word prefix){
    if(!m)return prefix;
    Word best=~Word(0);
    for(auto t=L[0];t;t&=t-1){
        unsigned a=t&-t;
        unsigned P=out[__builtin_ctz(a)];
        unsigned j=0;
        List R{};
        Word r=prefix;
        for(unsigned i=0;i<m;i++){
            unsigned b=L[i]&~a;
            if(auto s=b&P){
                R[j++]=s;
                unsigned h=__builtin_popcount(s);
                r=(r<<h)|((1ull<<h)-1);
            }
            if(auto s=b&~P){
                R[j++]=s;
                r<<=__builtin_popcount(s);
            }
        }
        best=min(best,canon(R,j,r));
    }
    return best;
}
int main(int argc,char**argv){
    const unsigned n=stoi(argv[1]);
    string s;
    set<Word> seen;
    while(getline(cin,s)){
        assert(s.size()==n*(n-1)/2);
        out.fill(0);
        unsigned at=0;
        for(unsigned i=0;i<n;i++)for(unsigned j=i+1;j<n;j++){
            int z=s[at++]-'0';assert(z==0 || z==1);
            out[z?i:j]|=1u<<(z?j:i);
        }
        List deg{},L{};
        for(unsigned i=0;i<n;i++){
            unsigned d=__builtin_popcount(out[i]);assert(d<=5);
            deg[d]|=1u<<i;
        }
        unsigned m=0;
        for(auto a:deg) if(a)L[m++]=a;
        bool inserted=seen.insert(canon(L,m,0)).second;
        assert(inserted);
    }
    cout<<n<<" "<<seen.size()<<"\n";
}
