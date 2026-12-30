#define ERDOS_273_CUBIC
#include "distinct.cpp"
constexpr I T=4096;
// M scaled by 1000. E[(v+1)^3]-1 = (7p^2-2p+1)/(p-1)^3.
I factor(I p, I g, I M){
    return M+up(H(M)*g*(7*p*p-2*p+1),H(R)*(p-1)*(p-1)*(p-1));
}
I reserve=0;
bool done(const State& a,I q,int k,I M){
    I upper=a.mass;
    for(int j=0;j<k;j++)upper+=up(upper,q-1);
    for(int j=0;j<k;j++) M=factor(q,R,M);
    return upper-a.mass+up(H(M)*reserve,1000)<a.remain;
}

void search(const State& a,int start,int k,int bias,I M){
    visits++;
    if(!k)return;
    for(int i=start;i<int(primes.size());i++){
        int q=primes[i];
        if(done(a,q,k,M))return;
        if(q>T){if(a.remain<=up(H(M)*reserve,1000))++gaps;return;}
        for(int j=0;j<(int)a.cells.size();j++)position[a.cells[j].d]=j;
        auto [remain,g]=price(a,q,k==1?0:bias);
        I Mnew=factor(q,g,M);
        if(remain<=up(H(Mnew)*reserve,1000)){
            gaps++;
            if(gaps<20){
                for(int x:used)std::printf("%d ",x);
                std::printf("%d fail\n",q);
            }
            continue;
        }
        if(k>1){
            used.push_back(q);
            search(extend(a,q,g,remain),i+1,k-1,bias,Mnew);
            used.pop_back();
        }
    }
    assert(done(a,B,k,M));
}

int main(){
    for(I i=2;i<=B+1;i++)if(!composite[i]){
        for(I j=i*i;j<=B+1;j+=i)composite[j]=1;
        if(i>3&&i<=B)primes.push_back(i);
    }
    used={2,3};
    const H scale=H(R)*R;
    I v=up(scale,H(1)<<48);
    for (auto it=primes.rbegin();it!=primes.rend();++it){
        I p=*it;
        if(p>T&&p<=(1LL<<24))
            v+=up(H(11)*v,p)+up(scale,H(p-1)*(p-1)*(p-1));
        if(v>1000000000000000000LL)return 2;
    }
    reserve=up(H(2)*v,R);
    std::printf("reserve %lld\n",(long long)reserve);
    int k,bias,kind;
    while(std::scanf("%d%d%d",&k,&bias,&kind)==3){
        assert(k==7&&kind>=0&&kind<=4&&bias>=0&&bias<=9);
        bonus=(kind==0?7:kind==2?12:kind==3?8:0);
        visits=stages=cost=gaps=0;
        search(init(kind),0,k,bias,107250);
        std::printf("%d %d %d %lld %lld %lld %lld\n",k,bias,kind,
            (long long)visits,(long long)stages,(long long)cost,(long long)gaps);
        fflush(stdout);
    }
}
