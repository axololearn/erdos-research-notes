# Bajar el umbral del codegrado

29 de diciembre de 2026 UTC. Usamos los [antecedentes](frontera.md) y la notación de [octavo](octavo.md). La condición de codegrado se exige a todos los pares distintos no adyacentes de una plantilla finita con masas positivas de suma uno. Sea $c\le1/8$ una cota inferior para sus masas de vecinos comunes y sea $e=1-8c$. En toda colección de ocho clases disjuntas de masa al menos c, el resto R y los excesos de las clases por encima de c tienen masa total e.

## 1. Sin escalera basta superar tres veinticincoavos

**Proposición.** Si $c>3/25$ y no hay escalera de Möbius de ocho vértices, el grafo sin triángulos es trivial, bipartito completo o una ampliación completa del pentágono.

Basta sustituir los pasos de igualdad de [octavo §§2–3](octavo.md). Tenemos $c>3e$. Mantener las posiciones de 1 a 5, las clases $D_i$ y W de aquella prueba.

**Primer caso.** Si x en W sólo pudiese tocar $D_1$, usar las ocho clases
$$
              D_2,D_3,D_4,D_5,U_2,U_3,U_4,X
$$
con $U_j=[x,j]$, $w_3\in U_3,w_4\in U_4$ y $X=[w_3,w_4]$. Como en octavo, $[w_4,2]\subseteq X\cup R$ y, por reflexión, $[w_3,5]\subseteq X\cup R$. Así $X\cup R$ contiene un punto z vecino de $2,5,w_3,w_4$, porque se intersectan las dos clases de masa c o más dentro de un conjunto de masa a lo sumo $c+e$. En particular $z\in D_1$.

Poner además $U_5=[x,5]$. Las mismas exclusiones permiten sustituir $U_2$ por $U_5$ en la lista. Concretamente no se corta con $U_3$ por la ausencia de contacto en $D_4$, ni con $U_4$ por la arista 45, ni con X por $xw_3$. Por tanto $U_5\subset U_2\cup R$. Elegir $u\in U_5\cap U_2$, que existe por masa y pertenece a $D_1$. Los puntos u,z son distintos, pues u ve a x y z a $w_3$.

Los pares $u,w_3$ y $u,w_4$ son no aristas por x. Sus vecindades comunes sólo pueden estar en $D_5\cup X\cup R$ y $D_2\cup X\cup R$ respectivamente. En efecto, u no puede tocar $D_3,D_4$ y $w_3$ no toca $D_2$ por 3, ni $w_4$ toca $D_5$ por 4. Los tres U se excluyen por x. En $X\cup R$ el punto u **sólo** puede ver masa a lo sumo e, porque ve a 2 y allí $[w_4,2]$ ocupa al menos c. Como z ve a $w_3,w_4$, pierde al menos $c-e$ en cada una de $D_2,D_5$ por estas dos cuentas. Finalmente $[u,z]$ sólo puede estar en $D_2,D_5,R$. Se excluye X por $zw_3$ y se excluyen los tres U por $ux$. Luego
$$
 c\le w([u,z])\le w(D_2)+w(D_5)-2(c-e)+w(R)\le3e,
$$
imposible.

**Segundo caso.** Si x toca $D_1,D_2$ en $x_1,x_2$, no toca $D_4$ y falta al menos una entre $D_3,D_5$ por las mismas escaleras de la prueba anterior. Suponer que falta $D_5$ tras reflejar. Usar las ocho clases de octavo (3). Las exclusiones de allí dan $[x,4]\subseteq D_3\cup R$. También $[x_2,4]\subseteq D_3\cup R$. En efecto $x_2$ no ve a 4 por 3. No ve a $D_5$ por 1 y los vecinos de 4 no están en $D_4,U_3,U_5,[x_2,5],[x_1,3]$. Finalmente ningún elemento de $[x_1,x_2]$ ve a 4. Todo tal elemento toca $D_1,D_2$, lo que le sitúa en W, ya que ningún punto de D puede tocar posiciones consecutivas. Si viese a 4 se tendría de nuevo una escalera. Esto justifica la inclusión. Las dos vecindades comunes son disjuntas por $xx_2$ y su suma de masas es al menos $2c>c+e$, contradicción.

**Último caso.** Ahora se definen los $W_i$ como en octavo. Llamar $P_i,M_i$ a quienes en $W_i$ ven la posición $i+1$ o la $i-1$, respectivamente. Si hay una arista dentro de $W_i$, la lista de ocho clases de octavo §3 con un extremo que no ve $i+1$ cubre de $W_i$ a lo sumo puntos de $P_i$. Tenemos por tanto $w(W_i\setminus P_i)\le e$. Reflejando y eligiendo el extremo que no ve $i-1$ se obtiene $w(W_i\setminus M_i)\le e$. En particular $w(P_i),w(M_i)\le e$ si hay una arista interna.

