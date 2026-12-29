# Los centros que cubren las filas y una criba uniforme de los recorridos

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 711](fuentes.md). La [estimación con curvas](interseccion.md) para rectas horizontales fuerza al menos del orden de L centros para cubrir una fracción fija de las filas. Aquí se obtiene un factor adicional $\log\log n$ incluso si se elige un punto de la fila distinto del inicio. El ingrediente externo es el [teorema 16 de Bourgain y Garaev](https://arxiv.org/pdf/1211.4184#page=10) sobre sumas cortas de inversos.

## Enunciado

Sean M primos distintos $p\in(n/2,n]$, con una progresión entera $S_p$ de paso p y longitud $n^\epsilon\le L<n/4$ por cada uno, con $\epsilon>0$ fijo. Los inicios son arbitrarios. Poner $U=\bigcup S_p$.

1. Sin hipótesis de tamaño sobre U, para cada p y entero c hay a lo sumo $O_\epsilon(L/\log\log n)$ filas $S_q$ con $q\ne p$, $c\in S_q$ y algún punto de $S_q\cap S_p$ distinto de c.
2. Para cualquier conjunto C de enteros sea J el número de filas que toca. Se tiene
$$
                J\ll_\epsilon\frac{|U|}{L}
                                  \left(1+\frac{|C|}{\log\log n}\right).
$$
En particular si $|U|\le M$, cubrir una fracción fija de todas las filas requiere $|C|\gg_\epsilon L\log\log n$, dependiendo también la constante de esa fracción.

## 1. Candidatos primos en un intervalo

Si $c+tq\in S_q\cap S_p$ con $0<|t|<L$ y $a_p$ el inicio de la primera fila, entonces $t q\equiv a_p-c\bmod p$. Cuando $a_p\equiv c$ es imposible. Separar los signos y poner $a=\pm(a_p-c)$, no nulo módulo p. Para cada $1\le t<L$ hay a lo sumo un entero $u\in(n/2,n]$ tal que $t u\equiv a\bmod p$, pues la longitud de la banda es menor que p. Se desean sólo los u primos.

Sea $A_d$ la cantidad de tales parejas $(t,u)$ con $d\mid u$, sin condición de primalidad. Uniformemente para $1\le d<p$,
$$
               A_d=\frac{(L-1)n}{2pd}
                      +O_\epsilon\big(L(\log n)^{-1/3}\big).            \tag{1}
$$
En efecto se pide que el residuo $a d^{-1} t^{-1}\bmod p$ pertenezca al intervalo cíclico de residuos de los enteros en $(n/(2d),n/d]$. Éste tiene $n/(2d)+O(1)$ elementos. Por el teorema citado cada suma de Fourier de la sucesión en una frecuencia no nula tiene módulo
$$
           \ll \frac{(\log\log p)^3\log p}{(\log(L-1))^{3/2}}L
           \ll_\epsilon L(\log\log n)^3/\sqrt{\log n}.
$$
Para precisar la discrepancia, poner $R=\lfloor p/\sqrt{\log p}\rfloor$. Ampliar el intervalo en R posiciones por cada lado, o contraerlo en las mismas cantidades, usando todo el grupo o el vacío si se rebasa su tamaño. Convolucionar cada indicador resultante con la ley uniforme en $[-R,R]$. Se obtiene respectivamente una mayorante y una minorante del indicador inicial. En ambos casos el término constante cuesta adicionalmente $O(LR/p+L/p)$. Por las sumas geométricas, en cada frecuencia de representante $\pm h$ con $1\le h\le p/2$ el coeficiente de la serie de Fourier tiene módulo
$$
             \ll h^{-1}\min(1,p/(hR)).
$$
Su suma es $O(1+\log(p/R))=O(\log\log p)$. Absorber las potencias de $\log\log p$ prueba (1).

## 2. Cuadrado de criba

Sea $z=\lfloor(\log n)^{1/40}\rfloor$ y usar índices libres de cuadrados hasta z. Los símbolos $\mu,\varphi$ son las funciones de Möbius y Euler. Definir
$$
 G=\sum_{r\le z}\mu(r)^2/\varphi(r),\qquad
 y_r=\frac{\mu(r)}{\varphi(r)G},\qquad
 \frac{\lambda_d}{d}=\sum_{\substack{r\le z\\d\mid r}}\mu(r/d)y_r .
$$
Así $\lambda_1=1$, $|\lambda_d|\le d$ y $\sum_{d\le z:\,r\mid d}\lambda_d/d=y_r$ por inversión. Además $G\gg\log z$. Basta usar $1/\varphi(r)\ge1/r$ y que hay proporción positiva de enteros libres de cuadrados hasta cada entero N, por la cota $N\sum_{j\ge2}j^{-2}<0.65N$ para los demás.

Todo primo de la banda contribuye uno al cuadrado $(\sum_{d\mid u,d\le z}\lambda_d)^2$. Sumar este cuadrado en todas las parejas y usar (1) para $[d,e]\le z^2$, el mínimo común múltiplo. El factor de la parte principal es
$$
       \sum_{d,e\le z}\frac{\lambda_d\lambda_e}{[d,e]}
        =\sum_{r\le z}\varphi(r)y_r^2=1/G
$$
por la identidad $\gcd(d,e)=\sum_{r\mid d,e}\varphi(r)$. El error es $O_\epsilon(z^4 L(\log n)^{-1/3})=o(L/\log\log n)$. Queda demostrada la primera parte.

## 3. Cobertura por centros

Para cada una de las J filas tocadas elegir un único centro $c_q\in S_q\cap C$. Contar las incidencias restantes después de quitar **sólo la pareja asignada** de cada fila. Si $m(y)$ es la multiplicidad restante en y, entonces
$$
             \frac{J^2(L-1)^2}{|U|}
              \le\sum_y m(y)^2
              \le J(L-1)+O_\epsilon(J |C| L/\log\log n).
$$
En efecto para una primera fila p y un centro c asignado a la segunda, sólo se pueden usar las q de la primera parte. Dos filas distintas se cortan a lo sumo en un punto porque dos índices distintos en la misma fila difieren en módulo menos que el otro primo. Esto da la segunda afirmación, también si $J=0$.

El primer apartado acota la multiplicidad de cada par de extremos en los recorridos de tres aristas incluso en casos excepcionales. La [estimación por distribución](distribucion.md) da una conclusión más fuerte para masa típica en el régimen crítico. La criba de aquí no identifica aún un conjunto pequeño de centros que deba cubrir las filas.

## Control exacto

El [programa de centros](../../experiments/711/centros.py) reconstruye las listas de candidatos a primo y las cuentas por múltiplos de d con y sin la inversión módulo p. Comprueba el cuadrado y los pesos con fracciones exactas. Para $(n,p,L-1,z)=(127,103,25,7)$ y $(521,389,32,10)$ aparecen respectivamente hasta seis y nueve candidatos primos en un solo signo al recorrer todos los residuos no nulos. Son ensayos de las identidades, sin pretensión de evaluar las constantes implícitas.

    python3 -I -B experiments/711/centros.py
