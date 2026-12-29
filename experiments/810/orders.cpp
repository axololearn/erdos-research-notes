// Perfect B-colourings. Exhaust the cases (degree, order) = (6,12), (6,13).
// c++ -std=c++17 -O3 orders.cpp -o orders && ./orders
// Use -DALL_ROWS to turn off the optional first-row symmetry reduction.
// A row is a bit mask of its columns. The diagonal is the first colour.
#include <algorithm>
#include <array>
#include <iostream>
#include <vector>
using namespace std;
constexpr int d=6, N=13;
using Rows=array<int,N>;
int n, full;
Rows D{}, A{}, B{}; // pairs with no cross, rows, columns
vector<int> choices[N][1<<N];
vector<int> lengths;
long long leaves, atLeast[d], solutions;
int bit(int j){return 1<<j;}
int pop(int a){return __builtin_popcount((unsigned)a);}
int first(int a){return __builtin_ctz((unsigned)a);}

// Select additional colours successively. For a new colour it suffices
// to start with the first uncovered cell of row zero.
void colours(int k, const Rows &left);
void extend(int k, const Rows &left, const Rows &allowed, Rows &P, int todo){
    if(!todo){
        Rows rest=left;
        for(int j=0;j<n;j++)rest[j]^=P[j];
        colours(k+1,rest);
        return;
    }
    int r=first(todo);
    for(int u=todo;u;u&=u-1){
        int t=first(u);
        if(pop(allowed[t])<pop(allowed[r]))r=t;
    }
    int next=todo^bit(r);
    for(int u=allowed[r];u;u&=u-1){
        int c=first(u);
        P[r]=bit(c);
        Rows reduced=allowed;
        for(int v=next;v;v&=v-1){
            int j=first(v);
            reduced[j]&=~bit(c);
            if(A[j]&bit(c))reduced[j]&=~A[r];
        }
        extend(k,left,reduced,P,next);
    }
}
void colours(int k, const Rows &left){
    atLeast[k]++;
    if(k==d-1){solutions++;return;}
    Rows allowed=left,P{};
    allowed[0]=bit(first(left[0]));
    extend(k,left,allowed,P,full);
}

#ifndef ALL_ROWS
// For each labelled cycle fix the orbit of the bits in the first row.
// On the first component preserve index 0, on the others any start is allowed.
bool representative(int a){
    int i=0;
    for(int len:lengths){
        int segment=(a>>i)&(bit(len)-1);
        for(int h=0;h<(i==0?1:len);h++)for(int s:{1,-1}){
            int image=0;
            for(int j=0;j<len;j++)
                if(segment&bit(j))image|=bit((h+s*j+len)%len);
            if(image<segment)return false;
        }
        i+=len;
    }
    return true;
}
#endif

void orient(int r){
    if(r==n){
        leaves++;
        Rows left;
        for(int j=0;j<n;j++)left[j]=A[j]^bit(j);
        if(n<N)left[n]=0;
        colours(0,left);
        return;
    }
    // Previous columns force the lower part of the next row.
    int prefix=0;
    for(int j=0;j<r;j++)if(B[j]&bit(r))prefix|=bit(j);
    for(int a:choices[r][prefix]){
        const int b=bit(r)|(full&~(a|D[r]));
        bool ok=true;
        for(int j=0;j<r;j++){
            int cap=d/2-((D[r]>>j)&1);
            if(pop(a&A[j])>cap||pop(b&B[j])>cap){ok=false;break;}
        }
        if(!ok)continue;
        A[r]=a;B[r]=b;
        orient(r+1);
    }
}

void test(){
    full=bit(n)-1;
    int start=0;
    for(int m:lengths){
        cout<<m<<" ";
        for(int j=0;j<m;j++)D[start+j]=bit(start+(j+1)%m)|bit(start+(j+m-1)%m);
        start+=m;
    }
    for(int r=0;r<n;r++){
        for(int k=0;k<bit(r);k++)choices[r][k].clear();
        for(int a=0;a<=full;a++){
            if(pop(a)!=d || !(a&bit(r)) || (a&D[r]))continue;
#ifndef ALL_ROWS
            if(r==0&&!representative(a))continue;
#endif
            choices[r][a&(bit(r)-1)].push_back(a);
        }
    }
    leaves=solutions=0;fill(atLeast,atLeast+d,0);
    orient(0);
    cout<<"| "<<choices[0][0].size()<<" first rows |";
    for(auto t:atLeast)cout<<" "<<t;
    cout<<" | "<<solutions<<" solutions"<<endl;
}
void parts(int total,int mx){
    if(!total){test();return;}
    for(int k=min(mx,total);k>=3;k--){
        lengths.push_back(k);parts(total-k,k);lengths.pop_back();
    }
}
int main(){
    n=12;lengths.assign(n/2,2);test();
    n=13;lengths.clear();parts(n,n);
}
