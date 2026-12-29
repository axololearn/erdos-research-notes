# Invertir cifras comprime las potencias de dos pero no los intervalos de índices

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 711](fuentes.md). [Revisión adversarial de IA](../review-711-13.md) sin objeción invalidante. Sin revisión humana ni formalización. Esta construcción elude el régimen útil del [lema de oscilación](oscilacion.md) con longitud de parámetros polinómica en N y factores B,C subpolinómicos. Se gana una potencia en todas las capas de índices potencia de dos hasta alturas polinómicas, incluso para pasos primos. Para impedir una obstrucción de Hall en una ventana completa se debe mirar otra colección de índices. La prueba siguiente obtiene una limitación con índices impares.

## Colapso en índices potencia de dos

Tomar $N=2^d$. Para $0\le u<N$ con cifras binarias $x_j$ escribir
$$
          u=\sum_{j=0}^{d-1} x_j2^j,\qquad R(u)=\sum_{j=0}^{d-1}x_j2^{d-1-j}.
$$
Quedarse con los pasos primos $q=2N+u$ y darles inicio $b_q=R(u)$. Con $n=3N$ todos están en $(n/2,n]$ y por el teorema de los números primos hay $M\sim N/\log N$ pasos. Dado $i=2^m$, $0\le m<d$, el coeficiente de $x_j$ en $R(u)+i u$ es $2^{d-1-j}+2^{m+j}$. Para $0\le j<d-m$ es el mismo que el de $x_{d-1-m-j}$. Hay $\lfloor(d-m)/2\rfloor$ parejas disjuntas de cifras que sólo se leen por su suma. Así para $U_i=\{b_q+i q\}$ se cumple
$$
             |U_{2^m}|\le N(3/4)^{\lfloor(d-m)/2\rfloor}.
$$
Para todo $0<\eta<1$ fijo la unión de las capas con $0\le m\le(1-\eta)d$ tiene tamaño $o(M)$. Son índices hasta el orden de $N^{1-\eta}$. Los inicios se pueden realizar simultáneamente por traslación gracias a la primalidad. Para comprobar la afirmación sobre la oscilación, si B y C fueran subpolinómicos se podrían elegir $\Theta(d)$ índices potencia de dos separados por razón cuatro, todos mayores que $2BC+1$ y menores que $N^{1/2}$. En (2) de aquel lema darían $\Omega(Md^2)$ en la izquierda frente a $O(Md)$ en la derecha. La capa de índice cero es inyectiva, por lo que esta configuración completa no falla en Hall para esos M pasos en una ventana que la contenga.

## Obstáculo para todas las reescalas

Sean $u,v$ enteros en $[0,2^d)$, escritos con d cifras incluyendo ceros iniciales. Para $u\ne u'$ denotar por $p(u,u')$ la longitud del prefijo común, contando desde la cifra de mayor peso. Sea $\nu_2$ la valoración en dos de un entero no nulo. Admitir cualquier lista de M pares $(u,v)$, con $M>0$, ambas coordenadas sin repeticiones, que cumpla para cada par de miembros distintos
$$
     p(u,u')=\nu_2(v-v'),\qquad p(v,v')=\nu_2(u-u').                    \tag{1}
$$
Esto incluye $v=R(u)$ y cualquier intercambio fijo de las etiquetas cero y uno en cada posición.

Tomar ahora $q=q_*+\alpha u$ y $b_q=b_*+\beta v$, con $\alpha,\beta$ enteros positivos arbitrarios, y desplazamientos enteros tales que $n/2<q\le n$ y $0\le b_q<q$. No se exige que los pasos sean primos.

**Teorema.** Para $L\ge1$ entero, si la unión de $U_i$ para $0\le i<L$ tiene a lo sumo M puntos, entonces
$$
                         \log_2 L\le 20+24\sqrt d.                      \tag{2}
