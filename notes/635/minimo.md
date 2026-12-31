# El mínimo en cada progresión de múltiplos

31 de diciembre UTC. [Problema 635 y bibliografía](frontera.md). Como [Volokitin](https://github.com/jeckside/erdos-635/blob/102e7f237264d8af61888486222612282bebdc93/paper/main.tex), se cuenta con von Mangoldt. De [López Sanz](https://github.com/llopez-s/erdos-635-odd-neighborhoods/blob/930e1c5a66bd05f5890500f58fb80bdd2bece1bb/stability.tex) tomamos la distinción entre el paso de un primo grande y el de la parte impar entera. El cambio aquí es contar todos los vecinos en cada progresión, incluidos los que llegan por otro paso, y mirar **el menor par de la progresión** cuando falta el signo superior.

## 1. Resultado

Sea $t\ge2$ entero, $T=\operatorname{mcm}(1,\ldots,t-1)$, $P=\sqrt N$, $N\ge 2^{20}T^{24}$. Para un par $y=Aw$ escribimos $D(y)=A$ (potencia de dos) y $w(y)=w$ (impar). Sea S un conjunto de pares de $[1,N]$ tal que para $x<y$ en S con $y-x\ge t$ se tiene $y-x\nmid y$. Sea $U=\Gamma_N(S)$ el conjunto de los impares $z\in[1,N]$ que para algún $y\in S$ cumplen $d=|z-y|\ge t$ y $d\mid y$.

Suponer $w(y)\ge TP$ para todo $y\in S$. Señalar los elementos y que satisfacen simultáneamente
$$
       w(y)=p^j\ \text{para un primo impar p},\qquad
       N-y<w(y),\qquad w(y)<TP\sqrt p .                          \tag{1}
$$
**Teorema.** Se tiene
$$
            (|S|-|U|)\log N
       \le \sum_{y\ \text{señalado}}\log\frac{pT^2N}{w(y)^2}.     \tag{2}
$$
En particular si la suma es menor que $\log N$, S admite una inyección en U por aristas. Esto incluye la ausencia de elementos señalados, sin otra restricción sobre las potencias de primo, las franjas de borde ni las colisiones con marcas. La inyección se sigue de (2) por integridad y Hall, pues al tomar subconjuntos se conservan las hipótesis y el lado derecho no aumenta.

## 2. Una pérdida obliga a dos testigos

Para cada potencia de primo impar $d=p^i\ge t$ poner $S_d=\{y\in S:d\mid y\}$ y análogamente $U_d$. Contar los impares $y\pm d$ en rango para los elementos de $S_d$. Son todos distintos pues dos elecciones iguales obligarían a que $z\pm d$ fueran pares de S, con diferencia $2d$ que divide a los dos. Sólo se puede perder el signo superior del último múltiplo de d en $[1,N]$.

Llamar malo a d si $|U_d|<2|S_d|$. La pérdida entonces es una unidad. Existe un último múltiplo $y=Abd$ en S con $N-y<d$, A diádico y b impar. Además el **menor** elemento x de $S_d$ tiene que cumplir $w(x)=d$. En efecto, en caso contrario $x-w(x)$ es un impar positivo en $U_d$ estrictamente inferior a todos los que se contaron, lo que compensaría la pérdida. En particular todo d malo cumple $d\ge TP$.

Escribir $L=\log N$. Sumando por potencias de primo, cada impar z contribuye a lo sumo $\log z$, y los niveles omitidos bajo t en la parte impar de un par cuestan a lo sumo $\log T$. Se obtiene
$$
     L(|S|-|U|)\le \sum_{d\ \mathrm{malo}}\log p
                     -\sum_{v\in S} 2\log\frac{w(v)}{TP}.          \tag{3}
$$
Todos los términos de la segunda suma son no negativos.

## 3. Pagar todas las pérdidas de una base prima

Por cada primo p con alguna pérdida elegir **sólo la mayor** de sus potencias malas d. Todas sus pérdidas juntas cuestan a lo sumo $\log d$. Los elementos de S usados para pagar serán múltiplos de esta d, así que nunca se usarán por dos primos distintos. En efecto las potencias elegidas son coprimas y de producto por lo menos N, y son impares mientras los elementos de S son pares.

Escribir $y=Abd$ para el último múltiplo del §2.

**Si $b=1$**, poner $r=d/(TP)\ge1$. El número de niveles malos para p es a lo sumo $1+\lfloor\log_p r\rfloor$. Si $r\ge p$, el coste se acota por $\log p+\log r\le2\log r$. Para $1\le r<p$ sólo hay un nivel y se paga con $2\log r$ si $r\ge\sqrt p$. En el caso restante y está señalado y la parte sin cubrir es exactamente el término que se permite en (2).

**Si $b>1$**, el impar $z=y-bd=(A-1)bd$ es un vecino de y, múltiplo de d y distinto de $y-d$. Como d es malo, las elecciones ordinarias de paso d agotan $U_d$. Por tanto $Y=z\pm d$ está en S. Es otro elemento pues $b\ge3$. Poner $Y=Fb'd$ con F diádico y $b'$ impar. Se tiene
$$
                   F b'=(A-1)b\pm1 .
$$
Si $F\le4b$, entonces $b'\ge((A-1)b-1)/(4b)\ge A/16$. Como $y>N-d$ y $y\ge2d$, vale $y>N/2$. Así
$$
              \frac{w(y)w(Y)}{T^2N}
                     =\frac{bb'd^2}{T^2N}>\frac{d}{32T^2}
                     \ge\sqrt d .
$$

Supongamos $F>4b$. Se tiene $A\ge4$. Tomar k mínimo con $F\le A^k$. Poner $R=1+A+\cdots+A^{k-1}$, de modo que $R<4A^{k-1}/3\le 2F/3$. Como $(A-1)b\equiv\pm1\bmod F$, se tiene $b\equiv\pm R\bmod F$. De $0<b<F/4$ resulta $b=R$. Ahora $Y/d$ es $A^k$ o $A^k-2$. El segundo tendría parte diádica dos, imposible. El caso $k=1$ no da $b>1$, y con $k=2$ la diferencia entre y e Y es $Ad$ que divide a ambos, contra independencia. Por tanto $k\ge3$ y $b>A^2$. De $Abd\le N\le d^2$ se sigue $A\le d^{1/3}$. Entonces
$$
              \frac{w(y)w(Y)}{T^2N}
                      \ge \frac{bd^2}{T^2N}>
                       \frac{d}{2AT^2}\ge\sqrt d
$$
por $d^{1/6}\ge2T^2$. En ambos casos los dos términos de la segunda suma de (3) cubren al menos $\log d$. Sumando por primos se obtiene (2).

## 4. Controles y límite

[Lean](../../lean/Erdos/P635Minimum.lean) verifica que se pierde a lo sumo un signo en una progresión bajo la separación que da la independencia, la compensación en el mínimo si se aporta su marca inferior, la saturación, la desigualdad cúbica y la aritmética del pago a escala logarítmica sobre los racionales. La cota de $b'$ y el conflicto del caso cuadrado están en [P635Mass](../../lean/Erdos/P635Mass.lean). La elección por niveles, los logaritmos y la deducción global por Hall se justifican en papel.

El [ensayo](../../experiments/635/minimum.py) recorre todos los conjuntos independientes con la restricción de parte impar para nueve valores pequeños de N y $t=2$, por debajo de la garantía del teorema. Usa productos enteros en (2). Reproducir con `python3 experiments/635/minimum.py`. En [la salida](../../experiments/635/minimum.txt) hay niveles malos con $b>1$ a partir de la muestra $N=42$ y no se detecta ninguna violación de (2). No se infiere que se pueda quitar la cota sobre N. Dos lecturas independientes por IA, sobre [el mínimo](../review-635-minimo.md) y [las progresiones](../review-635-progresion.md), examinaron §§1–3.

El caso de muchos últimos múltiplos señalados y las partes impares por debajo de $T\sqrt N$ no quedan resueltos. En particular, esta prueba no determina aún el máximo de Erdős.
