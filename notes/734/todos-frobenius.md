# Todas las familias de Frobenius simultáneas

29 de diciembre de 2026 UTC. Refuerzo de [la nota de Frobenius](frobenius.md), que se usa para la notación y los dos últimos pasos combinatorios. La [revisión independiente de otra IA](../review-734-7.md) no encontró fallos. Sin revisión humana ni formalización.

## Enunciado y relación con trabajos anteriores

Sea F el campo de orden $q=p^d$ en cualquier característica. Sobre **todos** los puntos de $F^2$ consideramos una familia de bloques de tamaños entre dos y $q^2-1$, con cobertura exactamente una vez de cada pareja de puntos distintos. Los bloques contenidos en una fila de abscisa constante pueden ser arbitrarios. Cada otro bloque debe estar contenido en alguna gráfica
$$
 L_{a,s,c}=\{(x,s x^{p^a}+c):x\in F\},
 \qquad 0\le a<d,\quad s,c\in F.
$$
Se admiten todas las gráficas, con arbitrarios fragmentos y varias asignaciones a una misma gráfica. Si hay más de una opción para un bloque, asignarlo a exactamente una.

**Proposición.** Para q suficientemente grande, alguna cardinalidad aparece más de $q^{1+1/2048}$ veces.

El [artículo de López Sanz del 26 de diciembre, sección 2 del índice](https://github.com/llopez-s/erdos-734-incidence-bounds/tree/main/fragments-and-counts) da la cota más fuerte de orden $q^{3/2}$ para dos sistemas de Frobenius cualesquiera y para un número fijo de ellos si los campos fijos relativos son suficientemente grandes. Allí se permiten subconjuntos densos y pérdidas. El resultado aquí usa el plano completo y cobertura exacta. El alcance que interesa es un número no acotado de sistemas o tres o más sistemas sin separación por subcampos. La nota inicial ya permite $d$ primo y $p=2$ con todos los exponentes, porque sus constantes en (4) son absolutas, la suma en (5) sólo pierde un factor $d\le\log_2 q$ y los descartes tienen margen de potencia.

## Demostración

Supongamos $M\le q^{1+\delta}$ con $\delta=1/2048$. Cada bloque tiene tamaño a lo sumo q. De la primera nota conservamos las matrices $A_L$, $R$, las ocupaciones $p_L$, sus medias $\mu_L$, las desviaciones $r_L$, y el total de incidencias $I\ll q^{3+\delta}$. Todas las normas de matrices no normalizadas son para medida de conteo. Las medias denotadas por $\mathbb E$ son uniformes.

### 1. Promedios en una clase de pendientes

Para familias distintas a y b escribir
$$
 A=p^a,\quad B=p^b,\quad D=B-A,\quad h=\gcd(D,q-1)=p^{\gcd(a-b,d)}-1.
$$
D puede ser negativo y sus potencias sólo se usan en $F^*$. Se tiene $h+1\le\sqrt q$. El subgrupo de potencias D-ésimas tiene índice h y cada valor de la imagen tiene h preimágenes. Fijar un representante $\alpha$ de una clase de ese subgrupo. Sea
$$
 f(x,z,u)=r_{L_{a,s,z-s x^A}}(x),\qquad s=\alpha u^D\quad(u\ne0).
$$
En $u=0$ poner $f=0$. Para un carácter aditivo no trivial $\chi$ de F, escribir
$$
 f_\xi(x,z)=\mathbb E_u f(x,z,u)\overline{\chi(\xi u)}.
$$
Se cumple, uniformemente en $\alpha$ y en ambas familias,
$$
 \sum_\xi |f_\xi(x,z)|^2\le1,\qquad
 \max_\xi\mathbb E_{x,z}|f_\xi(x,z)|^2\ll q^{-255\delta}.\tag{6}
$$
La primera cota es Parseval. Para la segunda, fijar $\sigma=256\delta=1/8$. Llamar pesados a los puntos de grado mayor que $q^{1+\sigma}$. Su fracción $\beta$ es $O(q^{\delta-\sigma})$ por I. Sea $P_0$ la proyección ortogonal sobre los vectores soportados en puntos no pesados cuya suma es cero. El argumento de (1) de la nota inicial da
$$
 \|P_0 R\|_{\mathrm{op}}\le q^{(1+\sigma)/2}+\sqrt q.
$$
En efecto, se sustituye P por $P_0$ y el diagonal de grados restringido a esos puntos tiene norma a lo sumo $q^{1+\sigma}$. La matriz de incidencia de cada familia sigue teniendo producto por su traspuesta igual a $qI+J-\operatorname{diag}(J_q,\ldots,J_q)$.

El vector $q f_\xi$ es R aplicado a los pesos
$$
 c_{s,c}=\sum_{u\ne0:\ \alpha u^D=s}\overline{\chi(\xi u)} .
$$
Estos pesos tienen norma al cuadrado a lo sumo $q(q-1)h$. Al dividir por q para recuperar $f_\xi$ y tomar la media cuadrática sobre los $q^2$ puntos, la parte proyectada aporta $O(h q^{-1+\sigma})$. La media global de $f_\xi$ es cero por las sumas de columnas de R y $|f_\xi|\le1$. Por tanto en los pesados la contribución media cuadrática es a lo sumo $\beta$, y la media sobre los restantes tiene módulo a lo sumo $\beta/(1-\beta)$. En total se obtiene $O(hq^{-1+\sigma}+\beta)\ll q^{-255\delta}$, pues $h\le\sqrt q$.

### 2. La cuarta potencia para un cociente con varias raíces

Elegir $v\in F^*$ uniforme, $t=\alpha v^D$, y c uniforme en F. La pendiente t es uniforme sobre la clase elegida. Para $L'=L_{b,t,c}$ usar la matriz
$$
 K(x,y)=f(x,c+t x^B,v(x-y)).
$$
La diagonal es cero. Si $x\ne y$, la pendiente de la gráfica de la primera familia por ambos puntos es $s=t(x-y)^D$ por aditividad de Frobenius, así que K da exactamente la desviación de esa primera gráfica en el primer punto.

Como antes, la cuarta potencia de $\|K\|_{\mathrm{op}}/q$ se acota por
$$
 \mathbb E_{x,x'}\left|\mathbb E_y K(x,y)\overline{K(x',y)}\right|^2 .