$$
De hecho basta la restricción de tamaño para la unión de las capas de índice impar. La afirmación es uniforme en los factores de escala y permite pasos dispersos. Por tanto tampoco arregla el ejemplo invertir cifras con desplazamientos, recortes o factores de escala diferentes en las dos coordenadas mientras se mantenga (1).

### Fronteras simultáneas

En una repetición de índice i impar hay dos pares con
$$
                \alpha i(u-u')=-\beta(v-v').
$$
Poner $k=p(u,u')$, $l=p(v,v')$, $W_u=2^{d-k}$, $W_v=2^{d-l}$. Por (1),
$$
                   \nu_2(\alpha)+l=\nu_2(\beta)+k.                    \tag{3}
$$
Si $\rho$ es la razón entre la parte impar de $\beta$ y la parte impar de $\alpha$, se obtiene
$$
                   \frac{|v-v'|}{W_v}=\frac{i}{\rho}\frac{|u-u'|}{W_u}.  \tag{4}
$$
Cada pareja de coordenadas cruza la frontera central del intervalo binario de su prefijo común. En un intervalo de enteros consecutivos la frontera se sitúa en el semientero entre sus dos mitades.

Escribir $s=\lfloor\log_4 L\rfloor$. Considerar las bandas $I_t\le i<2I_t$ para $1\le t\le s-1$, $I_t=4^t$. Conservar las que satisfagan una de las siguientes condiciones y distinguir dos orientaciones.

* Si $I_t\ge8\rho$, llamar primera coordenada a u y segunda a v, con $\gamma(i)=i/\rho$.
* Si $2I_t\le\rho/8$, llamar primera a v y segunda a u, con $\gamma(i)=\rho/i$.

En ambos casos, si los anchos de los dos intervalos binarios son W y V en ese orden, y las diferencias absolutas respectivas son x e y, se tiene
$$
           \frac yV=\gamma(i)\frac xW,\qquad \gamma(i)\ge8.
$$
Elegir en cada banda conservada un índice impar uniforme. Ordenar cada fibra de la capa por la primera coordenada y tomar sus parejas consecutivas. Asignar cada pareja a su extremo más alejado en la primera coordenada de la frontera de su intervalo W, desempatando por el menor. Si a es la distancia del extremo elegido, entonces
$$
                    1/2\le a\le x\le2a,\qquad a<W/\gamma(i).
$$
Para una fila de la lista, una orientación y una frontera de primera coordenada hay a lo sumo una asignación en cada banda, por la consecutividad y porque el compañero debe estar del lado opuesto.

### Congruencia de los índices asignables

Fijar esa fila, orientación y frontera. Por (3) quedan fijos k,l y, en consecuencia, las dos fronteras y sus anchos. Agrupar los índices que podrían producir una asignación al elegirlos en sus bandas según el entero $m\ge0$ dado por
$$
                            2^{-m-1}\le y/V<2^{-m}.
$$
Para m fijo **todos esos índices están en una sola clase módulo $2^m$**. Para $m=0$ es inmediato, y en lo sucesivo $m\ge1$. En efecto, dos compañeros posibles de la fila están en el lado opuesto a ella respecto a cada una de las dos fronteras. Distan de ellas menos de $W/2^m$ y $V/2^m$ respectivamente. En cada coordenada pertenecen por ello a un mismo subintervalo binario de ese ancho pegado a la frontera. Estos anchos son enteros pues $x,y\ge1$. En consecuencia las coordenadas u de los dos compañeros tienen prefijo común de al menos $k+m$ cifras y las coordenadas v de al menos $l+m$. Por (1) sus diferencias en u y v son divisibles por $2^{l+m}$ y $2^{k+m}$ respectivamente. Esto también vale si ambos compañeros coinciden. Restando las dos ecuaciones de repetición de índices i,j se deduce que
$$
                         2^{\nu_2(\alpha)+l+m}\mid
                                      \alpha(i-j)(u-u'),
$$
donde $u'$ es la coordenada de uno de los compañeros. Se ha usado (3) y $\nu_2(u-u')=l$, de donde $i\equiv j\pmod {2^m}$.