Si $x\in P_i$, los vecinos comunes de x y la posición $i-1$ están en $M_i\cup P_{i-2}$. Cuando $W_i$ es independiente no se usa masa de $M_i$, y en otro caso se usa a lo sumo e. Por tanto $w(P_{i-2})\ge c-e>0$. Iterar da cinco clases P y cinco D de masa conjunta al menos $10c-5e>1$. Luego ninguna P existe y por reflexión tampoco las M. Un x que quedase en $W_i$ necesitaría un vecino en $M_i\cup P_{i-2}$, imposible. Se concluye como en octavo.

## 2. Con escalera

**Teorema.** Si $c>5/41$ el grafo sin triángulos es trivial, bipartito completo o una ampliación completa del pentágono, de la escalera de Möbius de ocho vértices o del grafo de Clebsch. En todos los casos $\beta\le1/25$ sin depender de un certificado externo.

Ahora $c>5e$. El caso sin escalera se deduce del apartado anterior. En caso contrario usar $A_i,S_i,T_i$ del [octavo §1](octavo.md), con índices módulo ocho, masas $a_i,s_i,t_i$ y resto R de masa r. Se tiene $r+\sum_i(a_i-c)=e$.

**Las posiciones fuertes.** Un punto de $S_i$ ve toda $A_{i+1}$ salvo masa a lo sumo e, pues su vecindad común con la posición $i+2$ está en $A_{i+1}\cup R$ y pesa al menos c. Lo mismo vale para $A_{i-1}$. Un punto de $T_i$ ve en $T_{i-3}\cup T_{i+3}$ masa al menos $c-r$, por sus vecinos comunes con $i+4$. Esto excluye aristas a $S_{i+4}$, ya que un punto de esta clase sólo pierde masa a lo sumo $2e<c-r$ en las dos clases indicadas.

Las vecindades comunes de dos posiciones originales a distancia tres están en las dos S indicadas en octavo y en R. Así
$$
 s_j+s_{j+3}\ge c-r,\qquad t_j+t_{j+3}\le c+e.                     \tag{4}
$$
La segunda desigualdad usa $a_j+a_{j+3}\le2c+e-r$.

**Propagación.** Si $M=\max_i t_i$ es positivo, una clase de ese peso exige que sus dos vecinas por pasos de tres sumen al menos $c-r$. Pero cada una es de peso a lo sumo $c+e-M$. En particular
$$
                  M\le c/2+e+r/2 < c-r.                           \tag{5}
$$
Cada clase T presente obliga entonces a las dos siguientes por pasos de tres y, en consecuencia, todas aparecen. Cada punto de $T_i$ ve ambas clases $T_{i\pm3}$. Tomar $x\in T_0$ y un vecino $y\in T_3$. La segunda fila de octavo (1) deja fuera masa a lo sumo e. Todo punto de $T_4$ que no vea a x queda fuera de esa fila. Rotando, cada punto de $T_i$ pierde en $T_{i+4}$ a lo sumo e.

Si un punto de $T_i$ viese a otro de $T_{i+1}$, sus vecindades serían disjuntas. El primero necesita al menos $c-r$ en $T_{i+3}\cup T_{i+5}$ y el segundo ve $T_{i+5}$ salvo masa a lo sumo e. Así $t_{i+3}\ge c-r-e$. Al intercambiar los papeles se obtiene $t_{i+6}\ge c-r-e$. Esto contradice (4) pues $2(c-r-e)>c+e$.

Tanto en este caso como si todas las T son vacías, sobre la unión de las ocho clases A sólo se permiten aristas de la plantilla correspondiente, (2) de octavo o la escalera. Esas aristas se realizan completas, pues cualquier arista posible que faltase tendría todos sus vecinos comunes en R al no haber triángulos en la plantilla. Esto da masa a lo sumo $r<c$.

## 3. Descartar puntos residuales

Tomar z en R. Las clases de la plantilla que toca forman un independiente I por completitud. Las ve enteras, pues de lo contrario un punto no vecino en una de ellas sólo podría compartir con z vecinos en R. Cada posición j exterior a I tiene vecinos dentro de I de masa al menos $c-r$. En particular I es maximal por inclusión.

En la escalera todo independiente maximal es una vecindad. Se puede fijar la posición 0, y las opciones restantes en $2,3,5,6$ forman un camino de cuatro vértices. Los tres pares independientes maximales de ese camino dan las tres vecindades que contienen 0.

En Clebsch, fijar un punto de I como origen del modelo de parejas al final de [octavo §1](octavo.md). Los demás elementos de I son parejas dos a dos intersectantes, de modo que una familia maximal es una estrella de cuatro parejas o las tres parejas de un triángulo. En el primer caso I es una vecindad. En el segundo tiene tamaño cuatro, con a lo sumo tres vecinos de I en cada punto exterior, pues de haber cuatro I se podría ampliar a una vecindad completa. Sean $b_j$ las cantidades de puntos exteriores con j vecinos en I, para $1\le j\le3$. Entonces
$$
 b_1+b_2+b_3=12,\quad b_1+2b_2+3b_3=20,\quad b_2+3b_3=12
$$
por los grados y el número de testigos de cada pareja. Se obtiene $b_2=0$. Para cada punto de I hay seis incidencias de vecinos comunes con los otros tres, luego emplea tres vecinos con tres contactos en I y otros dos con un único contacto. Así **cada** clase de I pesa al menos $c-r$. Por (5) sólo podría incluir clases S, y éstas inducen una escalera de independencia tres. Imposible.

