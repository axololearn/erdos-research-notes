// Lower bound on the number of distinct primes >=5 in a period for Problem 273.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <utility>
#include <vector>
using I = std::int64_t;
using H = __int128_t;
using Pair = std::pair<I,I>;
constexpr int B=20000000;
constexpr I R=10000000000000LL;
unsigned char composite[B+2];
int position[B+1];
std::vector<int> primes, used;
I visits, stages, cost, gaps;
I up(H x,H y) { return (x+y-1)/y; }

struct Cell { int d; I ordinary, saving, freq; };
struct State { I mass, remain; std::vector<Cell> cells; };
I cap(int d,int kind){

    if(kind==2&&d==2)return 39*R;
    if(kind==2&&d==4)return 27*R;
    if(kind==3&&d==2)return 40*R;
    if(kind==3&&d==6)return 16*R;
    if(kind==1){
        if(d==2)return 40*R;
        if(d==4)return 20*R;
        if(d==8)return 12*R;
        if(d==16)return 6*R;
    }
    if(kind==0) {
        if(d==2)return 31*R;
        if(d==4)return 27*R;
        if(d==6)return 16*R;
    }
    return 144*R/d;
}
State init(int kind){
    State a{3*R/2, (kind==0?49:kind==1?52:kind==4?55:53)*R/144,{}};
    I tail=a.mass;
    for(int x=2;x<=B;x*=2)for(int d=x;d<=B;d*=3){
        auto C=[&](int t){return cap(t,kind);};
        I freq=(C(d)-C(d*2)-C(d*3)+C(d*6)-2)/144;
        assert(freq>=0);
        a.cells.push_back({d,R/d,std::max(I(0),(R/d-C(d)/144)-1),freq});
        if(144%d==0||composite[d+1])tail-=R/d;
    }
    a.remain-=tail;
    std::sort(a.cells.begin(),a.cells.end(),[](Cell x,Cell y){return x.d<y.d;});
    return a;
}

State extend(const State& a, int q,I g,I remain){
    std::vector<Cell> v;
    for(auto [d,t,e,f]:a.cells){
        v.push_back({d,t,e,I(H(f)*(H(R)*q-g)/(H(R)*q))});
        for(I s=q;s*d<=B;s*=q)
            v.push_back({int(d*s),I(H(t)*g/(H(R)*s)),I(H(e)*g/(H(R)*s)),
                I(H(f)*g*(q-1)/(H(R)*s*q))});
    }
    std::sort(v.begin(),v.end(),[](Cell x,Cell y){return x.d<y.d;});
    return {a.mass+up(H(a.mass)*g,H(R)*(q-1)), remain,std::move(v)};
}

int bonus;
Pair price(const State& a,int q,int bias){
    ++stages;
    int n=int(a.cells.size());
    cost+=n;
    std::vector<I> z(n);
    I fee=up(a.mass,q-1);
    for(int i=0;i<n;i++){
        auto [d,t,e,f]=a.cells[i];
        for(I s=q;s*d<=B;s*=q){
            if(composite[s*d+1])fee-=t/s;
            else {fee-=e/s;z[i]+=R/s;}
        }
    }
    for(int p:used)
        for(int i=0;i<n;i++){
            int d=a.cells[i].d;
            if(d%(p==2?4:p)==0)z[i]+=z[position[d/p]];
        }
    std::vector<Pair> cuts;
    I mass=0;
    for(int i=0;i<n;i++)if(z[i]){
        cuts.emplace_back(z[i],a.cells[i].freq);
        mass+=a.cells[i].freq;
    }
    std::sort(cuts.begin(),cuts.end());

    I best=0,g0=R;
    H partial=0;
    auto compare=[&](I t){
        I g=up(H(R)*R,R-t);
        I need=fee-I((partial+H(mass)*t)/R);
        assert(need>=0);
        I y=a.remain-up(H(need)*g,R);
        if(H(y)*(10*R+bias*(g0-R))>H(best)*(10*R+bias*(g-R))){
            best=y;g0=g;
        }
    };
    compare(0);
    if(q==5&&bonus){
        assert(best>0&&g0==R);
        return {best+bonus*R/720,g0};
    }
    for(auto [t,f]:cuts){
        if(t>2*R/3)break;
        compare(t);
        mass-=f;partial+=H(t)*f;
    }
    compare(2*R/3);
    return {best,g0};
}

#ifndef ERDOS_273_CUBIC
bool done(const State& a,I q,int k){
    I upper=a.mass;
    for(int j=0;j<k;j++)upper+=up(upper,q-1);
    return upper-a.mass<a.remain;
}

void search(const State& a,int start,int k,int bias){
    visits++;
    if(!k)return;
    for(int i=start;i<int(primes.size());i++){
        int q=primes[i];
        if(done(a,q,k))return;
        for(int j=0;j<(int)a.cells.size();j++)position[a.cells[j].d]=j;
        auto [remain,g]=price(a,q,k==1?0:bias);
        if(!remain){
            gaps++;
            if(gaps<20){
                for(int x:used)std::printf("%d ",x);
                std::printf("%d fail\n",q);
            }
            continue;
        }
        if(k>1){
            used.push_back(q);
            search(extend(a,q,g,remain),i+1,k-1,bias);
            used.pop_back();
        }
    }
    assert(done(a,B,k));
}

int main(){
    for(I i=2;i<=B+1;i++)if(!composite[i]){
        for(I j=i*i;j<=B+1;j+=i)composite[j]=1;
        if(i>3&&i<=B)primes.push_back(i);
    }
    used={2,3};
    int k,bias,kind;
    while(std::scanf("%d%d%d",&k,&bias,&kind)==3){
        assert(k==7&&kind>=0&&kind<=4&&bias>=0&&bias<=9);
        bonus=(kind==0?7:kind==2?12:kind==3?8:0);
        visits=stages=cost=gaps=0;
        search(init(kind),0,k,bias);
        std::printf("%d %d %d %lld %lld %lld %lld\n",k,bias,kind,
            (long long)visits,(long long)stages,(long long)cost,(long long)gaps);
        fflush(stdout);
    }
}


#endif
