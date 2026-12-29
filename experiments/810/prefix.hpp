// Additional necessary conditions on completed prefixes for blocks.cpp.
// Included only when the flag -DPREFIX_CHECK is present.
bool partialMatch(Mask left,const Matrix &avail){
    if(!left)return true;
    int r=first(left);
    for(Mask tmp=left;tmp;tmp&=tmp-1){
        int i=first(tmp);
        if(pop(avail[i])<pop(avail[r]))r=i;
    }
    left^=bit(r);
    for(Mask z=avail[r];z;z&=z-1){
        int j=first(z);
        Matrix B=avail;
        bool ok=true;
        for(Mask tmp=left;tmp;tmp&=tmp-1){
            int u=first(tmp);
            Mask different=H[r]^H[u];
            B[u]&=(different&bit(j))?~different:different;
            if(!B[u]){ok=false;break;}
        }
        if(ok&&partialMatch(left,B))return true;
    }
    return false;
}

bool possible(int depth){
    int rows=pos[depth];
    if(rows<11)return true;
    Matrix avail{};
    for(int k=0;k<depth;k++)
        for(int x=0;x<len[k];x++){
            int r=pos[k]+x;
            // Remove the two specified permutations, identity and Q.
            avail[r]=all^bit(r)^bit(pos[k]+(x+1)%len[k]);
        }
    for(int j:{2,len[0],n-1}){
        if(j>=n)continue;
        avail[0]=bit(j);
        if(!partialMatch(bit(rows)-1,avail))return false;
    }
    return true;
}

bool redundant(int i,int j,int b){
    if(j<=i+1||len[j-1]!=len[j]||b>=chosen[i][j-1])return false;
    for(int t=0;t<i;t++)if(chosen[t][j-1]!=chosen[t][j])return false;
    return true;
}
