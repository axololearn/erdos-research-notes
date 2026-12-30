# La cancelación del momento con dos marcas

## 1. Modelo

En la notación de [OpenAI, §§3–5](frontera.md) el momento principal no marcado es $\sum_j\alpha_j\|f_j\|_2^2$ y el marcado es $\lambda\sum_j\alpha_j\|f_j+Tf_{j+1}\|_2^2$, con $T$ la integral en una variable y $\alpha_j=\lambda^j/j!$. Cuando la marca es un primo, la proposición 4.2 hace el cociente arbitrariamente pequeño con $\lambda>0$ fijo y presupuesto fijo $\tau=1/8$. Se elige primero la dimensión y luego la escala aritmética.

Estudiamos el problema variacional de sustituir una marca por una pareja. La suma de las dos variables de una pareja se descuenta del presupuesto. En toda la nota se trata de expresiones de términos principales. No se usa una fórmula asintótica para dos marcas primas, que en general exigiría resultados aún desconocidos.

## 2. Parejas simétricas

Fijar $\lambda,\tau>0$. Admitir funciones $f_j$ de $j$ parejas $(u_i,v_i)$ no negativas, simétricas por permutación de parejas, en $L^2$ del simplex $\sum s_i\le\tau$ con $s_i=u_i+v_i$, prolongadas por cero. Grado cero escalar, $f_j=0$ por encima de cierto $k$. Ahora $T$ integra las dos componentes de la última pareja y $(Df)_j=Tf_{j+1}$. Para $\|f\|^2=\sum\alpha_j\|f_j\|_2^2$ se tiene

$$
\lambda\|(I+D)f\|^2\ \ge\
\max\{(\sqrt\lambda-\tau)_+^2,\ (\lambda/2)e^{-2\tau^2/\lambda}\}\|f\|^2. \tag{1}
$$

En efecto, por Cauchy con peso $\prod s_i$ en las últimas $r$ parejas,
$$
\|T^rf_j\|_2^2\le
\frac{\tau^r}{r!}\int\prod_{i=j-r+1}^j s_i\,|f_j|^2
\le\frac{\tau^{2r}}{r!(j)_r}\|f_j\|_2^2 .
$$
En el primer factor se integra $\prod s_i^{-1}$ en las $r$ parejas. Al fijar $s_i$, la longitud de integración de $u_i$ es $s_i$, quedando el volumen del simplex en las $s_i$. En el segundo paso se suman los $(j)_r=j!/(j-r)!$ productos ordenados de índices distintos, que en conjunto están acotados por $(\sum s_i)^r$. El peso $\alpha_{j-r}/\alpha_j=(j)_r/\lambda^r$ cancela el factorial descendente. Así
$$
\|D^r\|\le \frac{(\tau/\sqrt\lambda)^r}{\sqrt{r!}} .
$$
El primer término de (1) usa $r=1$, sugerencia del coordinador. El segundo usa la inversa finita $\sum_{r=0}^k(-D)^r$ y Cauchy en $\sum 2^{-r/2}(\sqrt2\tau/\sqrt\lambda)^r/\sqrt{r!}$, a lo sumo $\sqrt2 e^{\tau^2/\lambda}$. La positividad se mantiene para cualquier intensidad fija, por pequeña que sea y cualquiera que sea la dimensión.

## 3. Coordenadas libres

Sea $L\to\infty$ e $I$ un intervalo de $m=\lfloor cL^2\rfloor$ enteros, $c>0$ fijo. Sea $E$ la familia de parejas contenidas en $I$ de una o varias diferencias pares positivas fijas, grado máximo $\Delta$. Definir
$$
b(S)=\mathfrak S(S)=\prod_p (1-|S\bmod p|/p)(1-1/p)^{-|S|},
\qquad
\lambda=c\sum_h b(\{0,h\})>0
$$
con suma sobre las diferencias elegidas. Se admite una función $f_S$ independiente para cada $S\subset I$ de tamaño $\le k$, sin simetría. Soporte $\sum_{a\in S}t_a\le\tau$ en el ortante no negativo. Usar cero para tamaños mayores. Escribir $T_B$ para integrar las coordenadas de $B$. Los dos funcionales son
$$
w=\|f\|^2=\sum_U L^{-|U|}b(U)\|f_U\|_2^2,\quad
v=\sum_U L^{-|U|-2}\sum_{e\cap U=\varnothing} b(U\cup e)
\left\|\sum_{B\subseteq e} T_B f_{U\cup B}\right\|_2^2, \tag{2}
$$
con $e\in E$, $\|f_\varnothing\|_2=|f_\varnothing|$. La expresión interior se obtiene de la identidad de borrado (8) del artículo aplicándola dos veces. El análogo formal del momento diagonal da (2). En particular se permite diseñar las funciones de manera diferente para cada arista e incluso para conjuntos sin parejas. No se exige convergencia aritmética uniforme para esas elecciones.

