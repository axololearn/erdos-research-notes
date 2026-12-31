# Qué impide concatenar las rachas con un número arbitrario de repeticiones

31 de diciembre UTC. Variante inversa de [sindética §§1–6](sindetica.md). Se compararon también las consultas sobre exponential sequence, Beatty, van der Corput, consecutive earlier terms y 839 con los antecedentes de [nuevo](nuevo.md). No encontré este cálculo para dos bloques de parámetros variables. Se usa la prueba clásica de la derivada segunda de van der Corput y diferencias con desplazamientos fijos, por ejemplo [Shubin §1](https://thesis.caltech.edu/14306/1/shubin_andrei_2021.pdf#page=19).

## 1. Un par de bloques

Tomar dos bloques ordinarios como en [sindética §4](sindetica.md), con B y $B'=RB$ reales, **mismo** Q y mismo residuo u fijo, y
$$
                     B^\epsilon\le R\le B^{1/4}
$$
para $\epsilon>0$ fijo. Se usa sólo el intervalo común de centros entre $134QB$ y $155QB$, y análogamente en el segundo bloque. Es decir, basta contener todos los centros de ese intervalo y redondear como en aquella sección, con cualquier comienzo del redondeo previo a esos centros en cada bloque.

**Afirmación.** Cuando B es grande hay $\gg_Q B'$ sumas de términos sucesivos del primer bloque iguales a términos del segundo, de longitudes k entre R y $1.01R$. Se cuentan las representaciones, sin afirmar que todos los objetivos sean distintos. No es necesario que R sea entero, ni ningún control sobre los otros bloques.

En particular no se puede prolongar la construcción de residuos fijos para cubrir todas las longitudes simplemente usando las mismas rachas consecutivas y los mismos s tipos periódicos. En efecto, tras un bloque de parámetro B, buscar la primera racha del mismo tipo que empiece en parámetro al menos $B^{1+1/10}$. Entre dos comienzos sucesivos de ese tipo el cociente es a lo sumo una potencia fija del logaritmo del parámetro inicial por §§2–3 de sindética. Por tanto para B grande el primer bloque de la racha elegida está en el intervalo de la afirmación. Esta limitación no cubre reglas con distintas clases admisibles dentro de un tipo como en §7.2, ni elimina los métodos de [DotCSV](https://erdosproblemaday.com/submission/7beev2).

## 2. Centros y sumas ideales

Indexar el primer bloque por i y el segundo por j. En unidades de Q los centros son $100B\exp((i+1/2)/B)$ y los correspondientes con primas. Tomar las primitivas
$$
  P_B(i)=C_B\exp(i/B),\qquad
  C_B=\frac{100 B\exp(1/(2B))}{\exp(1/B)-1}\asymp B^2,
$$
y restar $i u/Q$ antes de redondear. Así la suma real de los k términos elegidos de la lista, dividida por Q, es
$$
    k u/Q+[A_i+D_i]-[A_i],
$$
donde los corchetes redondean al entero más próximo,
$$
 A_i=P_B(i)-iu/Q+c,\quad
 D_i=P_B(i+k)-P_B(i)-ku/Q.
$$
La constante real c depende del inicio de la lista. Del mismo modo el objetivo dividido por Q es $u/Q+[E_j+H_j]-[E_j]$, con
$$
 E_j=P_{B'}(j)-ju/Q+c',\qquad H_j=P_{B'}(j+1)-P_{B'}(j)-u/Q.
$$

Restringir a $k\equiv1\bmod Q$ en el intervalo indicado y a $i/B\in[\log(1.36),\log(1.44)]$. Poner
$$
 z_i=Ri+Rk/2+B'\log(k/R)-1/2,\qquad j=[z_i].
$$
Todos los índices están dentro de los intervalos requeridos para B grande. Si $\|z_i\|<10^{-4}$, entonces
$$
       |D_i-H_j+(k-1)u/Q|<1/20.
$$
En efecto el término ideal de índice real $z_i$ difiere de la suma de centros en $O(k^3/B)=o(1)$ por Taylor, y el redondeo de índice cambia ese término en menos de $.02$ por la cota de la derivada. Así, basta simultáneamente
$$
          \|A_i\|,\ \|D_i\|,\ \|E_j\|<1/10,\qquad\|z_i\|<10^{-4}.   \tag{1}
$$
Con estas condiciones, los dos términos de cada diferencia de redondeos están suficientemente lejos de discontinuidades y las diferencias son los enteros más próximos a $D_i,H_j$, respectivamente. Difieren en el entero $-(k-1)u/Q$.

## 3. Masa de los índices redondeables

Tomar w continua periódica no negativa de período uno y media positiva con soporte dentro de $\|z\|<10^{-4}$. Al promediar $w(z_i)$ sobre los k indicados, para cada i obtenemos su media más $o(1)$ uniforme en i.

Usamos el criterio siguiente, con N el parámetro de un intervalo de longitud comparable con N. Si una derivada de orden fijo $r\ge2$ tiene signo constante y módulo comparable con $\lambda$ en todo el intervalo, con $\lambda=o(1)$ y $N^2\lambda\to\infty$, la media exponencial tiende a cero. Para $r=2$ la prueba de la derivada segunda da $O(\sqrt\lambda+1/(N\sqrt\lambda))$. Para $r>2$ las diferencias con desplazamiento positivo fijo satisfacen el criterio de orden anterior, pues el intervalo se recorta sólo en el extremo. Aplicar la desigualdad de van der Corput con cada número fijo de desplazamientos y después hacerlo crecer. Los resultados son uniformes para parámetros con las comparaciones y límites uniformes.

En un carácter no trivial de $z_i$ y en la progresión de paso Q, la derivada de orden r en el parámetro de la progresión tiene módulo comparable con $B'/R^r$. Tomar r el entero más cercano a $1+\log B'/\log R$, entre un número finito de posibilidades por el rango dado. La cantidad resultante está entre $R^{-3/2}$ y $R^{-1/2}$. El criterio y aproximación trigonométrica uniforme dan la conclusión.

## 4. Las tres fases restantes

Escribir $e(x)=\exp(2\pi i x)$. Para enteros fijos l,m,n no todos cero y cada k indicado, probaremos, uniformemente,
$$
     \frac1B\sum_i w(z_i)e(l A_i+mD_i+n E_{[z_i]})=o(1).        \tag{2}
$$
Si $n=0$, expandir w por aproximación trigonométrica uniforme. La fase de cada término es una función afín más una exponencial en $i/B$ con coeficiente de módulo comparable con $B^2$ si $l\ne0$ y con $kB$ en otro caso, porque $k/B=o(1)$. Aplicar §3 con orden tres en el primer caso y dos en el segundo.

Sea $n\ne0$. Fijar un entero H grande. Hay un entero $1\le q\le100H$ con $\|Rq\|\le 1/(100H)$. Aplicar dos veces la desigualdad de van der Corput usando desplazamientos $qh$ para $1\le h\le H$, con la **misma** q en ambos pasos. Se trata de promediar H traslaciones de una palabra y usar Cauchy, con errores de bordes $O_H(1/B)$ y diagonal $O(1/H)$ en cada paso. Bastará que para cada $a=qh$, $b=qh'$ con $1\le h,h'\le H$ tienda a cero la media de la segunda diferencia exponencial con su producto de cuatro pesos, con H fijo. Esto da tras el primer paso una cota en el cuadrado del módulo de orden $O(1/H)+O(1/\sqrt H)+o_H(1)$.

Donde el producto de pesos es no nulo, los índices j en los cuatro vértices son exactamente
$$
           j,\quad j+[Ra],\quad j+[Rb],\quad j+[Ra]+[Rb],
$$
pues los desplazamientos suman errores a lo sumo $.02$ y el primer índice está a menos de $10^{-4}$ del entero. Las partes afines desaparecen. La segunda diferencia del término con n es
$$
       n C_{B'} e^{j/B'}(e^{[Ra]/B'}-1)(e^{[Rb]/B'}-1).
$$
El coeficiente antes de $e^{j/B'}$ tiene módulo comparable con $R^2$ para H fijo. Reemplazar j por $z_i$ cuesta $O_H(R^2/B')=o(1)$, y $e^{z_i/B'}=e^{i/B}\exp(k/(2B)) (k/R)\exp(-1/(2B'))$. Los términos con l y m aportan a la segunda diferencia un múltiplo de $e^{i/B}$ de coeficiente $O_H(1)$, insuficiente para cancelar el anterior.

El producto de pesos es una función continua periódica de $z_i$, producto de cuatro trasladadas de w. Tiene aproximación trigonométrica uniforme en los desplazamientos, multiplicando las aproximaciones. Cada monomio sólo añade una parte afín a la fase. El criterio de §3 para orden dos se aplica con $\lambda=R^2/B^2$. La sumación puede hacerse con la fase sustituida en todos los índices, pues donde no valía la fórmula el peso original se anulaba, y la sustitución se hizo antes de aproximar los pesos. Esto prueba (2).

Por último ponderar por una función continua no negativa de media positiva en el toro tridimensional soportada en las tres condiciones iniciales de (1). Por (2) y aproximación trigonométrica el recuento ponderado con w tiene como principal el producto de medias por el número de parejas $i,k$, por §3. Este número es $\asymp_Q BR\asymp_Q B'$. Al ser los pesos acotados resulta la afirmación.

## 5. Un tipo que sí cubre el ajuste de cuatro módulos

En la variante de huecos a lo sumo 680 de sindética §7, la regla que elige varios residuos posibles requiere una precisión. Para el tipo de módulo 30 hay **exactamente una clase** admisible módulo 60. En efecto, todo múltiplo par de 30 se excluye por ser múltiplo de 12, mientras que 30 por un impar nunca es múltiplo de 12, 16 ni 20. Aquí «múltiplo par de 30» significa 30 por un entero par. Por ello en ese tipo el redondeo secuencial al más próximo equivale exactamente al de las sumas iniciales con $Q=60$ y $u=30$, pues después de t términos la clase está determinada por t.

El argumento de §§1–4 se aplica a dos rachas de este tipo con la misma sustitución en ambas de $100$ por $250/60$ y los intervalos del enunciado por los de centros entre $300B$ y $430B$. Los índices de §2 están dentro porque $250\cdot 1.36>300$ y $250\cdot 1.44\cdot1.01<430$. La derivada en unidades de Q es ahora menor de 10, suficiente para el mismo margen. Por tanto el ajuste concreto de 680 tampoco puede seguir evitando todas las sumas si se usa indefinidamente. Esto no elimina la posibilidad de una nueva regla que modifique ese tipo simultáneamente en las distintas escalas.

## 6. Frecuencia nula de tramos exponenciales en cualquier lista admisible

Sea A una lista con la exclusión de todas las longitudes del #839. Fijar $0<c_0<c_1$, $\delta>0$ y un entero $Q_0\ge1$. Considerar los enteros $b\ge1$ para los que existen $B\in[e^b,e^{b+1}]$, $c_0\le C\le c_1$, $1\le Q\le Q_0$ entero y una clase u módulo Q, de modo que A contenga el siguiente tramo de términos **consecutivos**. Se toman como centros ideales $CB\exp((i+1/2)/B)$ para $0\le i<\delta B$ y se redondean las primitivas como en §2 con una constante inicial arbitraria. Es decir, los términos son $u+Q([A_{i+1}]-[A_i])$ donde
$$
    A_i=\frac{CB\exp(1/(2B))}{Q(\exp(1/B)-1)}
                  \exp(i/B)-iu/Q+c .
$$
Se exige que todos aparezcan en ese orden y sin inserciones, y se permite cambiar todos los parámetros de un tramo al siguiente. Entonces el número de esos b hasta N es $o(N)$.

En efecto, si no, por finitud hay una pareja $(Q,u)$ fijada con proporción separada de cero en una subsucesión. Pasando a bandas diádicas hay para algún $\kappa>0$ y M arbitrariamente grandes al menos $\kappa M$ enteros b de ese tipo en $[M,2M)$. Dividir la banda en 16 partes iguales y tomar los b extremos en la más poblada. Dan parámetros B y $B'=RB$ con $B^{\kappa/100}\le R\le B^{1/4}$ para M grande.

Aplicar el cálculo de fases con el siguiente ajuste. Si los coeficientes son $C,C'$, usar $i/B\in[\delta/4,\delta/2]$ y los $k\equiv1\bmod Q$ con $1\le k C/(R C')\le\exp(\delta/8)$. Ahora $z_i=Ri+Rk/2+B'\log(k C/(R C'))-1/2$. Fuente y objetivo quedan en los intervalos requeridos por las holguras fijas y $k/B=o(1)$. Sus escalas en valores se separan por $R\to\infty$, así que el objetivo es posterior. Se elige el soporte de w en una vecindad fija del entero tan pequeña que $2c_1 e^\delta\|z_i\|<1/50$ en él. Esto basta por el teorema del valor medio en las unidades de Q. En §3 la longitud de la progresión sigue comparable con R y la parte nueva de la fase es constante. En §4 las tres magnitudes de los coeficientes antes o después de diferenciar sólo cambian por factores acotados por arriba y por abajo por constantes positivas. Las estimaciones son uniformes en los coeficientes y constantes iniciales. Se obtiene la misma contradicción.
