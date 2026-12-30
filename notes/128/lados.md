# Una partición que fuerza un homomorfismo a Clebsch

30 de diciembre de 2026 UTC. [Fuentes](frontera-dual.md). Al estudiar los intercambios a través de un corte aparece una separación de los codegrados cruzados. La clasificación siguiente no presupone regularidad ni optimalidad de la partición.

## 1. Criterio de grados

Partir los vértices de un grafo finito sin triángulos en U y V, de masas positivas, con pesos positivos. Calcular los dos parámetros de cada lado **relativamente a la masa de ese lado**. Para U sean
$$
  a_U=\min_{x\in U}\frac{w(N(x)\cap U)}{w(U)},\qquad
  b_U=\min_{x\in V}\frac{w(N(x)\cap U)}{w(U)}.
$$
Usar las fórmulas intercambiadas para V. Basta tener
$$
         a_U>1/8,\qquad a_U+2b_U>1,\qquad a_V+4b_V>2                 \tag{1}
$$
para que el grafo se envíe por homomorfismo a Clebsch. Por [Reznikov](https://hexagonmath.org/pdf/2612.03191v1) se obtiene entonces la mitad de coste a lo sumo $1/50$ en el grafo normalizado, y por redondeo el 128 con piso. El resultado de mitades para la imagen se toma de ese trabajo.

Por ejemplo para partes de masa $1/2$ bastan grados internos mínimos $.08$ en ambos lados, grado mínimo hacia U estrictamente mayor que $.21$ para los puntos de V, y grado mínimo hacia V estrictamente mayor que $.23$ para los de U, todo ahora en unidades de la masa **total** uno. No hay umbral sobre el tamaño relativo de las dos partes en (1).

## 2. Distancias impares

Para $x\in U$ poner $H_x=N(x)\cap V$ y medir estas vecindades en unidades de V. Si $H_x$ y $H_y$ tienen un punto común z, toda la vecindad de z en V está fuera de la unión. Por tanto
$$
            w_V(H_x\cap H_y)\ge a_V+2b_V-1>1-2b_V.                \tag{2}
$$
En cambio, para $x,y$ unidos por un paseo impar dentro de U, las dos vecindades son disjuntas. Para una arista es inmediato. En un paseo de longitud impar al menos tres, llamar $p,q,y$ a los tres últimos vértices. Por inducción $H_x$ evita $H_p$ y por la arista $H_y$ evita $H_q$. Los conjuntos $H_p,H_q$ son disjuntos, luego $H_x\cap H_y$ tiene masa a lo sumo $1-2b_V$, incompatible con (2) si hubiera un punto común.

Cada $H_x$ tiene masa positiva. No hay paseo cerrado impar en U. Además cada componente conexa de U tiene dos clases de masa relativa al menos $a_U$, pues cada clase contiene una vecindad interna. Hay de una a tres componentes. Para cada $z\in V$, su vecindad sólo puede tocar **una** de las dos clases de cada componente de U, por la exclusión de paseos impares.

## 3. Codificar el lado grande en número de componentes

En cada componente de U colorear las clases con los signos $+,-$. Para $z\in V$ y cada componente i, anotar el signo que alcanza z si alcanza alguno. Si $z z'$ es una arista de V, las vecindades de z y z' en U son disjuntas y dejan fuera masa relativa a lo sumo $1-2b_U<a_U$. Por tanto su unión toca ambas clases de **cada** componente. En cada posición z y z' tienen signos definidos y opuestos. En vértices aislados de V se pueden completar los signos arbitrariamente. No se ha acotado el número de componentes en V.

Usar la realización de Clebsch sobre subconjuntos de $\{1,2,3,4\}$ con diferencia simétrica de tamaño uno o cuatro, equivalente al modelo de signos pares en cinco bits mediante completar la paridad y tomar los generadores apropiados. Concretamente los cuatro vectores de peso cuatro en cinco coordenadas que omiten respectivamente el índice $1,2,3,4$ son una base del subespacio par y su suma es el quinto generador de peso cuatro.

Enviar la clase positiva de la componente i de U al singleton $\{i\}$ y la negativa a su complemento. Entre los ocho conjuntos pares, un conjunto y su complemento tienen signos opuestos en la tabla que indica con $+$ la adyacencia a cada singleton y con $-$ la adyacencia a su complemento. La tabla para cuatro representantes es
$$
  \begin{array}{c|cccc}
   \varnothing &+&+&+&+\\
   12 &+&+&-&-\\
   13 &+&-&+&-\\
   14 &+&-&-&+
  \end{array}
$$
Así en las tres primeras columnas aparecen las ocho palabras al incluir también los complementos. Para cada palabra requerida de longitud a lo sumo tres, elegir un conjunto par con esos signos, haciendo elecciones complementarias para palabras opuestas. Enviar cada z de V al conjunto de su palabra. Las aristas internas se envían a complementos y las cruzadas a parejas de diferencia uno. Esto prueba el homomorfismo.
