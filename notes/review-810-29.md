# Exhaustividad de los órdenes 20 y 24 con signos

29 de diciembre de 2026 UTC. Revisé la reducción de [gemelos](810/gemelos.md) y el [programa firmado](../experiments/810/signed.cpp). No encontré un fallo invalidante para esos dos órdenes. Además de reproducir ambos registros, implementé un segundo recuento basado en los torneos doblemente regulares. En cada caso existe ya una casilla fuera de la diagonal que no participa en ningún color admisible.

## Reducción y normalización

1. En gemelos la pareja de huecos de cada fila en cada color es única por la cuenta de $2(d-1)$ signos positivos fuera de la diagonal en la fila y columna combinadas, sin enfrentamientos positivos. Los colores que sí enfrentan una arista entre dos filas son distintos en los $2l$ lugares por la condición de ciclo de cuatro. La multiplicidad par de cada hueco es por tanto válida. Al aplicar (1) al núcleo de la parte antisimétrica la igualdad de sumas de términos no negativos anula los de los otros colores, y la repetición de los huecos anula el restante. Rango par y núcleo no vacío dan el descenso estricto.
2. Los núcleos identifican las partes por igualdad de evaluaciones sobre todo el núcleo y los indicadores de las partes opuestas fuerzan semigrados en cada bloque. El argumento aplica la hipótesis inductiva a un bloque entero porque cualquier color que entre lo ocupa con un emparejamiento perfecto. Las igualdades locales de (2) excluyen columnas idénticas. En (3) los productos globales son diagonales por bloques y en la diagonal del conmutador sólo interviene el bloque correspondiente de K porque $F_c$ respeta las partes. El color presente identifica ambas parejas locales, lo que anula esos bloques diagonales. Se sigue (4) sin suponer normalidad global de partida.
3. Aplicar (4) por bloques y multiplicar por transpuestas da la conmutatividad con cada emparejamiento local, incluso si el color no está en ese bloque. La fidelidad en una parte se propaga por todas las partes opuestas por unicidad de columnas y después vuelve por unicidad de filas. En el paso a $L_i$ se usan los incrementos para todos los generadores locales. Los dos cambios simultáneos de variables en bloques opuestos dan un período de la segunda función de signos, que debe ser nulo. Para al menos tres partes las relaciones $L_iL_u=I$ obligan a que sean todas iguales. El argumento de núcleo y el caso binario de orden cuatro completan la reducción. En la versión con signos, las diagonales del mismo color repiten dicho color en un rectángulo lleno exactamente si el producto de signos es positivo.
4. En (6) de gemelos, multiplicar todas las matrices por las mismas permutaciones con signo a izquierda y derecha mantiene las identidades. La multiplicación a la derecha por $U_c^\top$ convierte un color en la identidad y la suma en H con $H+H^\top=2I$. Además $HH^\top=dI$ al sumar las ecuaciones iniciales. Una conjugación por signos diagonales hace positiva la fila cero conservando la identidad. Toda coloración que se busca tiene por tanto una forma que satisface la inicialización.

## Lectura del programa

5. La fila r está fijada hasta su diagonal por antisimetría fuera de ésta. Cualquier permutación simultánea de índices mayores que r con el mismo prefijo de columna en filas anteriores deja intactas esas filas. Dentro de cada segmento de tales índices se pueden colocar primero todos los signos positivos de la nueva fila sin perder una clase. El bucle de `segments` recorre de cero hasta la longitud completa, añadiendo el bit sólo después de la llamada o del descarte. Al podar en el extremo b del segmento sólo quedan $d-b$ casillas libres, así que el intervalo de distancias contiene necesariamente $d/2$ en toda continuación válida. La prueba al final de fila es la distancia exacta correspondiente a la ortogonalidad. El bit superfluo que se añade al terminar la última iteración es local y su índice máximo es d, menor que el ancho de unsigned en estos dos órdenes.
6. Para un color adicional con permutación $\pi$ los signos vienen determinados por H. En las filas r y u la condición exacta es
$$
         H_{r,\pi(r)}H_{u,\pi(r)}=-H_{r,\pi(u)}H_{u,\pi(u)}.
$$
Al fijar $\pi(r)=j$, la máscara de diferencias de las filas debe tener valor opuesto al de j en la columna de u. La precedencia en C++ es `B[u] &= ((different & bit(j)) ? ~different : different)`. La columna j queda excluida automáticamente, y los bits externos no se crean porque sólo se intersectan máscaras. El mínimo de opciones sólo selecciona la siguiente fila. Cuando no quedan filas hay d columnas distintas y se han impuesto todas las condiciones por pares.
7. Cada candidato se indexa por todas sus celdas. Para completar un color por celda es necesario elegir algún candidato que cubra la celda libre seleccionada en `cover`. El tamaño de la lista inicial puede sobreestimar las alternativas compatibles, lo que no causa una poda errónea. Los conflictos se comprueban todos antes de descender. El nivel $d-1$ llena exactamente todas las celdas. Los registros muestran que en todas las matrices que superaron el primer filtro de cantidad se detectó ya una lista vacía al nivel cero. En las restantes ni siquiera se alcanzaba el número mínimo de permutaciones.
8. Compilé con `c++ -std=c++17 -O3 -Wall -Wextra -Wparentheses experiments/810/signed.cpp` indicando un ejecutable temporal y llamé sin indicador de parada temprana. Los resultados de 20 y 24 coinciden byte a byte con [signed20](../experiments/810/signed20.txt) y [signed24](../experiments/810/signed24.txt). También se obtuvieron testigos para 8, 12 y 16. El número de matrices terminales no tiene por qué ser el número de clases de isomorfismo.

