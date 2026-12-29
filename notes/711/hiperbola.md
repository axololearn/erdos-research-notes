# La hipérbola de los divisores como fuente de progresiones rectas

29 de diciembre de 2026 UTC. Otra construcción de la constante inferior de [Chen y Korsky, teorema 1.3](https://arxiv.org/pdf/2607.26450v2#page=2) para [Erdős 711](fuentes.md). El interés es aislar una familia de direcciones con gran multiplicidad sin escoger los inicios como residuos del cuadrado del paso. El resultado numérico no supera el de esos autores.

## Principio finito

Sea D entero positivo. Tomar una familia de J pares **ordenados** distintos $(d,e)$ de enteros positivos coprimos con producto D. Denotar por A y B los máximos de sus primeras y segundas entradas. Tomar $L\ge2$ entero y un entero $R\ge1$ tal que los d sean distintos módulo R.

Para cada par elegir todos los puntos enteros $0\le x<d$, $0\le y<Le$. Con un desplazamiento N común, usar
$$
           b=x+Rxy,\qquad p=N+d+R(ex+dy).
$$
Entonces hay $JLD$ pasos distintos. Para un mismo par, $ex+dy$ identifica x módulo d y con ello x entero, y luego y. Para pares diferentes sirve la reducción de $p-N$ módulo R. En cada capa $0\le t<L$ se tiene
$$
       b+tp=Nt+X+R(XY-Dt^2),\qquad X=x+td,\quad Y=y+te.
$$
En efecto el único término cuadrático en t del producto vale $de t^2=Dt^2$, con el mismo coeficiente para todas las filas. Puesto que $0\le X<LA$, $0\le Y<2LB$, la unión de todas las capas tiene cardinal a lo sumo
$$
                               2L^3 AB .                              \tag{1}
$$
La expresión es la proyección de una recta sobre la gráfica de la cuadrática $Q(t,X,Y)=XY-Dt^2$. Sus direcciones $(1,d,e)$ satisfacen $Q(1,d,e)=0$. La derivada de Q en esa dirección proporciona $ex+dy$ y separa copias paralelas.

## Ventana completa y paso a primos

Poner $W=100RL^2D$. Cada $u=p-N$ y cada inicio b están en $[0,3RLD]$. Para todo N entero entre W y $2W-1$, con $n=N+3RLD$, se tiene $n/2<p\le n$, $0\le b<p$, y en los $LN$ enteros desde cero aparecen exactamente los L términos indicados de esa clase. En efecto
$$
    b+(L-1)p\le (L-1)N+3RL^2D<LN,\qquad b+Lp\ge LN.
$$
Las capas son incluso disjuntas por el mismo argumento con t en lugar de $L-1$. Un N uniforme en ese intervalo hace primo cada paso con probabilidad $\gg1/\log W$ para W grande, uniformemente en los u, porque $[W+u,2W-1+u]$ contiene $[5W/4,7W/4]$. Basta el teorema de los números primos. Por tanto se puede conservar una familia de al menos
$$
                           c JLD/\log W                              \tag{2}
$$
pasos primos para cierta constante absoluta positiva c. Cuando (2) supera (1), trasladar el intervalo por un entero positivo congruente con $-b$ módulo cada primo correspondiente. El teorema chino de los restos permite todas las congruencias y la unión de los múltiplos tiene menos puntos que módulos. Por Hall,
$$
                            F(n)>LN.
$$
En particular $LN=(1-O(1/L))nL$.

## Elección de parámetros

Tomar D producto de los primeros r primos y hacer tender r a infinito. Entonces $\log D\sim r\log r$. Para un divisor d uniforme, $\log d$ tiene media $(\log D)/2$ y varianza $O(r(\log r)^2)$ por independencia de sus indicadores primos. Elegir los divisores con
$$
                    |\log(d/\sqrt D)|\le r^{3/4}.
$$
Con $e=D/d$ todos son coprimos a su complemento. Por Chebyshev, $J=(1-o(1))2^r$ y $AB\le D\exp(2r^{3/4})$.

Se puede elegir un primo R en $[8^r,2\cdot8^r]$ que no divida ninguna diferencia de dos d distintos. Hay a lo sumo $O(4^r\log D)$ primos prohibidos contando todos los divisores primos de cada diferencia. Por el teorema de los números primos el intervalo contiene $\gg8^r/r$ primos. Así se separan los pares con $\log R=O(r)$.

Tomar
$$
                   L=\lfloor 2^{r/2}\exp(-2r^{3/4})\rfloor .
$$
Entonces $\log W=\log D+O(r)$ y el cociente de (1) sobre (2) es $O((\log W)\exp(-2r^{3/4}))=o(1)$. Se obtiene, para los n elegidos,
$$
          F(n)\ge n\exp\left(\left(\frac{\log2}{2}-o(1)\right)
                           \frac{\log n}{\log\log n}\right).
$$

La misma conclusión vale para **todo** techo m suficientemente grande. Tomar r máximo tal que $5000\cdot16^r D\le m$ con D el primorial correspondiente. El cociente con el siguiente término es $16p_{r+1}$ y por tanto $\log m\sim r\log r$. En el argumento anterior reemplazar W por $\lfloor m/3\rfloor$, que sigue siendo al menos $100RL^2D$. La ventana tiene longitud $LN\gg Lm$, los primos son menores que m y no hace falta que superen $m/2$ para concluir por Hall. Si se desea esa última condición, usar N uniforme entre $\lceil 3m/5\rceil$ y $\lfloor4m/5\rfloor$ y el intervalo común de primos $[7m/10,3m/4]$. El argumento de (2) se conserva.

## Control y límite del recuento

El [ensayo finito](../../experiments/711/hiperbola.py) comprueba la separación por residuos, la identidad cuadrática y las ventanas completas en dos familias pequeñas. No ensaya el umbral asintótico de Hall.

    python3 -I -B experiments/711/hiperbola.py

Este mecanismo elemental paga dos potencias de L en (1) frente a (2). Dado que $AB\ge D$ y $J\le\tau(D)$, hacer que **esas dos cotas** se crucen exige $L^2\ll\tau(D)$, y la [cota de divisores](cuadraticos.md#reducción-a-un-segundo-momento) impide mejorar la constante por ese recuento. Quedan abiertas la posibilidad de reducir (1) al tomar imágenes escalares y la de sustituir la hipérbola por otro conjunto de direcciones.
