// Apply exactly the same four-sign test to a small list of explicit models.
// The counts include only permutations disjoint from the chosen diagonal.
// Run from the repository root, e.g.
// c++ -std=c++17 -O3 experiments/810/models.cpp -o /tmp/erdos810-models
// /tmp/erdos810-models
#include <fstream>
#include <stdexcept>
#include <string>
#define BLOCK_SEARCH
#include "signed.cpp"

using Words=vector<string>;

Words paley(int p){
    Words row(p+1,string(p+1,'+'));
    vector<bool> square(p);
    for(int j=0;j<p;j++)square[j*j%p]=true;
    for(int i=0;i<p;i++){
        row[i+1][0]='-';
        for(int j=0;j<p;j++)if(!square[(p+j-i)%p])row[i+1][j+1]='-';
    }
    return row;
}

Words doubled(const Words &v){
    int d=(int)v.size();
    Words w;
    for(auto &r:v)w.push_back(r+r);
    for(int j=0;j<d;j++){
        string t,u;
        for(int i=0;i<d;i++){
            t+=v[i][j];
            u+=v[i][j]=='+'?'-':'+';
        }
        w.push_back(u+t);
    }
    return w;
}

void run(string name,const Words &v){
    n=(int)v.size();
    if(n<2||n>N)throw runtime_error("order");
    all=bit(n)-1;
    hist.clear();
    yes=0;
    for(int i=0;i<n;i++){
        if(v[i].size()!=size_t(n)||v[i][i]!='+')throw runtime_error("size or diagonal");
        H[i]=0;
        for(int j=0;j<n;j++){
            if(v[i][j]=='+')H[i]|=bit(j);
            else if(v[i][j]!='-')throw runtime_error("sign");
            if(j<i&&v[i][j]==v[j][i])throw runtime_error("skew");
        }
        for(int j=0;j<i;j++)if(pop(H[i]^H[j])!=n/2)throw runtime_error("orthogonality");
    }
    test();
    cout<<name<<" order "<<n<<" additional "<<choices.size()<<" covers "<<yes<<endl;
}

int main(){
    for(int p:{19,23,31,43,47,59})run("Paley "+to_string(p),paley(p));
    for(int d:{12,16}){
        ifstream in("experiments/810/signed"+to_string(d)+".txt");
        string label;int size;
        if(!(in>>label>>size)||label!="witness"||size!=d)throw runtime_error("witness");
        Words w(d);
        for(auto &r:w)in>>r;
        run("doubled witness "+to_string(d),doubled(w));
    }
    for(int p:{3,7,11,19,23}){
        Words w=paley(p);
        while(2*w.size()<=N){
            w=doubled(w);
            if(w.size()>=20)run("iterated Paley "+to_string(p),w);
        }
    }
}
