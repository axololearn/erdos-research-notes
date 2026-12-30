# Sumas con una condición triangular en un orden arbitrario

30 de diciembre de 2026 UTC. Lema para separar los contactos de un camino en el 84. La regularidad aritmética por incremento de energía es anterior. Se da la versión elemental necesaria para que quede claro el papel del orden.

## 1. Lema

En un grupo cíclico G de orden N tomar tres listas $a_i,b_i,c_i$, $1\le i\le l$, cada una sin repeticiones. Suponer $a_i+b_i=c_i$. Sea $C=\{c_i:1\le i\le l\}$. Si
\[
                   a_j+b_k\notin C\quad(j<k),                       \tag{1}
\]
entonces $l=o(N)$. El orden puede ser cualquiera, sin relación con el de los representantes enteros. En el triángulo inferior se permiten todas las sumas.

En particular vale para enteros de tamaño $O(n)$ con $l=o(n)$, tomando N bastante mayor que todas las diferencias pertinentes.

## 2. Una descomposición elemental

Usar medidas uniformes, Fourier normalizado y convolución por promedios. Supongamos $l\ge\delta N$ con $\delta>0$ fija, y poner $\eta=\delta/100$. Fijar $\xi=\eta^5$. Se puede encontrar una partición del grupo en cajas de caracteres, complejidad acotada en función de $\delta$, y una descomposición
\[
                 1_C=f+g+h
\]
con las siguientes propiedades. El número M, acotado en función de $\delta$, es al menos uno y domina tanto el número de caracteres como el número de intervalos de cada coordenada.

* f es la media condicional de $1_C$ en la partición. Para un $\rho=\rho(M)>0$ solo una fracción a lo sumo $\eta$ de G cae a distancia circular menor que $\rho$ de algún borde en las coordenadas de esas cajas, medidas en vueltas.
* $\|g\|_2\le\xi$, $\|\widehat h\|_\infty\le\epsilon(M)$. Aquí $\epsilon(M)>0$ se puede prescribir después de fijar la función $\rho(M)$ y antes de iniciar la construcción.

Para comprobarlo, comenzar sin caracteres. Cada nuevo carácter que se añada se divide en K intervalos de igual longitud para algún K. Por traslación uniforme de la cuadrícula puede elegirse el origen de modo que una fracción a lo sumo $\eta 2^{-j}$ quede a distancia menor que $\eta 2^{-j}/(2K)$ de los bordes del carácter añadido en el paso j. Por tanto sirve $\rho(M)=\eta 2^{-M}/(2M)$. Se permiten nuevas coordenadas con el mismo carácter.

Desde una partición de complejidad M refinar hasta que la diferencia de $1_C$ con su media en el refinamiento tenga coeficientes de Fourier de módulo a lo sumo $\epsilon(M)$. Si falla, añadir el carácter testigo con $K>20/\epsilon(M)$ mínimo. Se aproxima uniformemente por una función de la nueva coordenada de módulo uno con error menor que $\epsilon(M)/2$. La diferencia de medias gana norma dos al menos $\epsilon(M)/2$ por correlación. Así el cuadrado de la norma de la media aumenta al menos $\epsilon(M)^2/4$. Este proceso requiere una cantidad acotada de pasos según M porque esa energía es a lo sumo uno. Si la diferencia g entre la nueva media y la anterior al inicio de todo este refinamiento tiene norma a lo sumo $\xi$, parar. Sirven la media anterior f y el residuo final h. De otro modo se ha ganado más de $\xi^2$ de energía. Reiniciar desde la nueva complejidad, a lo sumo $\lceil\xi^{-2}\rceil$ veces. Esto da la cota uniforme requerida.

## 3. El lugar del orden

Tomar B donde todos los caracteres de la partición de f distan menos de $\rho/5$ de cero. Su densidad es al menos
$\beta=\lceil 10/\rho\rceil^{-M}$. Basta una caja de esa densidad por palomar con ese número de intervalos por coordenada y trasladarla por uno de sus puntos. Fijar $\epsilon(M)=\beta\eta^4$ en §2. Poner $p=1_B/\mathbb E1_B$ y $K=p*\widetilde p$ con $\widetilde p(x)=p(-x)$. K es simétrica, de media uno y a lo sumo $1/\beta$. Para todo conjunto D se tiene
\[
     \sum_{a,b\in D}K(a-b)\ge |D|^2
\]
por Cauchy aplicado a la convolución de $1_D$ con p.

Para todos salvo $O(\eta N)$ índices i se tiene a la vez
\[
  \frac1N\sum_{j<i}K(a_j-a_i)\ge\eta,\qquad
  \frac1N\sum_{k>i}K(b_k-b_i)\ge\eta.                             \tag{2}
\]
En efecto si I viola la primera condición, al sumar sobre I y añadir la diagonal sale $|I|^2\le 2\eta N|I|+|I|/\beta$. Para la segunda se invierte el orden. Por tanto se pierden a lo sumo $4\eta N+2/\beta$ índices.

Descartar también los i para los que $c_i$ está cerca del borde según §2 o $f(c_i)<\eta$. Son a lo sumo $2\eta N$ por la media condicional y la inyectividad de la tercera lista. Por último descartar los índices para los que
\[
   \mathbb E_{x,y}K(x)K(y)|g(c_i+x+y)|>\eta^4 .
\]
Son a lo sumo $\eta N$ por media y $\|g\|_1\le\xi$. Queda algún i para N suficientemente grande según $\delta$.

Tomar $P(x)=K(x)1_{\{a_j-a_i:j<i\}}(x)$ y $Q(y)=K(y)1_{\{b_k-b_i:k>i\}}(y)$. Entonces
\[
             \mathbb E_{x,y}P(x)Q(y)1_C(c_i+x+y)>0 .
\]
En efecto, sobre esos soportes f permanece en la caja de $c_i$, porque cada K se apoya en $B-B$. La contribución de f es al menos $\eta^3$ por (2). El error de g cuesta a lo sumo $\eta^4$ y el de h a lo sumo
$\|\widehat h\|_\infty\|P\|_2\|Q\|_2\le\eta^4$ por Fourier y Parseval. Así existe una suma $a_j+b_k\in C$ con $j<i<k$, contradicción.

## 4. Forma robusta

En realidad, si $l\ge\delta N$, hay $\Omega_\delta(N^2)$ parejas $j<k$ con $a_j+b_k\in C$. En la última esperanza basta **un** i bueno, pues cada sumando está acotado por $1/\beta^2$ y la esperanza es al menos $\eta^3-2\eta^4$. Los órdenes N comienzan a partir de un umbral fijo según $\delta$. Véase la [lectura](../review-84-triangular.md).