Para todo $k$ fijo, uniformemente sobre $w>0$,
$$
\liminf_{L\to\infty} v/w\ \ge\
\max\{(\sqrt\lambda-\sqrt\Delta\,\tau)_+^2,\quad
(\lambda/2)e^{-2\Delta\tau^2/\lambda}\}. \tag{3}
$$

## 4. Masas de las extensiones

Uniformemente en $|U|\le k$, $b(U)>0$,
$$
Z_U:=\sum_{e\cap U=\varnothing}b(U\cup e)
=(\lambda+o(1)) L^2 b(U).
$$
Es la media de Gallagher con $U$ fijo y dos desplazamientos ligados. Para verla, truncar el producto en $y=\tfrac14\log m$, con módulo primorial $Q\le\sqrt m$ para $m$ grande. En cualquier conjunto de tamaño $\le k+2$ y diferencias de tamaño menor que $m$, el factor de cola es $1+o(1)$ uniforme. Los primos sin colisiones cuestan $O_k(1/y)$ en el logaritmo y los que dividen una diferencia cuestan $O_k(\log m/(y\log y))$. Los productos truncados están acotados por $O_k((\log y)^{k+2})$ por Mertens, y los admisibles están acotados inferiormente por una constante positiva de $k$, separando los primos $\le 2(k+2)$. Para promediar la serie truncada de $U\cup\{a,a+h\}$ usar siempre exponente $-|U|-2$, incluso en las coincidencias provisionales. Por cada primo, para cada residuo de prueba evitado por $U$, una traslación uniforme de $\{0,h\}$ lo evita con probabilidad $1-|\{0,h\}\bmod p|/p$. La media sobre un período es por tanto el producto de las dos series truncadas. Los extremos incompletos y las coincidencias retiradas cuestan $O_{k,h}((Q+1)(\log y)^{k+2}/m)=o(1)$ en media. Esto prueba la fórmula y también permite omitir todos los $U$ con $b(U)=0$, pues toda extensión suya tiene peso cero.

## 5. Descenso ponderado

Promediar en (2) para $U$ dado con probabilidades $p_U(e)=b(U\cup e)/Z_U$. Sea $A$ el operador que promedia los dos términos con $|B|=1$ y $D$ el que promedia el único término con $B=e$. Si $\beta=\min_U Z_U/(L^2 b(U))=\lambda+o(1)$ sobre $U$ admisibles de tamaño $\le k$, Jensen da
$$
v\ge\beta \|(I+A+D)f\|^2.
$$
Se tiene $\|A\|=o(1)$ para $k$ fijo. En efecto Jensen, la cota del cuadrado de la suma por dos veces la suma de cuadrados, y $\|T_{\{a\}}\|^2\le\tau$ dan
$$
\|Af\|^2\le
\frac{2\tau}{\beta}\sum_{U,e\cap U=\varnothing,\ a\in e}
L^{-|U|-2}b(U\cup e)\|f_{U\cup\{a\}}\|_2^2 .
$$
Cada $S=U\cup\{a\}$ se forma de a lo sumo $k\Delta$ maneras y se pierde un factor $1/L$ respecto a su norma, con cociente de series $O_k((\log y)^{k+2})$ si $b(S)>0$.

Para $D^r$ se promedian caminos de $r$ extensiones por aristas sucesivamente disjuntas. Si $|U|+2r>k$ el término es cero. El producto de las probabilidades de un camino hasta $S$ es a lo sumo $b(S)/(b(U)(\beta L^2)^r)$. Jensen para los caminos y Cauchy como en §2 dan
$$
\|D^r f\|^2
\le \frac{\tau^r}{r!\beta^r}\sum_S L^{-|S|} b(S)\int |f_S|^2
\sum_{\text{caminos a } S}\prod_{\{a,b\}\ \text{añadidas}} (t_a+t_b).
$$
Fijado $S$, la lista de aristas añadidas determina el comienzo. Al permitir todas las listas ordenadas de aristas de $E[S]$ incluso con repetición, la suma es a lo sumo $(\sum_{\{a,b\}\in E[S]}(t_a+t_b))^r\le(\Delta\tau)^r$. Se concluye como en §2 con $\sqrt{\Delta}\tau/\sqrt\beta$ en lugar de $\tau/\sqrt\lambda$, restando el $o(1)$ de $A$ antes de elevar al cuadrado. La cota final es independiente de $k$ tras tomar el límite.

## 6. Alcance

Cuando $\sqrt\lambda>1+\sqrt\Delta\,\tau$ ni siquiera se consigue $v<w$, necesario para un argumento directo de ausencia de parejas por el primer momento. Para $H\ge2$ basta aplicar esto a la diferencia 2, con $\Delta=2$. No se descarta que el peso dé masa a intervalos libres de parejas y también a otros con muchas, ni un argumento diferente mediante momentos superiores o selección adaptativa. No se ha probado una cota inferior para primos gemelos reales.
