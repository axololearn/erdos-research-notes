# Eliminación de los pentágonos de la lista de excepciones

Propuesta del 29 de diciembre de 2026. Se mantienen las definiciones de [terminales](terminales.md). Sea G simple sin ciclo de longitud potencia de dos, X sus vértices fuera de triángulos puros y H el grafo de esos triángulos contraídos con X retirado. Basta contar en b una familia máxima de ciclos de H disjuntos por vértices **de longitudes 9 o 10** para tener
\[
                           |X|+b\ge c|V(G)|
\]
con una constante absoluta positiva. No se pide restricción sobre los pentágonos de H.

Por [la transferencia de un color](terminales.md#4-formulación-del-paso-independiente-del-cálculo-local) basta el siguiente lema. Sea U subcúbico de orden n positivo en que los ciclos miden 5 o bien tienen longitud admisible al menos 17, en la terminología de [bandas](bandas.md). Marcar algunos de los huecos hasta grado tres. Si entre dos marcas distintas no hay camino simple de longitud m tal que $[2m+3,3m+4]$ contenga una potencia de dos, entonces quedan al menos $\eta\sqrt n$ huecos libres, para alguna constante absoluta $\eta>0$. En efecto se aplica a la familia hereditaria de tales U, tras retirar en H los vértices de los b ciclos. Quedan a lo sumo $30b$ huecos libres y la cuenta del orden es la misma de terminales.

Se adaptan de [Martínez I](https://erdosproblemaday.com/submission/8ggnwf) la métrica de los pentágonos y el balance por puertos. Se demuestra la estimación que se usa sin recurrir a su análisis de piezas generales. Para el cálculo binario se usa la [prueba con cinco contactos](contactos.md), que corrige una objeción a [II](https://erdosproblemaday.com/submission/4hyu57). Los efectos de las marcas se inspiran en [la extensión del mismo autor](https://erdosproblemaday.com/submission/hsw8rr). La herramienta de control local es [pentagonos.py](../../experiments/64/pentagonos.py).

## 1. Piezas y descuentos

Dos pentágonos distintos son disjuntos. En caso contrario compartirían aristas por el grado máximo. Un camino del segundo fuera del primero, con extremos en el primero, tendría de una a cuatro aristas. Cerrarlo por los dos arcos del primero da longitudes distintas a lo sumo ocho, imposible. La misma razón excluye cuerdas. Las piezas son los pentágonos y los vértices sueltos que quedan. En cada vértice v hay un lugar para enlace exterior si está en pentágono y tres si está suelto. Los huecos de grado son precisamente los lugares sin usar.

Poner $p_v=5/2$ sobre los pentágonos y cero en otro caso. Medir cada arista interior por 7 y cada exterior uv por $5-p_u-p_v$. Un ciclo que atraviesa piezas tiene longitud ordinaria d al menos 17. Si recorre h aristas sucesivas interiores en un pentágono, su descuento respecto a cinco veces la longitud es $5-2h$. Cada visita usa al menos una arista interna y por tanto hay a lo sumo dos visitas al mismo pentágono. La suma de descuentos es a lo sumo $Q(d)$ de [contactos](contactos.md).

Primero, si no hay repeticiones, en cada visita se puede elegir el arco alternativo, ganando $5-2h$ en la longitud ordinaria. Hacer sólo las elecciones de ganancia positiva. Los pasos son de tamaño a lo sumo tres, así que las longitudes se quedan en la misma banda $(B,4B/3)$, con B potencia de dos. El descuento está acotado por $\lfloor4B/3\rfloor-d$.

Si se repite un pentágono, quedan dos caminos exteriores a él. Cerrar cada uno por el arco menor en dicho pentágono, de longitudes a y b, que pertenecen a $\{1,2\}$. Los dos ciclos obtenidos son simples y de longitudes i,j al menos 17, pues usan aristas de enlace. Los dos arcos recorridos en el pentágono por el ciclo original sumaban h igual a dos o tres. Luego $i+j=d+a+b-h$ y cada longitud es estrictamente menor que d. La suma de los descuentos de los dos ciclos, más $2(a+b-h)$, da exactamente el descuento original por aditividad de las longitudes. Son admisibles también $i+5-2a$ y $j+5-2b$.

Para $d\le85$ el bucle repeated maximiza entre la cota sin repeticiones y las combinaciones precedentes con la tabla ya calculada en índices menores. La sucesión de resultados en orden es
\[
\begin{split}
 &(4,3,2,1,0),\quad(11,10,9,8,7,6,4,2,1,0),\\
 &(25,24,23,22,21,20,19,18,17,16,14,12,11,9,7,33,32,31,30,29,28).
\end{split}
\]
Para cualquier d se tiene además la cota $(8d-76)/15$. En efecto el caso sin repeticiones cumple la desigualdad desde $B=32$ al ser el descuento a lo sumo $d/3$ y $d\ge33$, y se verifica directamente en 17 a 21. En el caso con repetición, la inducción da la cota porque $(8+30)(a+b-h)\le76$. El descuento es entero, justificando el piso en Q.

## 2. Árbol y coste de los contactos

Fijar una raíz x y trabajar en su componente. Tomar distancias D en la métrica anterior y un árbol de caminos mínimos desde x. Cada vértice distinto de x elige padre interior si hay una arista interior ajustada, es decir, que llega desde una distancia inferior en siete. Esto es posible. Las aristas de longitud cero forman emparejamiento y al menos un extremo es la raíz o tiene padre disponible por longitud positiva, que entonces es interior. Si sólo un extremo lo tiene o es raíz, se usa la arista nula hacia el otro. Si ambos lo tienen o uno es raíz y el otro lo tiene, se deja fuera. Las demás elecciones hacen decrecer estrictamente la distancia al seguir padres, así que no hay ciclos. Dentro de cada pentágono las distancias difieren por enteros, pues al entrar y salir de cada pieza intermedia se resta dos veces su p.

Por cada pentágono omitir una de sus aristas ajenas al árbol. Las demás aristas ajenas al árbol son contactos. Todos los ciclos del árbol con contactos miden al menos 17 porque en cada pentágono falta una arista. Poner
\[
 t=68/125,\quad \lambda=1/t,\quad b_0=t^{-1/5},
 \qquad z_v=b_0^{-D_v}.
\]
A un contacto uv de longitud métrica L darle valor
\[
 C_{uv}=(1+t)t^{-1/2}\sqrt{z_uz_v}\, b_0^{(5-L)/2}.
\]
Para el antepasado común más bajo y, la razón $C_{uv}/z_y$ es el peso de [contactos §1](contactos.md) con el descuento real del ciclo fundamental en vez de Q. El límite de §1 y el lema de contactos dan por cada par de ramas un coste total menor que $.152z_y$. Como ramas se cuentan también los lugares disponibles para un contacto directamente en y, que fijan un extremo.

Se necesita a lo sumo un presupuesto $.152z_v$ por vértice distinto de la raíz, pues hay a lo sumo dos lugares tras el padre. Para un vértice de pentágono incidente a una arista interior fuera del árbol se puede prescindir de ese presupuesto. En efecto esa arista no sirve como rama de árbol, y para usarla como contacto en una bifurcación en ese vértice se necesitaría una ruta descendente por el árbol al otro extremo. No puede quedar en el pentágono porque allí se omitió otra arista. Tampoco puede salir y volver, pues una excursión exterior entre dos puntos del pentágono tiene longitud ordinaria al menos 15 por el cierre con el arco corto. Su longitud métrica es mayor que 14. De hecho sobre e aristas exteriores al pentágono hay a lo sumo $(e-1)/2$ visitas a otros pentágonos, y la longitud es al menos $5e-5-3(e-1)/2$. Por dentro bastan 14. El mismo argumento vale en la raíz y allí se permiten hasta dos presupuestos adicionales, o ninguno adicional si está marcada y se usa como lugar reservado el de la marca.

## 3. Balance dentro de cada pieza

Clasificar cada lugar exterior como entrada si proviene del padre y como salida en otro caso. En x usar un lugar exterior como entrada virtual, escogiendo su marca si está marcada. No se altera ninguna arista. El lugar reservado se contabilizará aparte. Para cada pieza se puede elegir la arista a omitir del §2 de modo que
\[
 \sum_{\rm salidas} b_0^p z+\sum_{\rm contactos\ internos} C
 \ \ge\ \lambda\sum_{\rm entradas} b_0^{-p}z+
           .152\sum_{\rm con\ presupuesto}z.                  \tag{2}
\]
En la última suma no se incluyen los dos posibles presupuestos adicionales de x. Cada vértice suelto tiene una entrada y dos salidas y vale $2-\lambda>.152$.

Para cada pentágono restar la distancia mínima dentro de él y multiplicar por dos. Al hacerlo los términos de (2) se calculan con un mismo factor de escala, usando $z_i=t^{D_i'/10}$ para los nuevos datos enteros $D_i'$. Comenzando en un mínimo, $D_0'=0$, los vecinos distan a lo sumo 14 en estos datos y todos los valores son a lo sumo 28. Los padres interiores posibles en i son exactamente los vecinos con valor $D_i'-14$ si existen. Se elige uno cualquiera si hay opción. Si no, el vértice tiene una entrada, que incluye la posible virtual. Esta regla también vale en x, que nunca tiene opción de padre interior. Las aristas elegidas no se repiten y forman bosque por decrecimiento.

El bucle balances de [pentagonos.py](../../experiments/64/pentagonos.py) ensaya todos los perfiles de cuatro valores restantes y todas las elecciones anteriores. Cada salida contribuye $t^{(2D_i'-10)/20}$ y cada entrada resta esa cantidad. Las aristas sin usar ofrecen como contactos internos
\[
      1.544\,t^{(D_i'+D_{i+1}'-6)/20}.
\]
Se desecha la oferta menor. Se resta $.152z_i$ exactamente donde ambas aristas incidentes son del árbol, según §2. Para comparar se emplean cotas inferiores de las potencias por raíces vigésimas enteras en unidades de $10^{-44}$. Se suma una unidad para las cotas superiores y se multiplica por mil para los coeficientes decimales. La suma de ofertas menos el mínimo es creciente en cada oferta, así que basta hacer el descarte sobre las cotas inferiores. Las 93003 posibilidades dejan margen al menos $.000526112$ en las unidades de (2) tras normalizar el mínimo local.

Sumar (2). Para cada arista exterior de árbol de u a v, la identidad $b_0^{p_u}z_u=\lambda b_0^{-p_v}z_v$ cancela la salida contra la entrada, si se añade de nuevo en la izquierda el lugar reservado de x con valor $b_0^{p_x}$. Para cada contacto exterior, la suma de las dos salidas no supera C. En efecto la razón entre sus valores está en $[t,1/t]$ por la desigualdad triangular y su media geométrica es $\sqrt{z_uz_v} b_0^{(5-L)/2}$. Escribir F y M para las sumas de $b_0^{p_v}z_v$ sobre los huecos libres y marcados de la componente. Los contactos, interiores y exteriores, se pagan con los presupuestos del §2. Resulta
\[
       F+M\ge \lambda b_0^{-p_x}+b_0^{p_x}-.304.
\]
Si x tiene marca se evita el último descuento. En particular
\[
                  b_0^{p_x}(F+M-b_0^{p_x})\ge \lambda          \tag{3}
\]
para una raíz marcada.

## 4. Recuperar huecos libres

Para un camino de m aristas de árbol entre marcas distintas en x y v, cada visita a pentágono emplea al menos una arista interior. También ocurre en los extremos pues el único enlace exterior de un vértice marcado de pentágono está ausente. Después de descontar también los extremos, cada visita descuenta a lo sumo tres, y hay a lo sumo $\lceil m/2\rceil$ visitas. Por tanto
\[
                b_0^{p_x+p_v}z_v\le t^{m-(3/5)\lceil m/2\rceil}.
\]
Contar las marcas por profundidad **ordinaria** del árbol. Si x es marcada sólo son legales las profundidades de [bandas §5](bandas.md), y hay a lo sumo $2^{a(m)}$ en el nivel m por la misma prueba de bifurcaciones, independiente de las longitudes métricas. La suma en (3) procedente de otras marcas es menor que 1.8. El bucle terminal suma hasta 200 por exceso y para el resto usa
\[
        2^{a(m)} t^{m-(3/5)\lceil m/2\rceil}
        \le \sqrt{2}\, t^{-3/10}(\sqrt{2}\,t^{7/10})^m
        \le 2(.93)^m .
\]
Da 1747931 millonésimas redondeando hacia arriba. Por tanto $F\ge(\lambda-1.8)\sqrt t>0$ en raíces marcadas.

En una raíz cualquiera, si hay una marca a profundidad ordinaria en el árbol de hasta cien, su distancia métrica es a lo sumo 700. Al volver a enraizar allí y aplicar la desigualdad triangular, $F\ge b_0^{-700}(\lambda-1.8)\sqrt t$. De otro modo ignorar la condición de m legal y permitir tres ramas en el origen. Si x está en pentágono, el primer tramo de pentágono puede carecer de aristas interiores. En total hay a lo sumo $m/2+1$ visitas y, al descontar ambos extremos, a lo sumo una de ellas cuesta cinco en vez de tres. Así $D_v-p_v\ge 3.5m-5$ usando que v está marcado. Por ello
\[
        M\le \sum_{m>100}\tfrac32\,2^{(m+1)/2}t^{.7m-1}
              \le 8(.93)^{101}/(1-.93)<.1.
\]
El §3 da también en este caso una cota inferior absoluta positiva de F.

Finalmente, para cualquier par de vértices a distancia ordinaria m, la distancia métrica es al menos $3.5m-7$. En un camino simple de e aristas que los una cada visita a pentágono interior cuesta al menos un paso interno. El número de visitas r satisface $e\ge r-1+r-2=2r-3$ si se permiten ambos extremos sin tal paso. En realidad, sean j las visitas sin paso interno, con $j\le2$. Sus descuentos son a lo sumo $5/2$ cada una, pues se usa un solo enlace exterior al pentágono. Las demás descuentan a lo sumo tres. Así $D\ge 5e-3(e+3)/2\ge3.5m-7$. La pareja idéntica tiene distancia cero. Al sumar F sobre todas las raíces, cada hueco libre contribuye por Cauchy a lo sumo
\[
     b_0^{5/2+7}\sqrt{n\left(1+\sum_{m\ge1}3\cdot2^{m-1}t^{1.4m}\right)}
          =O(\sqrt n)
\]
porque $\sqrt2\,t^{.7}<.93$. Esto prueba el lema y, por transferencia, la afirmación inicial.
