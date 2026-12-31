# Ocho disociados en 256 reales

31 de diciembre UTC. Candidata computacional. [Antecedentes](retorno.md) y [siete](siete.md). El método combina intersecciones de representaciones al estilo de He con productos de ecuaciones de bloqueo, para usar acompañantes en cuatro clases distintas junto con una selección afín de cuatro.

**Proposición.** De 65 impares positivos distintos se pueden extraer ocho disociados. Por tanto de 128 enteros positivos distintos también, pues tras quitar potencias de dos comunes, si hay 64 pares se toma en ellos una selección disociada de siete por [siete](siete.md) y se añade un impar. Por el paso usual a magnitudes positivas y proyección racional de las coordenadas, se concluye el enunciado de ocho para 256 reales distintos. Esto da el piso hasta 511, sin cubrir todos los tamaños.

## 1. Notación

Suponer que existen 65 impares sin ocho disociados. Se pueden cambiar signos individualmente. Para $m=8,16,32,64$, agrupar por clases $\pm3^i$ módulo m, con índices cíclicos de módulo $m/4$. Esos residuos numeran todos los impares salvo signo, como se comprueba directamente. Las clases hijas al doblar m llevan índices i e $i+m/4$. Llamamos X a una clase de partida, orientada en un residuo impar r. Las restantes se indexan relativamente y se orientan en $3^j r$, con j el incremento de índice. Para m=32 escribiremos

|Grupo|X|Y|W|T|V|U|B|H|
|---|---|---|---|---|---|---|---|---|
|j|0|1|2|3|4|5|6|7|
|factor de r|1|3|9|−5|−15|−13|−7|11|

Si F es un conjunto, $P_j(F)$ son los valores de las palabras ternarias sobre F de suma de coeficientes j. Denotamos por $M_{k,j}(X)$ la intersección de los $P_j(F)$ en todas las F de talla k **afínmente disociadas** de X, es decir, sin relación ternaria nula de suma de coeficientes cero. Los umbrales suficientes para encontrar F, para $k=4,5,6,7$, son 5,8,14,23, respectivamente, por [siete](siete.md) y [veintitrés](veintitres.md). Cuatro en cinco es inmediato por el orden, pues entre los cuatro primeros y el cambio del cuarto por el quinto una de las dos elecciones no tiene igualdad de sumas de pares.

En una clase módulo al menos 16, ocho afínmente disociados serían disociados. En una clase módulo ocho, siete afínmente disociados serían disociados. Dentro de cualquier grupo de enteros usamos también el corte por la primera cifra binaria variable. Escribimos sus residuos $a,a+h$ módulo $2h$, h potencia de dos. Una selección afín de un hijo se extiende afínmente con cualquiera del otro por reducción módulo $2h$.

## 2. Tablas auxiliares de quíntuplas

Como en [siete §1](siete.md), para tamaños 8,9,10,11 tenemos los topes 9,5,1,0 de $|M_{5,3}|$. Añadimos las siguientes entradas, justificadas en §8.

* (A) Para nueve puntos $M_{5,4}$ es vacío. Para once puntos y $i=4,5$ no existen parámetros $z,t$ para los que cada quíntupla afín G cumpla $z\in P_3(G)$ o $t\in P_i(G)$.
* (B) Para once puntos sin seis afínmente disociados, hay a lo sumo diez diferencias positivas de dos sumas de pares comunes a todas las quíntuplas afines. Aquí pueden repetirse miembros entre un par y el otro, no dentro de un par.
* (C) Para un conjunto D de 11,12,13 puntos sin seis afínmente disociados, sea $Y\times W$ una cuadrícula que cumpla para toda quíntupla afín G en D y todo $(y,w)$
$$
              y-w\in P_2(G)\quad\text{o}\quad y+w\in P_4(G).
$$
En el caso 11, si W no es vacío se tiene $|Y|\le10$, y si $|W|\ge8$ se tiene $|Y|\le6$. En los casos 12 y 13, si $|W|\ge5$ se tiene Y vacío.
* (D) Con doce o trece puntos sin seis afínmente disociados hay dos quíntuplas afines cuyos $P_3$ son disjuntos y de tamaños a lo sumo 13 o 12, respectivamente.

