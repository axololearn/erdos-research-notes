# Un emparejamiento para los centros de gran parte diádica y los de factor primo grande

30 de diciembre de 2026 UTC. [Antecedentes del problema](frontera.md). Tanto [Volokitin](https://github.com/jeckside/erdos-635/blob/102e7f237264d8af61888486222612282bebdc93/paper/main.tex) como [López Sanz](https://github.com/llopez-s/erdos-635-odd-neighborhoods/blob/930e1c5a66bd05f5890500f58fb80bdd2bece1bb/stability.tex) separan los primos grandes, con un tratamiento especial para los que dividen coeficientes diádicos. Aquí se incluyen también estos últimos y se permite que los centros de ambas clases se interfieran. El precio es restringir el conjunto al que se aplica el emparejamiento.

## 1. Dos casos del teorema

Sean $t\ge2$ entero, $N\ge\max(t^2,64)$, $P=\sqrt N$. Para un par $x=Dv$ con D potencia de dos y v impar, llamamos marcas a $x\pm v$ cuando están en rango. Trabajamos sólo con los pares no libres, es decir $v\ge t$. Escribimos $\Gamma(S)$ para el conjunto de vecinos impares de S, tomando todos los pasos $d\mid v$, $d\ge t$, de ambos signos en $[1,N]$. Un conjunto de pares es independiente si para cualesquiera dos de ellos con diferencia positiva al menos t, ésta no divide al mayor.

**Teorema.** En cada una de las dos opciones siguientes, todo conjunto independiente S de pares no libres, cada uno de los cuales cumple **al menos una** de las condiciones indicadas en su fila, admite una inyección en $\Gamma(S)$ por aristas.

| Opción | Clase de centros | Clase de múltiplos |
|---|---|---|
| I | $D\ge 8P$ | Algún primo $p>P$ divide al par |
| II, para $N\ge2^{400}$ | $D\ge 16N^{4/5}$ | Alguna potencia de primo impar mayor que P divide al par |

Así en un conjunto independiente con menos vecinos impares que pares, minimal para la inclusión, hay algún elemento con $D<8P$ y sin primo mayor que P. Para N en el segundo rango hay también un elemento con $D<16N^{4/5}$ sin potencia de primo impar mayor que P. Pueden ser elementos diferentes. En estas conclusiones se sigue exigiendo que los pares sean no libres. Por el [principio de localización interior de López Sanz](https://github.com/llopez-s/erdos-635-odd-neighborhoods/blob/930e1c5a66bd05f5890500f58fb80bdd2bece1bb/interior.tex), ya se conocen hipótesis diferentes bajo las que hay inyección para conjuntos de altura mínima suficientemente grande.

En I tomamos como etiquetas Q los primos mayores que P. En II, para cada primo impar p tomamos el menor $Q=p^j>P$. Dos etiquetas distintas son coprimas, de producto mayor que N, y en II vale $Q\le pP$. Cada múltiplo tiene una etiqueta única. Los centros tienen $v\le P/8$ y no son múltiplos. Basta probar $|\Gamma(S)|\ge |S|$ en ambas opciones, ya que las hipótesis pasan a los subconjuntos y se aplica el teorema de Hall.

## 2. El grafo de las primeras elecciones

Para cada centro x usar sus marcas. Para cada múltiplo y de etiqueta Q usar $y\pm Q$ en rango. Llamamos terminal al par con una sola de esas elecciones. Para los centros esto equivale a $N-x<v$. Para los múltiplos a $N-y<Q$. Hay a lo sumo un centro terminal, pues la distancia entre centros distintos es al menos $8P$. Para cada Q hay a lo sumo un múltiplo terminal.

Cada impar elegido aparece a lo sumo una vez por clase. Para los centros se sigue de la separación. Para los múltiplos, una colisión exigiría la misma etiqueta Q, y los dos pares $z-Q,z+Q$ en S, imposible pues $2Q\mid z+Q$ por paridad.

Decimos que Q está asociada a $(D,\epsilon)$ cuando divide alguna marca $(D+\epsilon)v$ de un centro de la opción considerada, con $\epsilon=\pm1$. Esto incluye divisibilidades que no se usaron en las primeras elecciones. Cada Q se asocia a lo sumo a una pareja. En efecto
$$
              g=\gcd(Q,D+\epsilon)\ge Q/v.
$$
En I se tiene $g=Q>P$, y en II $g>D/P$. Siempre $g>2$. Si ocurre lo mismo con $(E,\eta)$, $E\ge D$, ambos mcd son potencias del mismo primo. El menor divide al mcd de los coeficientes. Para parejas distintas ese mcd es a lo sumo $E/D+1$ por resta. En I se tiene $E/D+1\le N/(8P)+1<P$, y en II $E/D+1\le N^{1/5}/16+1<D/P$. Esto prueba la unicidad.

Para una etiqueta asociada hay dos posibilidades
$$
                    Q=D+\epsilon\qquad\text{o}\qquad Q\le(D+1)/3.       \tag{1}
$$
Si $Q\mid D+\epsilon$ es inmediato por paridad. Si no, estamos en II, el primo p divide a v y $Q\le Pv\le N^{3/2}/D<D/4$. En una D dada como máximo uno de los dos signos puede realizar la primera posibilidad. Uno de $D\pm1$ es divisible por tres. Para $D\ge64$ ninguno de ellos es una potencia de tres. En efecto $D-1\equiv7\bmod 8$, y si $D+1=3^j$ entonces j es par y $3^{j/2}-1,3^{j/2}+1$ son potencias de dos que difieren en dos, lo que da $D=8$.

Formar un grafo sobre los pares de S, uniendo las dos elecciones compartidas en cada impar de multiplicidad dos, es decir, uniendo los dos pares que lo eligen. Es bipartito entre clases. Entre un centro y un múltiplo no puede haber dos aristas, porque $v<Q$. Cada componente es un camino, un ciclo o un vértice aislado. Todos los centros de una componente tienen el mismo D por unicidad de asociación. Un múltiplo de grado dos tiene las dos elecciones en marcas de ese mismo D y signo. Restando, $D+\epsilon\mid 2Q$, luego $D+\epsilon\mid Q$. Por (1), $Q=D+\epsilon$. Así no puede haber un centro entre dos múltiplos de grado dos, ya que exigiría la primera posibilidad en ambos signos. No hay ciclos.

En una componente de s pares con u terminales se usan exactamente $2s-u-(s-1)=s+1-u$ impares distintos. Se pierde una unidad sólo en caminos con dos terminales.

## 3. El único tipo de camino que pierde una unidad

Si un centro $x=Dv$ comparte $x+\epsilon v$ con un múltiplo terminal de etiqueta Q entonces $y=x+\epsilon v+Q$ y
$$
               Q+\epsilon v\le r_x=N-x<2Q+\epsilon v.                 \tag{2}
$$
El centro x no es terminal pues $Q>8v$.

Un camino con dos terminales tiene a lo sumo dos centros, pues no puede tener dos múltiplos de grado dos separados por un centro. Si hay dos centros, se diferencian en al menos $2D$ por paridad de sus partes impares. En cada uno el signo que da hacia el múltiplo interno consume la única posibilidad de igualdad en (1). Por el otro lado, cada centro es terminal o comparte con un múltiplo terminal de etiqueta a lo sumo $(D+1)/3$. Por (2) y $v\le D/64$ los dos centros están a distancia menor que D del extremo superior, imposible.

Queda un centro $x=Dv$ entre dos múltiplos terminales, de etiquetas distintas $Q_-,Q_+$ según el signo de la marca que comparten. Como (1) da al menos una pequeña, (2) implica
$$
             P-v<r_x<2(D+1)/3+v<D-1-v .
$$
Se excluye la igualdad en (1) para la otra etiqueta. Además
$$
                   \max(Q_-,Q_+)<3\min(Q_-,Q_+),                     \tag{3}
$$
pues la mayor es menor que el doble de la menor más $2v$, y $8v\le P$. Hay a lo sumo una de estas ternas por D, por separación de los centros.

## 4. Los dos múltiplos no pueden tener parte impar igual a su etiqueta

Suponer lo contrario. Escribir los múltiplos como $A Q_-,B Q_+$ con A y B potencias de dos. Las colisiones dan
$$
                (D-1)v=(A-1)Q_-,\qquad (D+1)v=(B-1)Q_+.            \tag{4}
$$
La marca de un múltiplo terminal $FQ$ de esta forma está en el intervalo
$$
             I_F=\left(\frac{F-1}{F+1}N,\frac{F-1}F N\right].
$$
Estos intervalos son disjuntos y ordenados para F diádico, ya que $(F-1)/F<(2F-1)/(2F+1)$. En consecuencia $A\le B$. Si $A=B$, entonces $A-1$ divide $2v$ y por tanto divide v. Pero $A-1=(D-1)v/Q_->v$ por (1) y §3. Si $B\ge4A$ entonces
$$
               Q_-/Q_+=\frac{D-1}{D+1}\frac{B-1}{A-1}>3,
$$
contra (3). Debe ser $B=2A$.

Si $Q_-\mid D-1$ y $Q_+\mid D+1$, la ecuación (4) da $v\mid A-1,B-1$, imposible pues $v\ge3$ y $\gcd(A-1,2A-1)=1$. Esto concluye en I.

En II, si una de esas dos divisibilidades falta, la etiqueta correspondiente es a lo sumo $Pv\le N^{7/10}/16$ por §2. Por (3) ambas son menores que $3N^{7/10}/16$. Escribir $D=2^d,A=2^a$. Se tiene $d\ge320$. Los enteros $\gcd(d,a)$ y $\gcd(d,a+1)$ son coprimos y dividen a d. Por ello uno es a lo sumo $\sqrt d$. Uno de
$$
             \gcd(D-1,A-1),\qquad \gcd(D+1,2A-1)
$$
es a lo sumo $2^{\sqrt d}+1$. En efecto para cualquier divisor común g los signos $2^d\equiv\pm1$ y $2^b\equiv1\bmod g$ dan $2^{\gcd(d,b)}\equiv\pm1\bmod g$ por Bézout, con $b=a$ o $a+1$. De (4), al dividir el coeficiente $D\pm1$ por tal mcd el cociente divide a la etiqueta correspondiente. Ésta es al menos
$$
              \frac{D-1}{2^{\sqrt d}+1}\ \ge\ D^{9/10}/4
                          \ >\ 3N^{7/10}/16,
$$
pues $\sqrt d\le d/10$ y $D\ge 16N^{4/5}$. Queda probada la imposibilidad.

## 5. Recuperar la unidad

Para cada terna de §3, elegir por §4 uno de sus dos múltiplos terminales, digamos y, con parte impar $bQ$ con b impar mayor que uno. Usar también el impar $z'=y-bQ$. Es positivo, en rango y adyacente a y. Es divisible por Q y diferente de la única elección inicial de y. La otra marca de x es múltiplo de la otra etiqueta y no puede ser múltiplo de Q.

Si no se usaba $z'$, se recupera la unidad. Si ya se usaba, la componente correspondiente contiene un centro del mismo D o bien un múltiplo de la misma Q, porque $z'$ es divisible por Q y la asociación es única. En el segundo caso, si el múltiplo está solo es un múltiplo no terminal, por unicidad del terminal de etiqueta Q. Si no está solo tiene un centro de ese D en su componente.

Cualquier componente diferente que contenga un centro del mismo D tiene una unidad de sobra. Todos sus centros están por debajo de x en al menos $2D$, pues $r_x<D$. Sus distancias al extremo superior son al menos $2D+r_x>2D+P-v$. No pueden ser terminales ni tocar a un múltiplo terminal, pues (2) daría una distancia menor que $2(D+1)+P/8$ y $P-v\ge 7P/8>2+P/8$. Así la componente carece de terminales y tiene la unidad indicada. El mismo recuento se aplica al múltiplo aislado no terminal.

Ternas distintas usan D distintos. No pueden aprovechar la misma componente, pues una con centros está adscrita a un único D, y un múltiplo aislado sólo puede servir por la divisibilidad por su etiqueta única, asociada a un único D. Tampoco pueden coincidir los impares nuevos, por la misma razón de divisibilidad. Sumando se obtiene la desigualdad y por tanto el teorema.

El uso de pasos principales en la primera etapa permite la presencia de divisores propios activos, a diferencia de [la reducción para puros](puros.md). Sí se excluyen los pares fuera de la fila elegida. Si se introducen esos pares, pueden utilizar los mismos impares con otros pasos, y un camino que había ganado una unidad puede perderla. No se concluye que se pueda quitar del problema una clase entera de pares.

## 6. Una terna que sí requiere la reparación

En la opción I tomar $t=2$, $D=2^{49}$, $x=3D$, $p=(D-1)/127$ y $q=(D+1)/129$. Los dos últimos son primos. Poner $y=x-3+p$, $w=x+3+q$, $N=y=1693282537062526$. Los tres pares son independientes. Las primeras elecciones para los tres sólo dan $x-3,x+3$, ya que y y w son terminales de sus etiquetas. Las dos marcas inferiores de estos múltiplos aportan dos impares nuevos. Por ejemplo se puede asignar a x, y y w respectivamente $x-3,846641268531263,x+3$. El [programa de enteros](../../experiments/635/alternating.py) comprueba las condiciones incluida primalidad por división de prueba. [Salida](../../experiments/635/alternating.txt). Reproducción desde la raíz con `python3 experiments/635/alternating.py`. Esta terna sólo impide omitir la reparación con las elecciones propuestas. No da déficit en el problema.

[P635Alternating](../../lean/Erdos/P635Alternating.lean) verifica el paso común como divisibilidad, cotas de distancia y razón, los descartes de coeficientes iguales y de razón al menos cuatro, la contradicción en el caso doble con divisibilidad, el producto de mcd de exponentes, la suma de componentes con correcciones inyectivas y cuentas del ejemplo salvo primalidad. La construcción del grafo, la asociación, la clasificación de caminos y el argumento global de Hall son demostraciones manuscritas. Hay dos lecturas independientes por IA, de [los caminos](../review-635-alternos.md) y [las etiquetas](../review-635-etiquetas.md).
