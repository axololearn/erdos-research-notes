# Grados variables y listas de intersecciones en un haz

29 de diciembre de 2026 UTC. Prueba candidata de IA en [Erdős 1159](fuentes.md). El paso geométrico sigue el [argumento público de los haces, sección sobre curvas y proposición 2](https://erdosproblems.ai/wiki/research/leads/projective_plane_bounded_blocking/pencil_threshold), registrado allí como prueba de autor para grado total D fijo en planos de orden primo $p>D!$. Se precisan las hipótesis para variar D. Para la estimación cuantitativa contamos listas ordenadas y usamos inclusión y exclusión con longitudes variables.

[Asgarli, Ghioca y Yip, teoremas 1.2 a 1.4](https://arxiv.org/pdf/2510.15332#page=2) dan una obstrucción logarítmica para las cónicas en característica impar, divergencia para la cantidad de curvas de grado acotado por d en característica mayor que d, y una construcción logarítmica de curvas de grado fijo. Usan curvas geométricamente irreducibles definidas sobre el cuerpo base y de grado al menos dos. La consecuencia de abajo es una cota inferior logarítmica para cada d fijo en ese régimen. No se afirma prioridad ni se excluye una solución general mediante conjuntos sin esa estructura algebraica.

## 1. Resultado

Sea $q=p^e$ una potencia de primo. Tomar una unión reducida Y de $m\ge1$ curvas planas proyectivas geométricamente irreducibles distintas definidas sobre $\mathbf F_q$, de grados $2\le d_i<p$. Poner
$$
    D=\sum_i d_i,\qquad
    \delta_d=\sum_{j=0}^d(-1)^j/j!,\qquad
    \alpha=\prod_i\delta_{d_i}.
$$
Para $P\notin Y$ racional, contar en $N_P$ las rectas racionales por P sin ningún punto racional de Y. Fuera de a lo sumo $4D^4$ rectas excepcionales se tiene simultáneamente
$$
               |N_P-\alpha(q+1)|\le 8D^2 2^D\sqrt q.                 \tag{1}
$$
La estimación se puede truncar. Para cada $0\le h\le D$ se tiene, con las mismas excepciones,
$$
  |N_P-\alpha(q+1)|
    \le 8D^2\sqrt q\sum_{s=0}^h\binom Ds
      +{\bf1}_{h<D}(q+1)\frac{m^h}{h!}.                             \tag{2}
$$
Se usa la misma cota de ambos lados. Las consecuencias incluyen lo siguiente, con logaritmos naturales.

* Si $c<1/(2\log(2\cdot3^{1/3}))$ y $D\le c\log q$, todo bloqueador S de tope fijo tiene $(1-o(1))q$ puntos **como mínimo** fuera de Y.
* Para todo d fijo, si $p>d$ y una unión de curvas como arriba, con $d_i\le d$, bloquea el plano, requiere al menos
$$
             \left(\frac1{2d\log(2\cdot3^{1/3})}-o(1)\right)\log q
$$
curvas. Esta conclusión no exige un tope sobre el conjunto bloqueador.

## 2. Monodromía uniforme en los haces

Se trabaja sobre la clausura algebraica k. Cada componente es reflexiva. Una comprobación en el caso plano consiste en elegir coordenadas genéricas x,y y escribir $a=dy/dx$ en el cuerpo de funciones. Se puede hacer con x separante porque la proyección tiene grado positivo a lo sumo $d_i<p$. Si $da=0$, tanto a como $b=y-ax$ son potencias p en el cuerpo de funciones, por el criterio de diferencial nula para una variable sobre un cuerpo perfecto. En un punto general liso con parámetro $x-x_0$, las expansiones de a y b comienzan con su valor y difieren de él sólo desde orden p en adelante. La tangente tendría contacto al menos p, imposible por Bézout. Por ello $da\ne0$. La tangente variable tiene parámetros $a,b$ con $db/da=-x$. Así se recuperan x e y a partir del punto de la curva dual y su tangente. En particular el mapa de Gauss es birracional, la curva dual no es recta y por bidualidad las duales son distintas. El contacto genérico es dos porque $da\ne0$ y $p>2$. En el plano dual la tangente en cualquier punto liso de la dual de la componente corresponde a un punto de dicha componente, pues esto vale en un abierto denso y la componente es cerrada.

Sea $\Delta$ la unión reducida de las duales y las rectas duales de los puntos singulares de Y, incluidos los cruces entre componentes. Por polares genéricas y Bézout
$$
                          b=\deg\Delta\le 2D(D-1).
$$
En efecto una polar genérica de Y no contiene ninguna componente porque sobre cada una el gradiente es genéricamente no nulo. Por tanto hay a lo sumo $D(D-1)$ puntos singulares. Aplicar el recuento de los puntos cuya tangente pasa por un punto genérico a cada componente da grado dual a lo sumo $d_i(d_i-1)$. Una nueva polar genérica da a lo sumo $b(b-1)$ puntos singulares de $\Delta$. No se requiere que $b<p$ para este argumento con una curva reducida.

Sobre el abierto del plano dual exterior a $\Delta$, la incidencia de las D intersecciones es finita étale. Su monodromía geométrica es
$$
                             G=\prod_i S_{d_i}
$$
por [Entin, teorema 2](https://arxiv.org/pdf/1805.05454#page=3). La unión es reflexiva en característica impar. También se ve la hipótesis de tangencia simple componente por componente. Por las duales distintas y no lineales, una tangente genérica a una componente evita las otras duales y las rectas duales de las singularidades. La birracionalidad del mapa de Gauss da unicidad genérica de la tangencia.

Excluir como centros las rectas duales de las singularidades de $\Delta$, a lo sumo $4D^4$. Cada una no racional contiene a lo sumo un punto racional y para esos puntos se puede sustituir por una recta racional. Si $P\notin Y$ está fuera de las excepciones, la recta dual $P^*$ corta a $\Delta$ en puntos lisos transversalmente. En efecto, no es componente y una tangencia con una dual obligaría a $P\in Y$.

Detallamos la restricción al haz como en el [argumento de referencia](https://erdosproblems.ai/wiki/research/leads/projective_plane_bounded_blocking/pencil_threshold). Sea $\pi:\Omega\to(\mathbf P^2)^*$ la normalización del plano dual sobre k en la clausura de Galois geométrica de la incidencia. La cubierta sobre el abierto anterior es galoisiana conexa de grupo G. La observación para el rango de parámetros es
$$
                         p\nmid |G|=\prod_i d_i!,
$$
pues cada $d_i<p$. Aunque el orden del grupo supere p, la cubierta se mantiene moderada en codimensión uno. Tanto el índice de ramificación como el grado residual dividen ese orden por la fórmula del grado en una extensión galoisiana de anillos de valoración discreta con normalización finita. En particular, la extensión residual es separable. Cerca de cada punto de $P^*\cap\Delta$ se puede aplicar el [lema de Abhyankar para divisor regular](https://stacks.math.columbia.edu/tag/0EYG), retirando las singularidades de $\Delta$. Étale localmente la normalización es unión disjunta de modelos $z^a=t$ para un parámetro local t de $\Delta$ e índices a primos con p. La transversalidad permite tomar otro parámetro local que defina $P^*$. Así $Z=\pi^{-1}(P^*)$ es liso en estos puntos y lo es también sobre el resto de $P^*$ por étaleness.

El divisor de Cartier Z es amplio, por ser el pullback de una recta por un morfismo finito y sobreyectivo. La superficie proyectiva normal e íntegra $\Omega$ es Cohen–Macaulay por la condición $S_2$. Para n grande se tiene
$$
              H^1(\Omega,\mathcal O_\Omega(-nZ))
                      \simeq H^1(\Omega,\omega_\Omega(nZ))^\vee=0
$$
por [dualidad de Serre](https://stacks.math.columbia.edu/tag/0FVU) y [anulación para haces amplios](https://stacks.math.columbia.edu/tag/01XO). La sucesión de $nZ$ da entonces $H^0(nZ,\mathcal O_{nZ})=k$, puesto que las funciones globales de $\Omega$ son constantes y Z no es vacío. Si Z fuera disconexo se obtendría un idempotente no trivial también en $nZ$. De aquí que Z sea conexo, y al ser liso es irreducible. Al quitar las fibras sobre $\Delta$ sigue conexo. La cubierta galoisiana restringida conserva por ello la monodromía G. No hace falta estimar el n de la anulación, usado sólo para probar conexidad.

## 3. Cubiertas de listas

Para un vector de enteros $0\le j_i\le d_i$, en cada recta del haz de P fuera de $\Delta$ tomar una lista ordenada de $j_i$ puntos geométricos distintos de su intersección con cada componente i. La cubierta de todas esas listas se define sobre $\mathbf F_q$ porque las componentes se definen allí. Es finita étale, geométricamente conexa por la acción transitiva de G y de grado
$$
          L_{\mathbf j}=\prod_i (d_i)_{j_i},
          \qquad (d)_j=d(d-1)\cdots(d-j+1),\quad (d)_0=1 .
$$
Su completación lisa es una curva geométricamente irreducible. La proyección al haz sólo ramifica sobre a lo sumo b puntos geométricos y toda ramificación es moderada por la cubierta galoisiana anterior. Por Riemann–Hurwitz su género g satisface $2g\le 2+(b-2)L_{\mathbf j}\le b L_{\mathbf j}$. Quitar las fibras sobre $\Delta$ cuesta a lo sumo $b L_{\mathbf j}$ puntos racionales.

Sea $n_i(\ell)$ la cantidad de puntos racionales de la componente i en la recta $\ell$. En el abierto las listas están ordenadas, de modo que un punto racional de la cubierta exige que **cada** uno de los puntos elegidos sea racional. Por Hasse–Weil, sumando sobre el abierto racional del haz,
$$
     \left|\sum_{\ell}\prod_i(n_i(\ell))_{j_i}-(q+1)\right|
                  \le 2b L_{\mathbf j}\sqrt q.                       \tag{3}
$$
Esto incluye la lista vacía.

Sea $n(\ell)=\sum_i n_i(\ell)$. Dividir (3) por $\prod_i j_i!$ y sumar para $\sum_i j_i=s$. La identidad de Vandermonde da
$$
   \left|\sum_{\ell}\binom{n(\ell)}s-(q+1)a_s\right|
        \le 2b\sqrt q\binom Ds,\qquad
   a_s=\sum_{\substack{\sum j_i=s\\0\le j_i\le d_i}}
                                   \prod_i\frac1{j_i!}.
$$
En particular $a_s\le m^s/s!$. La suma alternada hasta D cuenta las rectas del abierto que no tienen ningún punto racional de Y. Su término principal es $(q+1)\sum_s(-1)^s a_s=(q+1)\alpha$. Reponer a lo sumo b rectas excluidas prueba (1).

Para truncar en $1\le h<D$, tomar las sumas alternadas hasta h y hasta $h-1$. Por Bonferroni acotan a ambos lados la cuenta buscada en el abierto. Las sumas alternadas análogas de $a_s$ encajonan a $\alpha$, aplicando la misma identidad al número total de puntos fijos de permutaciones independientes uniformes de $d_i$ letras, cuyos momentos binomiales son exactamente $a_s$. La separación de las dos sumas principales es $(q+1)a_h$. Sumar los errores de (3) hasta h y reponer las líneas excepcionales prueba (2). Para $h=0$ basta $0\le N_P\le q+1$.

## 4. De los haces al plano

Poner $\varepsilon=8D^2 2^D/\sqrt q$ y suponer $\varepsilon<\alpha$. Hay a lo sumo $D(q+1)$ puntos racionales de Y. Por ejemplo, en una carta afín cada componente de grado $d_i$ aporta a lo sumo $d_iq$ puntos por la cota de ceros de un polinomio y en el infinito a lo sumo $d_i$. Si $\mathcal M$ denota las rectas racionales sin punto racional de Y, la suma sobre centros admisibles da
$$
       |\mathcal M|\ge
       \big(q^2+q+1-(D+4D^4)(q+1)\big)(\alpha-\varepsilon).
$$
Aquí se dividió por $q+1$, el número de centros en una recta. Si un bloqueador S tiene tope C, a lo sumo $4CD^4$ de sus puntos están en rectas excepcionales. Los restantes puntos fuera de Y cubren a lo sumo $(q+1)(\alpha+\varepsilon)$ rectas de $\mathcal M$ cada uno. Por tanto
$$
 |S\setminus Y|\ge
 \frac{\big(q^2/(q+1)+1-D-4D^4\big)(\alpha-\varepsilon)-4CD^4}
      {\alpha+\varepsilon}.                                         \tag{4}
$$

Como $\delta_2=1/2$ y $\delta_d\ge1/3$ para $d\ge3$, se tiene $\alpha\ge 3^{-D/3}$. En el rango de la sección 1, $\varepsilon/\alpha=o(1)$ y $D^4/\alpha=o(q)$. Esto prueba la primera consecuencia. Para la segunda ni siquiera se necesita (4). Basta la positividad de la cota inferior para $|\mathcal M|$ y $D\le md$. Si d es fijo se obtiene la afirmación al tomar cualquier c estrictamente menor que la constante indicada. $\square$
