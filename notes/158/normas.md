# Multiplicidad en ventanas de longitud raíz

30 de diciembre de 2026 UTC. [Frontera](frontera.md). Mejoramos el resultado de [polinomios](polinomios.md), con la misma notación y todas sus hipótesis. En $[X,2X]$ hay $\gg\sqrt X$ sumas distintas con tres representaciones, las seis posiciones en cada testigo distan entre sí a lo sumo $O(\sqrt X)$ y las tres sumas de índices conservan un paso positivo fijo. Se pueden elegir $X^{1/2-o(1)}$ testigos sin compartir índices. Por tanto ni siquiera se puede reparar este defecto cambiando $O(X^{1/2-\epsilon})$ de los términos en ese tramo para ningún $\epsilon>0$.

## 1. Variar el módulo

En [polinomios §§1–2](polinomios.md) considerar la misma sucesión de $q,a$ y mantener fijo un paso por ahora. En [cuadrática §3](cuadratica.md), para escoger t se puede sustituir el primo por
$$
                           t=v^2+w^2 ,
$$
con $v,w>0$ coprimos que recorren dos clases fijas módulo $M=16b_0^2Q$. Para los factores primos de $16b_0^2$ imponer $v\equiv1,w\equiv0$ a todas las potencias presentes. Módulo Q representar el residuo no nulo exigido para t por una suma de dos cuadrados, posible porque dos subconjuntos de cardinal $(Q+1)/2$ de $\mathbb F_Q$ se intersectan. En particular $t$ es impar y primo con q. Las condiciones de h módulo Q y $16b_0^2$ se mantienen. Módulo t elegimos
$$
                         h\equiv q w/v ,
$$
pues v es unidad y $(w/v)^2\equiv-1$. Para cada t los pares primitivos distintos proporcionan clases distintas. En efecto su determinante tendría que ser múltiplo de t, pero tiene módulo menor que t por estar ambos en el cuadrante abierto con norma euclídea $\sqrt t$. El determinante cero implica igualdad.

Sea $h_0\in[0,Mt)$ una solución, fijada para cada par. Recorreremos
$$
      h=h_0+Mt k,\quad K\le k\le1.01K,\qquad
      v,w\in[Y,1.01Y] .
$$
K e Y se tomarán grandes, primero escogiendo K fijo y después haciendo tender Y a infinito. La proporción de pares primitivos en las clases fijadas converge a una constante positiva por inclusión y exclusión. En efecto, para cada primo que no divide M se conserva una proporción $1-1/p^2$, y los divisores comunes primos mayores que D se descartan con coste $O(Y^2/D)$ por suma de cuadrados, contando todas las parejas de múltiplos positivos hasta $2Y$.

Si $R(t)$ es un polinomio real con coeficiente principal irracional y grado positivo, $R(v^2+w^2)$ se equidistribuye módulo uno sobre tales pares. Se puede truncar la condición de coprimalidad como arriba. En cada combinación fija de progresiones resultantes se aplica Weyl en v con uniformidad en w, ya que el coeficiente principal irracional en v permanece fijo.

## 2. Frecuencias y dos límites

Para cada carácter de las fases de [polinomios §4](polinomios.md) se tienen polinomios $H_i$ de (3), multiplicados por las correspondientes frecuencias $\nu_i$. Escribamos $z=h/t$ y expresémoslos en $\mathbb Q[z,t,t^{-1}]$. Si a lo largo de infinitos pasos **no** hay en cierto $H_i$ monomios
$$
                         z^j t^l,\qquad j>0,\quad l\ge0,          \tag{1}
$$
entonces $H_i$ es universalmente la combinación de $a,q,t$ de polinomios §4.

Para comprobarlo, volver a la variable h independiente de t. Todo coeficiente de $h^j$, $j>0$, tendría sólo potencias de t con exponente estrictamente menor que $-j$. Esto permite todas las comparaciones de polinomios §3. En detalle, para el mayor grado m en las potencias de los seis índices, los coeficientes de $h^{3m},h^{3m-1},h^{3m-2}$ tras las cancelaciones sucesivas contienen las potencias $t^{-m},t^{-m},t^{1-m}$ respectivamente, por $S^m,S^{m-1}d,S^{m-1}h$. En cada caso el exponente es al menos el opuesto del grado en h. Se requieren pues las tres cancelaciones de (4) de aquella nota. Después de sustituir $h=q(1-2x)$, todos los coeficientes de potencias no negativas de t deben ser constantes en x. Esto basta para el argumento de los tres órdenes $m,m-1,m-2$ que excluye $m\ge3$, para anular las diferencias de signos cuando $m=2$ y para la reducción final al grado uno.

Supongamos ahora que al menos uno de los polinomios del carácter no es universal. A partir de cierto paso, se presenta (1) en alguno de ellos. Consideremos los promedios sucesivos, primero en los pares con Y tendiendo a infinito y después al crecer K, con $q,a$ fijos en ese paso. Basta controlar en media sobre los pares el valor absoluto del promedio interior en k.

