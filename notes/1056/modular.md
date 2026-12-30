# Rango de una selección en la distribución ordinaria

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). El modelo de [rango §1](rango.md) admite ahora coeficientes en cualquier cuerpo, o en $\mathbb Z/M$ para cualquier $M>1$, por ejemplo $M=p-1$ con p impar. En el segundo caso la prueba se reduce a un cuerpo de característica que divide M. Los factores explícitos de la fórmula de multiplicación se siguen dejando fuera del modelo. Sólo se estudia la eliminación de la parte factorial.

**Afirmación.** En cualquier cuerpo, el espacio generado por n etiquetas distintas bajo las relaciones (1) de rango tiene dimensión al menos
$$
                     c\,\frac{n-60}{\log\log(10+n)}
$$
para una constante absoluta $c>0$. En particular añadir r relaciones lineales e identificar las n etiquetas implica $n\ll(r+1)\log\log(10+r)$, también para exponentes modulares. El orden se alcanza por el ejemplo de rango §4, que sólo usa coeficientes enteros y pivotes iguales a uno. Es una obstrucción a una vía del problema, no un tope sobre la multiplicidad real.

## 1. Reducción a nivel finito

Tomar cualquier prueba finita, incluidas las etiquetas auxiliares. Puede incluir las dependencias que dan una base de todas las relaciones entre las n etiquetas, ya que cada una usa sólo un número finito de filas. Sustituir $(a,b)$ por $a\cdot t+b\bmod1$ para un vector racional t que separe las etiquetas distintas en la prueba. Las colisiones no constantes excluyen, en una caja acotada, sólo una unión finita de hiperplanos propios. En cada fila los m hijos siguen siendo exactamente la fibra de multiplicación por m pues las segundas coordenadas varían en incrementos de $1/m$. Tomar D múltiplo de todos los denominadores resultantes.

Sea U el espacio de símbolos de $\frac1D\mathbb Z/\mathbb Z$ con **sólo** las distribuciones completas incluidas en este nivel. Bastan los pasos primos, aplicándolos sucesivamente. Para que los símbolos de la prueba satisfagan además la reflexión y la anulación de cero se envía
$$
                      x\longmapsto [x]-[-x]\in U.
$$
Esto funciona también en característica dos, sin dividir por dos. Basta acotar por debajo el rango de estas diferencias.

## 2. Filtración por el orden de los símbolos

Repito el argumento de dimensión de la distribución ordinaria, conocido por Kubert, para que se vea el alcance de la reducción. Añadir los divisores d de D en orden creciente. En el cociente del paso d por los anteriores quedan los símbolos $[a/d]$, $(a,d)=1$. Por el teorema chino sus índices son tuplas de unidades en las potencias primas exactas $q=\ell^b$ de d. En la coordenada q hay bloques de unidades iguales módulo $q/\ell$. Tienen tamaño $m_q=\ell$ si $b>1$, y $\ell-1$ si $b=1$. Denotar por $V_q$ el espacio libre sobre esa coordenada, cocientado por la suma de cada bloque. En el paso d tenemos una sobreyección
$$
                     \bigotimes_{q\parallel d} V_q
                   \longrightarrow U_{\le d}/U_{<d}.                 \tag{1}
$$
En este producto q recorre sólo las potencias primas exactas. Para ver la sobreyección, sumar las elevaciones de un numerador fijo módulo $d/\ell$ por la distribución de grado $\ell$. Cada elevación que no sea unidad y el padre son de orden menor. La suma de los restantes es justo la suma de un bloque, dejando fijas las demás coordenadas.

En realidad (1) es isomorfismo en todo cuerpo. La dimensión a la izquierda es el producto de $\varphi(q)-\varphi(q/\ell)$, incluyendo $\varphi(1)=1$. La suma sobre d es $\varphi(D)$ por telescopado. Para la cota opuesta basta trabajar sobre $\mathbb C$, pues el rango de las filas enteras de relaciones no puede subir al reducir módulo un primo. Para cada carácter módulo D con carácter primitivo asociado $\chi$ de conductor f construir un funcional
$$
  [a/d]\longmapsto c_d\chi(a)\quad(f\mid d),\qquad
  [a/d]\longmapsto 0\quad(f\nmid d),
