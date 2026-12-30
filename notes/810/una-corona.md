# Una sola corona para los cuatro colores

30 de diciembre de 2026 UTC. [Antecedentes consultados](frontera.md). En el problema 810 se puede permitir que una de las dos aristas cruzadas exista. Desaparece así la necesidad de concentrar los dos extremos en coronas delgadas como en [tres coronas](coronas.md). Las bolas de los extremos serán menores que la bola exterior de la corona de diferencias.

## 1. Resultado

Para cada real fijo $1/4<s<1$ y todo entero n suficientemente grande existen tres conjuntos $X,Y,Z$ de enteros de tamaño a lo sumo n, con Z libre de progresiones aritméticas no constantes de tres términos, tales que
$$
 |\{(x,y)\in X\times Y:y-x\in Z\}|
 \gg_s n^2(\log n)^{\gamma_s}\exp(-C_s\sqrt{\log n}),\qquad
 C_s=\frac{-\log(1-s)}{\sqrt{\log(4s)}},\quad
 \gamma_s=\frac{s}{2(1-s)}-\frac14 .                              \tag{1}
$$
Los logaritmos son naturales. La constante $C_s$ alcanza su mínimo en la única raíz de
$2s\log(4s)+(1-s)\log(1-s)=0$ en ese intervalo, por derivación. El lado izquierdo crece estrictamente, con derivada $2\log(4s)+1-\log(1-s)$. Se obtiene $s\simeq0.370432097$, $C_s\simeq0.737917625$ y $\gamma_s\simeq0.044195507$.

Poner una arista por cada pareja, coloreada por su diferencia. Es una coloración propia. Dos aristas distintas del mismo color z tienen la forma $(x,x+z),(u,u+z)$. Las dos cruzadas tendrían los colores $z\pm(u-x)$, imposibles simultáneamente. Con $n=\lfloor N/2\rfloor$, completando con vértices aislados y separando colores hasta tener exactamente N, resulta
$$
                   M(N)\gg N^2(\log N)^{11/252}
                         \exp(-0.738\sqrt{\log N}).                   \tag{2}
$$
Basta $s=37/100$ en (1). Hay más de N aristas para N grande y las pérdidas por cambiar n por N son acotadas. Frente al coeficiente $2\sqrt{\log(4/3)}\simeq1.0727$ de [las tres coronas](coronas.md) se mejora el exponente para cuatro colores. La construcción anterior daba además emparejamientos inducidos. Aquí no se obtiene esa condición, ni una densidad positiva independiente de N, ni una cota para un conjunto sin progresiones dentro de un intervalo de longitud N.

## 2. Discretización

Sean $B=B(0,L)$ una bola cerrada y $S=\{z:R^2-w\le\|z\|^2\le R^2\}$ en dimensión $d\ge3$, con $R^2>w>0$. Se pide
$$
 |B|,|S|\le n/20,\quad |B(0,\sqrt w)|\le1/10,\quad
 V=\int_S |B\cap(B-z)|\,dz ,
$$
donde las barras denotan volumen. Entonces se puede obtener al menos $V/2$ en el lado izquierdo de (1).

Usamos la elección aleatoria de [tres coronas §1](coronas.md), con d y los parámetros fijos. Para un primo p que tiende a infinito poner $h=p^{-(d-1)/d}$. Escoger uniformemente una recta vectorial W de $\mathbb F_p^d$ y luego dos clases independientes uniformes A y D módulo W. Cada punto de la malla $h\mathbb Z^d$ tiene como índice su vector entero reducido módulo p. Tomar como X e Y los puntos de malla de B con índices en A y D, respectivamente, y como Z los de S con índices en $D-A$. Borrar todo si alguna lista supera n o si algún vector no nulo de malla de norma a lo sumo $\sqrt w$ tiene índice en W.

En cualquier elección conservada, si $z,z+v,z-v\in Z$ con $v\ne0$, su diferencia v tendría índice en W, luego $\|v\|^2>w$. Pero
$$
       R^2\ge(\|z+v\|^2+\|z-v\|^2)/2=\|z\|^2+\|v\|^2>R^2 .
$$
Se transportan los tres conjuntos a los enteros dividiendo por h y codificando el vector entero en base mayor que diez veces el máximo valor absoluto de sus coordenadas más diez. Toda relación de suma o de progresión de tres términos se conserva en ambos sentidos, por reducción módulo la base y división sucesiva.

Fijar una pareja de malla con $x,y\in B$ e $y-x\in S$. Sus índices caen en A y D con probabilidad $p^{-2(d-1)}=h^{2d}$ para toda W. Condicionado a ese evento W sigue siendo uniforme. Las tres clases son las de $x,y,y-x$. Como $ph\to\infty$, cualquier otro punto de una de las listas posibles difiere del fijado en un vector de índice no nulo. La probabilidad de que tal índice esté en W vale $(p-1)/(p^d-1)=(1+o(1))h^d$, también para los vectores cortos no nulos. Por sumas de Riemann las esperanzas condicionales de puntos adicionales por lista son a lo sumo $n/20+o(1)$ y la de vectores cortos prohibidos a lo sumo $1/10+o(1)$, con errores uniformes en la pareja. Por Markov la probabilidad condicional de borrado es a lo sumo $3/20+1/10+o(1)$. Sumar sobre las parejas da al menos $(3/4-o(1))V$ en esperanza para $V>0$. Los bordes son nulos por tratarse de preimágenes de esferas mediante aplicaciones lineales sobreyectivas en regiones acotadas. Se sigue la afirmación.