En éste podemos suprimir todas las potencias negativas de t. El error tiende a cero para K fijo, pues $z=h_0/t+Mk$ permanece acotado. Tomar el mayor j positivo que quede en la fase $\sum_i\nu_i H_i$. El coeficiente principal en k será
$$
                       M^j\sum_i \nu_i R_i(t)
$$
con $R_i$ racionales polinómicos, no todos cero. La dependencia arbitraria de $h_0/t$ sólo afecta a los coeficientes inferiores.

Por independencia racional, ese coeficiente es una constante irracional o se equidistribuye por §1. Para cualquier pendiente principal $\xi$ definir $B_K(\xi)$ como el máximo del módulo del promedio exponencial sobre los k indicados con polinomio de grado j de coeficiente principal $\xi$ y coeficientes inferiores arbitrarios. Es continua en el círculo por compacidad de los coeficientes módulo uno, acotada por uno y tiende a cero para cada irracional por el argumento usual de Weyl uniforme en los coeficientes inferiores. Para recordar la uniformidad, en grado uno se suma una geométrica. En grado mayor la desigualdad de van der Corput con H diferencias fijas controla el cuadrado por $O(1/H)$ más una combinación acotada de promedios de grado $j-1$ y coeficientes principales $ij\xi$ para $1\le i\le H$, que tienden a cero en módulo por inducción. Al final se hace crecer H.

Así en el primer caso basta $B_K(\xi)\to0$. En el segundo el límite superior al crecer Y está acotado por $\int B_K$, que tiende a cero por convergencia dominada.

## 3. Positividad

Si todos los polinomios del carácter son universales, el carácter es el exponencial de
$$
                       \nu\cdot(Aq+Ba+Ct)
$$
para vectores enteros fijos. Si C no se anula la media tiende a cero al crecer Y. En caso contrario la fase tiende a cero módulo uno al crecer el paso de la sucesión $q,a$ por (2) de polinomios. En esta prueba no se restringe $t\nu$ de antemano.

Aplicar la misma autocorrelación positiva F de polinomios §4. Basta truncar la serie de Fourier con error uniforme menor que la décima parte de su integral. Elegir un único paso con $8\alpha|qu-a|<1/10$, válido para la dicotomía anterior de todos los caracteres retenidos, y con parte real positiva para los caracteres universales con $C=0$.
Por §2 se puede fijar K tan grande como queramos para que, para todo Y suficientemente grande, la suma de los módulos de las contribuciones de los demás caracteres retenidos no pase de la mitad de la integral. La frecuencia cero sola aporta la integral y todas las de parte real positiva ayudan por los coeficientes no negativos. Así una proporción positiva de los parámetros da los seis índices en el abierto con las tres sumas de partes enteras iguales.

## 4. Localización y coste de coincidencias

En las variables originales $n_0+L X_{j,\pm}$, el término común dominante es
$$
           L\frac{t^2(z^3-z)}{2q},\qquad
           2Y^2\le t\le2\cdot1.01^2Y^2,\quad
           MK\le z\le M(1.01K+1).
$$
El resto es $O(Y^2)$ para los parámetros fijados. Tomar $Y$ para que $L(2Y^2)^2(MK)^3/(2q)=1.2X$. Al elegir antes K suficientemente grande, los seis índices están en $[X,2X]$ y su diámetro es $O(\sqrt X)$. Se obtienen $\gg Y^2\gg\sqrt X$ ternas contando repeticiones.

Por cada S entero sólo hay $O(1)$ ternas de parámetros **para una misma suma**. En efecto la suma de la pareja central difiere por menos de dos de
$$
                  2P(S)+2\alpha(d+t)^2 .
$$
Esto fija $d+t$ positivo entero con multiplicidad acotada. Entonces $dh=qS+a$ y $d^2+h^2=(d+t)^2-q^2$ fijan d y h positivos salvo permutación y recuperan t. El residuo de h módulo t determina el par y después k por §1.

Además, para la misma suma, $2P(S)$ se determina con error $O(X)$, de modo que sólo son posibles $O(1)$ valores de S por crecimiento. Esto da la cota de sumas distintas.

## 5. Índices sin repetir

Fijemos una posición $n=X_{j,\pm}$ antes de restituir el cambio de variable, y pongamos $m=qn+a\asymp X$. Para $j=\pm1$,
$$
                    m-2jq^2=(h\pm q)(d\mp jq).
$$
El signo es el de la posición. El número de divisores de un entero positivo de orden X es $X^{o(1)}$, y d y h fijan t por §4.

Para $j=0$ tenemos
$$
 (m-dh)^2=q^2(d^2+h^2+q^2),\qquad
 ((h^2-q^2)d-mh)^2=q^2(m^2+h^4-q^4).
$$
La segunda igualdad se obtiene completando el cuadrado en d. Así $m^2-q^4$ es diferencia entre un cuadrado entero y $h^4$, pues la raíz racional de un entero es entera cuando existe. Usando la factorización como diferencia de cuadrados hay de nuevo $X^{o(1)}$ posibilidades para h. Cada una deja a lo sumo dos opciones para d, pues $h>q$.

De las sumas distintas retener un testigo por cada una. Al escoger uno y eliminar todos los que comparten algún índice con él sólo se pierden $X^{o(1)}$ testigos por paso. La selección codiciosa da la conclusión.
