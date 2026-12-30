# Dependencia cuadrática del grado en incidencias no cartesianas

30 de diciembre de 2026 UTC. Candidata surgida al estudiar [tres factoriales](saltos.md). El punto de partida es el método de contacto de [Lewko](https://arxiv.org/pdf/2609.27023) para rectas, extendido por [Le Quang-Ham, §8.1, corolario 8.1](https://arxiv.org/pdf/2609.33327#page=19) a esta misma hipótesis sin pérdida de exponente para grado fijo. Lo que investigamos aquí es el coste uniforme en el grado. El interpolador usa **las dos** coordenadas del parámetro, se aprovecha cada punto de la sección genérica y se conservan los factores múltiples mediante una intersección residual.

## 1. Enunciado y necesidad del grado

Sea k la clausura algebraica del cuerpo de partida, de característica p, tomando $p=\infty$ en característica cero. Para un polinomio no nulo $F(x,y,a,b)$ de grado total $d\ge1$, supondremos que $V_k(F)$ no contiene $B\times C$ para ninguna pareja de curvas afines planas irreducibles sobre k. Para $X,Y\subset k^2$, de tamaños m y n, respectivamente, se tiene
$$
 I=\#\{(P,Q)\in X\times Y:F(P,Q)=0\}
 \ll d^2\big((mn)^{2/3}+m+n+mn/p\big) .                     \tag{1}
$$
La constante implícita es absoluta. La potencia de d como factor común es óptima. Tomar
$$
 F=U(a)(x-a)+V(b)(y-b)
$$
con U y V sin raíces repetidas de grados $d-1,d-2$, $d\ge3$, y en característica cero. Los $(d-1)(d-2)$ ceros de ambos dan fibras completas. Cualquier recta procede de sólo finitas otras parejas. Para la recta $x+\lambda y=\mu$ hacen falta $a+\lambda b=\mu$ y $V(b)=\lambda U(a)$, que no son una identidad tras sustituir a, incluso si $\lambda=0$. Las rectas horizontales exigen $U(a)=0$ y b fijo. Esto descarta productos de curvas. Tomar Y igual al conjunto de fibras completas y hacer tender m a infinito.

## 2. Reducciones

Para todo B fijo hay a lo sumo $d^2$ valores de Q con $F(\cdot,Q)$ nulo sobre B, incluyendo las fibras completas. En efecto, la condición viene dada por polinomios de grado $\le d$ en Q, tomando coordenadas módulo la ecuación de B en el espacio de polinomios de grado a lo sumo d. El conjunto de ceros común es finito por hipótesis, así que basta Bézout con dos combinaciones lineales coprimas. Vale lo mismo intercambiando las orillas.

Basta demostrar (1) para F irreducible sobre k, pues se suman los cuadrados de los grados. Haremos inducción fuerte sobre $m+n$ para tal F. Suponemos $m\ge n>0$ por simetría. Las fibras completas se dejan fuera a coste $O(d^2(m+n))$. Para las restantes hay una cota elemental
$$
             I\ll d^2(m+n)+d m\sqrt n .
$$
En cada Q agrupar sus $r_Q$ incidencias asignando cada P a una componente irreducible de $F(P,\cdot)=0$ que contenga Q. La suma de los cuadrados de los tamaños de los grupos es a lo sumo $d^2r_Q$. Las parejas ordenadas de grupos distintos aportan a lo sumo $d^2m^2$ parejas de incidencias al sumar en Q, por Bézout entre todas las componentes distintas para cada par de P. Aplicar Cauchy a $\sum r_Q$.

Podemos suponer
$$
 m>1000d^3\sqrt n,\quad T=(mn)^{1/3}>100d^2,\quad p>100d^2,
$$
pues para la primera exclusión se usa la cota elemental y para las otras $I\le mn$. En particular $d^2T<m/100$. Poner
$$
 D=\lfloor\min(T,p/(4d))\rfloor,\quad r=\deg_{a,b}F,\quad
 E=r+\lceil 16dn/(rD)\rceil.
$$
Aquí $r\ge1$ porque F depende de ambos grupos de variables. Se tiene $D>10d,\ dD<p$ y
$$
             mn/D\ll T^2+d\,mn/p.                              \tag{2}
$$
El coste que usaremos será $d\,mn/D$, con una sola d.

## 3. Incidencias singulares y excepciones fijas

Para un polinomio no nulo de grado L en P todos los contactos con P en su conjunto de ceros cuestan
$$
                    d^2m + dLn .                              \tag{3}
$$
Asignar cada P a una de las componentes, usar §2 para las fibras que contienen esa componente y Bézout para las demás. En particular $L=O(d^2)$ resulta admisible pues $dn\le T^2$.

Elegir coordenadas lineales genéricas para que $F_y,F_b$ sean no nulos y el grado de F en b sea r. Pedir además que para cada una de las finitas componentes C de las curvas $F(P,\cdot)=0$ no idénticamente nulas con $P\in X$, su grado $c_C$ coincida con su grado en b. Esto sólo excluye finitas direcciones, y $p>d$.

Descartar las incidencias donde $F_y F_b=0$. Para $G=F_y$ o $F_b$ las ecuaciones $F=G=0$ sobre la fibra de P tienen sólo $O(d^2)$ soluciones, salvo en P de una curva fija de grado $O(d^2)$. Para verlo, tomar las resultantes en b y en a cuando F depende de ambas variables. Son no nulas por coprimalidad y tienen grado $\le 2d^2$. Una componente común de dimensión positiva proyecta dominantemente a uno de los dos ejes, forzando que se anulen todos los coeficientes de la resultante correspondiente. Se puede elegir inicialmente un sistema con grado r en ambos ejes. Fuera de esas curvas aplicar Bézout y para las excepciones (3). Así se pagan los puntos singulares incluso si una fibra es no reducida.

## 4. Interpolación y sección

Hay un polinomio S no nulo de grados $\le D$ en x,y, $\le E$ en a,b y $<r$ en b, que se anula en las curvas $F(\cdot,Q)=0$ para $Q\in Y$ de fibra no completa. En efecto, para cada Q pedir divisibilidad por el polinomio de la fibra impone a lo sumo $d(D+1)$ condiciones, mientras que el número de coeficientes es al menos $r(E-r+1)\binom{D+2}2$. S no es múltiplo de F por el grado en b.

Para cada P separar sus incidencias conservadas por componentes C de $F(P,\cdot)=0$, únicas por $F_b\ne0$. Retener las que tengan $M_C>0$ incidencias. Con
$$
 V=F_y\partial_x-F_x\partial_y,\qquad
 j_C=\max(0,\lfloor(M_C/c_C-E)/d\rfloor)
$$
se anulan idénticamente en C los $V^j S(P,\cdot)$ para $0\le j<j_C$. Tienen grado $\le E+dj$, se anulan en los $M_C$ valores de Q por la divisibilidad y $VF=0$, y basta Bézout.

Fijar a trascendente sobre k y trabajar sobre $K=\overline{k(a)}$. Cada C da $c_C$ puntos distintos $z=(P,b)$, pues su ecuación en b tiene grado $c_C<p$ y es separable. Son genéricos de C sobre k, de modo que $F_yF_b\ne0$ y todos esos puntos son distintos aun variando P y C. Dar a cada uno el peso $M_C/c_C$, que es a lo sumo
$$
                        E+d(1+j_C).                          \tag{4}
$$
El total de puntos z es a lo sumo $rm$.

En el espacio de x,y,b trabajar en el abierto liso $U$ de la superficie $F=0$ dado por $F_b F_y\ne0$. Ninguna componente de la superficie está contenida en $S=0$ por coprimalidad tras localizar en a y extender escalares. Considerar las curvas irreducibles f de $S=0$ en U con multiplicidades $h_f$. Los grados se refieren al cierre en el espacio afín. Por Bézout
$$
                   \sum h_f\deg f\le d(D+r)<p.               \tag{5}
$$
No se supone que S sea reducido.

## 5. Componentes invariantes

Decimos que f es invariante si V preserva su ideal en U. Basta comprobarlo en el punto genérico, pues V es una derivación regular allí y en todo U. En tal f la coordenada b es constante. En efecto, en cada $z\in f$ el homomorfismo
$$
        g\longmapsto\sum_{i=0}^{l-1}(V^ig)(z)t^i/i!
                      \pmod {t^l},\qquad l\le p,               \tag{6}
$$
es sobreyectivo en el anillo local de U hacia $K[t]/t^l$ por Leibniz y $Vx(z)\ne0$. Anula el ideal de f y $b-b(z)$. Si este último no se anula idénticamente en f, tomando $l=\deg f+1$ se contradice Bézout.

Para tal f, su proyección al plano x,y tiene cierre B de grado $\beta=\deg f\le d$, por ser b constante y $F(\cdot,a,b)$ no idénticamente nulo. En efecto las fibras completas tienen parámetros en un conjunto finito sobre k por §2, mientras a es trascendente. B no puede estar definida sobre k. Si lo estuviese, los parámetros que contienen B serían también finitos sobre k. Por tanto B contiene a lo sumo $\beta^2$ puntos con coordenadas en k. Basta descomponer su ecuación en una base sobre k de sus coeficientes. Alguno de los polinomios resultantes, de grado a lo sumo $\beta$, no es múltiplo de la ecuación de B.

La unión de esas proyecciones contiene a lo sumo $d^2(D+r)\le2d^2 T<m/4$ puntos de X por (5). Para el conjunto de estos puntos se cuentan **todas** sus incidencias por la hipótesis inductiva. En el resto ya no hay puntos z sobre las curvas invariantes.

## 6. Contacto sobre una superficie con multiplicidades

En cada componente de U donde $VS$ no es idénticamente cero, formar el divisor R de $VS=0$ retirando por completo las componentes compartidas con $S=0$. Tiene grado total con multiplicidades $\le d(D+r+d)$. Sobre una componente de U donde $VS$ sea idénticamente cero, todas las f son invariantes, pues al derivar una ecuación local $S=u g^{h_f}$ en el punto genérico de f se tiene $h_f\ne0$ en K por (5). Podemos omitir esas componentes de U.

En el anillo local regular de dimensión dos de un z restante con $S(z)=0$, factorizar
$$
       S=u\prod_i g_i^{h_i}
$$
donde u es unidad y los $g_i$ definen las distintas f por z. Aquí se usa que un anillo local regular es factorial. Como ninguna de éstas es invariante, $g_i\nmid Vg_i$ y la multiplicidad de $VS$ sobre $g_i$ es exactamente $h_i-1$. Así R está definido localmente por
$$
       R_z=(Vu)\prod_i g_i + u\sum_i h_i(Vg_i)\prod_{j\ne i}g_j.
$$
Sea $l_i$ la longitud de la intersección local de $g_i$ con $b=b(z)$. Es finita, ya que una curva con b constante en U es invariante. En efecto el plano b constante corta U en una curva lisa por $F_y\ne0$ y V le es tangente. Además $l_i\le\deg f_i<p$ por Bézout.

Puesto que $Vb=0$, V induce una derivación en el cociente por $b-b(z)$. La imagen de $g_i$ sobre la curva lisa $b=b(z)$ tiene orden $l_i$ y V la deriva en una dirección no nula. Por tanto
$$
       (g_i,Vg_i)_z\ge l_i-1,\qquad
       (S,R_z)_z\ge\sum_i h_i(l_i-1+\#\{j:j\ne i\}).
$$
La primera cota se obtiene al pasar al cociente por $b-b(z)$, y la segunda por aditividad de longitudes y la fórmula de $R_z$ módulo $g_i$. De otra parte $j_C\le\sum_i h_i l_i$, porque todos los órdenes menores se anulan y el orden de S sobre esa misma curva es a lo sumo $d(D+r)<p$ por Bézout. Aquí S no contiene la componente de la curva por z, pues sería invariante. Se concluye
$$
       j_C\le (S,R_z)_z + \begin{cases}
              h_i &\text{si sólo pasa una f por z},\\
              0 &\text{en otro caso}.
              \end{cases}                                     \tag{7}
$$
Si $S(z)\ne0$ simplemente $j_C=0$. Las longitudes $(S,R_z)_z$ suman $O(dD^2)$ por Bézout de S con cada curva residual, con su multiplicidad. Todas las intersecciones locales usadas aquí están en U, por lo que otras componentes en la frontera no incrementan el coste.

## 7. Multiplicidad de base y cierre

Tomar un polinomio no nulo Q sobre k de grado $\le 2\sqrt m$ en x,y que se anule en X, por dimensión. Para las f que no están contenidas en $Q=0$, el coste total de los $h_i$ de (7) es $\le 2\sqrt m\,d(D+r)$ por Bézout. En las contenidas con $h_i\le 1+n/T$ cuesta a lo sumo $rm(1+n/T)$ ya que en (7) se cobra sólo una por z.

Las f restantes están contenidas en $Q=0$ y tienen $h_f>1+n/T$. Su proyección al plano x,y tiene dimensión uno por $F_b\ne0$. El cierre es una componente de $Q=0$, definida sobre k, de grado a lo sumo $\deg f$. En efecto una componente irreducible de Q sobre el cuerpo algebraicamente cerrado k sigue siéndolo sobre K. La suma de grados de esas proyecciones distintas es por (5) a lo sumo $d(D+r)/(1+n/T)$. Contar todas las incidencias de los P sobre ellas mediante (3) cuesta
$$
                  O(d^2m+d^2DT).
$$

Para los demás puntos (4) y (7) dan un coste
$$
 \begin{aligned}
 &\ll rm(E+d)+d\big(dD^2+dD\sqrt m+rm(1+n/T)\big)\\
 &\ll d^2(m+T^2)+d\,mn/D
 \ll d^2(m+T^2+mn/p)
 \end{aligned}
$$
por (2). La única llamada inductiva, §5, tiene $m'<m/4$ y el mismo n, lo cual reduce la expresión de (1) por un factor a lo sumo $5/8$, usando $m\ge n$. Absorber con constante absoluta suficientemente grande cierra la inducción.

## 8. Separación de la potencia del término principal

Se puede precisar (1), con la misma hipótesis geométrica, a
$$
      I\ll d^{5/3} T^2+d^2(m+n+mn/p).                         \tag{8}
$$
No se afirma optimalidad de la primera potencia.

Volver a la inducción de §2 para este objetivo y suponer $m\ge n$. En el rango $m\le 1000d^2\sqrt n$ basta la misma cota elemental pues $dm\sqrt n/T^2=d(m/\sqrt n)^{1/3}$. Si $T\le100d^{5/3}$ o $p\le100d^2$ basta $I\le mn$. En otro caso
$$
        m>100d^{4/3}T,\qquad d^{4/3}n\le T^2
$$
por la nueva condición sobre m. Usar
$$
 D=\lfloor\min(T/d^{2/3},p/(4d))\rfloor,\qquad
 E=r+\lceil 16dn/(rD)\rceil .
$$
Seguimos con $D>10d$ y $d(D+r)<p$. El coste singular $d^3 n$ de §3 está cubierto por $d^{5/3}T^2$. En §5 las proyecciones invariantes reúnen a lo sumo $2d^2D\le 2d^{4/3}T<m/4$ puntos de X. El corte entre las dos multiplicidades en §7 se hace en $1+n/(d^{1/3}T)$. El coste de las grandes es por (3)
$$
       O(d^2m+d^2D d^{1/3}T)=O(d^2m+d^{5/3}T^2).
$$
Las pequeñas cuentan, ya con el factor d de (4), a lo sumo $drm(1+n/(d^{1/3}T))\le d^2m+d^{5/3}T^2$. Los costes restantes son
$$
       O(d^2m+d\,mn/D+d^2D^2+d^2D\sqrt m)
       \ll d^2(m+mn/p)+d^{5/3}T^2.
$$
La contracción de la única rama inductiva se conserva y los factores de F se suman igual que antes.
