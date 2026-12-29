# Dos alternativas en los exponentes uno y dos

29 de diciembre de 2026 UTC. Combinación de [intervalos](intervalos.md) y [mínimos móviles](moviles.md) para [Erdős 600](https://erdosproblemaday.com/problem/600). Sea $F_r(n)$ el máximo de aristas con entre uno y $r-1$ triángulos por arista. Poner
$$
       u_r(n)=\log(F_{r+1}(n)/F_r(n)),\quad
       f_r(n)=-\log(2F_r(n)/n^2),\qquad
       q_r(n)=F_{r+1}(n)/F_r(n)-1.
$$
Para $h\in[0,(\log 2)/2)$ y $d>0$, contar con peso $1/n$ hasta N los centros n desde 3 tales que
$$
             q_2(j)\ge d/\log j\quad
             \text{para todo entero }j\ge3,\quad |\log(j/n)|\le h .
$$
Llamar $G(N)$ a esa suma. Para $r\ge3$ fijo y $a,b>0$ llamar $S_r(N)$ a la suma de $1/n$ sobre centros desde 3 hasta N con
$$
             q_r(j)\ge a/(\log j)^2\quad
             \text{para todo entero }j\ge3,\quad |\log(j/n)|\le b/\log n.
$$

**Proposición.** Si K es la constante de [mínimos móviles](moviles.md) correspondiente a r y $E=2\sqrt{Ka}+4K b$, entonces
$$
 4S_r(N)+\log(1+G(N)+\log\log N)
       \ge (1-4E)\log\log N-O_{r,h,d,a,b}(1).                                \tag{1}
$$

* Si $G(N)\ll (\log N)^\alpha$ para algún $0<\alpha<1$, entonces para cada r fijo y cada $\delta>0$ se pueden tomar $a,b>0$ suficientemente pequeños para que $S_r(N)\ge((1-\alpha)/4-\delta)\log\log N-O(1)$. En particular se alcanzarían conjuntamente el exponente uno en el radio y dos en la ganancia, sin la pérdida de $\epsilon$ de la cota incondicional.
* Si para algún r fijo se tiene $S_r(N)=o(\log\log N)$ para todo par $a,b>0$, entonces $G(N)=(\log N)^{1-o(1)}$ para cada $h,d$ fijos del enunciado. En este caso se puede escoger d arbitrariamente grande antes del límite.

Son consecuencias condicionales de una comparación incondicional. No se sabe cuál de las dos hipótesis llega a cumplirse. Tampoco son alternativas exhaustivas entre sí.

## 1. De los centros de r a una cota para la densidad del primer salto

Conservar la prueba del apartado 3 de [mínimos móviles](moviles.md#3-del-mínimo-hacia-atrás-a-una-ventana-centrada) tomando $\omega(x)=b/\log x$ y $\phi(j)=a/(\log j)^2$. En lugar de sumar a infinito, integrar hasta $\log N$. Cuando el centro elegido allí falla, la cota para V con $m=\lfloor e^t/2\rfloor$ es
$$
       V(\lfloor e^t\rfloor)
          \le \frac{2\sqrt{Ka}+4K b}{\log m}+O_K(e^{-t})
          = E/t+O_{r,a,b}(1/t^2).
$$
Cuando se cumple el umbral se usa la cota uno y el mismo cambio de variable monótono de esa prueba. Por tanto para cada $3\le n\le N$ su desigualdad (1) da
$$
        f_r(n)\le 2 S_r(N)+2 E\log\log N+O_{r,a,b}(1).                       \tag{2}
$$
También $f_2(n)\le f_r(n)+O_r(1)$. En efecto en un óptimo para $F_r(n)$ las aristas pertenecen por lo menos a un triángulo, por lo que hay al menos $F_r(n)/3$ triángulos. En el grafo auxiliar de triángulos que comparten arista cada grado es a lo sumo $3(r-2)$. Se pueden seleccionar ávidamente al menos la fracción $1/(1+9(r-2)^2)$ de los triángulos a distancias mutuas al menos tres. Sus aristas son disjuntas y ningún triángulo adicional puede tenerlas como sus tres lados, pues sería adyacente a más de un seleccionado. Esto da $F_2(n)\ge F_r(n)/(1+9(r-2)^2)$.

## 2. Contribución de la ganancia espectral

Usar las funciones $j(t),U(t),f(t)$ y el conjunto Z de la [demostración para el primer salto](intervalos.md#1-mínimos-en-ventanas-solapadas). Para t hasta $\log N-h$ el orden $j(t)$ es a lo sumo N. Al integrar (5) de aquella nota entre $A$ fijo grande y $\log N-h$, los dos términos de f sin exponencial se cancelan excepto dos intervalos de borde. Su contribución es al menos una constante negativa pues el intervalo final contribuye una cantidad no negativa. Por (2) y la cota inferior en (6) de la misma nota para la medida de Z, resulta para N grande
$$
        \int_A^{\log N-h} U(t)\,dt
         \ge c_{r,h,a,b}(\log N)^{1-4E}\exp(-4S_r(N))-O_{h}(1).
$$
El lado izquierdo no supera la suma hasta N del mínimo de $u_2$ en cada ventana con peso $1/n$. Cuando el centro se cuenta en G se acota el mínimo por $\log 2$ usando la [extracción de la mitad](cociente.md). En otro caso se acota por $d/\log n+O_{h,d}(1/\log^2 n)$ para n grande. Así
$$
     c_{r,h,a,b}(\log N)^{1-4E}\exp(-4S_r(N))
            \le (\log2) G(N)+d\log\log N+O_{r,h,d,a,b}(1).
$$
Tomando logaritmos se obtiene (1). Para la segunda consecuencia basta tomar primero $E<1/4$ y luego dejar $E\downarrow0$ en el límite inferior de $\log(1+G(N))/\log\log N$.
