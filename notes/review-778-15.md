# Revisión adversarial de la última estrella

29 de diciembre de 2026 UTC. Leí [última estrella](778/ultima.md), ejecuté [el programa original](../experiments/778/laststar.cpp) y rehice el control con otra generación de grafos y otro cálculo del minimax. No hallé una objeción invalidante. La comprobación finita independiente también da nueve como mínimo para el núcleo no trivial.

## Construcción y cuantificadores

* Para $h=k-1\ge2$ las dos prescripciones cíclicas en cada fila de celdas mixtas son distintas. Se compensan una celda entera roja con una entera azul y las otras reparten dos aristas de cada color. Los dos sectores de parejas se compensan entre sí, al igual que las aristas de x. También se tiene equilibrio con $h=2$.
* Una máxima roja sin x debe tener dos vértices de una sola $B_j$ y al menos $h-1$ representantes rojos, uno por pareja. Cuando $h\ge3$ sólo $R_j$ tiene algún vértice rojo común a los dos de $B_j$, insuficiente. Para azul se intercambia la orientación del ciclo. Con $h=2$ sí puede haber máximas sin x, pero la defensa por parejas las corta todas. Al abrir por x se asegura un representante en cada pareja propia, contestando cada toma rival de una pareja intacta. Si hay jugadas libres se pueden anticipar representantes, lo que deja intacta la estrategia. Tras una apertura distinta de x y para $k\ge4$, tomar x impide la victoria estricta de quien abrió, sin necesidad de asegurar victoria para quien responde.
* En la ampliación a orden m, las dos cantidades por redondear son z y $\binom z2$. Si ambas son impares los redondeos contrarios permiten ajustar la suma exacta. Si sólo una es impar se redondea ésa hacia arriba. Para un color con e aristas interiores de Z la probabilidad de que contenga una familia prescrita de r aristas es $(e)_r/(M)_r\le(e/M)^r$, interpretando cero si $e<r$. Esto justifica el factor $\mathrm e$. Para $z$ grande y $l=k-2$, resulta $2^{-(l-1)/2}\le (\log_2 m)2^{-3/2}/m$ y $l/\log_2 m\to2$. El límite superior indicado es suficiente. El mayor aporte externo a una clique que toca Z son dos vértices de una pareja, incompatibles con x en ese color. Sólo contando Z ya se perdieron al menos tres sobre k. No aparece ninguna máxima adicional.
* El alcance estratégico es correcto. Al estar todas las aristas interiores coloreadas y todos los radios libres, el color que mueve a continuación ya queda fijado por el número de jugadas y el color inicial de la partida. Poder ganar al abrir con cualquiera de los dos colores compara dos juegos residuales sobre el mismo tablero. No fuerza a un rival a dejar ese tablero.

## Examen del programa original

Al entrar en la fila i de la generación están decididas exactamente las aristas de extremo menor anterior a i. Las máscaras de índices mayores sólo deciden aristas nuevas, así que usar XOR y restaurar deja el estado correcto. El grado de i tras esa elección es definitivo. Todo grafo admite alguna numeración de grados no decrecientes. Para cada máscara m la recurrencia usa sólo máscaras de menor valor y los vecinos azules se complementan dentro de la máscara con el vértice ya quitado. En las llamadas a la estrategia ya se sabe que hay empate. Los dos cortes verdaderos son tener incremento propio y bloquear todo incremento rival. Los cortes falsos expresan imposibilidad propia o incremento rival ya realizado. En una hoja completa coinciden con el pago de victoria estricta. Las dos máscaras de juego caben en 18 bits, la tabla de máximas en 512 posiciones y el identificador de búsqueda se renueva en cada raíz efectiva. La recompilación con C++17, optimización 3 y avisos reprodujo exactamente [la salida](../experiments/778/laststar.txt).

## Control independiente

Para cada orden hasta siete formé un representante por órbita, el menor entero entre las máscaras de aristas al permutar todos los vértices. Basta añadir un vértice con todos los posibles conjuntos de vecinos a los representantes del orden anterior. En ocho omití la última reducción por isomorfismo, con $1044\cdot128$ extensiones, lo que conserva la cobertura. En nueve controlé sólo el testigo del programa original. Calculé las máximas por comprobación de las aristas de cada subconjunto y usé programación dinámica ternaria hacia atrás sin poda para ambos colores iniciales. Las cuatro columnas son orden, máscaras examinadas, empates y victorias estrictas posibles por ambos colores al abrir.
    
    2 2 0 0
    3 4 2 0
    4 11 3 0
    5 34 8 0
    6 156 54 0
    7 1044 380 0
    8 133632 36798 0
    9 1 1 1