$$
con a reducido y
$$
 c_f=1,\qquad
 c_{\ell d}=c_d
 \begin{cases}
   1/\ell,&\ell\mid d,\\
   (1-\chi(\ell)^{-1})/(\ell-1),&\ell\nmid d
 \end{cases}\qquad (f\mid d,\ \ell d\mid D).
$$
Los factores se pueden aplicar en cualquier orden. Para $\ell\mid d$ todos los hijos son unidades. En caso contrario hay un hijo de orden d cuyo numerador es $\ell^{-1}a\bmod d$, lo que da la otra fórmula. Si $f\nmid d$ pero $f\mid\ell d$, la suma en las unidades sobre a se anula porque el carácter es no trivial en el núcleo de reducción. Cada funcional es no nulo en su conductor y pertenece a un carácter distinto para la acción de las unidades de D sobre los argumentos. Así hay $\varphi(D)$ funcionales independientes y se prueba (1).

## 3. Rango de una selección de tensores

Si ninguno de los $m_q$ es uno, cualesquiera $1\le s\le n$ tuplas distintas de índices dan tensores de rango conjunto
$$
                      \gg s/\log\log(10+n).                         \tag{2}
$$
Poner $\epsilon=1/\log(10+n)$. Se tiene de hecho la cota inferior
$$
 s^{1-\epsilon}\prod_q\min(1,(m_q-1)m_q^{\epsilon-1}).
$$
Para probarla, separar la primera coordenada por bloques, y en cada bloque ordenar las secciones por tamaño $s_1\ge\cdots\ge s_m\ge0$. Se puede omitir el último índice del bloque y los restantes son independientes entre todos los bloques. Para cada índice retenido aplicar la inducción a la selección en las coordenadas restantes. Si $S=\sum s_i>0$,
$$
 \sum_{i<m}s_i^{1-\epsilon}
       \ge S^{1-\epsilon}\min(1,(m-1)m^{\epsilon-1}).
$$
En efecto el vector $s_i/S$ es combinación convexa de los uniformes en los primeros j índices, con pesos $j(s_j-s_{j+1})/S$ tomando $s_{m+1}=0$. Por concavidad basta el mínimo en ellos. Sumar entre bloques usando $\sum S^{1-\epsilon}\ge s^{1-\epsilon}$. La inducción comienza con el tensor vacío.

Para $m\ge4/\epsilon$ se tiene $\epsilon\log m\ge-\log(1-1/m)$, así que no hay pérdida. En los restantes factores usar $1-1/m$. Cada primo aparece una vez a lo sumo y para los impares
$$
 1-1/m_q\ge(1-1/\ell)(1-1/(\ell-1)^2).
$$
Mertens y la convergencia del segundo producto dan (2), con el coste adicional de a lo sumo dos por el primo dos. También $s^{-\epsilon}\ge e^{-1}$.

## 4. Separar las diferencias

Descartar los órdenes divisores de 60, lo que elimina a lo sumo 60 etiquetas. Si un orden es el doble de un impar d, asignar sus etiquetas al nivel d. Los demás se asignan a su propio nivel. Así los niveles son impares o múltiplos de cuatro y ninguno tiene $m_q=1$. En cada nivel conservar la más numerosa de las dos familias, perdiendo a lo sumo la mitad.

Para las etiquetas de orden d, los símbolos de (1) que componen una diferencia tienen numeradores $a,-a$. Para las de orden $2d$, d impar, escribir la etiqueta como $a/(2d)$ con a impar y unidad. Por la distribución de grado dos
$$
             [a/(2d)]=[a/d]-[(2^{-1}a\bmod d)/d].
