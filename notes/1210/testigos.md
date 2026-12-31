# Cuántas distancias hacen falta para distinguir centros

31 diciembre UTC. Consideramos en [1210](frontera.md) una banda $(D,D^2]$ de distancias $d=n-a$. La sexta ficha se refiere al máximo en media. Aquí el centro n y la lista S de distancias son arbitrarios y se necesita que **los mismos residuos** provengan del entero n en todos los primos. Usamos la idea de dos clases de [altura §2](altura.md) para dos centros diferentes. La conclusión es una restricción necesaria sobre configuraciones densas, sin cota uniforme sobre sus máximos.

## 1. Enunciado

Poner $L=\log\log N$ con N grande y
$$
       \exp(L^2)\le D\le N^\eta,\qquad
       u=\log\log D-\log L .
$$
Se toma $\eta>0$ suficientemente pequeño absoluto. Fijar $\delta>0$ suficientemente pequeño y $0\le\lambda<1/2$. Sea $N<n\le2N$ entero. Sea S cualquier conjunto de distancias en la banda indicada con
$$
   \gcd(n-d,n-e)=1\qquad(d\ne e\text{ en }S),\qquad
                 m(S)=\sum_{d\in S} 1/d\ge\delta .
$$
Se elige una tupla de k elementos de S independientes de ley $1/(m(S)d)$. A continuación se pueden sustituir arbitrariamente hasta $\lfloor\lambda k\rfloor$ de los elementos, incluso viendo la tupla entera. Los empates o repeticiones no se eliminan.

Hay una constante C según $\delta,\lambda$ con las siguientes propiedades para N grande.

* Para
$$
   k=\left\lceil\frac{\log N}{(1-2\lambda)(u-C)}\right\rceil,
$$
con probabilidad que tiende uniformemente a uno, el único centro $b\in(N,2N]$ con al menos $k-\lfloor\lambda k\rfloor$ posiciones observadas d en la banda y con $P^-(b-d)>D^{1/10}$ es n. Aquí $P^-$ denota el menor factor primo. El suceso vale a la vez para todos los cambios permitidos.
* Para
$$
   k=\left\lfloor\frac{\log N}{(1-2\lambda)(u+C)}\right\rfloor
$$
ninguna regla que asigne un único centro a una tupla observada acierta con probabilidad tendente a uno uniformemente sobre todos los n, S y cambios. La conclusión vale incluso admitiendo reglas aleatorias con monedas independientes y listas S dadas por **todos** los d de la banda con $P^-(n-d)>D^2$. Con $\lambda=0$ los aciertos pueden reducirse a $o(1)$ y con $\lambda>0$ a lo sumo a $1/2+o(1)$.

Cuando $\log D=(\log N)^\alpha$ para $0<\alpha<1$ fijo, el denominador del umbral es así $(1-2\lambda)(\alpha L-\log L+O_{\delta,\lambda}(1))$. El término $-\log L$ se debe a la posibilidad de concentrar los centros en una clase de un primorial. El ejemplo inferior usa masa constante en una sola banda y no supone que exista ninguna violación de la conjetura de Erdős.

## 2. Coste de la intersección

Poner $z=D^{1/10}$ y $U_b$ el conjunto de d de la banda con $P^-(b-d)>z$. Se cumple
$$
         m(S\setminus U_n)\le z/D,\qquad
         m(S\cap U_b)\ll L/\log D\qquad (b\ne n).                 \tag{1}
$$

