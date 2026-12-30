# Clasificación en el umbral cerrado de las dos partes

30 de diciembre de 2026 UTC. [Fuentes](frontera-dual.md). Seguir la convención de [lados](lados.md) para una partición U,V de un grafo finito sin triángulos con masas positivas. Cada parámetro usa la masa de su lado de destino como unidad. Supongamos
$$
   a_U>0,\quad a_V>0,\qquad a_U+4b_U\ge2,\quad a_V+4b_V\ge2.       \tag{1}
$$
Entonces el grafo se puede completar sin triángulos a una de las dos familias siguientes.

* Una plantilla de [signos](signos.md), con cada componente interna bipartita completa y un signo por cada pareja de componentes de lados opuestos.
* La estructura de dos ciclos de [impares](impares.md).

Como consecuencia, si además **alguno** de $a_U,a_V$ supera $1/8$, se obtiene el 128. En el primer caso ese lado tiene a lo sumo tres componentes y se aplica la tabla de [lados §3](lados.md) y el teorema externo de Reznikov. En el segundo se aplica directamente la selección de impares. Para muchas componentes, la condición de equilibrio de signos se debe verificar en la plantilla obtenida.

## 1. Cuándo se pierde una arista completa

Completar a maximal sin triángulos y calcular de nuevo los cuatro parámetros, que no disminuyen. Poner $e_U=1-2b_U$ y análogamente $e_V$. Como cada lado tiene aristas, dos extremos de una misma arista tienen vecindades disjuntas en el otro lado, luego $e_U,e_V\ge0$. Por (1), $a_U\ge2e_U$ y $a_V\ge2e_V$. En particular $a_U>e_U$ y $a_V>e_V$. Escribir $H_u$ para los vecinos en V de $u\in U$, y $K_z$ para los vecinos en U de $z\in V$.

Cada $K_z$ domina U. En efecto para $u\notin K_z$, por maximalidad hay vecino común de u y z. Si pertenece a U ya está. Si pertenece a V, sea r ese vecino. Como $K_z,K_r$ son disjuntos y $u\in K_r$, sus vecinos interiores evitan $K_r$. No caben todos fuera de la unión de masa al menos $1-e_U$. Esto prueba la afirmación. Simétricamente cada $H_u$ domina V.

Para una arista interna uv de U sea $L_{uv}=V\setminus(H_u\cup H_v)$, de masa relativa a lo sumo $e_V$. En V usar la definición opuesta. Si todos los conjuntos L en ambos lados son vacíos, cada vértice del otro lado ve exactamente un extremo de cada arista. Esto biparte las componentes y determina en cada pareja de componentes opuestas los dos bloques permitidos por signos, con todos sus enlaces. También se tienen todos los enlaces internos entre clases opuestas, pues si faltara alguno no tendría vecino común interno por bipartición, ni externo por la elección de una sola clase en cada componente. Se está en la primera familia.

## 2. Clases de gemelos

Supongamos que $X=L_{uv}$ contiene un vértice z. Sea $e=e_V>0$. Por dominación elegir vecinos interiores $x,y$ de u y v respectivamente en $K_z$. Se tiene $z\in H_x\cap H_y\subseteq X$. Para cada punto de esta intersección sus vecinos interiores evitan $H_x\cup H_y$, de modo que
$$
       2e\le a_V\le 1-w_V(H_x\cup H_y)
          \le e+w_V(H_x\cap H_y)\le2e.
$$
Aquí $w_V$ es la masa relativa en V. Por igualdad, X mide e, coincide con la intersección y todos sus vértices tienen en V exactamente la misma vecindad, de masa $2e$. Se alcanzan los mínimos de masa $b_V$ en las cuatro vecindades cruzadas de $x,u,v,y$.

Esa vecindad común de X está formada por
$$
              R=H_u\setminus H_y=L_{vy},\qquad
              S=H_v\setminus H_x=L_{ux}.
