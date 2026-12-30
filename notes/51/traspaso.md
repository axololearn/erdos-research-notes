# Transferencia de los factores pequeños, incluso sin soporte inicial

30 de diciembre de 2026 UTC. [Problema 51](frontera.md). Se combinan [la progresión con excepciones](progresion.md) y [el lema de cofactores](rugosos.md). En el primer argumento se conservaban las bases de un solo entero d. Si faltan algunas de ellas se puede enviar la parte pequeña completa de cada predecesor a los nuevos primos. Para ello se han de elegir varios d a la vez. Repetir el mismo d en todos los puestos dejaría un problema de distribución en módulos con una potencia prescrita grande.

## 1. Resultado

Existen constantes absolutas $\tau>0$ y C con la siguiente propiedad. Para cada W par fijo y clase reducida u módulo W existe $\epsilon_W>0$ tal que para todo y suficientemente grande, $L=\log y$, $Z=y^\tau$, $N=\prod_{p\le y}p^{e_p}$ con exponentes enteros no negativos, se tiene $R(\varphi(N))\le C$ bajo estas tres hipótesis.

* $\sum_{p\le Z}e_p\le y^{1/2}$. Se permite cualquier conjunto de primos ausentes hasta Z, incluido dos.
* Los primos ausentes en $(Z,y/2]$ tienen suma recíproca a lo sumo $\epsilon_W$.
* En $(y/2,y]$ hay a lo sumo $\epsilon_W y/L$ primos $P\equiv u\bmod W$ con $e_P\ne1$.