Por tanto I siempre es una vecindad. En ambas plantillas contiene dos posiciones originales $i-1,i+1$ para algún i, por la presencia de los vértices numerados en $S_{i-1},S_{i+1}$. Luego $z\in A_i$, contradicción.

## 4. Costes

Ya $r=0$. Escribir $a_i=c+q_i$ con $q_i\ge0$, $\sum_i q_i=e$. Tenemos
$$
 \sum_i a_i^2=1/8+\sum_i(q_i-e/8)^2\le1/8+e^2 .
$$
Para la escalera rotar el corte de octavo §4 da en media $\sum_i a_i a_{i+1}/4\le1/32+e^2/4$. Para Clebsch, (5) y $t_{i-3}+t_{i+3}\ge c$ dan $|t_i-c/2|\le e$ en cada posición. Colorear por paridad de i deja sólo los pares opuestos dentro de cada tipo. Por tanto
$$
 \beta\le\tfrac12\sum_i(s_i^2+t_i^2)
 =\tfrac14\sum_i a_i^2+\sum_i(t_i-a_i/2)^2
 \le\frac1{32}+\frac{e^2}4+\sum_i(e+q_i/2)^2
 \le\frac1{32}+\frac{19}2 e^2 <\frac1{25},
$$
pues $e<1/41$. Los demás casos usan los mismos cortes que en octavo.

## 5. Un solo umbral de tres veinticincoavos

**Refuerzo.** La clasificación y el corte de §2 valen para $c>3/25$.

El caso sin escalera se demostró en §1. Con escalera usar $c>3e$ y mantener la prueba de las posiciones fuertes, que sólo exige $c-r>2e$. Hace falta evitar que la misma parte de R se cuente en varias cotas.

Usamos $r(U)$ para la masa de puntos de R que ven a todos los puntos de la lista U. Las filas S y T son las clases del octavo, y las cifras de las listas son las posiciones originales. Para cada j,
$$
 t_j+t_{j+3}\le c+e-r + r(j+4,j-1),                                \tag{6}
$$
pues los vecinos comunes de las posiciones $j+4,j-1$ fuera de R están en $S_j,S_{j+3}$ y $a_j+a_{j+3}\le2c+e-r$.

Supongamos que $M=t_0>0$ es el máximo, rotando y fijando $x\in T_0$. Se tiene $t_3+t_5\ge c-r(x,4)$. Al sumar (6) para $j=0,5$, las tres cantidades
$$
                 r(4,7),\qquad r(1,4),\qquad r(x,4)
$$
se cobran sobre conjuntos disjuntos. Los dos primeros no se solapan porque quien vea a 7 y 1 está en $A_0$. El tercero es disjunto de ambos por las aristas de x a 7 y 1. De ahí
$$
                   2M\le c+2e-r<2(c-r),
$$
pues $c>2e+r$. Se propagan de nuevo las ocho clases T y vale el límite e de pérdidas hacia la clase T opuesta.

Si $x\in T_0$ e $y\in T_1$ fueran adyacentes, tendríamos
$$
 t_3\ge c-r(x,4)-e,\qquad t_6\ge c-r(y,5)-e.
$$
En efecto y ve a todo $T_5$ salvo masa a lo sumo e, y x a todo $T_4$ salvo masa a lo sumo e. Para (6) con $j=3$ el tercer gasto es $r(7,2)$. Los tres gastos son disjuntos, los dos primeros por xy, y el tercero porque quien vea a 2 y 4 o a 7 y 5 pertenece a una clase A. Por tanto
$$
             2c-2e\le c+e-r + r(7,2)+r(x,4)+r(y,5)\le c+e,
$$
contradicción. El resto de §§2 y 3 sólo necesita $M<c-r$ y $c>r$, así que se mantiene la clasificación.

En el cálculo de costes ahora $e<1/25$. La media de la escalera sigue bastando. Para Clebsch la cuenta de §4 aún da
$$
                   \sum_i (s_i^2+t_i^2)\le 1/16+19e^2,
$$
pero hace falta otro promedio. Usar la adyacencia H de Clebsch en el espacio ordinario de dimensión 16 y la matriz J de unos. Por los números de vecinos comunes, $H^2=3I-2H+2J$. Por tanto en el complemento ortogonal de las constantes los autovalores son 1 o −3. Restar $1/16$ a cada masa de clase en el vector de masas w da
$$
             w^\mathsf{T}Hw\le5/16+19e^2<2/5.
$$
Clebsch se puede representar sobre los subconjuntos pares de cinco elementos uniendo los que difieren en cuatro posiciones. En efecto el vacío es el origen, los conjuntos de tamaño cuatro son sus vecinos y las parejas tienen los contactos descritos al final de octavo §1. Al cortar según la pertenencia a una posición uniforme queda cada arista sin cortar con probabilidad $1/5$. Por ello $\beta\le w^\mathsf{T}Hw/10<1/25$. Este corte de Clebsch es conocido, como se indica en [frontera](frontera.md).