Las aplicaciones serán a enteros, también tras cambiar signos. Para nueve o más puntos $M_{5,5}$ es vacío. Si hay seis afínmente disociados basta omitir dos miembros alternativamente. Si no, la parte mayor del corte tiene de cinco a siete miembros, la menor al menos dos. A cuatro afínmente disociados de la mayor se les añaden, alternativamente, dos puntos de la menor.

## 3. Intersecciones para seis

Para X arbitrario de enteros usaremos la tabla

|Tamaño mínimo|15|16|18|19|20|21|22|
|---|---|---|---|---|---|---|---|
|Cota en 3|||10|6|5|1|0|
|Cota en 5|1|0|0|0|0|0|0|

Denotar por D y C los hijos del corte, con tamaños $d\ge c$. Para $z\in M_{6,j}$ y G afín de cinco en D, extender por $w\in C$. Si z es congruente a $ja$ módulo $2h$, con a el residuo de D, entonces $z\in P_j(G)$. Si es de la otra clase, la de j veces el residuo de C, debe usarse w. No hay más posibilidades. Vale también la lectura simétrica cuando C tiene al menos ocho puntos.

Para j=5, la primera clase queda excluida si $d\ge9$ y aporta a lo sumo uno si d es ocho. La otra exige $z-w\in P_4(G)$ para todo w y G, imposible si $d\ge9$ por (A) o si $c>5$ por cardinalidad. Si d=c=8, la exclusión de la segunda clase vale en ambos sentidos. Resulta la fila anunciada.

Para j=3 y $d\le10$, se suman las dos cotas correspondientes de $M_{5,3}$, pues $c\ge8$. Dan a lo sumo 10, 6, 2 en los casos posibles de talla total 18, 19, 20. Si $d\ge11$ z sólo puede tener la clase de C. En tal caso D no tiene seis afínmente disociados, pues sólo con ellos el residuo sería el de D multiplicado por tres. Así $d\le13$. Para $d=12,13$ se aplica (C) directamente con $W=C$, pues $c\ge5$. Para d=11 se aplica (C), que da 10 y 6 en las dos primeras tallas 18,19, y para $c\ge9$ se puede usar el tope para $M_{5,3}(C)$.

También necesitaremos
$$
             M_{6,4}(X)=\varnothing\quad\text{si }|X|\ge21.
$$
En efecto $d\ge11$. Al extender G por w, si no se usa w para el parámetro z, esto ocurre para todas las G por el residuo y contradice (A). Si siempre se usa w, fijarlo. Se requiere $z-w\in P_3(G)$ o $z+w\in P_5(G)$ para cada G, también imposible por (A).

## 4. Descartes de clases grandes

Un grupo con al menos 27 elementos siempre tiene dos septetos afínmente disociados de sumas distintas. Cortarlo. La parte mayor tiene al menos 14 puntos, por tanto seis afínmente disociados. Añadir alternativamente dos de la menor da lo pedido salvo si ésta es unitaria. En tal caso la mayor tiene un septeto afín por el umbral 23 y se puede sustituir uno de sus miembros por el de la menor.

Dos hermanas módulo al menos 16 no pueden tener tamaños al menos 23 y 2, ni tampoco al menos 27 y uno. En efecto un septeto afín de la primera, junto con uno de la segunda, es afínmente disociado por el corte, y el módulo común mínimo es ocho. La única posible relación es la suma nula de los ocho. Así el acompañante es único y la suma del septeto también. El mismo argumento para el primer corte variable de un grupo módulo ocho, aunque ocurra más abajo, implica que cada grupo tiene a lo sumo 44 elementos, pues o bien los hijos tienen a lo sumo 22 o bien el total no excede 27.

**Cada clase módulo 32 tiene a lo sumo 29 puntos.** Si X tiene al menos 30, admite siete afínmente disociados y sólo quedan fuera posibles clases Y, T y B por reducción de las combinaciones ternarias módulo 32. B obligaría a que todos los septetos afines sumasen lo mismo. Además Y tiene a lo sumo 22 puntos porque de tener siete afínmente disociados en ella, cada x de X debería ser una forma en esos siete, imposible por $3^{-1}=11\bmod 32$.