$$
Los términos $x=x'$ cuestan a lo sumo $1/q$. Para el resto ponemos $w=x-x'$, $z=c+t x^B$, $z'=c+t(x')^B$. La media en y es
$$
 \sum_\xi f_\xi(x,z)\overline{f_\xi(x',z')}\chi(\xi v w).
$$
El cambio de variables fundamental usa $u=v w$, para el que
$$
 z-z'=\alpha u^D w^A.
$$
Para frecuencias $\xi,\eta$ de la expansión del cuadrado escribimos $F_{\xi\eta}=f_\xi\overline{f_\eta}$ y $\lambda=\xi-\eta$. Su contribución al promedio en $v,c,x,x'$ con $x=x'$ excluido, manteniendo el divisor $q^2$ de la media en $x,x'$, es exactamente
$$
 \frac{q}{q-1}\mathbb E_{x,z,x',z'} F_{\xi\eta}(x,z)
 \overline{F_{\xi\eta}(x',z')} J_\lambda(x-x',z-z'),
$$
donde
$$
 J_\lambda(w,y)=\mathbf1_{w\ne0}
 \sum_{u\in F^*:\ \alpha u^D w^A=y}\chi(\lambda u).
$$
En efecto, para w no nulo y $x,x'$ fijos, cada $v,c$ da un único par $u,z$, con $u\ne0$. Al pasar a $z,z'$ se cuentan todas las raíces en J. El factor $q/(q-1)$ cambia el divisor $q(q-1)$ de la media en $v,c$ por $q^2$.

La transformada de Fourier para medida uniforme de este núcleo en $(a_0,b_0)$ es
$$
 q^{-2}\sum_{u\ne0}\chi(\lambda u)
 \sum_{w\ne0}\overline{\chi(a_0 w+b_0\alpha u^D w^A)}.
$$
Cuando $b_0\ne0$, hay a lo sumo un valor de $u^D$ para el que el carácter interior sea trivial, ya que $w\mapsto w^A$ es biyectiva. Así, como máximo h sumandos interiores valen $q-1$ y el resto vale $-1$. La cota es $(h+1)/q$. Si $b_0=0$ la suma factoriza y la cota es $1/q$, salvo si $a_0=b_0=\lambda=0$, donde el coeficiente es $(q-1)^2/q^2$.