Fuera de esta clase en la ventana superior no hay restricción. Se puede tomar $\epsilon_W$ uniforme en u por finitud. La conclusión mejora en flexibilidad el [teorema 2 de Haytoumi](https://github.com/ahaytoumi97/formal-conjectures/blob/ee7c261d68ce07395fdeed9521b50d1052386726/erdos51_consolidated.pdf), cuya constante para su propio dominio es mucho mejor. La misma prueba de aquí produce $m/\varphi(m)\le(1+o(1))/\tau$ y $\varphi(m)=\varphi(N)$.

Tomar $\delta,\xi,z=y^\delta,S=y^{0.492},j=\lceil1/\delta\rceil+1$ del [lema de cofactores](rugosos.md). Fijar $\tau=\delta/(2(j+1))$. Así $Z<z$. El tope Z de los primos que se quieren borrar es menor que el umbral z de la criba del cofactor.

## 2. Fijar las valoraciones en W

Hay una clase reducida v módulo $W'=W\operatorname{rad}(W)$ tal que $v\equiv u\bmod W$ y las valoraciones $v_r(P-1)$ en los primos $r\mid W$ son todas fijas para $P\equiv v\bmod W'$. En efecto para $r^a\parallel W$ y $u\equiv1\bmod r^a$ tomar $v\equiv1+r^a\bmod r^{a+1}$, y si no, tomar cualquier elevación de la clase de u. Unir por el teorema chino del resto. Llamar g al producto de esas potencias exactas de los primos de W. Es fijo y par. Trabajar sólo dentro de la clase v.

Tomar $d\le Z$ coprimo con W y $\sigma=1$ o un primo de $(z,S]$. Pedir
$$
  P\in(y/2,y],\qquad P\equiv v\bmod W',\qquad P-1=g d\sigma c,\qquad
                   p\mid c\Longrightarrow p>Z .                         \tag{1}
$$
La última condición y la exactitud en g hacen único d para cada P. Como en [progresión §2](progresion.md), antes de retirar candidatos hay al menos
$$
   \frac{c'_W y}{d\sigma L\log Z}-E'(d,\sigma),
       \qquad \sum_{d,\sigma}E'(d,\sigma)\ll_W y/L^3
$$
candidatos, con $c'_W>0$. Se criba hasta Z con nivel $y^{0.001}$ sobre la progresión de módulo $W'd\sigma$ y se omiten los primos de W. En estos últimos la exactitud ya está garantizada. Los módulos de restos no superan $y^{0.494}$ para y grande.

Retirar a los que no tienen exponente uno y a los que llevan en $P-1$ algún primo ausente **superior a Z**. Por el primer párrafo y la estimación de parejas de [progresión §2](progresion.md) el coste es $\le\theta y/L$ para cualquier $\theta>0$ prefijado si $\epsilon_W$ es suficientemente pequeño, ahora con Z en lugar de z en el tramo intermedio. Las ausencias inferiores no se examinan. Llamar $F(d)$ al conjunto de las $\sigma$ para las que quedan menos de $c'_W y/(2d\sigma L\log Z)$ candidatos. Cada retirado cuesta a lo sumo $1+1/\delta$ incidencias pues las $\sigma$ primas superan z. Por tanto
$$
 \sum_{d\le Z,\ (d,W)=1}\frac1d\sum_{\sigma\in F(d)}\frac1\sigma
             \ll_{W,\delta}(\theta+L^{-2})\log Z.
$$
Al hacer $\theta$ suficientemente pequeño, los d para los que la suma interior es menor que $\xi/j$ constituyen un conjunto D de masa $H_D=\sum_{d\in D}1/d\gg_W\log Z$. En ninguno de ellos falla $\sigma=1$. Cada caso sin fallo ofrece más de $y^{0.505}$ portadores.

## 3. Evitar los bloques excepcionales a todas las alturas

Usar el conjunto $\mathcal B\subset[1,z]$ de [rugosos §5](rugosos.md), de masa recíproca $O(L^{-3})$. Tomar una lista de j enteros $d_i\in D$, con repeticiones permitidas. Poner
$$
        U=(g/2)^j\prod_{i=1}^j d_i .
$$
Para todo entero $1\le b\le Z$, $Ub\le(g/2)^j Z^{j+1}\le z$ para y grande. Podemos escoger la lista de forma que
$$
          \sum_{\substack{b\le Z\\Ub\in\mathcal B}}1/b=o(1).                \tag{2}
$$
En efecto muestrear cada $d_i$ independientemente con probabilidad $1/(d_i H_D)$. Agrupar las contribuciones a la esperanza por $k=Ub$. Cada una antes de normalizar vale $(g/2)^j/k$, y hay como máximo $d_{j+1}(k)$ descomposiciones, donde $d_l$ cuenta las factorizaciones ordenadas en l enteros positivos. Se puede incluir la constante $(g/2)^j$ en el último factor. Para esta cuenta se necesita la posibilidad de tomar un ahorro arbitrario en la excepcionalidad.

Por [rugosos §5](rugosos.md) podemos usar $\sum_{k\in\mathcal B}1/k\ll_j L^{-(j+1)^2-4}$, al ser j fijo. Por Cauchy–Schwarz la esperanza está acotada por
$$
 \frac{(g/2)^j}{H_D^j}
 \left(\sum_{k\in\mathcal B}\frac1k\right)^{1/2}
 \left(\sum_{k\le z}\frac{d_{j+1}(k)^2}{k}\right)^{1/2}
 \ll_{W,j}\frac{L^{-2}}{H_D^j}.
$$
La última suma interior es $O_j(L^{(j+1)^2})$ por el producto de Euler truncado. En cada primo p su factor es $1+(j+1)^2/p+O_j(1/p^2)$, ya que $d_l(p^a)=\binom{a+l-1}{l-1}$. Esto da (2).

Fijar la lista elegida y tomar $E=\bigcup_i F(d_i)$, una familia de primos con suma recíproca menor que $\xi$. Por el lema de cofactores para $Ub\notin\mathcal B$ hay más de $y^{0.7}$ primos distintos q en $(y,2y]$ con
$$
       q-1=2^j U b n=b g^j n\prod_i d_i,\qquad
        p\mid n\Longrightarrow z<p\le S,\quad p\notin E.
$$
El cofactor n tiene a lo sumo j factores primos contados con multiplicidad pues $n\le y$.

## 4. Intercambio

A cada p presente hasta Z asignarle un bloque $b=p-1$ y $e_p-1$ bloques $b=p$. Para dos se admite el bloque uno. Borrar las bases cuyos bloques cumplen todos $Ub\notin\mathcal B$. Las conservadas en este tramo tienen suma recíproca $o(1)$ por (2) aplicada a ambos tipos, pues en el primero $1/p\le1/(p-1)$. Por cada bloque de los borrados tomar un primo q como en §3 y j portadores $P_i$ como en (1) con los respectivos $d_i$, asignando en cualquier orden los factores de n y completando con unos. El conjunto E cubre los fallos en **cada** puesto, así que todas las peticiones están admitidas. Podemos mantener distintos todos los q y todos los P, por los mismos tamaños que en [progresión §3](progresion.md). Para cada bloque
$$
                   b\prod_i(P_i-1)=(q-1)\prod_i c_i .
$$
Cada $c_i$ sólo contiene primos presentes superiores a Z y menores que $y/2$, porque $g\ge2$. Borrar también los portadores, insertar los q y multiplicar por todos los $c_i$. No se inserta ningún $d_i$ ni g como factor adicional del nuevo entero m. Sus primos pueden faltar en N. La identidad prueba $\varphi(m)=\varphi(N)$, incluso al borrar dos con exponente mayor que uno. Por Mertens se tiene
$$
  R(\varphi(N))\le \frac m{\varphi(m)}
  \le(1+o(1))\prod_{Z<p\le y}p/(p-1)=(1+o(1))/\tau .
$$
El argumento no cubre huecos de masa arbitraria en la franja intermedia ni el caso sin ninguna progresión casi completa de exponente uno en la ventana superior.
