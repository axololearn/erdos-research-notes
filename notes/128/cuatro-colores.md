# Un corte con lado grande bipartito

30 de diciembre de 2026 UTC. [Antecedentes](frontera-dual.md). Sea E el coste total, C el de un corte y $\beta$ el coste mínimo de una mitad fraccionaria de la masa total normalizada a uno. Tomar masas de vértice positivas. Sirven pesos no negativos de arista cualesquiera si se entiende que tomar una fracción de un vértice multiplica las aristas incidentes por esa fracción. Para la aplicación al 128 cada arista pesa el producto de las masas de los extremos. En esta nota se permiten triángulos.

## 1. La cota

Si el lado de masa $s\ge1/2$ induce un grafo bipartito, y cada clase de su bipartición tiene masa a lo sumo $1/2$, se tiene
$$
               \beta\le(1-s)\left(E-\frac C{2s}\right).                \tag{1}
$$
Si una clase ya tiene masa al menos media, hay mitad independiente. También es inmediato el caso $s=1$.

Para probarlo poner $t=s-1/2$, A el coste interno del lado grande y B el del pequeño. En el grande elegir una clase con probabilidad proporcional a su masa y mover al otro lado una porción de masa t distribuida proporcionalmente en esa clase. Es posible porque la clase opuesta mide a lo sumo medio. Las clases de masa cero no se eligen. La porción movida es independiente y cada punto del lado grande aporta en promedio la fracción $t/s$ de su masa. Por tanto, tomando las dos mitades,
$$
                \beta\le(1-2t/s)A,\qquad \beta\le B+(t/s)C.
$$
La primera desigualdad usa que cada arista del lado grande pierde la fracción esperada $2t/s$ y la segunda que no se añade ninguna arista interna a la porción. Multiplicar la primera por $s/(1-s)$ y sumar la segunda. Usar $A+B=E-C$ y despejar para obtener (1).

La misma prueba sirve para cualquier partición en clases independientes de masa al menos t, sin restricción en el número de clases. Si $C\ge cE$ para algún $0\le c\le1$, resulta
$$
                 \beta\le (1-\sqrt{c/2})^2 E                         \tag{2}
$$
por $s+c/(2s)\ge2\sqrt{c/2}$.

## 2. Cuatro clases arbitrarias

**Proposición.** En todo grafo 4-colorable
$$
                 \beta\le(1-1/\sqrt3)^2 E .
$$
Basta tomar la mejor de las tres divisiones de los cuatro colores en dos parejas, que corta al menos dos tercios de E, pues cada arista se corta dos veces. Cada lado es bipartito. Por tanto todo grafo simple 4-colorable con
$$
                 |E(G)|\le\frac{6+3\sqrt3}{100}\,n^2
                 =.1119615242\ldots\,n^2
