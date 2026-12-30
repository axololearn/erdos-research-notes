# Hueco entre biyección y cobertura parcial por polinomios

29 de diciembre de 2026 UTC. Primer cambio. [Comparación bibliográfica](frontera.md). Se aborda el paso previo a [reparación](reparacion.md), el tamaño del conjunto que quedaría por corregir.

## 1. Cota y ejemplo

Sean $q$ potencia de primo, $D\ge1$, $b\ge1$ enteros y
$$
 F:\mathbb F_q^D\longrightarrow\mathbb F_q^D
$$
un mapa de coordenadas polinómicas de grado total a lo sumo b. Poner
$$
 c=\lceil D(q-1)/b\rceil=k(q-1)+s,\qquad 0\le s<q-1 .
$$
Si F no es biyectivo, su número de valores omitidos m satisface
$$
 m\ \ge\ \tfrac12(s+1)q^k
 \ \ge\ \frac{q^{\lceil D/b\rceil}}{2b}.                         \tag{1}
$$
Hay ejemplos con $m=q^{\lceil D/b\rceil}-1$. En particular se determina el orden del mínimo número positivo de omisiones, con constantes uniformes en q y D para b fijo. No se reivindica aquí la constante óptima ni prioridad para el argumento general.

## 2. Demostración elemental

En las variables de salida y se considera el polinomio sobre $\mathbb F_q$
$$
 U(y)=\sum_{x\in\mathbb F_q^D}\prod_{j=1}^D
       \left(1-(F_j(x)-y_j)^{q-1}\right)-1.
$$
Su valor es la multiplicidad de y menos uno reducida a la característica del cuerpo. Hay m puntos faltantes, todos en su soporte. Como el total de multiplicidades es $q^D$, hay a lo sumo m puntos con multiplicidad mayor que uno. Así $0<|\operatorname{supp} U|\le 2m$.

Cada variable y tiene exponente a lo sumo $q-1$. Un monomio de grado t en y procede, antes de la suma en x, de un coeficiente de grado en x a lo sumo $b(D(q-1)-t)$. Para que un monomio sobreviva la suma en todo el espacio, cada una de las D variables de x ha de tener exponente positivo y múltiplo de $q-1$. El exponente cero tampoco sirve pues $q=0$ en el cuerpo. Se requiere por tanto $b(D(q-1)-t)\ge D(q-1)$. El término constante sustraído no cambia la cota
$$
                       \deg U \le D(q-1)-c .
$$

Aplicamos la cota usual del peso mínimo de Reed–Muller generalizado. Para dejar el detalle, tomar el monomio lexicográficamente mayor de U, de exponentes $a_1,\ldots,a_D$. El soporte tiene tamaño al menos $\prod_j(q-a_j)$. En efecto, el coeficiente de $y_1^{a_1}$ tiene monomio principal de los exponentes restantes. Por inducción se eligen al menos $\prod_{j>1}(q-a_j)$ valores de las otras variables donde el coeficiente no se anula. Para cada uno quedan al menos $q-a_1$ valores de la primera variable. Escribir $e_j=q-1-a_j$. Se minimiza $\prod_j(1+e_j)$ sujeto a $0\le e_j\le q-1$ enteros y $\sum e_j\ge c$. Tomar suma c y concentrar masa, pues transferir una unidad del menor al mayor de dos términos interiores reduce el producto. La respuesta es $(s+1)q^k$. Se obtiene la primera mitad de (1).

Para la segunda, si $D=ab$ se tiene $k=a$, $s=0$. Si $D=ab+v$ con $0<v<b$, poner $u=\lceil v(q-1)/b\rceil$. El producto es $q^a(u+1)$ incluso si $u=q-1$. Como $u+1\ge q/b$, se concluye.

## 3. Ejemplos del mismo orden

Para $b=1$ sirve el mapa nulo. Para $b\ge2$, poner $h=\lceil D/b\rceil$, $K=\mathbb F_{q^h}$ y tomar una extensión L de K de grado $b-1$. Elegir una inyección $\mathbb F_q$-lineal $J:\mathbb F_q^{D-h}\to L$, posible por $D-h\le(b-1)h$. Usar coordenadas $(x,y)\in\mathbb F_q^{D-h}\times K$ y el mapa
$$
               (x,y)\ \longmapsto\ (x,\operatorname{Norm}_{L/K}(Jx)y).
