# Una sola longitud excepcional en el grafo de triángulos

29 de diciembre de 2026. Refuerzo de [pentágonos](pentagonos.md). En un grafo simple finito G sin ciclos de longitud potencia de dos, sean X los vértices fuera de triángulos puros y H el grafo de triángulos puros contraídos tras eliminar X. Sea $b_{10}$ el máximo número de ciclos de diez vértices disjuntos por vértices en H. Entonces existe una constante absoluta $c>0$ tal que
\[
                          |X|+b_{10}\ge c|V(G)|.             \tag{1}
\]
No hay restricción sobre los grados de X ni sobre la cantidad de pentágonos o ciclos de nueve en H. En un cúbico, X son los centros de garras inducidas. No se descarta que en un candidato persistan linealmente muchos anillos de diez triángulos.

Al retirar los vértices de una familia máxima de esos ciclos, quedan a lo sumo $30b_{10}$ incidencias perdidas en los triángulos restantes. Por [la transferencia de un color, §4](terminales.md), basta probar el lema local de [pentágonos](pentagonos.md) permitiendo ciclos de nueve. Se detallan todos los cambios en esa prueba. Se usa de [Martínez I](https://erdosproblemaday.com/submission/8ggnwf) la métrica para anillos de nueve y la idea de completar cada bosque local. El [comprobador](../../experiments/64/nueve.py) usa la [cota corregida del árbol](contactos.md) para los primeros grupos y repite el cálculo de la cola con una nueva tabla.

## 1. Anillos disjuntos y coste

Los ciclos de cinco o nueve, llamados anillos, son disjuntos. Si un segundo anillo toca al primero sin coincidir, comparte una arista por subcubicidad. Tiene un tramo exterior de longitud a lo sumo ocho con extremos distintos en el primero. Cerrarlo por ambos arcos da dos ciclos de paridad distinta, ambos de longitud a lo sumo 16. Es imposible porque entre esas longitudes sólo se permiten 5 y 9. Tampoco hay cuerdas por el mismo argumento. Los lugares exteriores quedan como antes. Asignar $p=3/2$ a cada vértice de un anillo de nueve, y longitud métrica seis a cada arista interior de éste. Se mantienen todos los demás parámetros.

Una visita de h pasos internos a un anillo de tamaño R descuenta
\[
     \delta_5(h)=5-2h,\qquad \delta_9(h)=3-h
\]
respecto al coste cinco por arista. Para acotar la suma de descuentos usaremos un valor mayorado. Se cobra la cantidad efectiva anterior por cada visita a un anillo que se recorra varias veces. En todo anillo visitado exactamente una vez cobrar $\max(0,R-2h)$, que domina ambas cantidades. Si no se repite ningún anillo, cambiar los arcos más cortos a los largos muestra que este total es a lo sumo $\lfloor4B/3\rfloor-d$ para un ciclo de longitud d en la banda de B. Los cambios son de a lo sumo siete y no pueden saltar hasta la siguiente banda pues $B\ge16$.

Si un anillo se recorre v veces, $2\le v\le\lfloor R/2\rfloor$, sea h la suma de pasos internos. Por disjunción $v\le h\le R-v$. Cada una de las v excursiones exteriores de longitud e se cierra por arcos de longitudes m y $R-m$ con $1\le m\le\lfloor R/2\rfloor$. Los dos ciclos son de longitudes admisibles al menos 17, pues no son anillos. Así $e\ge13$ y $i=e+m<d$ por presencia de otra excursión. Al cerrar por el arco corto, el cobro de este anillo pasa a ser $R-2m$. Ninguna otra visita pierde cobro, pues sólo puede pasar de repetida a única. Por tanto una cota recursiva para el cobro original es
\[
      \sum_{\rm excursiones}\bigl(Q(i)-(R-2m)\bigr)
         +\begin{cases}5v-2h & R=5,\\3v-h & R=9.\end{cases}       \tag{2}
\]

## 2. La tabla

La combinación $d=42,R=9,v=3$ no es posible. En efecto todas las excursiones medirían 13 y cada arco corto mediría cuatro, por la cota inferior de la longitud de cierre. Los extremos de dos de las excursiones alternan en el anillo. Si no alternaran, dos extremos de una pareja estarían estrictamente dentro de uno de los arcos de la otra, cuyo largo es a lo sumo cinco, y por tanto su distancia sería a lo sumo tres. Al alternar se pueden conectar ambas excursiones de dos formas mediante arcos disjuntos de la circunferencia. Los dos totales de pasos internos suman nueve. El menor da un ciclo de longitud entre 28 y 30, prohibida.

Para $d\le170$ la función surplus recorre todos los pares $i,m$ que cumplen los controles de §1 y ensaya (2). Al añadir cada excursión se conserva, para cada longitud exterior acumulada, el máximo de la suma parcial. Esto es válido porque la relajación usa solamente el total final y la cantidad de excursiones, sin imponer coincidencias de posiciones en el anillo. Se omite únicamente el caso excluido arriba. Se toma el máximo con el caso sin repeticiones. Hasta 42 inclusive las cotas resultantes no superan las de [contactos §1](contactos.md).

Para toda longitud hay la cota adicional $(11d-106)/20$. La base sin repeticiones la cumple en 17 a 21 directamente y desde 33 porque $d/3\le(11d-106)/20$. En (2), tras sustituir esta cota en los v términos, cada excursión, asociada con la visita siguiente de longitud l, añade sobre la parte proporcional a d una corrección
\[
            \tfrac{11}{20}(m-l)-(R-2m)+\delta_R(l).
\]
Para cinco es a lo sumo $51/20$ y para nueve a lo sumo $53/20$, por $m\le\lfloor R/2\rfloor$ y $l\ge1$. Esto basta pues $53v\le106(v-1)$.

Usar la tabla calculada hasta 170 y el piso de esta cota después. Sobre las bandas de 65 a 1365, verify_tail da 8796104, 997237, 388, 170, 341 milmillonésimas. Desde 2049 la cota uniforme de [bandas §3](bandas.md) multiplica el peso por a lo sumo $2^{3d/8+3}$, para un producto a lo sumo $24(.99)^d$ porque $2^{3/8}t^{89/200}<.99$. Sumado el resto se obtiene menos de .0105. Las dos bandas menores aportan a lo sumo .1415, como en [contactos §3](contactos.md). En particular se conserva el presupuesto .152 de pentágonos.

## 3. Árbol y verificación de las piezas de nueve

Las aristas nulas siguen formando emparejamiento y el criterio de preferir padre interior se mantiene. En un anillo de nueve las diferencias de distancias siguen siendo enteras, pues el p al principio y al final es el mismo y cada pieza intermedia resta dos veces su p. La ruta de árbol no puede abandonar un anillo y regresar a él, pues una excursión entre dos de sus puntos tiene al menos trece pasos, y su coste métrico es al menos $5e-5-3(e-1)/2>24$. Por dentro bastan 24. Así vale la misma deducción de presupuestos de bifurcación de [pentágonos §2](pentagonos.md).

En cada anillo de nueve, entre las aristas fuera del árbol omitir la de menor oferta como contacto. Numerar el anillo desde uno de sus extremos con la arista omitida entre 8 y 0. Restar la distancia a 0 y duplicar. Los datos resultantes $D_i$ son pares, tal vez negativos, con $D_0=0$ y diferencias a lo sumo 12 entre vecinos. Ahora
* una salida aporta $t^{(2D_i-6)/20}$ y una entrada resta $t^{(2D_i-14)/20}$,
* un contacto interior da $1.544\,t^{(D_i+D_{i+1}-8)/20}$,
* el presupuesto que se deduce cuando ambas aristas incidentes son de árbol es $.152\,t^{2D_i/20}$.

La función balance fija $D_8$ y recorre en orden los vértices. Para pasar de i al siguiente se guarda el valor del vértice anterior, el de i y la orientación de la arista previa, con cero si no está en el árbol y +1 si va hacia i. Se prueba cada valor nuevo permitido y cada orientación, con salto ascendente exacto de 12 si se usa la arista. En i se exige exactamente un padre interior cuando hay mínimo vecino a distancia 12 por debajo, y ninguno en otro caso. En todas las aristas ajenas al árbol se exige suma de los extremos a lo sumo $D_8$, precisamente la elección de arista omitida. Se cobra el vértice y la arista siguiente si es contacto, dejando 8 a 0 fuera. En cada estado basta el menor saldo porque las continuaciones dependen sólo de los datos retenidos y del $D_8$ fijo. Se usa el redondeo entero de pentágonos y se obtiene un margen superior a .422 en las unidades locales.

Queda probada (2) de pentágonos para las piezas de nueve y todo el argumento de cancelación sigue igual. Cada visita interior descuenta a lo sumo tres y $p\le5/2$, por lo que el §4 de esa nota se aplica sin cambios a las marcas, a la comparación de métricas y a la suma de las raíces. Se obtiene el déficit positivo por raíz necesario para la transferencia, concluyendo (1).

## 4. Constantes y alcance

Se puede usar $\eta=2^{-150}$ en el lema local. En las raíces a hasta cien pasos de una marca el presupuesto libre supera
\[
  t^{140}\cdot (13/340)\sqrt t>2^{-146}
\]
por $t>1/2$ y $\sqrt t>.7$. En el resto el remanente supera uno. La columna de pesos de cada hueco libre en la suma de raíces tiene suma menor que $16\sqrt n$, pues $b_0^{5/2+7}<4$ y $2t^{1.4}<(.93)^2<7/8$, dando un factor dentro de la raíz menor que 16. Dividiendo se obtiene lo anunciado.

En términos del umbral M de la partición de [terminales §4](terminales.md) para ese $\eta$ y $\alpha=1/2$, y de la constante C para aristas de la clase de intervalos en la misma nota,
\[
      |V(G)|\le (1+6M^2C)|X|+(30+180\cdot 2^{150}\sqrt M)b_{10}.
\]
Así se puede tomar c como el inverso del máximo de esos coeficientes. M y C dependen de la cota externa de menor de cuadrícula. No doy un número útil para ellos ni una verificación de todos los grafos finitos hasta esa escala.