La relación entre las escalas también implica
$$
                 \frac{W}{4a\,2^m}\le\gamma(i)<\frac{W}{a\,2^m}.
$$
Por ello para cada m se pueden usar a lo sumo dos bandas, pues la razón entre índices de bandas separadas por dos o más lugares supera cuatro. Para cada banda se usan a lo sumo cuatro enteros m, ya que $y/V=\gamma(i)x/W$ varía en una razón a lo sumo cuatro por la variación de $\gamma(i)$ y $x\in[a,2a]$. En la banda t la probabilidad de caer en una clase dada módulo $2^m$ es a lo sumo $2\cdot2^{-m}+2/I_t$ al tomar sólo los impares. Al sumar sobre pares m,t posibles, la esperanza del número de asignaciones para la fila y frontera fijadas es a lo sumo
$$
                  4\sum_{m\ge0}2^{-m}+8\sum_{t\ge1}4^{-t}<12.           \tag{5}
$$

### Suma de las escalas

Ponderar la banda t por $w_t=|2t-\log_2\rho|-1$, positivo en las bandas conservadas. Toda asignación en esa banda satisface $w_t\le\log_2\gamma(i)<\log_2(W/a)$. Para la fila y orientación fijadas, considerar todas las fronteras potenciales y ordenar sus anchos de mayor a menor. Son fronteras de los nodos de una misma rama binaria. Si W y $W'$ son consecutivos, sus fronteras están separadas por lo menos $W'/2$ y la distancia de la fila a la segunda es menor que $W'/8$. De ahí $W'\le4a$. Con la última distancia al menos $1/2$, telescopar da
$$
                        \sum_{\rm fronteras}\log_2(W/a)\le3d .
$$
En efecto, cada término salvo el último cuesta a lo sumo $2+\log_2(W/W')$, el último a lo sumo $1+\log_2 W$, y hay a lo sumo d anchos. Por (5), sumando las dos orientaciones y las M filas,
$$
             \mathbb E\sum_t w_t(M-|U_{i_t}|)\le72Md,                  \tag{6}
$$
donde $i_t$ son los índices aleatorios. No se supone independencia entre las asignaciones de diferentes filas.

Las capas de los índices elegidos son disjuntas, pues el siguiente índice es al menos dos veces el anterior más dos y $U_i\subset(in/2,(i+1)n)$ para $i>0$. Si la unión tiene tamaño a lo sumo M, el lado izquierdo de (6) es al menos M veces la suma de los pesos salvo el mayor. Quedan en total $g\ge s-6$ bandas conservadas, ya que las descartadas satisfacen $\rho/16<I_t<8\rho$. Si $g\ge3$, después de quitar una banda las distancias de los $g-1$ valores $2t$ restantes a $\log_2\rho$, ordenadas de menor a mayor, tienen término j al menos $j-1$ por la separación dos. Usando además que el primer peso es positivo, la suma de pesos restante es al menos $(g-3)(g-2)/2$. En consecuencia $s\le9+12\sqrt d$, también si $g<3$. Esto prueba (2). ∎

## Ensayo

El [programa](../../experiments/711/invertidas.py) calcula tamaños exactos y multiplicidades para $d=8,12,16$ y los primeros 32 índices positivos, con escalas 1, 13 y 31 en el inicio. Con 16 cifras y escala uno, las imágenes a índices 1, 2 y 8 tienen tamaños 6561, 8748 y 11664 sobre 65536 parámetros. A índices 17 y 31 tienen tamaños 65236 y 65404. El ensayo usa las proyecciones sin traslación y sin filtrar por primos. La prueba del teorema no depende de los resultados finitos.

    python3 -I -B experiments/711/invertidas.py
