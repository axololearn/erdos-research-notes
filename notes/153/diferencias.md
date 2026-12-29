# Un criterio directo por diferencias cortas ausentes

29 de diciembre de 2026 UTC. Observación auxiliar para [Erdős 153](https://erdosproblemaday.com/problem/153), sin hipótesis de un patrón ni pretensión de prioridad. Sea A de Sidon de n enteros, mínimo cero y máximo D, con $n\ge2$. Denotar por H(x) el número de enteros positivos hasta x que no se representan como diferencia de A. Para cada entero positivo L con $3L\le D$ escribir $u_L=|A\cap[0,L]|$ y $v_L=|A\cap[D-L,D]|$. Entonces

$$u_L^2+v_L^2\le4(n+H(3L)).$$

En efecto, sea $f(x)$ el número de representaciones de x como a+i con a en A y $0\le i<L$ entero. Las $L(L-1)$ parejas de desplazamientos distintos aportan como máximo una representación cada una a la suma de cuadrados, y los iguales aportan n cada uno. Así $\sum f(x)^2\le L(L-1)+nL$. Por otra parte, $\sum f(x)f(x-2L)$ cuenta las soluciones de $a-b=2L+j-i$, una por cada par i,j salvo cuando la diferencia solicitada falta. Los valores solicitados son positivos, menores que 3L y cada uno se pide a lo sumo L veces. Por ello

$$\sum_x(f(x)-f(x-2L))^2\le2L(n-1+H(3L)).$$

En $0\le x<2L$ el segundo sumando dentro del cuadrado es cero y la suma de f allí es al menos $Lu_L$. En $D+L\le x<D+3L$ el primero es cero y la suma del segundo alcanza al menos $Lv_L$. Cauchy en cada franja da la desigualdad.

Al recortar los huecos por los intervalos $[L/2,L]$ con L diádico, la cantidad de tramos es a lo sumo $1+u_L(u_L+1)/2\le 5(n+H(3L))$. Como sus longitudes suman $L/2$, resulta

$$
Q(A)\ge \frac1{20n^2}\sum_{L=2^i,\ i\ge0,\ 3L\le D}\frac{L^2}{n+H(3L)}.
$$

En particular, si $H(3L)\le C(L^2/D)(1+\log(D/L))$ para las escalas diádicas entre $\sqrt{nD}$ y $D/3$, entonces $Q(A)\gg_C\log\log n$. En efecto, $D\ge n(n-1)/2$, hay al menos una constante por $\log n$ escalas y se obtiene la suma armónica en el número de escala contado desde arriba. La hipótesis de cobertura de diferencias es fuerte. Si H(x) es una fracción fija de x, la cota puede limitarse a una constante.

El [control por enumeración](../../experiments/153/check_missing.py) recorrió 1 027 conjuntos de Sidon normalizados de diámetro entre 1 y 17 y 4 531 ventanas. Se ejecuta con `python3 -I -B experiments/153/check_missing.py`. Comprueba aritméticamente las desigualdades de energía y la suma diádica finita.