Escribir Z para T con el signo invertido, de modo que $|Z|+|X|\ge43$. Cortar X en D y C de tamaños $d\ge c$, con $15\le d\le22$ pues cada hijo carece de siete afínmente disociados. Para cada z en Z y F afín de seis en D prolongada por $w\in C$, z debe ser de $P_5(F\cup\{w\})$ por el módulo 32. Como en §3, retirar de Z a lo sumo uno si $d=15$ y ninguno en otro caso, por estar en $M_{6,5}(D)$. Queda Z' tal que para todos $z\in Z',w\in C$ y cada F
$$
                  z-w\in P_4(F)\quad\text{o}\quad z+w=\sum F.
$$
En el recorrido siguiente Z' es necesariamente no vacío. Si $d=15$ hay al menos 13 puntos en Z, y de otro modo Z vacío obligaría a que D y C tuviesen al menos 21 puntos cada uno. Cada y de Y pertenece a $P_3$ en todo septeto afín de X, luego según su clase en el corte pertenece a $M_{6,3}$ del hijo correspondiente, al prolongar por el otro. Así $|Y|\le2$, imposible.

Recorrer Z' en sentido creciente y C en sentido decreciente, una coordenada cada vez. Las $|Z'|+c-1$ diferencias son distintas, con a lo sumo una excepción en cada tramo por la segunda alternativa. Así $|Z'|+c\le24$ por $|P_4(F)|\le21$. Se requiere primero $d\ge18$, lo cual impide cualquier descuento. Así $d\ge19$ y en particular $Z'=Z$.

Cortar D en A y L, la mayor A con talla de diez a trece porque D no contiene siete afines. En F tomar una quíntupla afín G de A y cualquier $v\in L$. Para cada pareja $z,w$, si el residuo de $z-w$ en este nuevo corte permite una palabra en $P_4(F)$ sin v, no permite ninguna con v. Como hay al menos dos v para evitar $z+w=\sum G+v$, quedaría $z-w\in M_{5,4}(A)$, imposible. Por tanto para G fija cada terna cumple
$$
     z-w-v\in P_3(G)\quad\text{o}\quad z-w+v=\sum G
        \quad\text{o}\quad z+w-v=\sum G.
$$
Variar z en sentido creciente y w y v en sentido decreciente, una coordenada por tramo. Las dos últimas alternativas pueden usarse a lo sumo seis veces en total. Las primeras permiten a lo sumo 15 valores, pero hay al menos $43-13-2=28$ valores distintos de $z-w-v$ en ese recorrido. Contradicción.

## 5. Dos clases grandes consecutivas

Para m=32 no se puede tener $|B|\ge8$ junto con
$$
 (|X|,|Y|)\ge(21,21)\qquad\text{o}\qquad (|X|,|Y|)\ge(22,20)
$$
por coordenadas. X no tiene siete afines, pues entonces B tendría a lo sumo un valor, la suma negativa de los siete. Tampoco los tiene Y por la incompatibilidad con X del §4. Así en el corte de cada grupo ambos hijos tienen a lo sumo 13 puntos y cada grupo a lo sumo 22.

Escribir $X=D\cup C$ con residuos $a,a+h$ módulo $2h$ como en §3 y $|D|\ge|C|$. Se tiene $|D|\ge11$. Para cualquier selección F afín de seis en X y cualquier $y\in Y,b\in B$, por los residuos de $F,y,b$ las únicas posibilidades de relación entre esos ocho son
$$
       y\in P_3(F)\quad\text{o}\quad y+b\in P_{-4}(F).           \tag{1}
$$
Si y no fuese $3a$ módulo h, sólo se admitiría la segunda para toda F, imposible por §3 aplicado a $-y-b$. Así Y es constante módulo h. Y no puede ser constante módulo $2h$. En efecto, para cualquier selección afín de seis en Y junto con dos miembros de X sólo cabe la diferencia de esos dos en una palabra de suma cero. Cada x por separado requeriría suma 11 salvo signo módulo 32, y para la suma de los dos se necesitaría 22, también imposible. Así si Y fuese constante módulo $2h$ también X lo sería. Por tanto Y se divide en $Y_0,Y_1$ de residuos $3a,3a+h$ módulo $2h$, ambas de tamaño al menos siete.