## 3. Elección de radios

Tomar d entero más cercano a $2\sqrt{\log n/\log(4s)}$. Escribir $v_d$ para el volumen de la bola unidad y elegir $w=cd$ con c positivo suficientemente pequeño para la bola de vectores cortos, por Stirling. Fijar
$$
                    v_d L^d=n/20=\tfrac d2 v_d w R^{d-2}.
$$
Se tiene $L^2\asymp d n^{2/d}$. Para $r=R/L$,
$$
 (d-2)\log r=\log(2L^2/(dw))=2\log n/d-\log d+O(1).
$$
Así $r^2/4=s(1-2\log d/d+O_s(1/d))$, pues $4\log n/d^2=\log(4s)+O_s(1/d)$ y $(\log d)^2/d^2=o(1/d)$. En particular $0<r<2$ con márgenes fijos y $dw/R^2=o(1)$. Por integración en el radio cuadrado, $|S|$ está entre $(1-w/R^2)^{d/2-1}n/20$ y $n/20$, luego $|S|\sim n/20$.

Para todo $z\in S$ el volumen de la lente es
$$
 2v_{d-1}\int_{\|z\|/2}^L (L^2-t^2)^{(d-1)/2}\,dt
       \gg_s n d^{-1/2}(1-r^2/4)^{d/2}.
$$
Basta conservar el intervalo inicial de longitud $L/d$. Allí $1-t^2/L^2\ge1-r^2/4-O(1/d)$ con $1-r^2/4$ separado de cero y $v_{d-1}/v_d\asymp\sqrt d$. Por tanto
$$
 V\gg_s n^2 d^{-1/2}(1-r^2/4)^{d/2},\qquad
 \tfrac d2\log(1-r^2/4)=
 \tfrac d2\log(1-s)+\frac{s}{1-s}\log d+O_s(1).
$$
Sustituyendo d, con coste acotado por redondeo en el último exponente, queda (1).

## 4. Límite del modelo aditivo

La [proposición 1.2 y observación 1.3 de Hunter](https://arxiv.org/pdf/2507.05231#page=3) permiten diferencias en un conjunto sin ternas de **tamaño arbitrario** y piden además que las sumas estén en un conjunto de n elementos. Aquí sólo están restringidas las diferencias y su conjunto permitido sí es pequeño. La obstrucción de su [§4, teorema 3 y lema 4.2](https://arxiv.org/pdf/2507.05231#page=10) se aplica de modo directo.

Supongamos que la cuenta de (1) alcanza $p n^2$. Considerar las parejas $(x,z)$ con $x+z\in Y$, completando X y Z a n puntos si hace falta sin añadir parejas. Por el lema 4.2 de Hunter hay $A\subset X$, $B\subset Z$ con al menos $p^{O(1)} n^2$ parejas salvo constante y $|A+A-B-B|\ll p^{-O(1)}n$. Se pueden quitar los elementos de relleno. Así $b=|B|\gg p^{O(1)}n$ y $|B+B|\ll p^{-O(1)}n$ fijando un elemento de A. Como B es libre de ternas, el teorema de Ruzsa allí citado da
$$
    |B+B|/b\ge \tfrac12(b/r_3(b))^{1/4},\qquad
    r_3(n)\ge r_3(b)\gg p^{O(1)}n ,
$$
con $r_3(n)$ el máximo tamaño libre de ternas dentro de los primeros n enteros. En particular p tiende a cero por Roth. Esta limitación se refiere a la representación aditiva propuesta, sin implicación superior general para M.

## 5. Control numérico

[Programa](../../experiments/810/shell.py) y [alcance en Lean](lean.md). Se recorren todas las rectas sobre tres cuerpos primos y, en dimensión tres con malla unidad, se descartan las que contienen la reducción de un vector corto no nulo. En las demás se revisan las ternas de cada clase de colores y todos los pares de aristas del mismo color de cada par de clases laterales. No se impone límite de tamaño de las listas en esta comprobación local. La última columna cuenta los pares con una cruzada presente.

~~~text
p L2 R2 w ball shell edges discarded checked pairs one
7 6 9 1 81 42 864 3 46656 6492 1368
11 11 16 2 171 54 2442 9 302808 36144 4032
13 16 24 3 257 96 5304 13 901680 90096 9048
~~~

Para confirmar $C_{37/100}<0.738$ sin cálculos de coma flotante basta usar la serie $\log t=2\sum_{j\ge0}u^{2j+1}/(2j+1)$, $u=(t-1)/(t+1)$, en $t=100/63,37/25$. Con cuatro términos se acota el resto por $2u^9/(9(1-u^2))$, de donde $\log(100/63)<0.46204$ y $\log(37/25)>0.39204$, suficientes al cuadrar.
