# Un corte arbitrario entre exponentes uno y exponentes superiores

30 de diciembre de 2026 UTC. Para el [problema 51](frontera.md), escribimos $R(a)=\min_{\varphi(m)=a}m/a$. El [consolidado de Adam Haytoumi del 22 de diciembre](https://github.com/ahaytoumi97/formal-conjectures/blob/ee7c261d68ce07395fdeed9521b50d1052386726/erdos51_consolidated.pdf) deja pendiente en §§6–7 el intervalo $0.5501\ldots\le\lambda\le8/9$ para un corte $Y=y^\lambda$. Seguimos su idea de primos portadores. La novedad propuesta consiste en conectar dos estimaciones sobre los nuevos primos. Para la primera se promedia Brun–Titchmarsh también sobre los bloques. Para la segunda se usa el teorema de Maynard sobre módulos factorizados, con un segundo momento que separa un divisor de una de las variables.

## 1. Resultado

Fijar $\delta=10^{-4}$, $z=y^\delta$, $L=\log y$. Sea $2\le Y\le y$ y
$$
 N=\prod_{p\le y}p^{e_p},\qquad
 e_p=1\quad(p\le Y),\qquad e_p\ge2\quad(Y<p\le y).
$$

**Teorema.** Para $z\le Y\le y$ uniformemente,
$$
                    R(\varphi(N))\le 10000+o(1).                    \tag{1}
$$
Para $Y=y^\lambda$ con $0<\lambda\le1$ fijo el límite superior es a lo sumo $\max(10000,1/\lambda)$. La constante se eligió por comodidad. No hay cota sobre los exponentes superiores. El resultado no controla soportes arbitrarios ni patrones arbitrarios de exponentes.

## 2. Insumos y convención

Se usan Mertens, el teorema de los números primos, Bombieri–Vinogradov con máximo sobre clases reducidas y extremos del intervalo, la criba lineal inferior de dimensión uno a nivel $D\ge w^{2+c}$ para excluir primos hasta w con c fijo positivo y Brun–Titchmarsh ordinario. Para las versiones que bastan ver E1–E4 y E8 del consolidado. Se citan separadamente los dos insumos sobre módulos grandes en las [ventanas intermedias](ventana.md) y [altas](altos.md).

Llamaremos excepcionales a ciertos enteros b entre 2 y z. Se permitirá en cada intervalo $[B,2B)$ de B potencia de dos a lo sumo $O(B/L^4)$ excepciones. La unión de un número acotado de familias así cumple la misma cota. Para cada primo impar $p\le\min(z,Y)$ se usa $b=p-1$. Si b no es excepcional se borra p. Los primos fallidos tienen suma de recíprocos $O(L^{-3})$ por suma diádica, y se borra también 2, cuya función φ vale uno.

## 3. Ventanas a partir de $y^{1/10}$

Escribir $Y=y^\lambda$, $0.1\le\lambda\le1$, y
$$
                 S=y^{\lambda/2-0.0003}.
$$
Para cada primo impar $\sigma\le S$, y también para $\sigma=1$, los portadores son los primos
$$
          Y/2<P\le Y,\qquad P-1=2\sigma c,\qquad
                 \text{todo primo de }c\text{ supera }z .
$$
Llamar provista a $\sigma$ si hay al menos $Y/(\sigma L^3)$ portadores. El 1 está provisto y la suma de recíprocos de los primos impares no provistos hasta S es $O(L^{-20})$.

En efecto, como en el lema 9 de Haytoumi, cribar c a nivel $D=y^{0.00025}$. La densidad local en 2 es $1/2$, en un primo impar divisor de $\sigma$ es su recíproco y en el resto de impares r es $1/(r-1)$. Estas densidades cumplen la condición de dimensión uno uniformemente por Mertens y el producto de supervivencia es $\gg 1/L$. La masa inicial es $\int_{Y/2}^Y dt/\log t$ dividida por $\varphi(2\sigma)$. Como $D=z^{5/2}$, la cota inferior es $\gg Y/(\sigma L^2)$ salvo un múltiplo absoluto de la suma de los errores de progresiones de módulos $2\sigma d$ con $d\le D$. Son menores que $Y^{1/2}y^{-0.00004}$. Cada módulo tiene $O(L)$ representaciones por los posibles divisores $\sigma$ primos o 1. Por Bombieri–Vinogradov la suma absoluta de los errores sobre todos los índices es $O(Y/L^{30})$. La definición de provista da lo afirmado.

Sea $e=\lceil40\log L\rceil$, $M_b=2^e b$. Los dos lemas de [ventana intermedia](ventana.md) y [ventana alta](altos.md) proporcionan para cada b no excepcional al menos $y^{0.8}$ primos
$$
       y<q\le 1000y,\qquad q-1=M_b n,\qquad \Omega(n)\le e,       \tag{2}
$$
con $\Omega$ contado con multiplicidad. Cada factor primo impar de n es provisto o supera Y. En el segundo caso se exige además que aparezca una sola vez. Es menor que y, pues $n\le1000y/2^e<y$ para y grande. En la ventana alta sólo se usan provistos.

## 4. Identidad del totiente

Elegir un q diferente para cada bloque b. No se permite reutilizar un factor primo mayor que Y de n en dos bloques. En la ventana intermedia, el [lema](ventana.md) da $\gg y/(M_b L)$ posibilidades por b. Hay a lo sumo $O(zL)$ factores ya usados, y los múltiplos de uno de ellos eliminan en total $O(zL y/(Y M_b))$ opciones. En la ventana alta basta (2).

Por cada factor primo impar provisto de n, repetido según multiplicidad, usar un portador de ese factor. Si su cantidad es j, usar además $e+v_2(n)-j$ portadores de 1. La cantidad es no negativa. Todos se pueden tomar distintos en todos los bloques, ya que el total es $O(zL)$ y $Y/(SL^3)$ es mayor. No coinciden con los primos borrados hasta z.

En N borrar los primos pequeños elegidos y todos los portadores, que tienen exponente uno. Rebajar en uno el exponente de cada factor superior a Y usado, conservando su base. Insertar los nuevos primos q una vez y multiplicar por todos los c de los portadores. Cada c está soportado en bases conservadas, al ser sus divisores primos mayores que z y menores que $Y/2$. Para cada b, si D designa el producto de los factores de n superiores a Y,
$$
                 bD\prod (P-1)=(q-1)\prod c.
$$
Esto sigue de que $\prod(2\sigma)=2^e n/D$. El cociente entre el totiente final y el inicial es exactamente uno. Los factores de c sólo suben exponentes de bases presentes.

## 5. Ventanas por debajo de $y^{1/10}$

Aquí basta la absorción de Leshner y Haytoumi. Para cada $b=p-1$ no excepcional elegir un primo $q=1+bn$ en $(y,2y]$ con todos los divisores primos de n mayores que $w=y^{0.1}$. Se tienen $\gg y/(bL^2)$ elecciones. Para verlo cribar los n a nivel $y^{1/4}$ con las densidades de §3, sustituyendo $2\sigma$ por b par. El factor local para cada r que divide b es $1/r$ y la condición de dimensión uno sigue siendo uniforme. La suma de los errores sobre b se controla por Bombieri–Vinogradov con el peso del número de divisores de cada módulo $k\le y^{0.2501}$. Por Cauchy–Schwarz, la cota trivial $O(y/\varphi(k))$ por error y $\sum_{k\le y}\tau(k)^2/\varphi(k)\ll L^{O(1)}$ se ahorra cualquier potencia de L. Por tanto el número de excepciones tiene la cota de §2.

Como $b\ge2$, se tiene $n<y$. Descartar n divisibles por el cuadrado de algún primo mayor que w, con pérdida $O(y/(bw))$ por bloque. Excluir también los q ya usados y los n con un primo ya usado, con pérdida $O(z+zy/(bw))$, pues cada n tiene a lo sumo diez factores. Todos los factores de n tienen exponente al menos dos en N. Para cada bloque, borrar p, introducir q y disminuir en uno los exponentes de los factores de n. La igualdad $q-1=(p-1)n$ conserva el totiente.

## 6. Tamaño

En ambos casos el testigo m sólo usa los primos pequeños fallidos, primos entre $\min(z,Y)$ y y y a lo sumo z primos mayores que y. El producto de $p/(p-1)$ sobre los fallidos y los nuevos primos es $1+o(1)$. Por Mertens
$$
 R(\varphi(N))\le\frac{m}{\varphi(m)}
   \le(1+o(1))\frac{\log y}{\log\min(z,Y)}.
$$
Esto da ambas afirmaciones para los rangos indicados.
