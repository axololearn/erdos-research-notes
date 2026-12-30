# Densidad local por grado máximo y expansión de independientes

30 de diciembre de 2026 UTC. [Antecedentes](frontera-dual.md). Todos los grafos son finitos, simples y sin triángulos. Se permiten masas positivas de suma uno y tomar una fracción de cada vértice. El coste de una selección es la suma de los productos de masas elegidas sobre las aristas, una vez por arista. No se cuentan lazos.

## 1. Una pérdida lineal hasta retirar un tercio

**Lema.** Si los grados ponderados son a lo sumo D y $0\le r\le\min(D,1/3)$, existe una selección de masa $1-r$ de coste a lo sumo
$$
                  B=D(1-2r)/2.                                        \tag{1}
$$
Para un grafo regular ponderado de grado D la igualdad es exacta. Retirar masa r destruye a lo sumo Dr de aristas y se alcanza retirando dentro de cualquier vecindad. Así hay ejemplos ajustados aun con D mucho menor que medio.

Escribir m para el grado medio y $E=m/2$ para el coste total. El caso $r=0$ es inmediato. Suponer que no se alcanza la cota. Para cada vértice de grado d sea S la integral de los grados sobre su vecindad. Poner
$$
                L=\frac{E-B}r=D-\frac{D-m}{2r}.
$$
Si $d\ge r$, quitar la proporción $r/d$ de la vecindad, que es independiente. Por hipótesis $S<Ld$. Si $d<r$, quitar toda la vecindad y tomar la proporción $(1-r)/(1-d)$ de lo que queda. Resulta
$$
  S<E-B\frac{(1-d)^2}{(1-r)^2}
   =Ld+(r-d)\left(L-\frac{2B}{1-r}
                    -\frac{B(r-d)}{(1-r)^2}\right).
$$
Usar que $L\le m$ y
$$
 L-\frac{2B}{1-r}\le \frac{1-2r}{2r}m .
$$
Para esta última desigualdad basta $m=D$, pues al reducir m el lado izquierdo baja más deprisa. En $m=D$ equivale a $2r^2\le(1-2r)(1-r)$, es decir $3r\le1$. Se obtiene en ambos casos
$$
                  S<Ld+\frac{1-2r}{2r}m (D-d).
$$
La media de S es el segundo momento de los grados por simetría de las aristas. Por tanto
$$
                  m^2\le \mathbb E S<Lm+\frac{1-2r}{2r}m(D-m)=m^2,
$$
imposible.

Además, si el mínimo en (1) es exactamente B, los mismos pasos con signos no estrictos fuerzan varianza cero. En tal caso $m=D$ si $r>0$, pues con $m<D$ y $d=m$ la cota para S es estricta siempre que $m>0$. Para $d\ge r$ se omitiría un sumando estrictamente positivo y para $d<r$ se omitiría el cuadrado estrictamente positivo. Si $m=0$ se alcanza B sólo con D cero. Para $r=0$ basta $E=B$.

## 2. La unión de las vecindades

Volver al problema del medio. Sea $\alpha$ la mayor masa independiente y U un independiente de masa u con $1/10\le u<1/2$. Poner $t=1/2-u$ y $d=w(N(U))$, tomando la unión de las vecindades de los puntos presentes en U. Se permite dividir un vértice en gemelos independientes, lo que no cambia ningún mínimo fraccionario ni la independencia.

**Criterio.** Se consigue coste a lo sumo $1/50$ si
$$
 d\le1/2,\qquad (\alpha-u)t\le .08,\qquad
                     (\alpha-u)(d-u)\le .04 .                       \tag{2}
$$
En efecto, fuera de U y sus vecinos elegir una región R de masa $t+r$, con
$$
          r=\min(1/2-d,t/2),\qquad D=\max(\alpha-u,r).