$$
Aquí el otro hijo de $[a/d]$ tiene numerador reducido $(a+d)/2$. Así la diferencia se apoya en cuatro tensores con numeradores $a,-a,2^{-1}a,-2^{-1}a$. En ambas familias el índice $a\bmod d$ distingue las etiquetas.

Hay una potencia prima exacta q de d que es impar al menos siete o potencia de dos al menos ocho. Si no, el orden original dividiría 60. En la coordenada q los dos o cuatro valores indicados son distintos. En ningún bloque llenan todos los índices.

* Para $q=2^b$ aparecen sólo dos y son distintos módulo $q/2$.
* Para $q=\ell$ impar el tamaño $\ell-1$ es al menos seis.
* Para $q=\ell^b$, $b\ge2$, para $\ell\ge5$ los cuatro valores ya son distintos módulo $\ell$ y cada bloque sólo contiene uno a lo sumo. Si $\ell=3$, en cada clase no nula módulo tres aparecen a lo sumo dos de los cuatro valores, y cada bloque sólo ocupa una de esas clases.

En cada bloque de q borrar al azar un índice uniformemente, con independencia. Los restantes forman una base local. Una etiqueta concreta conserva sus dos o cuatro índices con probabilidad al menos $3^{-4}$, pues en cada uno de los hasta cuatro bloques tocados queda libre al menos un tercio. Fijar una base que conserve al menos esa fracción de las etiquetas y descartar las otras.

Agrupar las conservadas por $a\bmod q$. Cada grupo tiene un conjunto de índices locales de tamaño a lo sumo cuatro. Cada índice está en a lo sumo cuatro de esos conjuntos porque los multiplicadores dados son unidades. Se pueden elegir grupos con conjuntos mutuamente disjuntos y al menos $1/16$ de las etiquetas conservadas. Basta ordenar los grupos por cardinal decreciente y al elegir uno retirar todos los que lo tocan, incluido él, a lo sumo 16.

Para cada grupo elegido proyectar en esa coordenada sobre el índice local a de la base. Esta proyección mata los demás grupos y deja sólo el término de numerador a de cada diferencia del propio grupo. Sus índices restantes son tuplas distintas. Por (2) el rango conjunto de los grupos es al menos una constante absoluta por el total de sus etiquetas dividido por $\log\log(10+n)$. Se suman las cotas por nivel gracias a la filtración, lo que prueba la afirmación.

Ni las identidades aritméticas adicionales obligadas por una elección especial de p ni las cancelaciones de factores explícitos se han clasificado. En particular la cota no responde a la existencia de primos con coincidencias arbitrariamente grandes.

## 5. Índices adicionales por desplazamientos cortos

Sea $H\ge1$, t arbitrario y p suficientemente grande en función de H. Se permiten desplazamientos de cada índice en $[-H,H]$ dentro de $[0,p)$. Si los factoriales de una selección de índices distintos así obtenidos coinciden, y además la igualdad de las etiquetas se explica por eliminación modular con r filas, hay $O((r+1)\log\log(10+r))$ índices en la selección.

En efecto por etiqueta sólo caben dos. Tres aportarían dos polinomios asociados a intervalos consecutivos de longitudes $a,b$ con $a+b\le2H$,
$$
 \prod_{i=1}^a(X+i)-1,\qquad \prod_{i=a+1}^{a+b}(X+i)-1,
$$
con una raíz común módulo p. Estos polinomios son irreducibles distintos como en [Rusakiewicz](frontera.md). Sus resultantes no nulos sólo permiten finitos primos para H fijo. La misma conclusión vale para $H^2\log(2H)=o(\log p)$ pues el logaritmo del resultante es $O(H^2\log(2H))$ por Hadamard y las cotas elementales para los coeficientes. Esta parte sobre intervalos cortos ya está contenida en el antecedente. La hipótesis adicional sobre la explicación de las etiquetas es indispensable para la aplicación del rango.