## Segunda enumeración

En los índices de 1 a $d-1$ orientar $i\to j$ cuando el signo es positivo. Cada índice debe tener $d/2-1$ salidas. Para dos filas, la intersección de sus posiciones positivas cuenta exactamente $d/4$ elementos y exactamente uno de ellos viene de las dos posiciones diagonales. Por tanto se imponen $d/4-1$ salidas comunes. El programa siguiente usa esas condiciones, agrupando por perfiles de vecindad, y al final intenta completar un solo color que use cada casilla, deteniéndose en la primera que no lo admite. No necesita formar una lista de permutaciones ni una cubierta exacta. Está escrito únicamente para 20 y 24 y requiere compilar con las aserciones activas.

    c++ -std=c++17 -O3 alternate.cpp -o alternate
    ./alternate 20
    ./alternate 24

Resultados reproducidos

    20 reached 424 with hole 424 calls 153416
    24 reached 104718 with hole 104718 calls 35511239

Los signos de las columnas anteriores de la fila siguiente se deducen por invertir la orientación. Dentro de un grupo de índices pendientes con idénticas orientaciones previas basta elegir un prefijo como salidas. Para cada fila anterior las salidas comunes que faltan deben caber en los lugares pendientes con su signo positivo y las demás salidas en los de signo negativo. Al hallar un torneo se fija la celda de un candidato y se propagan las condiciones de pares hasta encontrarlo o agotar todas las posibilidades.

```cpp
#include <cstdio>
#include <cassert>
#include <cstdlib>
#include <algorithm>
#include <cstdint>
using namespace std;
using Mask=uint32_t;
Mask outgoing[25];
Mask all;
int d;
long long reached, noCandidate, countCalls;
Mask bit(int i){return Mask(1)<<i;}
int cnt(Mask x){return __builtin_popcount(x);}
int first(Mask x){assert(x);return __builtin_ctz(x);}
int sign(int r,int c){
 if(r==c||r==0)return 1;
 return outgoing[r]&bit(c)?1:-1;
}
Mask compatible[25][25][25];
bool exists(Mask rows,Mask *allowed,int r,int c){
 ++countCalls; rows-=bit(r);
 if(!rows)return true;
 int best=d+1,u=-1;
 Mask next[25];
 for(Mask ix=rows;ix;ix&=ix-1){
   int v=first(ix);
   next[v]=allowed[v]&compatible[r][c][v];
   int n=cnt(next[v]); if(n==0)return false;
   if(n<best){u=v;best=n;}
 }
 for(Mask vals=next[u];vals;vals&=vals-1){
   if(exists(rows,next,u,first(vals)))return true;
 }
 return false;
}
void verify(){
 ++reached;
 Mask init[25];
 for(int i=0;i<d;i++)init[i]=all-bit(i);
 for(int r=0;r<d;r++)for(int c=0;c<d;c++)for(int u=0;u<d;u++){
   Mask a=(r==0?all:(outgoing[r]|bit(r)));
   Mask b=(u==0?all:(outgoing[u]|bit(u)));
   compatible[r][c][u]=(sign(r,c)==sign(u,c)?(a^b):all^(a^b))&~bit(c);
 }
 for(int c=1;c<d;c++)for(int r=0;r<d;r++){
   int j=(r+c)%d;
   if(!exists(all,init,r,j)){++noCandidate;return;}
 }
 printf("No hole!\n");
}
void grow(int i, Mask rem, Mask current){
 int left=d/2-1-cnt(current);
 if(left<0||left>cnt(rem))return;
 for(int k=1;k<i;k++){
    int need=d/4-1-cnt(current&outgoing[k]);
    if(need<0||need>min(left,cnt(rem&outgoing[k])))return;
    if(left-need>cnt(rem&~outgoing[k]))return;
 }
 if(!rem){
   outgoing[i]=current;
   if(i+1==d){verify();return;}
   Mask fixed=0;
   for(int k=1;k<=i;k++)if(!(outgoing[k]&bit(i+1)))fixed|=bit(k);
   grow(i+1, all&~(bit(i+2)-1),fixed);
   return;
 }
 int j=first(rem);
 Mask group=rem;
 for(int k=1;k<i;k++)group&=outgoing[k]&bit(j)?outgoing[k]:~outgoing[k];
 grow(i,rem^group,current);
 Mask cols=rem^group;
 for(;group;group&=group-1){
  current|=bit(first(group));
  grow(i,cols,current);
 }
}
int main(int argc,char **argv){
 d=atoi(argv[1]);assert(d==20||d==24);
 all=bit(d)-1;grow(1,all^3,0);
 printf("%d reached %lld with hole %lld calls %lld\n",d,reached,noCandidate,countCalls);
}

```

## Cotejo del texto posterior

Contrasté también [firmados](810/firmados.md) ya escrito. Las normalizaciones, máscaras, interpretación de los tres vectores de contadores e histogramas de 20 y 24 concuerdan con lo revisado. La ausencia de una celda cuando hay menos de $d-1$ permutaciones se sigue ya al mirar una fila cualquiera. Volví a ejecutar el expansor en 12 y 16 y reproduje los recuentos de rectángulos. Comprobé la afirmación sobre permutaciones relativas también directamente sobre los archivos, pues, anteponiendo la identidad como índice cero, en 12 la relativa del par $(0,1)$ y en 16 la de $(0,2)$ no fijan el cero al cuadrarlas.