Los totales de máscaras y empates dependen de la reducción de simetrías. El control no depende de que el otro generador esté bien ni de su tabla de memorización.

<details>
<summary>Código C++17 del control independiente</summary>

```cpp
#include <algorithm>
#include <iostream>
#include <set>
#include <vector>
#include <numeric>
using namespace std;
using Mask = long long;
Mask edge(int i,int j){if(i>j) swap(i,j);return 1LL<<((j*(j-1))/2+i);}
struct State{int a,b;vector<int> next;};
void check(int n,const set<Mask>& M){
  int full=(1LL<<n)-1,W=1;
  vector<Mask> u(full+1);
  vector<int> sz(full+1); 
  for(int a=0;a<=full;++a){sz[a]=__builtin_popcount(a);for(int i=0;i<n;++i) for(int j=i+1;j<n;++j) if((a>>i&1)&&(a>>j&1))u[a]|=edge(i,j);}
  for(int i=0;i<n;++i)W*=3;
  vector<State> st(W);vector<vector<int>> stage(n+1);
  for(int k=0;k<W;++k){
    int S=0,T=0;for(int i=0,t=1;i<n;++i,t*=3){int q=(k/t)%3;if(q==1) S|=1LL<<i;if(q==2) T|=1LL<<i;}
    int r=sz[S]+sz[T];if(sz[S]!=(r+1)/2)continue;
    auto &s=st[k];s.a=S;s.b=T;
    for(int i=0,t=1;i<n;++i,t*=3) if((k/t)%3==0)s.next.push_back(k+(1+r%2)*t);
    stage[r].push_back(k);
  }
  int ties=0,dbl=0;
  vector<int> sc(W);
  for(Mask m:M){
    vector<int> red,blue;int rk=0,bk=0;
    for(int s=1;s<=full;s++){
      if((u[s]&m)==u[s]&&sz[s]>=rk){if(sz[s]>rk)red.clear();rk=sz[s];red.push_back(s);}
      if(!(u[s]&m)&&sz[s]>=bk){if(sz[s]>bk)blue.clear();bk=sz[s];blue.push_back(s);}
    }
    if(rk!=bk)continue;
    ++ties;
    int win=0;
    for(int first=0;first<2;++first){
      for(int q:stage[n]){
        int R=first?st[q].b:st[q].a;bool r=0,b=0;
        for(int a:red)r|=(R&a)==a;
        for(int a:blue)b|=!(R&a);
        sc[q]=r-b;
      }
      for(int depth=n-1;depth>=0;--depth)for(int q:stage[depth]){
        bool maximize=(depth%2==first);
        int z=maximize?-1:1;
        for(int a:st[q].next)z=maximize?max(z,sc[a]):min(z,sc[a]);
        sc[q]=z;
      }
      win+=sc[0]==(first?-1:1);
    }
    dbl+=win==2;
  }
  cout<<n<<" "<<M.size()<<" "<<ties<<" "<<dbl<<endl;
}
int main(){
  set<Mask> M={0};
  for(int n=2;n<=8;n++){
    set<Mask> Z;
    for(Mask m:M)for(int y=0;y<(1LL<<(n-1));y++){
      Mask q=m|(y<<((n-1)*(n-2)/2));
      Mask mn=q;
      if(n<8){
        vector<int> p(n);iota(p.begin(),p.end(),0);
        do {Mask v=0;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j) if(edge(i,j)&q) v|=edge(p[i],p[j]);mn=min(v,mn);}while(next_permutation(p.begin(),p.end()));
      }
      Z.insert(mn);
    }
    M=Z;
    check(n,M);
  }
  int T[9]={30,121,121,391,391,70,38,280,152};
  Mask m=0;
  for(int i=0;i<9;i++)for(int j=i+1;j<9;j++)if((T[i]>>j)&1)m|=edge(i,j);
  check(9,{m});
}
```

</details>