$$
satisface la conclusión del 128 para el piso por redondeo. El umbral previo de [Martini](https://erdosproblemaday.com/submission/j5ahms) es $8/75=.10666\ldots$ sin equilibrio de clases. En el caso de cuatro masas iguales, s es medio y (1) devuelve el valor anterior $3/25$.

## 3. Límite del argumento sin excluir triángulos

El coeficiente de E en la proposición no se puede mejorar si se admiten pesos arbitrarios de arista. Tomar cuatro vértices con masas $a,a,a,d$, donde $a=1/(2\sqrt3)$ y $d=1-3a$. Dar peso 1 a cada arista entre los tres primeros y
$$
             z=\frac{\sqrt3-1}{2}
$$
a cada arista incidente con el último. Se precisa igualdad de los dos tipos de mitades básicas. Éstas tienen un vértice grande entero y parte de otro grande, o un grande y el pequeño enteros y parte de otro grande. Sólo se necesita una coordenada parcial por concavidad de la transferencia entre dos puntos.

En el primer caso la fracción es $x=(1/2-a)/a=\sqrt3-1$ y el coste x. En el segundo es $y=(1/2-a-d)/a=2-\sqrt3$ y el coste $y+z(1+y)=x$. Por tanto $\beta/E=x/(3+3z)=(1-1/\sqrt3)^2$.

El mismo límite es válido incluso para grafos simples 4-colorables de tamaño creciente. Dividir n vértices en cuatro partes de tamaños $an+O(1),an+O(1),an+O(1),dn+O(1)$. Entre las tres primeras poner todas las aristas y hacia la última cada arista con probabilidad $za/d<1$, independientemente. El peso esperado de cada pareja de partes dividido por $n^2$ es el de la plantilla por $a^2$, salvo $O(1/n)$. Para cualquier conjunto de tamaño $\lfloor n/2\rfloor$ su coste esperado normalizado es el de las fracciones elegidas en la plantilla por $a^2$ salvo $O(1/n)$ uniforme. Esas fracciones tienen masa media salvo $O(1/n)$ y se ajustan con cambio de coste del mismo orden porque las masas de la plantilla son positivas fijas. Por Hoeffding, para cada conjunto el error aleatorio normalizado supera $n^{-1/3}$ con probabilidad $\le2\exp(-2n^{4/3})$. La unión sobre los $2^n$ conjuntos incluye el total. Hay por tanto realizaciones con cociente de coste mínimo de piso al coste total tendiendo al declarado. Esta familia contiene triángulos y no da una obstrucción al 128.

## 4. Cinco clases arbitrarias

**Proposición.** En todo grafo 5-colorable, $\beta\le E/5$. En particular basta $|E(G)|\le n^2/10$ para el 128 en esa clase.

Si una clase alcanza masa media ya está. Si dos clases juntas alcanzan masa $s\ge1/2$, la primera desigualdad de §1 da $\beta\le(1-s)A/s\le A$, donde A es el peso de aristas entre ambas. Por [Eriksson, proposición 3.4](https://airr.science/papers/ARR-2026-23V2TB4BYA9GZBG2/ARR-2026-23V2TB4BYA9GZBG2-v1.pdf) se tiene $4\beta\le E-A$. En efecto, llamar u y v a las masas de ambas clases, $p=(1/2-u)/(1-s)$. Tomar la primera clase más proporción p del resto fuera de las dos clases o la segunda más proporción $1-p$ de ese resto. Al promediar sus costes con pesos $1-p,p$ aparece el coeficiente $p(1-p)\le1/4$ en cada arista salvo las de la pareja original que nunca se pagan. Sumando las dos desigualdades se acaba. El uso de esta rama en el 128 ya era conocido por [Van Diest, lema B.3](https://zenodo.org/records/25523606).

De lo contrario cada una de las diez ternas de clases mide $s>1/2$, y cada clase en ella mide al menos $s-1/2$. Se aplica (1) en cada terna con su propio s y su correspondiente corte de coste C, obteniendo
$$
          2sE-C\ge2\beta\frac{s}{1-s}.
$$
Los diez s suman seis, por las seis apariciones de cada clase. Los diez C suman $6E$, pues cada arista se corta de seis maneras. Por convexidad, $\sum s/(1-s)\ge10(.6)/(.4)=15$. Al sumar queda $6E\ge30\beta$.

El coeficiente es exacto para el completo de cinco vértices con masas iguales. Una mitad básica toma dos vértices enteros y uno al medio, con dos unidades sobre las diez aristas si se les da peso uno. No implica que sea óptimo bajo exclusión de triángulos.

En todo el argumento se pueden descartar vértices de masa cero con sus aristas, lo que no eleva E. La cota por un corte específico en (1) usa masas de vértice positivas.

## 5. Más colores con restricción de masas

La [lectura independiente](../review-128-cuatro-colores.md) señala la misma extensión para $2k+1$ clases siempre que toda subfamilia de k de ellas pese menos de medio. Tomando el lado de $k+1$ clases en las particiones correspondientes, se tienen $s>1/2$ y todas sus clases de masa al menos $s-1/2$. El valor medio de s es $p=(k+1)/(2k+1)$ y cada arista se corta con esa misma probabilidad, por la elección uniforme de las clases del lado grande. Promediar $2sE-C\ge2\beta s/(1-s)$ y aplicar convexidad da $p E\ge2\beta p/(1-p)$. Así $\beta\le k E/(2(2k+1))$. El completo equilibrado en ese número de clases alcanza igualdad, pues una mitad básica tiene coste $\binom k2+k/2=k^2/2$ con aristas de peso uno. No se suprime la hipótesis de masa en esta extensión.
