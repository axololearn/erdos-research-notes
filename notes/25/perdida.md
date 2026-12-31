# Cuánto puede caer la proporción de supervivientes al observar divisores de un acierto

31 de diciembre UTC. [Antecedentes](frontera.md). Se combinan [conservar](conservar.md) para el producto y [escalas §3](escalas.md) para contar los enteros en ciertas uniones. Se descartan testigos con una pérdida logarítmica superior al coste de su número de primos. No se requiere independencia de listas de residuos auxiliares.

## 1. Una estimación uniforme en intervalos

Para $b\ge1$ poner
$$
   L(b)=\left(\sum_{p^a\Vert b}\sqrt{a\log p}\right)^2,\qquad
   \Omega_o(b)=\sum_{p^a\Vert b,\ p>2}a .
$$
Trabajar con una lista inicial de dígitos en cada uno de un número finito de primos. Sea A **cualquier** parte del producto de esas listas con medida de Haar al menos $1-\delta$. Escribir $h_b(n)$ para la probabilidad de A al fijar $z\equiv n\bmod b$ en el profinito, incluso si hace falta añadir posiciones al producto.

Hay constantes absolutas $c,C>0$ con la siguiente propiedad. Sean $X\ge 3$, $T>R\ge0$. Los $1\le n\le X$ en que existe un entero b con
$$
        L(b)\le c\log X,\qquad \Omega_o(b)\le R,\qquad
                    h_b(n)\le e^{-T}                              \tag{1}
$$
tienen proporción a lo sumo
$$
     C\beta\big(1+\log(1/\beta)\big),\qquad
 \beta=\min\left(1,\delta\left(1+
      \frac{2(T+\log(1+4/(T-R)))}{T-R}\right)\right).              \tag{2}
$$
Usamos cero para el límite cuando $\beta=0$. La elección de b puede depender de todo n.

La ausencia del dos en $\Omega_o$ será útil en §2. Fijar todos los dígitos impares del punto x. En el árbol de dígitos binarios elegir el primer nivel a donde algún $b=2^a d$ con d impar cumpla (1) para x. El nivel cero también se prueba. Si hay varios d elegir el menor. Cada prueba sólo usa el prefijo binario ya leído. Esto particiona la región W donde hay algún b admisible en cilindros binarios para los dígitos impares fijados.

Usar $u=(T-R)/4$, $f=1_A+u e^{-T}$. Aplicar [conservar (1)](conservar.md) sobre los dígitos impares para cada valor **completo** de los dígitos binarios, y promediar. En W retener los dígitos del divisor impar d seleccionado. Fuera de W no retener ninguno. El precio medio es a lo sumo $R\mu(W)$. Para estimar el término de $\log f_S$ en W tomar de nuevo un cilindro binario de selección a impares fijados. Promediar $f_S$ en todas las prolongaciones binarias de ese cilindro da exactamente $h_b(x)+u e^{-T}$. En efecto, en toda la celda están fijos tanto d como los dígitos impares retenidos, y sólo se habían sorteado los demás dígitos impares. Por Jensen, la media de $\log f_S$ en la celda es a lo sumo $-T+\log(1+u)$. En el resto se usa $\log(1+u e^{-T})$.

La media de $\log f$ es al menos $\log(1+u e^{-T})-\delta(T+\log(1+1/u))$. Combinando con el precio y usando $\log(1+u)\le(T-R)/4$ resulta
$$
       (3/4)(T-R)\mu(W)\le\delta\big(T+\log(1+1/u)\big).
$$
Así $\mu(W)\le\beta$. W es una unión finita de clases porque $\log b\le L(b)$. Si $c\log X<1$, sólo puede aparecer $b=1$ o $b=2$. Su período común es dos, por lo que la proporción hasta X no supera $2\mu(W)$ y se concluye directamente. Para $c\log X\ge1$ aplicar [escalas (5)–(6)](escalas.md) con todas las coordenadas bajas, sin exclusión inicial, $r=0$ y la cota para $\log b$ igual a $c\log X$. Se cumplen las condiciones tomando $2c C_1\le1$ con la constante de allí. El resultado vale incluso para todas las clases de cada b que cumplen (1). Se obtiene (2) por monotonía.

## 2. Una clase por módulo