$$
Cada vecindad interna se puede sumar a U sin crear aristas, de modo que el grado interno no excede D. Aplicar (1) en R, normalizando grados y masas por $t+r$. Se usa $r/(t+r)\le1/3$. Junto a U, la parte de masa t así obtenida cuesta a lo sumo $D(t-r)/2$. El producto con $\alpha-u$ está controlado por (2), pues $t-r=\max(d-u,t/2)$. El producto con r satisface $r(t-r)\le t^2/4\le.04$. Son válidas las mismas conclusiones si en los dos productos de (2) se reemplaza $\alpha-u$ por una cota real del grado máximo en la región elegida.

Por ejemplo para $\alpha=.35$, todo independiente de masa .15 debe tener vecindad de masa mayor que .35 si falla la conjetura. Aquí $t=.35$ y se puede necesitar extraer una fracción .7 de R. El coeficiente universal conocido para fracción .7 sólo daría coste $.025$ en una región de masa .5. La mejora usa el grado máximo .2 de la región.

**Gemelos.** En un contraejemplo con $\alpha<.4$ todo bloque de gemelos independientes tiene masa estrictamente menor que
$$
                         \max(.1,\alpha-.2).
$$
En efecto, de lo contrario tomar u igual a ese máximo dentro del bloque. Se tiene $d\le\alpha$, $\alpha-u\le.2$ y $t\le.4$, suficiente para (2). El caso de $\alpha\ge.4$ ya lo excluye [Razborov](https://arxiv.org/abs/2104.09406). En particular, si $\alpha\le.3$, ningún vértice de peso al menos .1 sirve en un contraejemplo ponderado.

Un coste fraccionario de $1/50$ da la versión de piso al reducir masa y redondear, por la concavidad sobre cada recta que transfiere masa entre dos vértices en un grafo de pesos iguales, como en [doble](doble.md).

## 3. Umbral en función de la independencia

La [observación de la lectura](../review-128-union.md) permite tomar $r=\min(1/2-d,t/2,\alpha-u)$ y $D=\alpha-u$. Así basta, para todo $0<u<.5$, que $d\le.5$ y
$$
               (\alpha-u)\max(.5-\alpha,d-u,t/2)\le.04.              \tag{3}
$$
En un bloque de gemelos $d\le\alpha$, y $t/2$ es la media de $.5-\alpha$ y $\alpha-u$. Por tanto, para $\alpha<.4$, la masa de todo bloque de gemelos de un contraejemplo es estrictamente menor que
$$
              \max\big(\alpha-.2,\ \alpha-.04/(.5-\alpha)\big).
$$
Esto mejora el umbral de .1 por debajo de $\alpha=.3$. Por ejemplo para $\alpha=.25$ da .09. Por contraposición, basta un bloque de masa al menos ese umbral y se toma U igual al bloque entero. No se pretende novedad para el valor .2 por sí solo, como se señala en [antecedentes](frontera-dual.md).

## 4. Cuánto se gana en el caso irregular

Para el lema del §1 con $0<r\le1/3$ escribir
$$
 c=\frac{1-2r}{2r},\quad
 k=\min(cm,D-m),\quad
 J=\operatorname{Var}(d)+k(D-m).
$$
Se puede lograr coste a lo sumo
$$
                          B-rJ.                                      \tag{4}
$$
En efecto, la media de $S+k(D-d)-Ld-cm(D-d)$ es J. Elegir un vértice con la expresión al menos J. Si $d\ge r$, $S\ge Ld+J$ da coste a lo sumo $B-(r/d)J\le B-rJ$. Si $d<r$, mantener el término adicional de la cota de §1,
$$
 L-\frac{2B}{1-r}\le cm-(D-m).
$$
Se cumple pues al restar el lado izquierdo al derecho queda $D(1-3r)/(2r(1-r))$. Por tanto
$$
 E-B\frac{(1-d)^2}{(1-r)^2}
     \le Ld+(cm-k)(D-d)\le S-J.
$$
El ahorro tras la selección proporcional es al menos $J(1-r)^2/(1-d)^2\ge rJ$. La forma cuantitativa separa la pérdida por dispersión de la causada por quedar debajo del grado tope. En ambas ramas se produce una selección concreta.
