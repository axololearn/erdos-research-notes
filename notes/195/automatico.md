# Una obstrucción periódica para comparadores binarios de cualquier tamaño

30 de diciembre de 2026 UTC. [Frontera](frontera.md). Se aplica el [teorema de cambio de escala de Montero Cañete](https://raw.githubusercontent.com/mocca95/erdos-195-inversions/main/nested.tex). La tabla de [npbfr7](https://erdosproblemaday.com/submission/npbfr7) ya trata autómatas pequeños.

## 1. Enunciado

Fijar una semirrecta de enteros $a+bi$, con $b\ne0$ e $i=0,1,\dots$. Admitir un orden estricto total de los índices, cada uno con finitos predecesores. Supongamos que un autómata determinista con m estados lee simultáneamente los dígitos binarios de i y j, desde los menos significativos, y al terminar dice si $j\prec i$. Se admite todo relleno común por ceros arriba. Sólo se pide el autómata sobre esta semirrecta.

Formar el grafo sobre vectores de m estados. En cada paso se elige el mismo primer bit para todas las coordenadas, y un segundo bit independiente para cada una. Sea v el vector que enumera todos los estados una vez.

**Criterio.** Si desde v se llega a un vértice con retornos de longitudes coprimas, hay $\Omega(N^2)$ progresiones aritméticas de cuatro términos en orden entre los primeros N índices numéricos, para todo N suficientemente grande. Basta también que *todas* las componentes terminales accesibles desde el vector de m copias del estado inicial sean aperiódicas.

El período de una componente fuertemente conexa es el máximo común divisor de las longitudes de sus recorridos cerrados positivos. Una componente aperiódica tiene período uno. Se cuentan ambas orientaciones, cada progresión con etiquetas distintas. Una consecuencia sencilla vale cuando cada estado se puede llevar con un mismo par de bits repetido a un punto fijo, permitiendo que sea distinto para cada estado. El criterio deja abiertos autómatas con ciclos genuinos. La constante implícita puede depender del orden.

## 2. Basta un producto de tamaño m

Para cualquier k positivo considerar el producto análogo de k coordenadas. Si un vector x está en una componente terminal, los caminos desde v del primer criterio se pueden proyectar a caminos desde x. En efecto cada coordenada de x toma de v la posición de su estado actual, y sigue en todo momento sus segundos bits. Se pueden repetir posiciones o no usarlas. Se obtiene en esa misma componente terminal un vértice con retornos de longitudes coprimas.

Para el segundo criterio sólo interesan componentes terminales alcanzadas desde k copias del estado inicial. Desde un vector x en tal componente escoger una coordenada por estado distinto y repetir alguna de ellas hasta tener m. El resultado es alcanzable desde m copias del estado inicial copiando el historial que llevó hasta x. Desde allí se alcanza una componente terminal aperiódica por hipótesis, y se proyecta sobre x como antes. En ambos casos todas las componentes terminales de interés son aperiódicas. Basta que el máximo común divisor conjunto de los retornos sea uno. Por ejemplo basta exhibir retornos de dos longitudes consecutivas.

## 3. Perfiles de rangos

Para $N=2^n$ tomar $i,j_1,\ldots,j_k$ uniformes independientes en $[0,N)$. Cada paso del producto elige al azar los $k+1$ bits independientes, lo que da una cadena de Markov finita. Por la convergencia usual en clases terminales aperiódicas, la ley de los k estados desde la inicialización común converge al crecer n. Esto sigue siendo cierto si fijamos una cantidad constante de bits **superiores** de i, pues sólo modificamos las últimas transiciones.

Sea $r_N(i)$ el número de predecesores de i dentro de esos N índices. Para todo intervalo binario fijo I los momentos
$$
  \frac1N\sum_{i/N\in I}\left(\frac{r_N(i)}N\right)^k
    =\Pr(i/N\in I,\ j_1\prec i,\ldots,j_k\prec i)
$$
convergen por lo anterior, y lo mismo para $k=0$. La aproximación uniforme por polinomios permite sustituir la potencia por cualquier función continua de rango. Luego por indicadores de intervalos, ya que el marginal de rangos es la malla uniforme y las fronteras se aproximan por franjas de ancho arbitrario. Aproximar en la primera coordenada por intervalos binarios y usar una malla finita da convergencia uniforme de los recuentos en rectángulos anclados. Sumar uno a los índices y a los rangos, como en la fuente, cambia cada recuento normalizado en $O(1/N)$.

En particular los perfiles para N y para $N/2$ con rangos recalculados se acercan uniformemente, a lo largo de las potencias de dos.

## 4. Cobertura y contradicción

Con r índices iniciales $[0,r)$, todo predecesor de alguno de ellos es menor que $Cr$ para $C=2^{m+1}$. De lo contrario, tras leer $\lceil\log_2 r\rceil$ pares quedarían más de m dígitos de j hasta el más significativo, mientras los de i ya son cero. Antes del último bit de j se repite un estado. Bombeando ese tramo no vacío se obtendrían infinitos predecesores distintos del mismo i. Por tanto también en las restricciones finitas que contienen $[0,r)$ basta mirar los primeros $Cr$ lugares para cubrir dichos índices.

Si el número de cuaternas dividido por $N^2$ tiende a cero a lo largo de alguna subsucesión de potencias de dos, se aplica a ella el teorema 4 de Montero. Para un entero fijo l grande tomar $r=N/2^l$. La fracción cubierta de estos r índices en el tiempo relativo $t=C/2^l$ es uno. El teorema daría
$$
  1\le (1+2\lceil l\log 2/\log(3/2)\rceil)C/2^l ,
$$
imposible para l suficientemente grande. Esto da la cota cuadrática en esas potencias y por inclusión en todo N usando la mayor potencia no superior a N.

## 5. Un mismo período divide todos los ensayos

Supongamos que falla la conclusión cuantitativa. Existe un entero P mayor que uno con las siguientes propiedades.

* En las escalas $N=2^n$ los perfiles de §3 convergen uniformemente en rectángulos según el residuo de n módulo P. Dos fases consecutivas, también la última y la primera, dan siempre perfiles diferentes.
* Sea w cualquier palabra no vacía de pares de bits. Hacerla actuar sobre los estados y tomar el mínimo común múltiplo L de las longitudes de todos los ciclos de esa función. Se tiene $P\mid |w|L$.
* Más aún, elegir de antemano sólo una palabra u de primeros bits. Dibujar en los estados el grafo de todos los saltos al leer u con segundos bits arbitrarios. Si D es el mínimo común múltiplo de los **períodos** de sus componentes terminales, $P\mid |u|D$.

En efecto, sea B el período de cualquier componente terminal del producto de m estados alcanzada desde v. Por el primer argumento de §2, todos los períodos de las componentes terminales de cualquier k-producto dividen B. La convergencia del §3 se mantiene al fijar una clase módulo B, pues la potencia B de la matriz de transición converge al iterarla. Elegir como P el período mínimo del ciclo de perfiles límite. Si dos consecutivos fuesen iguales, la contradicción de §4 se aplicaría a esa fase. Para verlo, recortar cualquier subsucesión con densidad de cuaternas que tiende a cero hasta la mayor potencia de dos de dicha fase que no supere al tamaño inicial, perdiendo como mucho un factor fijo $2^{2B}$ en la cota del cociente.

Cualquier retorno a cualquier vértice alcanzable desde v, de longitud t, induce por proyección retornos de longitud t dentro de toda componente terminal de cada k-producto. Así el perfil converge también módulo t. La sucesión de perfiles límite por clases módulo B es invariante al sumar t, mirando n y $n+t$ simultáneamente en clases fijas módulo B y t. Por tanto P divide t. Repetir w hasta que todos los estados estén en ciclos y luego L veces más da el segundo punto. Para el tercero, cada coordenada de v llega independientemente a una componente terminal de su grafo de saltos, y se igualan las cantidades de saltos continuando dentro de las componentes. Desde cada coordenada alcanzada existen retornos de todas las longitudes de salto suficientemente grandes múltiplos de D, por el lema elemental del período de un grafo fuertemente conexo. Al volver a bits resultan retornos de longitudes $|u|Dh$ para todo h suficientemente grande. Tomar el máximo común divisor.

Así hay un mismo primo que divide algún ciclo de **cada** transformación por palabra cuya longitud no sea múltiplo de ese primo. En particular los cuatro mapas de un solo par de bits tienen que exhibirlo. Restringir antes a los estados alcanzables no afecta al comparador. En ese caso para la palabra 01 todo estado cíclico rechaza y para 10 todo estado cíclico acepta, pues al reiterar aumenta sin cota una sola etiqueta y el pasado de la otra es finito. Por consiguiente ese primo es a lo sumo $m/2$.

## 6. Límite del ensayo por palabras

[Programa](../../experiments/195/fases.py). Toma el máximo común divisor de los $|w|L$ para palabras de longitud de uno a seis. Si sale uno, §5 da la conclusión para un comparador válido. Un valor mayor no certifica que se eviten cuaternas. El orden numérico habitual da uno, y al añadirle un bit de fase redundante que cambia en cada paso da dos sin alterar el orden. En efecto cada transformación de longitud impar invierte el bit de fase, y para 00 se tiene un período dos. Esto recomienda minimizar la máquina antes del ensayo.

Incluso el ciclo de perfiles puede ser genuino en un orden con muchas cuaternas. Colocar primero cero y luego los intervalos $[4^k,4^{k+1})$ con k creciente, cada uno en orden decreciente. Es automático porque se pueden leer los dígitos en pares desde abajo y guardar la comparación usual y la comparación entre las posiciones de los últimos pares no nulos. La segunda comparación elige el bloque, y en caso de igualdad se invierte la primera. Una pareja pendiente se interpreta con bit superior cero para la salida. En $[0,2^n)$ la proporción de etiquetas en la primera mitad de valores y de rangos es $1/4$ para n par positivo y $1/2$ para n impar. Por tanto no se puede suponer que dos fases tengan cortes iguales.

## 7. Desfase de los extremos superiores

Adenda de las 01:49 UTC. [Dictamen](../review-195-estados.md). Supongamos que falla la conclusión cuantitativa. Escribir $F^s_x$ para la distribución condicional del rango relativo en magnitud relativa x de la fase s y $H_s(x)$ para el extremo superior de su soporte. Hay constantes $\lambda,c>0$ tales que para cada r suficientemente pequeño y cada s se tiene
$$
 \left|\{x\in[\lambda r,r]:H_{s-1}(x)\ge 2H_s(x)\}\right|\ge cr,
$$
donde se mide longitud. Los subíndices de fase se toman módulo P.

Con C de §4 se tiene casi por doquier $x/C\le H_s(x)\le Cx$. En efecto los predecesores de i están por debajo de $C(i+1)$ y todos los j con $C(j+1)\le i$ lo preceden. Además cuando $0<x<1/C$,
$$
 H_s(x/2)=H_{s-1}(x)/2 .
$$
En ese intervalo pequeño no cambia el rango absoluto entre la restricción a la mitad y el intervalo entero para etiquetas de magnitud relativa x en la mitad. Pasar primero a rectángulos con abscisas en un subintervalo compacto y luego a las condicionales justifica la identidad.

Para casi todo x pequeño, si $H_s(x/2)<H_s(x)$ entonces
$$
                  H_s(3x/2)\le H_s(x).
$$
En la fase s se dispone de una subsucesión de densidad de cuaternas tendiendo a cero por §5. Aplicar la prueba de la desigualdad de Montero en la tercera etiqueta con $y=H_s(x)$. En detalle, tomar racionales $0<u<x/(2C)$ y $H_s(x/2)<v<y<z<1$. Para w pequeño fijado y $0<\eta<1/8$, elegir un tercer término de magnitud relativa a distancia menor que $\eta w/4$ de x y rango relativo entre v y z, incidente en $o(N)$ cuaternas. Existen linealmente muchos candidatos por la definición de soporte y diferenciación en intervalos para los cortes racionales. Entre los segundos términos de magnitud relativa en $(x/2+\eta w,x/2+(1/2-\eta)w)$ una proporción que tiende a uno tiene rango entre u y v, tomando primero el límite en N y luego en w. Los primeros términos quedan entre cero y w en magnitud relativa, con rango inferior a u por cobertura. Los cuartos son distintos y están entre $3x/2-w/2$ y $3x/2$. Salvo $o(N)$ deben tener rango a lo sumo z. Por diferenciación en $3x/2$ se obtiene masa al menos $1-4\eta$ hasta z. Enviar $\eta$ a cero y z a y da la afirmación.

Tomar entero J con $(3/2)^J>C^2$ y $\lambda=(2/3)^{J+1}$. Para casi todo x entre $\lambda r$ y $3\lambda r/2$, la cadena de J comparaciones en las magnitudes $(3/2)^i x$ debe encontrar alguna excepción. De lo contrario el extremo superior al final sería a lo sumo $Cx$ y al menos $(3/2)^Jx/C$. Las J preimágenes del conjunto excepcional tienen medida conjunta a lo sumo tres veces la medida de éste. Así basta $c=\lambda/6$.