Elegir $A=A_X$ arbitrariamente con $1-\mu(A_X)=o(1)$. Para $0\le\gamma\le1$ definir $r_\gamma\in[1,e]$ por
$$
                   1-r_\gamma+r_\gamma\log r_\gamma=\gamma .
$$
En particular $r_0=1$, $r_1=e$. Para cualquier $\epsilon>0$, la proporción de enteros $n\le X$ con algún acierto activado q que cumpla las dos condiciones siguientes tiende a cero:

* $\log(n/q)\le(\log X)^\gamma$.
* Para algún $b\mid q$ con $L(b)\le c\log X$,
$$
            h_b(a_q)\le(\log X)^{-r_\gamma-\epsilon}.            \tag{3}
$$

La condición de cociente es automática en $\gamma=1$. Para $\gamma=0$ se admite igualmente toda cota fija para el cociente y más generalmente $\log(n/q)\le(\log X)^{o(1)}$. En todo el enunciado el sistema puede incluso variar con X mientras se conserve una clase por módulo.

En efecto escribir $z=r_\gamma$, $J=\log\log X$, $Y=(\log X)^\gamma$ y elegir $r\in(z,z+\epsilon)$ con $1-r+r\log r>\gamma$ y $r<3$. Los enteros $n\le X/\log X$ pueden omitirse. En el resto $q\ge X\exp(-J-Y)$. Los aciertos con $\Omega_o(q)>rJ$ aportan a la proporción a lo sumo
$$
          r^{-rJ}\sum_{X\exp(-J-Y)\le q\le X}\frac{r^{\Omega_o(q)}}q
          \ll_r r^{-rJ}(1+J+Y)\exp((r-1)J)=o(1).                \tag{4}
$$
Aquí se usa la activación en q, que deja como máximo $\lfloor X/q\rfloor$ puntos por módulo. Desarrollar $r^{\Omega_o(q)}=\sum_{d\mid q}g(d)$, con g multiplicativa no negativa, $g(2^a)=0$ y $g(p^a)=(r-1)r^{a-1}$ para p impar y $a\ge1$. La suma armónica sobre múltiplos de d en el intervalo es a lo sumo $(1+J+Y)/d$. Por Mertens,
$$
        \sum_{d\le X}g(d)/d\le
          \prod_{2<p\le X}\left(1+\frac{r-1}{p-r}\right)
               \ll_r \exp((r-1)J).
$$
Esto explica el interés de no cobrar las potencias del dos. El caso más general del extremo cero usa $1+J+Y=\exp(o(J))$ con Y la cota de $\log(n/q)$. Para los q restantes se cumple $\Omega_o(b)\le rJ$ y $h_b(n)=h_b(a_q)$. Aplicar (2) con $T=(z+\epsilon)J$ y $R=rJ$. Los dos errores se anulan, como se quería.
## 3. Margen menor en la frontera

En (3) puede reemplazarse el lado derecho por
$$
                  \exp(-r_\gamma J-u),
$$
donde $u\to\infty$, $u=o(J)$ y $1-\mu(A_X)=o(u/J)$. Si $\gamma=0$ exigir ahora un cociente acotado por una constante K y además $u/\sqrt J\to\infty$.

En efecto usar $R=r_\gamma J+u/2$, $T=r_\gamma J+u$ en (2). Para $\gamma>0$ los aciertos con $\Omega_o(q)>R$ se retiran en (4) con $r=z=r_\gamma>1$ y el factor inicial $r^{-R}$, dando $O_\gamma(r^{-u/2})$. Para $\gamma=0$ cada q sirve a lo sumo a K enteros y
$$
      \sum_{q\le X} r^{\Omega_o(q)}\le X\sum_{d\le X}g(d)/d
                   \ll X\exp((r-1)J)\qquad(1\le r\le3/2)
$$
uniformemente por el mismo producto. Tomar $r=1+u/(4J)$. El logaritmo de $r^{-R}\exp((r-1)J)$ es $-(3/32+o(1))u^2/J$, que tiende a menos infinito. Esto prueba la ampliación.

Los exponentes de estas cotas son suficientes. No se afirma optimalidad en §2 o §3. Por ejemplo A puede describir los supervivientes de una preparación periódica de coste pequeño y los b la información que se fuerza a través de una parte del módulo. No se ha probado que una oscilación deba pagar esa pérdida en algún divisor pequeño. Tampoco se transfiere a los enteros la condición en el módulo completo para un acierto de cociente acotado.
