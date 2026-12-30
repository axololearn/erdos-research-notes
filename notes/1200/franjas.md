# Proporción fija para todo centro racional de denominador polilogarítmico

30 de diciembre UTC. [Fuentes](frontera.md). Usamos la sugerencia del [lector de productos](../review-1200-centro.md) de forzar un factor primo de escala variable y un segundo factor ordinario. Obtenemos el enunciado de [centro §1](centro.md) con la condición de desviación $qb_p\not\equiv h\bmod p$ de [racional §1](racional.md), para todo $q\le (\log N)^B$, $(q,h)=1$ y $|h|\le AqN$. Así hay al menos $\kappa N$ posiciones sin cubrir si el coste en las excepciones por encima de la potencia de corte es $\le\kappa$, ahora con $\kappa$ dependiendo también de B.

## 1. Un factor primo

Se retiran las excepciones como en centro. Conservar de racional §2 el signo, la constante c y la condición de admisibilidad $\psi_q$. Poner $L=\log N$. Elegir una constante $0<\delta<1/4$ tan pequeña que $\log((1-\delta)/\delta)>K+2$. Subdividir la banda entre $N^\delta$ y $N^{1-\delta}$ en intervalos consecutivos $(M,(1+\eta)M]$ con $\eta>0$ constante suficientemente pequeña según A, descartando el último incompleto. Por Mertens quedan al menos una unidad de masa recíproca en primos admisibles en las bandas completas, pues los divisores de q son menores que el extremo inicial y la última banda cuesta $O_\delta(1/L)$ por el teorema de los primos.

Como hay $O(L)$ bandas, cada una de coste $O(1/L)$, hay $\gg L$ bandas con $Z_1\gg M/L$ primos admisibles. En cada una tomar como primer factor cualquiera de esos primos. Para el segundo elegir un intervalo de enteros de longitud y extremos $\asymp Y=qN/M$ tal que cada producto dé $n\in[1,N]$ si es entero. Esto se consigue reduciendo el extremo superior de un intervalo interior para $\sigma(qn-h)/c$ de longitud $\gg qN$ en un factor $1+\eta$ y dividiendo por M, como en racional §2. El número $Z_2$ de segundos factores admisibles satisface $Z_2\gg Y\varphi(q)/q$ por la prueba de (1) de esa sección.

## 2. Conductores

Para cada banda buena se verifica (3) de racional §4 con $Z^r$ cambiado a $Z_1Z_2$. Sean $S_1,S_2$ las sumas de caracteres sobre las opciones respectivas. Para los caracteres primitivos no principales de conductor hasta $L^H$ con H fijo arbitrario, la suma de cuadrados de $S_2$ es $\ll Y^2L^{-1+o(1)}$ por [productos §1](productos.md), uniformemente porque $\log Y\asymp L$. Para la primera se tiene
$$
               \sum_\chi |S_1(\chi)|^2\ll M^2/L^2.
$$
En efecto, considerar la matriz de todos esos caracteres sobre todos los primos de la banda antes de seleccionar. En su matriz de Gram por filas las diagonales son $O(M/L)$ y las otras entradas son $O(M/L^{2H+3})$ por Siegel–Walfisz aplicado al producto con el conjugado del otro carácter, no principal por primitivismo y distinción, de módulo a lo sumo $L^{2H}$.
Hay $O(L^{2H})$ filas. La norma del Gram es $O(M/L)$ por suma de filas en valor absoluto. El indicador de selección de los primos admisibles tiene norma cuadrada $O(M/L)$, lo que prueba la cota sin imponer distribución a esta selección. Cauchy y el peso por conductor $O_K(1/\varphi(q))$ dan error $o(Z_1Z_2/\varphi(q))$.

En cada banda $R<l\le 2R$ de conductores mayores, la gran criba multiplicativa en cada factor, Cauchy y el peso de racional §4 dan a lo sumo
$$
     \ll L^{o(1)}\frac{\sqrt{(M+R^2)M(Y+R^2)Y}}R
     \ll L^{o(1)} MY\left(1/R+1/\sqrt M+1/\sqrt Y+R/\sqrt{MY}\right).
$$
Sumar hasta $qN^{d_*}$ con $d_*<1/2$ fijo y $H>B+4$ para obtener el mismo error.

## 3. Supervivientes

La prueba de racional §5 se aplica sin más cambios. En cada banda buena sobreviven $\gg Z_1Z_2/\varphi(q)\gg N/L$ parejas, con las constantes uniformes por el mismo argumento secuencial de centro §3. En total sobreviven $\gg N$. Cada n determina el producto entero de tamaño $O_A(qN)$ y cada primer factor es un divisor primo superior a $N^\delta$, con una sola banda posible. Por tanto n ocurre $O(1/\delta)$ veces. Se concluye como en centro §3 restituyendo las excepciones.
