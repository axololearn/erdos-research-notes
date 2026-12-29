// Longitud mínima de una regla simétrica con k parejas y posible punto central.
// c++ -std=c++17 -O3 experiments/864/tramos.cpp -o /tmp/tramos864
// /tmp/tramos864 8
// Requiere el tipo unsigned __int128 de Clang o GCC.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using Mask=unsigned __int128;
using namespace std;
constexpr int cap=126;
constexpr Mask center=Mask(1)<<cap;
Mask step(Mask a,int j) { return j>=128 ? 0 : a>>j; }
int first(Mask a) {
    if(!a) return 128;
    if(uint64_t(a))return __builtin_ctzll(uint64_t(a));
    return 64+__builtin_ctzll(uint64_t(a>>64));
}
struct Search{
    int k,parity,limit;  // 0 y 1 clasifican d par e impar, 2 pide punto central.
    int best=0,gap=0;
    uint64_t nodes=0,improvements=0;
    vector<int> p{0},out;
    int lower(Mask used,int remain){
        // Desde el último punto, los tramos futuros entre los remain+1
        // puntos de cola dan remain*(remain+1)/2 longitudes nuevas.
        // En particular los remain huecos consecutivos son distintos.
        Mask avail=(~used)&(center-2);
        int bound=0,j=0;
        for(int n=remain*(remain+1)/2; n>0; --n) {
            if(!avail) return 128;
            j=first(avail);avail&=avail-1;
            if(n>remain*(remain+1)/2-remain)bound+=j;
        }
        return max(bound,j);
    }
    void visit(Mask P,Mask Q,Mask R,Mask D,Mask shifts, Mask blocked) {
        // P,Q,R codifican P, P+P, P+P+P con índice cap-t.
        // D y shifts codifican longitudes y separaciones con índice t.
        ++nodes;
        int z=p.back(),s=first(shifts),r=k-int(p.size());
        if(s>cap || 2*z+s>=best)return;
        if(!r) {
            ++improvements;best=2*z+s;gap=s;out=p;return;
        }
        if(2*(z+lower(D,r))+s>=best)return;
        int high=(best-s-1)/2;
        Mask available=((Mask(1)<<(high+1))-(Mask(1)<<(z+1)))&~blocked;
        int left=__builtin_popcountll(uint64_t(available))
                +__builtin_popcountll(uint64_t(available>>64));
        while(left-->=r){
            int x=first(available);
            available&=available-1;
            if(2*(x+r-1)+s>=best)break;
            Mask delta=P>>(cap-x);
            assert(!(delta&D));
            Mask next=shifts&~(R>>(cap-x));
            if(parity==2){
                // Añadir 0 a la regla exige evitar también d/2=x-(p_i+p_j).
                uint64_t v=uint64_t(Q>>(cap-x));
                while(v){
                    int j=__builtin_ctzll(v);
                    next&=~(Mask(1)<<(2*j));v&=v-1;
                }
            }
            int min_s=first(next);
            if(2*(x+r-1)+min_s>=best)continue;
            p.push_back(x);
            visit(P|(center>>x),Q|(P>>x)|step(center,2*x),
                  R|(Q>>x)|step(P,2*x)|step(center,3*x),D|delta,next,
                  blocked | ((D|delta)<<x));
            p.pop_back();
        }
    }
    void run(){
        best=limit+1;
        Mask m=0;
        for(int j=1;j<=cap;++j)if(j%2==parity%2)m|=Mask(1)<<j;
        visit(center,center,center,0,m,0);
        cout<<k<<" "<<parity<<" "<<nodes<<" "<<improvements<<" ";
        if(!gap)cout<<">"<<limit;
        else {
            cout<<best<<" "<<gap<<" ";
            for(int a:out)cout<<a<<",";
        }
        cout<<endl;
    }
};
int main(int argc,char**argv){
    int last=argc>=2 ? atoi(argv[1]) : 8;
    int bound=argc>=3 ? atoi(argv[2]) : 126;
    int start=argc>=4 ? atoi(argv[3]) : 1;
    int low=argc>=5 ? atoi(argv[4]) : 0;
    int high=argc>=6 ? atoi(argv[5]) : 2;
    if(last<1 || last>12 || bound<1 || bound>=2*cap-1 || start<1 || start>last ||
        low<0 || low>high || high>2)return 1;
    for(int k=start;k<=last;++k)for(int parity=low;parity<=high;++parity){
        // Si el diámetro es menor que 127+k(k-1), d<=126,
        // pues k(k-1)/2 diferencias positivas exigen una longitud al menos ésa.
        Search s{k,parity,min(bound,cap+k*(k-1))};
        s.run();
    }
}