$$
En efecto $H_x$ evita $H_u$ y contiene X, y análogamente para y. Ambos conjuntos miden e y son disjuntos. El argumento ya probado para cualquier L no vacío da vecindades internas idénticas dentro de R, e idénticas dentro de S. Esas dos vecindades son distintas, pues las de R evitan $H_u$ y las de S evitan $H_v$, y fuera de ambas sólo queda X de masa e. Como todo gemelo interior de un punto de R o S debe ser vecino de z, resulta que R y S son **clases enteras** de gemelos para el grafo inducido de V. Esto vale para los dos conjuntos que aparecen como vecinos de cualquier L no vacío.

También X es una clase entera. En efecto, aplicar el argumento a R. Sus vecinos son dos clases enteras de masa e, y contienen a X, cuyos miembros tienen idéntica vecindad. Por igualdad de masas X coincide con una de ellas. Por propagación la componente de V que contiene X, al identificar los gemelos interiores, es un ciclo. Todas sus clases miden e y cada una es un L no vacío, con dos clases vecinas distintas y todos los enlaces entre clases consecutivas. En todo lo anterior se puede intercambiar U y V.

## 3. Correspondencia entre ciclos

Para $r\in R$, $s\in S$, $z\in X$, la arista zr deja sin cubrir a v, y zs deja sin cubrir a u. Por §2 aplicado al otro lado, $L_{zr}$ es la clase interior completa de v y $L_{zs}$ la de u. Así también la componente de uv da un ciclo tras identificar los gemelos interiores. Además **todo X evita ambas clases enteras de u y v**, por la misma conclusión para cada z. Por lo tanto al sustituir u y v por cualquier representante de su clase no cambia $L_{uv}$, pues sigue conteniendo X y no puede aumentar su masa.

La regla asigna a la arista entre las clases de u y v la clase X. También asigna a las dos aristas vecinas las dos clases vecinas S y R, por las aristas $xu,vy$ usadas en §2. En efecto la clase de x es distinta de la de v porque z ve a x y evita la clase de v. Simétricamente la de y difiere de la de u. Se puede repetir el argumento sobre cada nueva arista. Así hay una aplicación del ciclo de aristas de la componente de U sobre el ciclo de clases de la componente de V. Es sobreyectiva porque su imagen contiene a ambos vecinos de cada punto de la imagen. Invirtiendo los lados a partir de zr se obtiene una sobreyección en sentido contrario, pues la imagen inicial es la clase de v y las componentes son las mismas. Los tamaños coinciden y las dos aplicaciones son biyectivas.

Fijar z en X y elegir un representante de cada clase de la componente de uv. En el ciclo así obtenido escribir uno si z ve al representante y cero si no. No hay dos unos consecutivos por ausencia de triángulos. Hay un único par consecutivo de ceros, pues exactamente una de las aristas tiene asignada la clase X. Luego el ciclo es impar. El otro tiene la misma longitud. Así ambas partes son no bipartitas y por [impares](impares.md) se está en la segunda familia.

## 4. Disminuir el requisito del lado mayor

Si $u=w(U)\ge1/2$, en las condiciones de (1) ya se obtiene el 128 con
$$
                  a_U\ge(15-\sqrt{21})/120= .08681\ldots .
$$
Tras la clasificación queda sólo el caso de signos con cuatro o más componentes de U, pues para hasta tres se usa [lados](lados.md). Entonces $a=a_U\le1/8$ y los pesos relativos $p_i$ de esas componentes son al menos $2a$. Con suma uno se cumple
$$
          \sum_i p_i^2\le(1-6a)^2+12a^2\le .32.
$$
Para la primera desigualdad agrupar hasta tener cuatro masas y concentrar todo el exceso sobre el mínimo en una sola de ellas. La segunda se sigue de resolver la cuadrática en $a\le1/8$. Basta ahora [signos (3)](signos.md), que no requiere equilibrio entre clases de un grupo.