En efecto cada primo hasta z excluye a lo sumo un elemento de S. Fuera de esas exclusiones podemos aplicar la criba de dimensión dos para la segunda estimación, evitando las clases n y b. Damos el detalle con [el lema fundamental empleado por DotCSV en (6)](https://erdosproblemaday.com/submission/5y8ej9). En $X<d\le2X$ con $D\le X<D^2$, usar los primos $3\le p\le D^\xi$ para una constante positiva fija $\xi<1/10$ suficientemente pequeña para que $\log(\lfloor 2X\rfloor-\lfloor X\rfloor)\ge2A\xi\log D$, con A la constante de ese lema. El número de d así cribados es
$$
 \ll X\prod_{3\le p\le D^\xi}(1-2/p)\prod_{\substack{3\le p\le D^\xi\\p\mid b-n}}
                   \frac{p-1}{p-2}
             \ll\frac{XL}{(\log D)^2}.
$$
En efecto el segundo producto es $O(L)$ por Mertens hasta $\log N$ y porque por encima hay a lo sumo $\log N/L$ divisores primos. Dividir por X y sumar $O(\log D)$ intervalos da (1).

El centro verdadero acepta la tupla sin cambios con excepción de probabilidad $\le kz/(D\delta)=o(1)$. Para que otro centro sea posible tras los cambios ha de aceptar al menos $k-2\lfloor\lambda k\rfloor$ entradas de la tupla original. Por (1), la probabilidad de que esto suceda con algún otro centro es a lo sumo
$$
           N\,2^k\left(C_\delta e^{-u}\right)^{(1-2\lambda)k}=o(1)
$$
para C suficientemente grande en la primera elección de k. El mismo argumento vale para $\delta$ fijo cualquiera y sin la cota superior en D, mientras $D^2<N-1$.

## 3. Muchos centros con las mismas clases

Poner $x=\log N/L^2$ y $Q=\prod_{p\le x}p$, de modo que $\log Q=O(\log N/L^2)$. Tomar los n múltiplos de Q en $(N,2N]$ y definir $S_n$ por la prueba $P^-(n-d)>D^2$ dentro de la banda. Son listas admisibles porque un factor común dividiría la diferencia de las distancias, menor que $D^2$. Para $\eta$ suficientemente pequeña se tiene
$$
        m(S_n)\ll 1 \quad\text{para todos},\qquad
        \mathbb E_n m(S_n)\gg 1 .                                \tag{2}
$$
La primera se cumple incluso usando sólo $P^->D^\xi$, por la criba de §2 con una sola clase en cada primo.

Para la media observar que toda distancia pertenece a
$$
          T=\{D<d\le D^2:\gcd(d,Q)=1\},\qquad
          m(T)\asymp\frac{\log D}L=e^u.
$$
Aquí la estimación es bilateral por el mismo lema con $x$ en lugar de $D^\xi$, ya que $\log D/\log x\to\infty$. Para la cota inferior se omite el último intervalo diádico incompleto. Fijado $d\in T$, se debe evitar para cada $x<p\le D^2$ una sola clase en la variable $n/Q$, que recorre $\asymp N/Q$ enteros consecutivos. Aplicar de nuevo el lema fundamental en dimensión uno, eligiendo $\eta$ tan pequeña que el error relativo sea menor que medio. Entonces
$$
    \Pr_n(d\in S_n)\asymp
       \prod_{x<p\le D^2}(1-1/p)\asymp L/\log D .
$$
Esto prueba (2).

Por tanto, para $\delta$ suficientemente pequeño, hay una familia de $J\gg N/Q$ centros con $m(S_n)\ge\delta$. En el modelo donde el centro se elige uniformemente en esa familia, se observa una tupla de $\ell$ distancias sin cambios y se pide un centro, el acierto medio de cualquier regla está acotado por
$$
      \frac1J\left(\frac{m(T)}\delta\right)^\ell .                 \tag{3}
$$
En efecto, para cada posible tupla la probabilidad condicionada al centro que la regla señale es a lo sumo $\prod_i(\delta d_i)^{-1}$, y basta sumar sobre $T^\ell$. Para una regla aleatoria vale la misma desigualdad por promedio.

## 4. Sustituciones

Usar la segunda elección de k en §1. Poner $r=\lfloor\lambda k\rfloor$ y $\ell=k-2r$. Así $\ell\le\log N/(u+C)+2$. El logaritmo de (3) está acotado por
$$
             -\log N+O(\log N/L^2)
                   +(\log N/(u+C)+2)(u+O_\delta(1)).
$$
Como $u\le L$, esto tiende a menos infinito si C es grande. Cuando $\lambda=0$ hemos terminado.

Con cambios permitidos, observar las primeras $\ell$ distancias W de la muestra del centro n y sortear un centro b independiente de n **condicionalmente a W**, con la misma ley condicionada que n. La coincidencia $b=n$ tiene probabilidad $o(1)$ por (3), aplicada a esta regla aleatoria sobre W.

Quedan dos tramos consecutivos de r posiciones cada uno. Por una moneda justa y ajena al proceso dejar intacto uno de ellos y sustituir el otro por r muestras frescas de la ley de b. Condicionando a W, la tupla observada junto a $(n,b)$ tiene distribución simétrica al intercambiar esos dos nombres, pues son independientes e idénticamente distribuidos, los tramos proceden uno de cada centro y la moneda decide cuál. Toda regla tiene entonces la misma probabilidad de acertar n que b. La suma de ambas probabilidades no supera $1+\Pr(n=b)=1+o(1)$. Puede fijarse un centro verdadero y la aleatoriedad de las sustituciones por promedio, conservando la cota superior de aciertos incluso si la regla usa monedas privadas. Esto prueba la segunda afirmación.

## 5. Uso necesario de una sola banda en el problema original

Para una lista S admisible cualquiera de distancias en $[1,n)$ con $N<n\le2N$, poner $m=m(S)$. Si $m\ge L$, existe una banda del §1 tal que con la distribución armónica de **la restricción de S a esa banda** basta tomar
$$
               k=\left\lceil
                  \frac{\log N}{(1-2\lambda)(m/2-\log L-C_\lambda)}
                             \right\rceil                       \tag{4}
$$
para la conclusión superior del §1. La masa concreta de la banda no tiene que ser constante. El resultado sólo exige que se conozca la banda, después de fijarla a partir del conjunto inicial. Admitiendo sólo distancias enteras positivas menores que b, con la prueba común $P^-(b-d)>d^{1/20}$ en cada posición recibida también se puede prescindir de dar la banda al evaluar los candidatos.

En efecto, formar bandas descendiendo desde $N^\eta$ por raíces cuadradas, hasta la última con $D\ge\exp(L^2)$. Para cada una escribir $m_D=m(S\cap(D,D^2])$ y sea $B=\max_D m_D\log D$. Tenemos
$$
                     m\le 2\log\max(B,L^2)+O_\eta(1).             \tag{5}
$$
Las distancias mayores que $N^\eta$ aportan sólo $O_\eta(1)$ por la criba universal de [precio §4](precio.md) con todos los primos fijados, por sumación parcial en la parte superior.

Las bandas de $\log D>\max(B,L^2)$ suman a lo sumo dos por la serie geométrica de $B/\log D$. El resto queda por debajo de $\exp(2\max(B,L^2))$, luego la misma criba prueba (5). Así $B\gg e^{m/2}$.

Usar una banda que alcance B. El fallo de aceptación de la primera tupla por el centro verdadero cuesta a lo sumo
$$
       k D^{-9/10}/m_D\le k D^{-9/10}(\log D)/B=o(1).
$$
En cada observación original, otro centro pasa la prueba con probabilidad $\ll L/B\ll L e^{-m/2}$ por (1). Es válida la misma cota si la prueba usa el corte variable de arriba, pues en la demostración se puede tomar $\xi<1/20$. Repetir la unión del §2 da (4). Esto muestra el alcance de la identificación para toda violación hipotética del 1210, sin excluir que ocurra. El ejemplo del §3 da la precisión del coste en masa fija de una banda y no demuestra optimalidad en (4).