Cada b es $-7a$ módulo h por (1) y $|M_{6,3}(X)|\le1$. Si b es $-7a$ módulo $2h$, elegir $y\in Y_0$ y en (1) una quíntupla afín G de D y uno de C. Por el residuo este último no puede usarse en ninguna de las alternativas. Se contradice (A) con $z=y,t=-y-b$. Por tanto todos los b tienen clase $-7a+h$. Invertir los hijos usando $y\in Y_1$ y quíntupla afín G de C con uno de D. Tampoco puede usarse este último. Como hay más de cinco b, $Y_1\subset M_{5,3}(C)$. Así se requiere $|C|\le8$ y entonces $|D|=13,|X|=21,|Y|\ge21$.

Tomar once puntos del mayor hijo de Y, que no contiene seis afines. Al prolongar cualquier quíntupla afín de ellos con uno del otro hijo, toda diferencia de dos puntos de D es una palabra de suma cero por el argumento anterior. Al ser múltiplo de $2h$, esta diferencia no puede usar el acompañante. Las doce diferencias positivas desde el mínimo de D contradicen (B).

## 6. Clases de tamaño intermedio

Seguimos con m=32. Si $|X|\ge11$, Y y B no vacíos y $|V|\ge2$, tomar una quíntupla afín G en X más $y,b,v$ de esas tres clases. Examinando los residuos de todas las sumas con signo, debe ocurrir
$$
      y\in P_3(G),\quad y+b\in P_{-4}(G)\quad
      \text{o}\quad y+v-b=-\sum G.
$$
Para y y b fijos puede evitarse la tercera opción por elección de v. Las dos primeras alternativas para cada G contradicen (A).

Sea ahora $x=12,13$, $h=25-x$, $|X|\ge x$, Y no vacío. Se excluyen dos configuraciones.

* W no vacío, $|V|\ge2$, $|W|+|V|\ge h+4$.
* $|B|\ge6$, $|U|\ge2$, $|B|+|U|\ge h+7$.

En cada caso no hay seis afines en X. De haberlos, en el primero añadir w y v obligaría a que $w+v$ fuese la suma negativa de los seis. En el segundo añadir b y u obligaría a que $b-u$ fuese la suma de los seis. Son imposibles al variar los sumandos. Elegir x puntos de X. Para $y\in Y$ fijo usar (D) y tomar una quíntupla afín G entre ellos con $y\notin P_3(G)$ y $|P_3(G)|\le h$.

En el primer caso añadir $y,w,v$. Por los residuos queda
$$
          y+w+v\in P_{-3}(G)\quad\text{o}\quad y+w-v=-\sum G .
$$
Un recorrido creciente por W y V como en §4 necesita al menos $|W|+|V|-3>h$ valores en la primera opción. En el segundo caso añadir $y,b,u$. Se obtiene
$$
           y+b\in P_{-4}(G)\quad\text{o}\quad y+u-b\in P_{-3}(G).
$$
La primera alternativa elimina a lo sumo cinco b. Quedan al menos $|U|+|B|-6>h$ valores distintos de la otra por el mismo argumento de recorrido.

## 7. Rejillas y cierre

El [generador](../../experiments/963/bloqueos.py) escribe una fórmula booleana insatisfacible. Las variables idx(m,i,k) expresan que la clase i módulo m tiene al menos k puntos. Se ponen cotas, monotonía y suma exacta en cada bifurcación, mediante las dos implicaciones de que con al menos j y l en los hijos hay al menos $j+l$ en el padre y con a lo sumo j y l hay a lo sumo $j+l$. Basta conservar los umbrales presentes, sin necesitar una correspondencia inversa. El total de al menos 65 se impone pidiendo, para $21\le j\le44$, o más de j en la primera clase o al menos $65-j$ en la segunda. La clase cero módulo 32 puede ser máxima a ese nivel, pues se permite girar los índices a la vez en todos los niveles. Para cada grupo se imponen los descartes de §§4–6, bastando en §6 los umbrales de W y B hasta 14 que usa el programa.