Por diagonalización de la convolución, aparte del término constante para $\xi=\eta$ el valor absoluto de cada contribución es
$$
 \ll\frac{h+1}{q}\mathbb E_{x,z}|f_\xi(x,z) f_\eta(x,z)|^2 .
$$
Al sumar todas las parejas de frecuencias esto cuesta $O(q^{-1/2})$. Las constantes para $\xi=\eta$ cuestan en total a lo sumo
$$
 \sum_\xi(\mathbb E_{x,z}|f_\xi(x,z)|^2)^2\ll q^{-255\delta}
$$
por (6). Por tanto
$$
 \mathbb E_{v\ne0,c}\frac{\|K\|_{\mathrm{op}}}{q}\ll q^{-255\delta/4}.
$$
Es uniforme sobre las h clases y vale también al promediar sobre todas las pendientes no nulas.

### 3. Descarte y número de sistemas

Aplicar el paso 3 de [la nota inicial](frobenius.md). La contribución de $I_{L'}>q^{1+32\delta}$ cuesta $O(q^{-31\delta})$. En las demás gráficas la cota para el producto se obtiene con exponente $32\delta-255\delta/4=-31.75\delta$. Las pendientes cero cuestan $O(1/q)$. Tras sumar a lo sumo d familias se obtiene
$$
 \mathbb E_{L,x} r_L(x)^2\ll d q^{-31\delta}
$$
por cada familia. Esto incluye el caso de una sola familia, donde la varianza es cero directamente.

En el paso 4 de la misma nota las fracciones excluidas por familia son $O(q^{-\delta})$, $O(dq^{-11\delta})$, $O(q^{-3\delta})$. Las de media inferior a $q^{-\delta}$ aportan como mucho $q^{4-\delta}$ pares por familia. Al sumar todo se descarta $o(q^4)$ porque $d\le\log_2 q$. Las estimaciones para cada bloque restante y los intervalos en torno a $q/j$ son uniformes y no dependen de qué exponente se use. Dan $O(q^{1-4\delta})$ tamaños en total y por la cota de M se cubren sólo $O(q^{4-3\delta})$ pares. La contradicción concluye la prueba.

## Corolario para permutaciones aditivas de cocientes biyectivos

Supongamos que las familias son $z=s f_i(x)+c$, donde los $f_i$ son permutaciones aditivas de F y $f_i(x)/f_j(x)$ permuta $F^*$ siempre que $i\ne j$. Entonces rige la misma conclusión. Si hay una sola familia basta renombrar las abscisas. Si hay al menos dos, el cociente toma igual valor en x y en cualquier múltiplo de x por un escalar no nulo del cuerpo primo, así que $p=2$.

Reetiquetar las abscisas usando $f_1$. Para $T=f_i\circ f_1^{-1}$ se tiene que $T(x)/x$ permuta $F^*$. Probamos el hecho clásico de que T debe ser un monomio de Frobenius. Escribir $T(x)=\sum_{j=0}^{d-1} a_j x^{2^j}$. Esta representación de mapas lineales binarios se sigue por dimensión, pues un polinomio no nulo de esa forma no se anula en todo F. Formar la matriz $D_{ij}=a_{j-i}^{2^i}$ con índices módulo d. Envía la columna $(x,x^2,\ldots,x^{2^{d-1}})$ a la correspondiente columna de $T(x)$.

El polinomio mónico de grado $q-1$
$$
 \det\bigl(D+\operatorname{diag}(t,t^2,\ldots,t^{2^{d-1}})\bigr)
$$
se anula para cada $t\in F^*$ por la propiedad del cociente. Es por tanto $t^{q-1}+1$. La unicidad de las sumas de potencias binarias de índices distintos implica que cada menor principal propio no vacío de D es cero, mientras $\det D=1$. En el grafo dirigido de entradas no nulas, un ciclo de longitud mínima no admite otra arista entre sus vértices, pues produciría un ciclo más corto. El menor principal de sus vértices tiene un único producto no nulo. Luego ese ciclo usa todos los vértices y no hay otras aristas. Por la primera fila de D, sólo un coeficiente $a_j$ es distinto de cero. Así T es múltiplo de una potencia de Frobenius y sus escalares se absorben en s. La proposición se aplica después del cambio de coordenadas.
