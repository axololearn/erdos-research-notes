// Positive power iteration on a symmetric geometric grid. Search tool only.
#include <algorithm>
#include <cmath>
#include <iostream>
#include <iomanip>
#include <vector>
#include <cstdint>
using namespace std;
using f64=double;
using i64=int64_t;
int main(int argc,char **argv) {
    i64 D,M; int m;
    if (!(cin>>D>>M>>m)) return 1;
    vector<pair<i64,i64>> steps(m);
    for(auto &rw:steps)cin>>rw.first>>rw.second;
    double bound=argc>1?atof(argv[1]):30.65;
    int iters=argc>2?atoi(argv[2]):45;
    int n,z;cin>>n>>z;
    vector<i64> x(n+1);
    for (auto &e:x)cin>>e;
    struct strip{i64 r,s,c;};
    vector<strip> R(z);
    for(auto &band:R)cin>>band.r>>band.s>>band.c;
    for (int i=n-1;i>=0;--i)x.push_back(D-x[i]);
    vector<f64> u(2*n), F(2*n+1), B(n), osc(n);
    for (int i=0;i<n;++i) {
        double z=max(2e-10,(x[i]+x[i+1])/(2.*D));
        u[i]=u[2*n-1-i]=pow(z,-0.25);
    }
    for(int k=0;k<=iters;++k) {
        for (int i=0;i<2*n;++i) F[i+1]=F[i]+(x[i+1]-x[i])*u[i];
        for(int i=0;i<n;++i){B[i]=(78+10*bound)*F[2*n];osc[i]=0;}
        for(auto [r,w]:steps){
            int j=upper_bound(x.begin(),x.end(),r)-x.begin()-1;
            for(int i=0;i<n && x[i]<r;++i) {
                i64 a=max<i64>(0,r-x[i+1]), b=r-x[i];
                while(x[j]>=b && j>0)--j;
                f64 z=0;
                for(int t=j;t>=0 && x[t+1]>a;--t){
                    i64 l=max(x[t],a),h=min(x[t+1],b);
                    z+=(h-l)*(F[t]+u[t]*(0.5*(h+l)-x[t]));
                    osc[i]+=w*(h-l)*u[t];
                }
                B[i]+=w*z/(x[i+1]-x[i]);
            }
            if (r<=D/2)continue;
            j=0;
            for(int i=upper_bound(x.begin(),x.end(),D-r)-x.begin()-1;i<n;++i) {
                i64 a=max<i64>(0,r-D+x[i]), b=r-D+x[i+1];
                while(x[j+1]<=a)++j;
                f64 z=0;
                for(int t=j;x[t]<b;++t){
                    i64 l=max(x[t],a),h=min(x[t+1],b);
                    z+=(h-l)*(F[t]+u[t]*(0.5*(h+l)-x[t]));
                    osc[i]+=w*(h-l)*u[t];
                }
                B[i]+=w*z/(x[i+1]-x[i]);
            }
        }
        auto meanF=[&](i64 a,i64 b){
            if (b<a)swap(a,b);
            int j=upper_bound(x.begin(),x.end(),a)-x.begin()-1;
            if(a==b)return F[j]+u[j]*(a-x[j]);
            f64 z=0;
            for(int t=j;x[t]<b;++t){
                i64 l=max(x[t],a),h=min(x[t+1],b);
                z+=(h-l)*(F[t]+u[t]*(0.5*((h-x[t])+(l-x[t]))));
            }
            return z/(b-a);
        };
        for (auto [r,s,c]:R) {
            auto L=[&](i64 a){return max<i64>(0,a-s);};
            auto U=[&](i64 a){return min(r-a,a+s);};
            for(int i=0;i<n && 2*x[i]<r+s;++i){
                i64 a=x[i],b=x[i+1];
                B[i]-=c*(meanF(U(a),U(b))-meanF(L(a),L(b)));
                osc[i]+=c*(abs(meanF(U(a),U(a))-meanF(U(b),U(b)))+abs(meanF(L(a),L(a))-meanF(L(b),L(b))));
            }
        }
        double err=0,ratio=0,acc=0;
        for(int i=0;i<n;++i) {
            double h=x[i+1]-x[i];
            ratio=max(ratio,B[i]/(D*u[i]));
            err=max(err,i?osc[i]*h/(4*acc):osc[i]/B[i]);
            acc+=h*B[i];
        }
        if(k%10==0||k==iters)
            cerr<<setprecision(12)<<k<<" "<<ratio<<" "<<err<<" margin "<<(M/double(D)-ratio*(1+3*err))/10<<" peak "<<u[0]<<"\n";
        if(k==iters){
            for(int i=0;i<n;++i)cout<<llround(1e10*u[i])<<'\n';
            return 0;
        }
        for(int i=0;i<n;++i)u[i]=u[2*n-1-i]=B[i]/B[n-1];
    }
}