La rutina rules usa las siguientes implicaciones adicionales. Elegir k afínmente disociados F de X y un punto de cada una de $8-k$ clases exteriores distintas J. Formar
$$
              \prod_e\left(\sum_{i\in J} e_i z_i\right)^{H(s_e)}
$$
donde e recorre las palabras ternarias sobre J con al menos dos entradas no nulas, una por pareja de opuestas. Aquí $s_e$ es el valor absoluto del representante central de $\sum e_i 3^i$ módulo m, y H(s) cuenta palabras ternarias de longitud k y suma s. El producto es la parte homogénea superior del producto de **todas** las ecuaciones que pueden producir una relación nula usando al menos dos acompañantes. En efecto con e fijada la suma sobre F debe tener la clase opuesta, y $2k<m$ da un solo entero posible dentro de $[-k,k]$. Ninguna relación usa sólo F.

Si el monomio de exponentes d tiene coeficiente no nulo, es imposible que en cada clase i queden más de $d_i$ valores tras retirar los que ya producen relación individual con F. De lo contrario el producto de todas las ecuaciones se anularía en la rejilla. Restringiendo a $d_i+1$ valores en cada coordenada y reduciendo por los polinomios mónicos que los anulan, el monomio superior citado sobrevive al ser de grado total máximo. El resto de grado individual a lo sumo $d_i$ no puede anularse en la rejilla salvo siendo nulo, por interpolación sucesiva.

Se descuentan a lo sumo $H(s)$ elementos en cada clase, con s el representante en valor absoluto de su residuo relativo. **En una sola clase con $d_i=0$** se puede usar en su lugar la cota de intersección de §2 o §3 para los residuos relativos 3 o −5. Se fija primero un valor fuera de la intersección y después F que lo evita. No hay que elegir F evitando dos valores simultáneamente. La opción de −5 aplicada al índice relativo tres en módulo 64 es inocua, pues allí $3^3=27$ y no hay ninguna representación individual. Los límites de grado sólo omiten cláusulas.

## 8. Comprobación de las tablas

Los programas viven en [experiments/963](../../experiments/963). Usan los conos de [siete §4](siete.md).

* Para (A) trasladar los puntos de modo que el valor común de la palabra en cuestión sea cero, en el caso mixto el de las palabras de suma tres. cuatro.cpp comprueba las palabras de suma cuatro, y mixtas.cpp las de suma tres junto con las de suma cuatro o cinco con un parámetro libre para el segundo valor. El cono empieza con las coordenadas ordenadas, separando la parte negativa y la no negativa en todas las posiciones posibles, salvo reflexión. Para el parámetro se prueban ambos signos. Sólo se exige positividad estricta de las brechas entre puntos. Cada grupo de cinco da una disyunción entre colisión de sumas de pares o una de las palabras prescritas. En la ejecución no se encuentra hoja factible.
* Para (B), (C), (D) se clasifican once y doce puntos sin seis afínmente disociados por el método de [veintitrés §1](veintitres.md), con once.cpp y doce.cpp. El hijo que contiene al mínimo puede tener de cuatro a siete miembros para once y de cinco a siete para doce. Para trece se usa la progresión de [siete](siete.md). fichas.py lee los dos conjuntos de soluciones en ejecuciones distintas. Las hojas con tres rayos en once se descartan sólo porque repiten puntos idénticos en las tres coordenadas. Los conjuntos con dos rayos se normalizan por aplicaciones afines racionales invertibles como en veintitrés. Hay nueve y dos plantillas planas respectivamente.

En una lista fija se comprueba (B) por intersección directa de las diferencias y (D) formando todos los $P_3$. Para (C) poner
$$
    C=\bigcap_G P_2(G),\qquad
    T=\{(d,s):d\notin C,\ \forall G\ (d\in P_2(G)\text{ o }s\in P_4(G))\}.
$$
Como la intersección de los $P_4$ es vacía, basta recorrer para d la unión de los $P_2$ fuera de C, y para cada d recorrer la intersección de los $P_4$ donde d falla. Cada pareja de la cuadrícula exige $y-w\in C$ o $(y-w,y+w)\in T$. Para w fijo hay a lo sumo $|C|$ más la frecuencia de $2w$ entre los $s-d$. Para y fijo se obtiene la misma cota con $2y$ entre los $s+d$.

