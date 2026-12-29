// Real part first, on the all-ones eigenspaces of the twelve cycles.
#ifndef PREFIX_CHECK
#error "project.hpp requires PREFIX_CHECK"
#endif
constexpr int K=12;
int T[K][K], cnt[K];
long long visits[K+1],matrices,pvis[K+1];
void phase(int i);
void phased(int i,int j){
    if(j==K){
        for(int a=3*i;a<3*i+3;a++)
            for(int b=0;b<a;b++)if(pop(H[a]^H[b])!=18)return;
        phase(i+1);
        return;
    }
    int amp=T[i][j];
    if(abs(amp)==3){
        makeblock(i,j,amp==3?7:0);
        phased(i,j+1);
        return;
    }
    // Rotate the column cycle to put its first minority sign in position 0
    // if all earlier blocks in this column were constant.
    int upper=1;
    for(int h=0;h<i;h++)if(abs(T[h][j])==1)upper=3;
    for(int p=0;p<upper;p++){
        int word=(1<<p)^(amp==1?7:0);
        makeblock(i,j,word);
        phased(i,j+1);
    }
}
void phase(int i){
    pvis[i]++;
    if(i==K){
        leaves++;test();
        return;
    }
    if(i>=4&&!possible(i))return;
    phased(i,i+1);
}
void project(int i);
void nextentry(int i,int j){
    if(j==K){
        if(cnt[i]!=3)return;
        for(int h=0;h<i;h++){
            int dot=0;
            for(int k=0;k<K;k++)dot+=T[i][k]*T[h][k];
            if(dot)return;
        }
        project(i+1);
        return;
    }
    // Simultaneously sort still interchangeable cycles by this row's sum.
    bool same=j>i+1;
    for(int h=0;h<i;h++)if(T[h][j]!=T[h][j-1])same=false;
    for(int x:{-3,-1,1,3}){
        if(i==0&&x<0)continue;
        if(same&&x<T[i][j-1])continue;
        // Every projected row contains exactly three off-diagonal entries
        // of magnitude 3 and eight of magnitude 1.
        int c=(abs(x)==3);
        if(cnt[j]+c>3||cnt[i]+c>3)continue;
        if(cnt[j]+c+K-i-2<3||cnt[i]+c+K-j-1<3)continue;
        T[i][j]=x;T[j][i]=-x;
        cnt[i]+=c;cnt[j]+=c;
        nextentry(i,j+1);
        cnt[i]-=c;cnt[j]-=c;
    }
}
void projected_search(){
    leaves=yes=0;hist.clear();
    project(0);
    cout<<"| projected "<<matrices<<", candidates "<<leaves<<", solutions "<<yes<<" |";
    for(auto a:visits)cout<<" "<<a;
    cout<<" |";
    for(auto a:pvis)cout<<" "<<a;
    cout<<" |";
    for(auto a:hist)cout<<" "<<a.first<<"="<<a.second;
    cout<<endl;
}
void project(int i){
    visits[i]++;
    if(i==K){
        matrices++;
        phase(0);
        return;
    }
    nextentry(i,i+1);
}
