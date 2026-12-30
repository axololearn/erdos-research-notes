# Ordenar por la masa que falta en lugar del tamaño del primo

30 de diciembre UTC. Este es el primer paso de [umbral](umbral.md), con [antecedentes](frontera.md). Se normalizan los conteos de supervivientes por el producto de densidades de las clases complementarias.

## 1. Notación

Sean $0<a\le1$, $u>0$. Considerar sucesiones con $X\to\infty$, primos elegidos en un conjunto P hasta X, con $\sum_{p\in P}1/p\le\log(1/a)+o(1)$, una clase arbitraria por primo y un intervalo de n enteros consecutivos con $\log n/\log X\to u$. Escribir
$$
 V(P)=\prod_{p\in P}(1-1/p),\qquad
 g=\frac{\#\{\text{posiciones sin cubrir}\}}{n V(P)}.
$$
Las constantes implícitas de este archivo pueden depender de los parámetros límite fijos. En particular $V(P)\gg_a1$.

Diremos que $l(a,u),h(a,u)$ son cotas si para cada una de tales sucesiones
$$
               l(a,u)\le\liminf g\le\limsup g\le h(a,u).
$$
En particular $l\le1\le h$ por la selección vacía. Las funciones clásicas f y F de la criba lineal de dimensión uno son cotas independientes de a. En efecto completar los primos omitidos con clases independientes uniformes deja g invariante en esperanza. Para la lista completa usar la [criba de Jurkat y Richert, como en Granville (1)](https://dms.umontreal.ca/~andrew/PDF/Sieve.Remark.20.09.26.pdf#page=2).

Por el teorema chino se trabaja en un intervalo trasladado con restos individuales a lo sumo uno. Se puede tomar nivel $n^{1-\epsilon}$ para cada $\epsilon>0$ fijo y dejarlo tender al exponente uno al final. Para evitar variaciones del cociente límite se puede encajar el tope X entre dos potencias fijas próximas de n y usar Mertens. Se emplean las normalizaciones
$$
  f(u)=0,\qquad F(u)=2e^\gamma/u\qquad (0<u\le2),\qquad
  (uf)'(u)=F(u-1),\qquad (uF)'(u)=f(u-1)\qquad (u>2).
$$
La última identidad vale también para $1<u\le2$. Se tiene $f\le1\le F$ y por las ecuaciones f es creciente en sentido amplio y F decreciente en sentido amplio. Para $u\ge1$,
$$
                    F(u)-f(u)=2e^\gamma\rho(u-1)/u ,
$$
pues la diferencia multiplicada por u cumple la ecuación de Dickman con el dato inicial constante. En particular para $v>1$ se tiene $v\rho(v)=\int_{v-1}^v\rho(t)dt$, por derivación y el valor en 1. La función es no negativa, no creciente y $\rho(v)\le 1/\lfloor v\rfloor!$. Así $f,F$ tienden a uno con error menor que cualquier exponencial decreciente, y por las ecuaciones vale lo mismo para sus derivadas respecto de cero.

## 2. Denominador comprimido

Sea $H_a(z)$ la probabilidad de que la suma de los puntos de un proceso de Poisson en $[a,1]$ de intensidad $dt/t$ sea menor que z. Para $0<z\le1$ vale exactamente
$$
    H_a(z)=(z+a)\omega(1+z/a),\qquad
       \omega(t)=\frac{F(t)+f(t)}{2e^\gamma}\quad(t\ge1).              \tag{1}
$$
Para demostrarlo, al expandir por el número de puntos y dividir por la probabilidad a del proceso vacío, se llega tras escalar por a a
$$
 G(w)=1+\sum_{k\ge1}\frac1{k!}\int_{x_i\ge1,\ \sum x_i<w}
                                         \prod_{i=1}^k\frac{dx_i}{x_i},
                  \qquad w=z/a .
$$
No hace falta tope superior en $x_i$, pues $z\le1$. La suma es localmente finita, $G=1$ hasta 1 y $wG'(w)=G(w-1)$ para $w>1$. En efecto en la derivada el último $x_k$ vale $w-\sum_{i<k}x_i$. Multiplicar por $w=\sum_i x_i$ y usar simetría de la medida superficial con factor constante permite cancelar $x_k$ por k veces, dejando la integral en $k-1$ variables. Por las ecuaciones de §1, $G(w)=(w+1)\omega(w+1)$. Esto demuestra (1).

Para $0<u\le2$ se tiene la cota superior
$$
                         h(a,u)=1/H_a(u/2).                            \tag{2}
$$
En efecto tomar $0<d<u/2$, $Y=X^d$, y $\mathcal D$ los productos libres de cuadrados por debajo de Y formados con primos de P. La [forma cuadrática de Selberg, como en Davis §2](https://itsdavis.com/solved-conjectures/results/erdos-ruzsa-prime-covers/missing-primes/) da
$$
    g\le\frac1{V(P)\sum_{m\in\mathcal D}1/\varphi(m)}+o(1).
$$
Los restos no requieren su estimación precisa. Con $A=\sum_{m\in\mathcal D}1/\varphi(m)$ y los pesos $\lambda_j=\mu(j)j A^{-1}\sum_{m\in\mathcal D,j\mid m}1/\varphi(m)$ se tiene $|\lambda_j|\le j/\varphi(j)$ por cierre en divisores. Así $(\sum|\lambda_j|)^2\le Y^{2+o(1)}=o(n)$. La diagonalización del término principal vale para toda P, sin exigir que Y supere el máximo primo.

El denominador es la probabilidad de que una suma de exponentes $t_p=\log p/\log X$, escogidos de modo independiente con probabilidades $1/p$, sea menor que d. Escribir $m_X=\sum_{p\in P}1/p$ y $a_X=e^{-m_X}$. Para cada p poner
$$
             v_p=\exp\left(\sum_{q\in P,\ q\ge p}1/q\right).
$$

Uniformemente $t_p\le 1/v_p+o(1)$ por Mertens aplicado a la cola hasta X. Basta usarlo para $p>\log X$ porque $v_p$ está acotado. En el proceso de Poisson en $[a_X,1]$, separar los intervalos
$$
                         [1/v_p,e^{1/p}/v_p)
$$
que forman una partición salvo extremos. La suma de los puntos es al menos la suma de $1/v_p$ por intervalos ocupados. Cada indicador de ocupación tiene probabilidad $1-e^{-1/p}$. Aumentarla a $1/p$ activando algunos intervalos vacíos independientemente en cada coordenada. El coste esperado añadido en exponentes $t_p$ es a lo sumo $\sum t_p/p^2=o(1)$. El coste por el error uniforme en Mertens también es $o(1)$ porque el número esperado de ocupaciones es acotado. Por tanto la suma de exponentes seleccionados está acotada por la suma de los puntos más un error positivo que tiende a cero en probabilidad. Si $a_X<a$ la probabilidad de un punto adicional bajo a es $o(1)$ por el límite de coste. Si $a_X\ge a$ basta añadir los puntos que falten para aumentar la suma.

Así el límite inferior del denominador es al menos $H_a(d)$ por continuidad en d positivo. Dejar $d\uparrow u/2$ prueba (2). La acotación de coste se hizo con $1/p$, incluso para los primos pequeños.

## 3. Recursión en progresiones

Supuestas cotas l y h localmente acotadas y continuas conjuntamente salvo quizás sobre un número finito de líneas de u constante, para cada $u>1$ son nuevas cotas inferior y superior, respectivamente,
$$
     1-\int_1^{1/a}(h(av,uv-1)-1)\,dv,\qquad
     1+\int_1^{1/a}(1-l(av,uv-1))\,dv .                             \tag{3}
$$
Las propiedades se refieren a $0<a\le1$, $0<u<\infty$. No se supone monotonía en u.

Partir de la selección hasta $\log X$. Su g normalizado tiende a uno por §1 aplicado tras completar hasta $X^\epsilon$ y dejar $\epsilon$ fijo tender a cero al final. Añadir los demás p de P en orden. En la clase elegida para p, las condiciones previas recaen sobre un intervalo de $n/p+O(1)$ índices y una clase por cada primo anterior, por invertibilidad del paso. Llamar $g_p$ al cociente normalizado en ese intervalo y $V_{<p}$ al producto previo. Quitando las bajas una sola vez, se tiene
$$
      g=1+\sum_{p\in P,\ p>\log X}
                      \frac{V_{<p}}{p V(P)}(1-g_p)+o(1).             \tag{4}
$$
Se usa la telescopía de productos, y los redondeos cuestan $O_a(X/n)=o(1)$.

Tomar cualquier subsucesión y, en ella, primos de la suma con $v_p\to v$. Entonces $1\le v\le1/a$. Los primos anteriores tienen masa a lo sumo $\log(1/(av))+o(1)$ y son a lo sumo $p\le X^{1/v+o(1)}$. El intervalo de índices tiene longitud $n_p\ge X^{u-1/v-o(1)}$. Para aplicar las cotas elegir $X'=\max(p,X^{1/v})$. Si el intervalo es largo, dividirlo en intervalos iguales de talla
$$
            \left\lfloor\min(n_p,X^{u-1/v})/\log X\right\rfloor ,
$$
omitiendo un resto de talla relativa $o(1)$. La nueva talla tiene exponente límite $uv-1>0$ respecto de $X'$. Así todos los cocientes normalizados de los bloques cumplen las cotas de límites para $(av,uv-1)$, pues se pueden elegir en cada X los bloques extremos. El resto afecta en $o(1)$. Resulta
$$
                 l(av,uv-1)\le\liminf g_p\le\limsup g_p\le h(av,uv-1).
$$
Esto vale para toda subsucesión como la indicada.

En (4) los pesos son $v_p(1+o(1))/p$ uniformemente y por tanto equivalen a las longitudes de los intervalos $[v_p e^{-1/p},v_p]$. Éstos particionan desde uno hasta un extremo $r_X\le1/a+o(1)$ y tienen malla tendente a cero. Tomando una subsucesión con $r_X\to r$, el paso a integrales es válido. En efecto sobre cada v interior de $[1,r]$ fuera de los extremos de mallas se aplican las cotas de límites anteriores a los primos correspondientes, y todos los $g_p$ están acotados por $1/V(P)$. Basta usar Fatou en ambos sentidos con esas funciones constantes por intervalo y prolongadas por uno fuera de la partición. Finalmente extender las integrales de r hasta $1/a$ debilita ambas cotas ya que $l\le1\le h$. Esto da (3). El argumento también cubre una suma vacía.