Para 12 y 13, la segunda cota siempre es menor que cinco. Para 11, la primera no supera diez. En este caso, si $|C|<3$ hay a lo sumo seis posibles valores de $2y$ para los que la segunda llega a ocho. En otro caso la segunda nunca excede ocho. Así, para $|W|\ge8$ e Y no vacío, W tiene ocho miembros y para cada y se agotan las $|C|$ opciones, es decir $y-C\subset W$. La cota $|Y|+|C|-1\le8$ da el seis anunciado.

En una plantilla plana de anchos X e Y basta probar las proyecciones $ui+vj$ con u,v coprimos, v positivo, $|u|\le8Y$ y $v\le8X$, más un caso genérico $u=8Y+1,v=1$. Los dos ejes tienen diferencias unitarias en la plantilla, por lo que ninguno de los coeficientes puede anularse. Se incluyen ambos signos de u. Sólo interesan igualdades entre expresiones del mismo peso, con un máximo de ocho términos por expresión, aun en las claves $s\pm d$. Su diferencia tiene coeficientes acotados por $8X,8Y$ en u,v, respectivamente, por equilibrio de signos. Por coprimalidad fuera del rectángulo sólo valen las identidades. Para (B) las diferencias se cuentan salvo signo, sin exigir un orden fijo entre imágenes. Las pruebas no requieren preservar las incidencias de los conos al ampliar las familias examinadas.

## 9. Reproducción

Desde experiments/963, con las aserciones activas y un directorio temporal reservado para las salidas, ejecutar además de los cálculos de [siete](siete.md) y [veintitrés](veintitres.md) las órdenes siguientes. CADICAL debe señalar al ejecutable de CaDiCaL, aquí versión 3.0.1 del paquete de Lean 4.37.0. El código 20 del solucionador significa insatisfacible.

~~~sh
D=$(mktemp -d)
for c in cuatro mixtas once doce; do
    c++ -std=c++20 -O3 "$c.cpp" -o "$D/$c"
done
c++ -std=c++20 -O3 -DMIX5 mixtas.cpp -o "$D/mixcinco"
"$D/cuatro" 0
"$D/mixtas"
"$D/mixcinco"
"$D/once" > "$D/once.raw"
python3 fichas.py 11 < "$D/once.raw"
"$D/doce" > "$D/doce.raw"
python3 fichas.py 12 < "$D/doce.raw"
python3 bloqueos.py > "$D/bloqueos.cnf"
"$CADICAL" -q --lrat --no-binary "$D/bloqueos.cnf" "$D/bloqueos.lrat"
c++ -std=c++20 -O3 ../107/rup.cpp -o "$D/rup"
"$D/rup" "$D/bloqueos.cnf" "$D/bloqueos.lrat"
~~~

En las tres primeras ejecuciones todas las filas terminan en cero, sin candidatos. En las dos de fichas se llega a checked con 4813 y 952 listas fijas además de las genéricas. La fórmula tiene 2080 variables declaradas y 53424 cláusulas. El verificador de [RUP](../../experiments/107/rup.cpp) llega a la cláusula vacía 57230. Las huellas SHA-256 son

~~~text
b2b2ac2a0e3631e8cf037dbfaf24a12b9c2c5f6bea7387c79246c272dd4209eb  bloqueos.cnf
1de3e63ea08076d40252211b28d86fd3de6238ff2fdc1dcb5047d25d56ca6de3  bloqueos.lrat
~~~

Incluimos [la traza resultante](../../experiments/963/bloqueos.lrat). También se puede usar esa copia en lugar de llamar a CaDiCaL. [La prueba de la contradicción en Lean](lean.md) abarca las cláusulas seleccionadas, con [control de las polaridades](../review-963-lean.md). Una versión preliminar intentaba el umbral 24 y uno en §4, sin justificar el caso de dos hijos de doce. La versión actual sólo impone 27 y uno, y se volvieron a generar fórmula y traza. El método requiere confiar en el generador de cláusulas, los programas auxiliares y las entradas de las notas anteriores, además de los argumentos en papel. No hay una formalización completa.