$$
La norma se escribe como determinante de la multiplicación por $Jx$ en una base sobre K. Las entradas son lineales sobre $\mathbb F_q$ en x y la multiplicación en K es bilineal sobre $\mathbb F_q$, luego los grados son a lo sumo b. Para $x\ne0$ la segunda coordenada se permuta. Para $x=0$ sólo se genera cero. Faltan exactamente $q^h-1$ valores. Este ejemplo no presupone que la aplicación se separe como suma de mapas en bloques de variables disjuntos.

## 4. Suma de mapas con grados distintos

Si
$$
 F(x_1,\ldots,x_\ell)=\sum_{i=1}^\ell f_i(x_i),\qquad
 x_i\in\mathbb F_q^{d_i},\qquad \sum_i d_i=D,\qquad \deg f_i\le b_i,\quad b_i\ge1 ,
$$
se puede reemplazar c por $\sum_i\lceil d_i(q-1)/b_i\rceil$. En efecto, en cada término de la expansión sea $u_i$ el número de factores escogidos del bloque i. Para sobrevivir hace falta $b_i u_i\ge d_i(q-1)$ por separado. Se tiene $t+\sum u_i\le D(q-1)$. Se aplica la misma cuenta de soporte. En particular, como $s+1\ge q^{s/(q-1)}$ por concavidad del logaritmo,
$$
              m=0\quad\text{o bien}\quad
              m\ge \tfrac12 q^{\sum_i d_i/b_i}.
$$
Para el 1192 tomar $\ell=r$, todos los $d_i=d$ y todos los $b_i=b<r$. Poner $n=q^d$. Una suma con $O(n\log n)$ omisiones en un grupo de orden $n^r$ es ya biyectiva en cuanto $n$ sea suficientemente grande para r,b y la constante del O. No hay un rango de semibases intermedias en este modelo al cual aplicar directamente la reparación de Hong. La hipótesis de dominio y codominio de igual cardinal es esencial. No se excluyen varias elecciones de clases, conjuntos de parámetros recortados ni tamaños con factores constantes de holgura.

## 5. Versión dual usada en Lean

[P1192Image](../../lean/Erdos/P1192Image.lean) prueba la cota de §§1–2 por la versión dual del argumento. Si P tiene grado menor que c,
$$
 \sum_y U(y)P(y)=\sum_x P(F(x))-\sum_y P(y)=0
$$
porque ambos grados son menores que $D(q-1)$. La primera suma usa $b(c-1)<D(q-1)$. En dimensión D, toda función no nula que anula esos momentos tiene soporte de al menos $(s+1)q^k$ cuando $k(q-1)+s\le c$ y $0\le s<q-1$. Para verlo, separar por la primera coordenada. Si hay t rebanadas no nulas, multiplicar el polinomio de prueba en las otras variables por los $t-1$ factores lineales que anulan las otras rebanadas. Cada rebanada no nula anula los momentos de grado menor que $c-(t-1)$. La inducción devuelve el mismo producto mínimo de §2, concentrando los $t-1$ consumidos en esta coordenada y el resto en las demás. El caso base de cero coordenadas es una única entrada. Ésta es otra demostración de la misma cota, independiente del ejemplo de norma.

## 6. Refinamiento mediante el segundo peso

Si $b\mid D$, $b\ge2$, $q\ge3$ y $D-D/b\ge2$, se obtiene
$$
                       m\ \ge\ (1-1/p)q^{D/b},
$$
con p la característica. En particular, para q primo el factor es $1-1/q$.

En efecto $k=D/b\ge1$ y U es palabra no nula de grado a lo sumo $(D-k)(q-1)$. Si tiene el peso mínimo $q^k$, por la [caracterización de las palabras mínimas](https://arxiv.org/abs/1001.2554) es constante en el soporte. Esa constante ha de ser $-1$ por los puntos ausentes. Todo punto del soporte que se represente tiene multiplicidad al menos p. Así $m\ge(p-1)(q^k-m)$, pues m es el exceso total de multiplicidad en los puntos presentes. Si U no tiene el peso mínimo, por [Rolland, teorema 3.8(1)](https://arxiv.org/abs/0902.0058) su peso es al menos $2(q-1)q^{k-1}$. En este caso se obtiene incluso $m\ge(1-1/q)q^k$.

En particular, tomando q primo y $D=bk$ con $(b-1)k\ge2$, la proporción entre el mínimo positivo de omisiones y $q^k$ tiende a uno al crecer q, uniformemente en k. Para $k=1$ y $b\ge3$ el ejemplo de §3 alcanza $q-1$. En ese último caso la cota $q-1$ ya es consecuencia de [Kosters](https://arxiv.org/abs/1404.6884) y vale sin la hipótesis de primalidad.
