// Comprobador independiente para el certificado de K9. Compilar con C++17.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <map>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using Mask=uint64_t;
using Position=pair<Mask,Mask>;
constexpr Mask board=(Mask(1)<<36)-1;
constexpr Mask bit(int i){return Mask(1)<<i;}
int edge(int a,int b){if(a<b)swap(a,b);return a*(a-1)/2+b;}
map<Position,int> moveTable,used;
set<Position> expanded;
vector<Mask> fours;
uint64_t calls,cut,again,forced,decisions;

void error(const char *why,Mask r=0,Mask b=0) {
 fprintf(stderr,"ERROR %s %llx %llx\n",why,(unsigned long long)r,(unsigned long long)b);
 exit(1);
}

// Una permutación opcional del tablero. Sólo se usa para compartir subárboles
// y entender las etiquetas de la tabla. Ningún estado se identifica por hash.
Position order(Mask r,Mask b){
 if(__builtin_popcountll(r|b)>14)return {r,b};
 int reds[9]={},blues[9]={};
 for(int i=0;i<9;i++)for(int j=0;j<9;j++)if(i!=j){
  Mask t=bit(edge(i,j)); reds[i]+=!!(t&r);blues[i]+=!!(t&b);
 }
 using Rank=tuple<int,int,int,int,int>;
 array<Rank,9> rank;
 for(int i=0;i<9;i++){
  int x=0,y=0;
  for(int j=0;j<9;j++)if(i!=j){
   int val=16*reds[j]+blues[j];Mask t=bit(edge(i,j));
   if(r&t)x+=val;
   if(b&t)y+=val;
  }
  rank[i]={-reds[i],-blues[i],-x,-y,i};
 }
 sort(rank.begin(),rank.end());
 Mask a=0,d=0;
 for(int i=0;i<9;i++)for(int j=0;j<i;j++){
  Mask old=bit(edge(get<4>(rank[i]),get<4>(rank[j])));
  if(old&r)a|=bit(edge(i,j));
  if(old&b)d|=bit(edge(i,j));
 }
 return {a,d};
}

void verify(Mask r,Mask b){
 calls++;
 auto pos=order(r,b);
 r=pos.first;b=pos.second;
 bool alice=__builtin_popcountll(r)==__builtin_popcountll(b);
 Mask live=0,must=0;
 int value=0,load[36]={},priority[36]={};
 for(Mask f:fours){
  if(f&b)continue;
  Mask todo=f&~r;
  if(!todo)error("K4 rojo",r,b);
  int k=__builtin_popcountll(todo);
  if(k==1)must|=todo;
  live|=todo;
  int w=1<<(6-k);
  value+=w;
  for(Mask t=todo;t;t&=t-1){
   int i=__builtin_ctzll(t);
   load[i]+=w;priority[i]+=w*w;
  }
 }
 if(must&&(alice||__builtin_popcountll(must)>1))error("amenaza",r,b);
 int best=*max_element(load,load+36);
 if(alice?value+best<64:(value<64||value-best<32)){
  cut++;return;
 }
 if(!live)error("sin movimientos",r,b);
 if(__builtin_popcountll(r|b)<=14&&!expanded.insert(pos).second){
  again++;return;
 }
 if(alice){
  // Los movimientos fuera de live ya no pertenecen a ningún K4 alcanzable.
  for(Mask a=live;a;a&=a-1)verify(r|bit(__builtin_ctzll(a)),b);
 }else if(must){
  forced++;verify(r,b|must);
 }else{
  decisions++;
  int choice=int(max_element(priority,priority+36)-priority);
  auto it=moveTable.find(pos);
  if(it!=moveTable.end()){
   choice=it->second;used[pos]=choice;
  }
  if(!(bit(choice)&live))error("respuesta fuera del tablero activo",r,b);
  verify(r,b|bit(choice));
 }
}

int main(int argc,char**argv){
 if(argc<2||argc>3)return 2;
 ifstream in(argv[1]);
 if(!in)error("no se abre el archivo");
 Mask r,b;int x;
 while(in>>hex>>r){
  if(!(in>>hex>>b>>dec>>x)||((r|b)&~board)||(r&b)||x<0||x>=36||((r|b)&bit(x)))
   error("entrada incorrecta",r,b);
  auto t=moveTable.emplace(Position{r,b},x);
  if(!t.second&&t.first->second!=x)error("dos respuestas",r,b);
 }
 if(!in.eof())error("formato incorrecto");
 for(int mask=0;mask<512;mask++)if(__builtin_popcount(mask)==4){
  Mask z=0;
  for(int i=0;i<9;i++)if(mask&bit(i))
   for(int j=0;j<i;j++)if(mask&bit(j))z|=bit(edge(i,j));
  fours.push_back(z);
 }
 if(fours.size()!=126)error("enumeración de K4");
 verify(bit(0),0); // cualquier primera arista se lleva a 01
 printf("OK K9. Llamadas %llu, cortes %llu, repetidas %llu, forzadas %llu, decisiones %llu, excepciones %zu de %zu.\n",
  (unsigned long long)calls,(unsigned long long)cut,(unsigned long long)again,
  (unsigned long long)forced,(unsigned long long)decisions,used.size(),moveTable.size());
 if(argc==3){
  ofstream out(argv[2]);
  for(auto &t:used)out<<hex<<t.first.first<<" "<<t.first.second<<" "<<dec<<t.second<<"\n";
  if(!out)error("no se guarda el certificado depurado");
 }else if(used!=moveTable)error("hay entradas innecesarias");
}
