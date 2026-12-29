# Hueco máximo de orden a lo sumo raíz del cardinal salvo una potencia arbitrariamente pequeña

29 de diciembre de 2026 UTC. Candidata de IA para [Erdős 153](https://erdosproblemaday.com/problem/153). La constante del coste cuadrático obtenido aquí sigue creciendo con el cardinal. El avance que se busca está en la cola superior y en la posibilidad de tratar simultáneamente las franjas de transición y el resto del intervalo.

## 1. Resultado

Sean $0<\delta<1/10$ y $\eta>0$ fijos, con $\delta+\eta<1/4$. Para cada n suficientemente grande existe un Sidon A de exactamente n enteros, de diámetro $O(n^2)$, tal que, para los huecos consecutivos g entre las sumas distintas incluidos los dobles y $N_A(h)=\#\{g:g\ge h\}$ con multiplicidades,
$$
 \begin{aligned}
 \max g&\ll n^{1/2+\delta+\eta},\\
 N_A(h)&\ll n^2/h^2 &&(h\ge1),\\
 N_A(h)&\gg n^2/h^2 &&(1\le h\le n^{1/2+\delta/3}).
 \end{aligned}                                                   \tag{1}
$$
Las constantes pueden depender de $\delta,\eta$. Permitiendo además dependencia en r, esto da simultáneamente
$$
 \frac1{n(n+1)/2}\sum_g g^r\ll
 \begin{cases}
 1&0<r<2,\\
 \log n&r=2,\\
 n^{(1/2+\delta+\eta)(r-2)}&r>2 .
 \end{cases}
$$
Se integra la cota sobre $N_A$ hasta el máximo. La cota inferior de (1) implica para estas mismas construcciones $Q(A)\gg\log n$, de modo que no son contraejemplos a la divergencia.

**Antecedentes directos.** [Ruzsa, *Sumsets of Sidon sets*, §3](https://matwbn.icm.edu.pl/ksiazki/aa/aa77/aa7744.pdf#page=3) obtiene en un intervalo de diámetro N una cadena de paso $O(N^{1/3})$ con $\asymp N^{1/3}$ marcas. [Davis con OpenAI Codex](https://itsdavis.com/solved-conjectures/results/erdos-153-sidon-gaps/gap-tail/) construye para cardinal n y diámetro $O(n^2)$ una cola de orden $n^2/h^2$ hasta una constante por n y máximo comparable a n. Se usan expresamente sus progresiones, bits y estimaciones simultáneas. Las adiciones aquí son reforzar el control del interior con familias suplementarias e introducir [paquetes aleatorios](paquetes.md) en los extremos, convirtiendo los conflictos de diferencias en un grafo de grado acotado que permite conservar todas las progresiones. No se afirma prioridad bibliográfica.

## 2. El núcleo

Poner
$$
         T=\lfloor n^{3/2-\delta}\rfloor,\qquad
         H_0=n^{1/2+\delta+\eta}.
$$
Elegir un entero $r>4/\eta$ que contará las pendientes auxiliares. Reservar también una familia de relleno. Tomar
$$
 m=\left\lfloor (n-\lceil n^{2/3}\rceil)/(r+1)\right\rfloor ,
 \qquad C_r m<p<2 C_r m
$$
con p primo por Bertrand, $C_r$ constante bastante grande, al menos 200. En el cuerpo primo tomar $a,b_1,\ldots,b_{r+1}$ uniformes e independientes y las formas
$$
 Q_0(i)=a i^2,\qquad Q_j(i)=-a i^2+b_j i\quad(1\le j\le r+1).
$$
Para $0\le i<m$ y $0\le j\le r+1$ usar bits independientes uniformes $\epsilon_{ij}$ y formar las marcas
$$
       B_{ij}=2pi+[Q_j(i)]_p+p\epsilon_{ij},\qquad
       z_{ij}=L B_{ij}+\sigma_j+K(i\bmod 2).
$$
Se usan los representantes entre 0 y $p-1$. Elegir $\sigma_j=3^j$, $K=3^{r+2}$ y $L=4K$, de modo que cada etiqueta añadida esté en $[0,L/2)$ y la suma de dos etiquetas determine la pareja no ordenada de familias y la suma de las dos paridades. Llamar $\mathcal H$ al conjunto de todas las z y $\mathcal H_0$ al que omite la última familia $j=r+1$. Ambos están en $[0,W)$ con $W=2pmL\asymp n^2$.

Exigir que
$$
 a\ne0,\quad b_j\ne 2as\ (0\le s\le2m),\qquad
 b_j-b_{j'}\ne2av\ (j\ne j',\ |v|\le 2m)
                                                               \tag{2}
$$
para los índices positivos. El fallo tiene probabilidad menor que $1/8$ para $C_r$ suficientemente grande. Como en [Davis, §2](https://itsdavis.com/solved-conjectures/results/erdos-153-sidon-gaps/gap-tail/), los z son distintos y forman un Sidon. Una igualdad de sumas da la pareja de familias, la suma de las paridades y la suma de los B. Los totales de índices difieren en a lo sumo una unidad por el tamaño de los dígitos bajos y tienen la misma paridad, de modo que coinciden en s. Módulo p, para la misma familia la cuadrática identifica el par no ordenado. Para las familias 0 y j se tiene una forma afín en i de pendiente $2as-b_j\ne0$. Entre familias positivas distintas la igualdad en dos índices distintos $i,i'$ exigiría $b_j-b_{j'}=2a(i+i'-s)$, imposible por (2).

Para cualquier intervalo de longitud u, incluso una vez añadida toda la familia de relleno, el número de marcas z dentro es
$$
                         O(1+u/n),                             \tag{3}
$$
pues hay a lo sumo $r+2$ por cada celda de longitud $2pL$.

## 3. Cobertura por el núcleo

Para un intervalo cerrado I de extremos enteros y un conjunto de sitios S, añadir los extremos a $I\cap S$. Escribir
$$
 V_I(S,h)=\sum_g(g-h)_+
$$
sobre sus huecos. Para h entero positivo equivale al número de ventanas de h enteros consecutivos vacías y contenidas entre las fronteras añadidas. Afirmamos que podemos elegir los coeficientes y los bits de modo que se cumpla (2) y
$$
 \begin{aligned}
 V_{[0,2W]}(\mathcal H_0+\mathcal H_0,h)&\ll n^2/h\quad(h\ge1),\\
 \max g\text{ en }[T,2W-T]\text{ para }\mathcal H_0+\mathcal H_0
                         &\ll H_0 .                           \tag{4}
 \end{aligned}
$$

### 3.1. Hechos que se toman de la construcción de tres familias

En la coordenada B las filas $0\le s\le2m-2$ tienen profundidades $t_s=\min(s+1,2m-1-s)$ y cada una contiene los dos bloques de p sitios que empiezan en $2ps+p$ y en $2ps+2p$. Dentro de cada bloque las sumas de la familia 0 con la j positiva a índice total s se proyectan módulo p sobre una progresión de $t_s$ términos de pendiente $u_{sj}=2as-b_j$. Sus pares de marcas dentro de esa progresión son disjuntos.

Para cada longitud diádica $32\le h\le p$ poner $J=p/h$. En una fila tomar la potencia de dos M con $M\le t_s<2M$. Si $M\ge64J$, la excepción de pendientes es
$$
 \mathcal E_{J,M}=\{u\ne0:\exists\, 1\le q\le 8J,\ |qu|_p\le p/M\}.
$$
Aquí $|\cdot|_p$ es la mínima distancia a cero módulo p. Una pendiente no nula fuera de esa excepción da al menos $t_s/(4J)$ pares candidatos en toda ventana de h sitios del bloque. En efecto la aproximación de $u/p$ con denominador hasta M y error hasta el inverso de M veces el denominador da, al reducir, un denominador $d>8J$. Cada d términos seguidos difieren de una malla regular trasladada en a lo sumo $1/M$ por sitio en el círculo. El arco de longitud $1/J$ contiene así al menos $d/J-2d/M-1\ge d/(2J)$ puntos y hay al menos $t_s/(2d)$ grupos completos. La probabilidad de que cada candidato se eleve al sitio entero deseado es al menos $1/4$, independientemente entre esos candidatos, porque la suma de los dos bits ha de tomar un valor entre cero y dos. Véase [Davis, §3](https://itsdavis.com/solved-conjectures/results/erdos-153-sidon-gaps/gap-tail/).

Se usan además estas dos estimaciones de [Davis, §§4–6, ecuación (9) y cálculo posterior de $Y_h$](https://itsdavis.com/solved-conjectures/results/erdos-153-sidon-gaps/gap-tail/).

* Antes de condicionar por (2), sea $Z_h$ el número de filas de $M\ge64J$ con $u_{s1}$ y $u_{s2}$ ambos en $\mathcal E_{J,M}$. Para cierta constante absoluta $C$ se tiene $\mathbb E(Z_h-CJ)_+\ll J^{1-1/64}$.
* Tras fijar los coeficientes que cumplen (2), en cada fila de $M\ge64J$ sin esa doble excepción, elegir una progresión utilizable entre las dos. Sea $Y_h$ la cantidad de ventanas de h sitios dentro de sus bloques que esa progresión no cubre con las sumas enteras de B. Entonces $\mathbb E(Y_h-C'pJ)_+\ll pJ^{3/4}$ para los bits independientes, con $C'$ absoluto.

Se precisa el rango del primo en esta aplicación. La fuente eligió $100m<p<200m$. En su §4 las únicas restricciones para las estimaciones (6) son $64J\le M\le m$, $p\ge100m$ y la primalidad. En particular $2\lceil p/M\rceil\le3p/M$ y $2\lfloor8J\rfloor\,2\lceil p/M\rceil<p$. La separación de casos en $J=p^{7/8}$ usa p y no m. En el §5 los índices s son distintos módulo p, hay a lo sumo $2M$ filas de cada grupo y el recuento de pendientes usa sólo $a,b_1,b_2$ uniformes sin condicionar. En el §6 se emplean dos filas por profundidad como máximo, el intervalo de m índices para cada progresión y los bits de las tres primeras familias. Las estimaciones citadas no usan la cota superior $200m$ ni la independencia de coeficientes ya condicionados. El cambio de las etiquetas constantes se aplica sólo después.

Dividiendo los dos excesos por J y $pJ$ respectivamente y sumando sobre h se obtienen esperanzas $O(1)$ por las series geométricas. Con probabilidad de fallo a lo sumo $1/8$ en cada elección se puede exigir $Z_h=O(J)$ para todo h y después $Y_h=O(pJ)$ para todo h. Sumando las $O(J)$ filas excepcionales o poco profundas hay $O(pJ)$ ventanas vacías por longitud dentro de bloques individuales. En el intervalo $[0,4pm]$ de las sumas de B, fuera de los bloques sólo se pierden $O(p)$ sitios en los extremos. Para h diádico con $32\le h\le p/2$, cada ventana vacía de longitud $2h$ enteramente en el tramo cubierto por los bloques contiene una de sus dos mitades dentro de un único bloque, pues cruza como máximo una frontera. La multiplicidad al contar por esa mitad es a lo sumo dos. Las ventanas que tocan los restos de los extremos cuestan otras $O(p)$ posiciones de inicio.

La longitud máxima de los huecos en B es $O(p)$, incluso con fronteras, pues en cada fila hay por lo menos una suma con valor en $[2ps,2ps+4p)$. Por monotonía en la longitud y el recuento anterior esto da $V\ll p^2/h$ para toda longitud $h\ge1$, usando la cota trivial para h acotada. Pasar a z multiplica las posiciones por L con un error entre 0 y $L-1$ en las sumas, por lo que los grupos alrededor de sitios distintos quedan ordenados. Para $h\ge4L$ cada hueco que aporta a V corresponde a uno original g entre grupos y contribuye a lo sumo $L(g-h/(2L))_+$. En los extremos se puede desplazar también el grupo del cero en menos de L, lo cual sólo crea un hueco corto adicional. Esto prueba la primera desigualdad de (4).

### 3.2. El máximo en el interior

Usar un h diádico con $H_0\le h<2H_0$ y su valor $J=p/h$. En toda fila que tenga un bloque tocando
$$
             [T/(2L),4pm-T/(2L)]
$$
se tiene $t_s\gg T/p$, porque el bloque sólo dista $O(p)$ de la coordenada $2ps$. Por tanto $M/J\gg n^\eta$. La proporción de pendientes en $\mathcal E_{J,M}$, añadiendo cero, es $O(J/M)$ por unión sobre q. Para una fila fija, al condicionar sólo sobre a las r pendientes de $1\le j\le r$ son independientes y uniformes. La probabilidad de que todas fallen en alguna fila de este tramo es
$$
                 O(n)(O(n^{-\eta}))^r=o(1).
$$
Elegir los coeficientes imponiendo también este éxito, compatible con (2) y con el control de $Z_h$ por las cotas de las probabilidades de fallo. Elegir ahora una de las r progresiones válidas por fila del tramo. Cada ventana de longitud h de un bloque de estas filas tiene probabilidad de fallo a lo sumo $\exp(-t_s/(16J))\le\exp(-\Omega(n^\eta))$ por los bits. Hay $O(n^2)$ ventanas. Se puede exigir que no falle ninguna junto con el control anterior de $Y_h$ para todas las longitudes. Una ventana de $2h$ en el tramo tiene una mitad contenida en un bloque y la elección de h da $2h\le p$ para n grande. El paso de B a z deja un margen mucho menor que $T/2$ en las fronteras. Esto prueba la segunda desigualdad de (4).

## 4. El grafo de conflictos

Tomar los [paquetes E y F](paquetes.md) y cortarlos a T, escribiendo $E',F'$. Sobre el núcleo completo $\mathcal H$, incluida la familia de relleno, unir $z\ne z'$ si $|z-z'|$ es una diferencia positiva de alguno de los dos cortes. **Se pueden elegir los paquetes de modo que este grafo tenga grado máximo acotado en función de $\delta,\eta$**, junto con las estimaciones de la nota de paquetes.

Para demostrarlo fijar de antemano los núcleos anteriores para cada n. Trabajar con la muestra de los paquetes antes del borrado y luego usar que éste sólo quita diferencias. Para cada z, las distancias menores que n sólo pueden costar $O(1)$ vecinos por (3). Las distancias de interés restantes forman el conjunto
$$
     S_z=\{|z-z'|:z'\in\mathcal H,\ n\le |z-z'|\le T\}.
$$
Cada intervalo de longitud n contiene $O(1)$ de ellas. Para una sola etiqueta de la muestra construir el grafo auxiliar sobre los sitios elegidos entre 0 y T, uniendo dos cuando su distancia cae en $S_z$. La probabilidad de elegir el sitio i es $p_i\ll(1+i)^{-2/3}$, incluido el cero con probabilidad uno. La esperanza del número de aristas es
$$
 \sum_{s\in S_z}\sum_{i=0}^{T-s}p_i p_{i+s}
    \ll\sum_{s\in S_z}s^{-1/3}
    \ll T^{2/3}/n\ll n^{-2\delta/3}.                         \tag{5}
$$
En la suma interior se separan $i\le s$ e $i>s$ y en la última suma se usan franjas de ancho n desde n. La probabilidad de un emparejamiento de b aristas es por independencia a lo sumo la potencia b de esta esperanza.

Para las estrellas fijar un centro i, aun sin preguntar si se eligió. Hay $O(1)$ posibles hojas por debajo de n. La suma de las probabilidades de las hojas de valor al menos n es
$$
              \ll \sum_{j=1}^{\lceil T/n\rceil}(jn)^{-2/3}
                    \ll T^{1/3}/n\le n^{-1/2}
$$
salvo una constante, pues en cada franja de valores de las hojas las distancias a i se hallan en a lo sumo dos intervalos de longitud n. La probabilidad de al menos b hojas de ese tipo es $O_b(n^{-b/2})$. Elegir b entero mayor que $10/\delta$. Al sumar sobre n, los $O(n)$ vértices z, ambas etiquetas y los $O(T)$ centros posibles para estrellas, las probabilidades de fallo son sumables. Casi seguramente para todo n suficientemente grande cada grafo auxiliar tiene grado máximo $O(b)$ y emparejamiento máximo menor que b. Los extremos de un emparejamiento maximal cubren todas las aristas, luego éstas son $O(b^2)$. Cada distancia da a lo sumo dos vecinos de z. Esto prueba la afirmación simultáneamente con los sucesos de probabilidad uno de la nota de paquetes, sin suponer independientes los grafos para distintos n.

## 5. La unión sin perder progresiones

Colorear el grafo de conflictos con una cantidad acotada de colores $0,\ldots,d$ mediante la regla voraz, siendo d una cota para el grado. Escribir $\tau(z)=1+3\,\mathrm{color}(z)$ y tomar $P=10(d+1)$, mayor que el doble de la mayor etiqueta. Elegir $\mathcal H_0\subseteq H\subseteq\mathcal H$ de modo que
$$
                    |H|+|E'|+|F'|=n .
$$
Se puede porque los dos cortes tienen $O(T^{1/3})=o(n^{2/3})$ marcas y hay m plazas extra. Formar
$$
 A=\{Pz+\tau(z):z\in H\}
          \ \cup\ P E'\ \cup\ P(W-F').
$$
Sus extremos son 0 y $D=PW$. Las marcas del núcleo no coinciden con las de los paquetes por sus residuos módulo P. La unión $E'\cup(W-F')$ es Sidon, pues $W>4T$, ambos cortes son Sidon y sus diferencias positivas son disjuntas. En una igualdad de sumas de A, la suma de las etiquetas bajas queda determinada sin acarreo. Su residuo módulo tres determina el número de marcas del núcleo en la pareja, porque los paquetes tienen etiqueta cero. Dos marcas del núcleo quedan determinadas por su suma de coordenadas z. En el caso mixto debe coincidir la etiqueta de la única marca del núcleo. Si las coordenadas de los paquetes pertenecen al mismo corte, una igualdad no trivial daría dos vecinos del mismo color, imposible. Si pertenecen a cortes opuestos, la distancia entre ellos es al menos $W-2T$. También hay que impedir las distancias del núcleo de este último tamaño. Para ello añadimos **antes de colorear** al grafo las aristas con
$$
                    |z-z'|\in W-(E'+F').                       \tag{6}
$$
El control correspondiente se da a continuación.

Para (6) se repite la prueba del §4 con el conjunto
$$
   S'_z=\{W-|z-z'|:z'\in\mathcal H,\ 0\le W-|z-z'|\le2T\}
$$
y el grafo auxiliar bipartito entre las dos etiquetas, poniendo arista cuando la **suma** de los valores está en $S'_z\cap[n,2T]$. Las distancias reflejadas por debajo de n cuestan $O(1)$ vecinos por (3), incluso si se realizan muchas veces. La misma cota vale por cada franja de ancho n en $S'_z$. Ahora
$$
       \sum_{i=0}^s p_i p_{s-i}\ll s^{-1/3}\qquad(s\ge n)
$$
se obtiene separando las dos mitades, así que se mantiene (5) con $2T$ en lugar de T. En una estrella de centro i las posibles hojas están en $S'_z-i$, con $O(1)$ por franja. Los sitios de las etiquetas son independientes, incluso para un emparejamiento que use el mismo valor numérico en lados distintos. Los controles sumables del §4 siguen válidos. Así d y P se toman para el grafo ampliado, también con $d=O_{\delta,\eta}(1)$. Queda probada la unicidad de todas las sumas, incluidas las mixtas de cortes opuestos.

## 6. Paso a los huecos del intervalo completo

Las porciones de $A+A$ en $[0,PT]$ y $[2D-PT,2D]$ tienen, añadiendo las fronteras, coste cuadrático $O(T^{4/3})$ y máximo $O(T^{1/3}\log T)$. En efecto para las sumas de los paquetes hasta T sólo se necesitan marcas de los cortes a T por no negatividad, incluso si se recorta la última banda a mitad de su recorrido. Para retirar las fronteras diádicas se usa el argumento del [§5 de paquetes](paquetes.md#5-inserción-en-un-conjunto-grande). El coste es $O(n^2)$ y el máximo $O(H_0)$. En un tramo de coste cuadrático R el valor de V está acotado por $R/h$ para $h>0$.

En el intervalo central $[PT,2D-PT]$ se usa el núcleo de (4), con dos fronteras añadidas. Recortar por un intervalo sólo disminuye V. Al aplicar $z\mapsto Pz+\tau(z)$ el orden de las sumas se conserva y el error en cada posición respecto de multiplicar por P es menor que P. Para todo hueco de longitud g antes de escalar, una vez recortado, los extremos interiores que provienen de marcas estrictamente dentro del intervalo inicial se mantienen dentro, pues las posiciones originales son enteras y el error es menor que P. Se pueden ignorar las marcas exactamente en las fronteras originales y usar las fronteras escaladas fijas. Cada hueco nuevo así obtenido está acotado por $Pg+P$. Por tanto el máximo es $O(H_0)$ y para $h\ge4P$ el nuevo V es a lo sumo P veces el original en $h/(2P)$. Los h menores se cubren por la longitud total.

Al quitar las dos fronteras artificiales de los tres tramos se unen a lo sumo tres huecos en cada hueco final. Por
$$
             (g_1+g_2+g_3-h)_+\le\sum_{i=1}^3(g_i-h/3)_+
$$
el V global sigue siendo $O(n^2/h)$ para $h\ge1$, y el máximo sigue siendo $O(H_0)$. Si al reducir alguno de los umbrales a $h/3$ o $h/2$ se baja de uno, se usa la longitud total como cota de V, suficiente en ese rango. Cada hueco de longitud al menos h contribuye al menos $h/2$ a V en $h/2$. Esto prueba las dos cotas superiores de (1).

Para la inferior, las constantes de (3) y las cotas d y P se toman independientes de la constante $0<c<1/2$ de selección en los paquetes, por (5) y la elección de b. En todas las escalas grandes, el §2 de paquetes asegura $|E'|+|F'|\le C_4 c T^{1/3}$ con $C_4$ absoluto. Elegir una constante $\rho>0$ suficientemente pequeña y exigir desde el principio $c<\rho/C_4$, además de las condiciones de paquetes. En el rango indicado de h, con $x=\rho n^2/h$, se tiene $x<2D$ y
$$
          |A\cap[0,x]|\ll 1+x/n+C_4 c T^{1/3}\ll x/n
$$
por (3) y $T^{1/3}\le n/h$, con constantes independientes de $\rho$. Hay $O((x/n)^2)$ sumas hasta x por no negatividad. Recortando por x y escogiendo $\rho$ suficientemente pequeña se obtiene
$$
            V_{[0,2D]}(A+A,h)\ge x-O(h(1+(x/n)^2))\ge x/2.
$$
La cota superior sobre V en $C_* h$ con $C_*$ bastante grande consume a lo sumo $x/4$. Cada hueco aporta a la diferencia entre ambos V como máximo $C_* h$ y sólo si supera h. Se obtiene $N_A(h)\gg n^2/h^2$.

Las constantes de la cota superior de V sí pueden variar con c, de modo que se escoge $C_*$ al final. Queda así (1).
