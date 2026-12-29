# Una obstrucción entera para q²+q+1 bloques

29 de diciembre de 2026. Resultado parcial para la familia de parámetros del [problema 644](https://erdosproblemaday.com/problem/644). La demostración aplica un segundo momento a las parejas ordenadas de puntos. Un antecedente sobre estos números de recubrimiento es [Covering pairs by q² + q + 1 sets](https://doi.org/10.1016/0097-3165(90)90034-T). El resumen de ese artículo trata en particular restos de al menos raíz de q. La cuenta siguiente trata el resto uno con un umbral explícito y sin postular un plano proyectivo. No se afirma prioridad histórica.

**Teorema.** Sean q y u enteros, $q\ge2$ y $u\ge1$. Poner
$$b=q^2+q+1,\qquad n=bu+q,\qquad m=(q+1)u+1.$$
Cualesquiera b filas de tamaño $n-m=q^2u+q-1$ en un conjunto de n puntos tienen transversal de a lo sumo dos puntos. Se permiten repeticiones. De modo equivalente, b bloques de tamaño m no cubren todas las parejas de los n puntos. Como $n>1$, cubrir todas las parejas de puntos distintos ya incluye cada punto.

Para $q=2$ vale el [argumento de la paridad](pares.md). Supongamos $q\ge3$ y una cobertura por los complementos. Para cada punto contar los bloques que lo contienen. Como $qm=n-u<n$, todos los puntos deben estar en al menos $q+1$ bloques. Por $bm=(q+1)n+1$ hay un único punto excepcional, de frecuencia $q+2$. Llamamos Q al conjunto de sus bloques. Los otros $W=n-1$ puntos x tienen conjuntos $T_x$ de $q+1$ bloques, que se cortan dos a dos.

Usar $d_i$ para el número de los W puntos del bloque i. Entonces $d_i=m-\mathbf{1}_{i\in Q}$, y escribimos
$$D=\sum_i d_i^2=b m^2-(q+2)(2m-1).$$
Sea $z_{xy}=|T_x\cap T_y|$, y para índices distintos sea $p_{ij}$ el número de puntos entre los W que están en ambos bloques. Contando todas las parejas ordenadas de puntos x,y, incluida la diagonal, resulta
$$\sum_{x,y}z_{xy}=D,\qquad
\sum_{x,y}z_{xy}(z_{xy}-1)=\sum_{i\ne j}p_{ij}^2,\qquad
\sum_{i\ne j}p_{ij}=q(q+1)W.$$
Para todo entero p se tiene $(p-u)(p-u-1)\ge0$. Además $1\le z\le q+1$ implica $z(z-1)\le(q+1)(z-1)$. Así
$$
(2u+1)q(q+1)W-b(b-1)u(u+1)\le\sum_{i\ne j}p_{ij}^2
\le(q+1)(D-W^2).
$$
El extremo izquierdo excede al derecho en $(q+1)(q-1)(q-2)>0$, lo que es imposible.

**Aplicación al límite.** Tomar como familia todos los subconjuntos de tamaño $k=q^2u+q-1$ de este suelo. Tiene transversal mínima $m+1$, porque un conjunto de m puntos tiene una fila complementaria y cualquier conjunto de $m+1$ intersecta todas las filas. Como se puede ampliar el tamaño de cada fila con puntos privados sin perder la propiedad local ni alterar la transversal mínima, los saltos de tamaño $q^2$ entre estos ejemplos dan
$$\liminf_{k\to\infty} f(k,q^2+q+1)/k\ \ge\ (q+1)/q^2.$$
Esto también se deduce a nivel asintótico de la cota de cobertura elemental tomando tamaños de bloque algo menores. El interés de la cuenta está en el residuo finito. No prueba la existencia del límite.

**Formalización.** [Erdos.P644.Plane.two_point](../../lean/Erdos/P644Plane.lean) verifica el teorema de las b filas, con q y u arbitrarios y tipos finitos para filas y suelo. El paso límite requiere una demostración adicional.
