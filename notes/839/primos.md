# Excluir casi todas las longitudes primas con una lista densa

30 diciembre UTC. [Fuentes](frontera.md). Para cada $\epsilon>0$ existe una lista creciente de enteros positivos de densidad natural positiva y un conjunto F de primos impares tales que ninguna suma consecutiva de longitud en F pertenece a la lista, y para todo módulo m y clase reducida r,
$$
 \liminf_{X\to\infty}
 \frac{\#\{p\le X:p\in F,\ p\equiv r\bmod m\}}
      {\#\{p\le X:p\text{ primo},\ p\equiv r\bmod m\}}>1-\epsilon.
$$
En particular las series $D_m$ de [longitudes](longitudes.md) divergen para todo m. La densidad de la lista depende de $\epsilon$. No se afirma la exclusión de todas las longitudes primas.

## 1. Separar dos posiciones pares

Fijar un entero $C\ge100$. Tomar como F todos los primos $k>10C$ con
$\|\log k\|_{\mathbb R/\mathbb Z}>5/C$.
Para cada entero $i\ge0$ poner
$$
 x=i+(k+1)/2,\qquad y=kx,\qquad
 w=2\lfloor y/2\rfloor,\qquad z=\text{el par de }\{i,i+k\}.
$$

Siempre $z<w$. Daremos a todos los enteros pares no negativos colores enteros $e_j$ de uno a $5C$ con $e_z\ne e_w$ para estas parejas.

Si $x\ge Ck$, entonces $|z/x-1|\le1/C$ y $|w/y-1|\le1/C$, luego
$$
 |\log(w/z)-\log k|\le4/C.
$$
Separa z y w la primera coordenada del color, dada por el índice de la celda de $\log j\bmod1$ en C intervalos iguales, con coordenada arbitraria en cero.

Si $x<Ck$, entonces $w\le y<Ck^2$. Cada k para un mismo w divide w o $w+1$ y excede $10C$. En cada uno de esos dos números hay a lo sumo dos primos k así, pues tres de ellos tendrían producto mayor que $10C\cdot w/C>w+1$. Para cada k sólo uno de los dos números puede ser y, y entonces x e i están determinados. Al llegar a w sólo quedan, por tanto, cuatro o menos z anteriores a evitar en esta segunda clase de parejas. Asignar por orden una segunda coordenada entre cinco posibles que no repita ninguna de las suyas. Codificar ambas coordenadas inyectivamente entre uno y $5C$.

## 2. La lista

Poner $e_j=0$ para j impar y tomar
$$
                 a_n=20C n +e_n-e_{n-1}\qquad(n\ge1).
$$
Es estrictamente creciente y positiva de densidad $1/(20C)$. La suma desde $i+1$ hasta $i+k$ vale $20C y+e_{i+k}-e_i$. El término de índice y es el único que podría coincidir, por el tamaño de los errores. Los valores absolutos de ambos errores son $e_z$ y $e_w$, distintos por construcción.

## 3. Cuenta de longitudes

En cada clase reducida fija, aparte de un número finito de primos, se excluyen de F únicamente los primos de las ventanas
$[e^{l-5/C},e^{l+5/C}]$ con l entero. Las de centro hasta $\sqrt X$ cuestan $O(\sqrt X)$ primos. Para $\sqrt X<e^l\le Xe^{5/C}$ el teorema de los números primos en progresiones permite acotar cada ventana por
$$
     (e^{5/C}-e^{-5/C}+o(1))\frac{e^l}{\phi(m)\,l}
$$
uniformemente, con m y C fijos. Se permite contar una ventana entera al final. Sumando la serie geométrica y usando $1/l\le2/\log X$, la proporción superior perdida es a lo sumo
$$
 \frac{2(e^{5/C}-e^{-5/C})e^{5/C}}{1-e^{-1}}.
$$
Basta elegir C de modo que esta cota sea menor que $\min(\epsilon,1/2)$. Por sumación parcial los primos de F en cada clase reducida tienen serie recíproca divergente. El método requiere una cota uniforme para el número de longitudes de la segunda clase que dividen w y $w+1$. Con longitudes compuestas arbitrarias esa cota se pierde.

## 4. Refuerzo a todas las clases de longitudes, incluidas compuestas

**Mejora hallada también por Órdenes.** En el enunciado se pueden reemplazar los primos por los enteros, y pedir la proporción inferior $>1-\epsilon$ en cada progresión aritmética infinita fija. Se conservan además las garantías para los primos. Tomar todos los k impares suficientemente grandes con la misma condición sobre $\log k$. Para $x\ge Ck$ mantener el primer color de §1. Para $x<Ck$ hay dos escalas.

* Si $z\ge k^{1/4}$, entonces $z\le(C+1)k$ y $k^2/2-1\le w\le Ck^2$. Para k grande, uniformemente,
$$
     1.5\le\frac{\log w}{\log z}\le 9.
$$
Así una nueva coordenada de color que registra la celda de $\log\log j\bmod 4$ entre dieciséis intervalos iguales separa los dos índices. Se puede asignar arbitrariamente en $j<2$.
* Si $z<k^{1/4}$, necesariamente $z=i$ y $2y=k(k+1+2z)$. La identidad de Órdenes $8y=(2k+2i+1)^2-(2i+1)^2$ da que el primer cuadrado mayor que $8y$ es $(2k+2i+1)^2$, pues $(2i+1)^2=O(k^{1/2})$ es menor que la separación respecto del cuadrado anterior. Así y determina i y k. Con $y=w,w+1$ quedan sólo dos z que evitar al asignar la última coordenada por orden, y bastan tres colores en ella.

Para admitir también **todas** las longitudes pares usar el ajuste propuesto por Órdenes. Con $R=48C$ codificar los colores de los índices pares en $[R,2R-1]$ y mantener cero en los impares. Tomar $a_n=10R n+e_n-e_{n-1}$. En longitudes impares elegidas vale el argumento de §2. Para k par, $y=ki+k(k+1)/2$ es entero y $|e_{i+k}-e_i|<R$ porque los índices tienen la misma paridad, frente a $|e_y-e_{y-1}|\ge R$. Sólo y podría coincidir por el tamaño de los errores. La densidad natural de la lista es $1/(480C)$.

Finalmente en una progresión de paso fijo m cada ventana de §3 cuesta a lo sumo su longitud dividida por m más uno. Así la proporción superior perdida es a lo sumo $(e^{5/C}-e^{-5/C})e^{5/C}/(1-e^{-1})$. Se obtiene la afirmación para todas las progresiones. La lista tiene discrepancia acumulada acotada respecto de una progresión, luego [longitudes §3](longitudes.md) obliga a dejar una densidad inferior positiva de longitudes con colisiones reales en cada clase uno. No se puede hacer cero el error en este modelo.
