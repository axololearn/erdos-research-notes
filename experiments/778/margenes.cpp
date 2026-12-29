// Exact decision for P_m and T_m, 2 <= m <= 8, via threshold minimax.
// Memoization uses completely specified labels. Hash collisions only evict.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
using namespace std;
using Word = uint64_t;
using Mask = uint32_t;
constexpr int bits = 23;
Word cache[1u<<bits], visits;
int n, edge_count, left_end[29], right_end[29], edge[8][8],score[8];
Mask incident[8];

Word encode(Mask m, bool red){
    // Preserve the distinguished vertex in every state.
    int order[8], inverse[8], sig[8];
    for(int i=0;i<n;++i){
        int sx = 0;
        for(Mask x=m&incident[i]; x; x&=x-1){
            int e = __builtin_ctz(x);
            sx += score[left_end[e]] + score[right_end[e]];
        }
        sig[i] = (100*score[i]+__builtin_popcount(m&incident[i]))*512+sx;
        int j=i;
        while(j>1 && sig[order[j-1]]>sig[i]){
            order[j]=order[j-1];--j;
        }
        order[j]=i;
    }
    Word s=0;
    for(int i=0;i<n;++i){
        assert(score[i]>=-7 && score[i]<=9);
        s=s*17+score[order[i]]+7;
        inverse[order[i]]=i;
    }
    Mask r = m & (1u<<edge_count);
    for(Mask x=m^r; x; x&=x-1){
        int e=__builtin_ctz(x);
        r|=1u<<edge[inverse[left_end[e]]][inverse[right_end[e]]];
    }
    return ((s<<(edge_count+1))|r)<<2 | (red?2:0);
}
bool solve(Mask m, bool red){
    ++visits;
    if(!m) return *max_element(score,score+n)+*min_element(score,score+n)>0;
    Word k=encode(m,red);
    Word &v=cache[(k*0x9e3779b97f4a7c15ULL)>>(64-bits)];
    if((v&~Word(1))==k)return bool(v&1);
    int t=red?1:-1;
    for(Mask x=m;x;x&=x-1){
        int e=__builtin_ctz(x);
        score[left_end[e]]+=t;
        if(e!=edge_count)score[right_end[e]]+=t;
        bool ok=solve(m^(1u<<e),!red);
        score[left_end[e]]-=t;
        if(e!=edge_count)score[right_end[e]]-=t;
        if(ok==red){v=k|ok;return ok;}
    }
    v=k|(!red);
    return !red;
}
int main(int argc,char**argv){
    if(argc!=2)return 2;
    n=atoi(argv[1]);
    if(n<2||n>8)return 2;
    for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){
        int e=edge_count++;
        left_end[e]=i;right_end[e]=j;edge[i][j]=edge[j][i]=e;
        incident[i]|=1u<<e;incident[j]|=1u<<e;
    }
    for(int b:{2,1}){
        visits=0;score[0]=b;
        bool ok=solve((1u<<(edge_count+2-b))-1,true);
        printf("%d %s %d %llu\n",n,b==2?"P":"T",int(ok),(unsigned long long)visits);
        fflush(stdout);
    }
}
