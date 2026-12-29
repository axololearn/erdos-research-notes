# Una barrera para la extracción aun con grados y triángulos constantes

29 de diciembre de 2026 UTC. Resultado auxiliar de [Erdős 600](https://erdosproblemaday.com/problem/600). Se refuerza la [construcción por palabras](extraccion.md) para retirar dos fuentes posibles de pérdida, la heterogeneidad de los grados y la del número de triángulos en una arista.

**Teorema.** Hay una constante absoluta $c>0$ tal que para cada entero $r\ge2$ existe un grafo tripartito G con tres partes de $4r$ vértices cada una, $4r$-regular, con exactamente r triángulos en cada arista, con esta propiedad simultánea. Para todo entero $1\le j<r$, cada subgrafo con a lo sumo $r-j$ triángulos por arista pierde una fracción al menos
$$
 c\frac{j+\log r}{r}
$$
de las $24r^2$ aristas. Se permiten aristas sin triángulos en el subgrafo.

La [cota superior por borrados](extraccion.md#7-reducciones-de-más-de-una-unidad) muestra que este orden es óptimo. El resultado no compara los máximos para r fijo. Por ejemplo, en orden $12r$ la construcción no da una razón para que un grafo óptimo de la clase menor sea un subgrafo de G.

## 1. Dos capas de palabras

Para r grande tomar $a=\lfloor(\log_2 r)/128\rfloor$ y un primo $a<p\le2a$ por el postulado de Bertrand. Poner
$$
 l=4p,\qquad t_1=2p,\qquad t_2=2p+1.
$$
Usar dos bloques binarios de longitudes $l, l+2$, en total $2l+2$ posiciones. Llamar equilibradas a las palabras que tienen en cada bloque exactamente la mitad de sus bits iguales a uno. Sea X el conjunto de las equilibradas y sea $Y=X\oplus e_\alpha$, con $\alpha$ una posición fija del segundo bloque y $e_\alpha$ el cambio de ese bit. Ambas familias tienen tamaño
$$
 W=\binom{4p}{2p}\binom{4p+2}{2p+1}=2w.
$$
En cada una agrupar las palabras por parejas complementarias, dejando w tipos.

Un tipo de X y uno de Y son compatibles si las palabras coinciden exactamente en la mitad de las posiciones de cada bloque. Si esto ocurre para un par de representantes ocurre para los cuatro. El grafo bipartito de compatibilidad en los tipos es D-regular. En efecto, las permutaciones del primer bloque, las del segundo que fijan $\alpha$ y el cambio simultáneo de todos los bits del segundo actúan transitivamente en X y preservan ambas familias. Cambiar en los dos extremos el bit $\alpha$ intercambia las familias. Se tiene $1\le D\le w/2$ para p grande. Para ver la positividad, en el primer bloque se cambia la mitad de los unos y la mitad de los ceros de x. En el segundo se cambia el bit $\alpha$ y además p unos y p ceros entre las otras posiciones. El nuevo segundo bloque está equilibrado tras volver a cambiar $\alpha$. La fracción compatible ya en el primer bloque es $\binom{2p}p^2/\binom{4p}{2p}=O(p^{-1/2})$ por Stirling.

Poner $b=\lfloor r/w\rfloor$. Como $l\le(\log_2 r)/16$ y $W\le2^{2l+2}$,
$$
 b\longrightarrow\infty,\qquad b/(Wl)\longrightarrow\infty,\qquad bW\ge r
$$
para r suficientemente grande.

## 2. Completar los grados sin cambiar las coincidencias

Construir las partes A y B, cada una con $2r$ parejas de palabras complementarias. Primero especificar un grafo bipartito **entre parejas** de grado r, con compatibilidad de las palabras en cada arista. Toda arista entre parejas se sustituirá por las cuatro aristas entre sus miembros, llamadas centrales. En consecuencia cada palabra tendrá $2r$ vecinos centrales, y en cada posición r de ellos compartirán su bit.

Poner
$$
 h=\lfloor Db/4\rfloor,\qquad m=r+h,\qquad f=r-h.
$$
En A tomar m parejas de tipos X repartidas tan por igual como sea posible entre los w tipos. En B hacer lo mismo con Y. Las f parejas restantes de cada lado serán de relleno. En A usan la palabra $e_\alpha$ y su complemento, en B la palabra cero y su complemento. Las parejas de relleno son compatibles con todas las parejas del núcleo del lado opuesto. Nunca se unen dos rellenos.

Hay que escoger exactamente $2rh$ aristas compatibles entre los dos núcleos, con grados entre h y r y conservando un gran conjunto prescrito de incidencias. Para ello numerar las copias de cada tipo desde cero hasta su cantidad menos uno. Todos los tipos tienen al menos b copias y a lo sumo $s=\lceil m/w\rceil$ copias. Poner $q=\lceil b/4\rceil+1$. Para todo par de tipos compatibles incluir primero las aristas con índices i en A y k en B tales que
$$
                       (k-i)\bmod s<q.                                  \tag{1}
$$
Cada tipo ocupa s o $s-1$ residuos, así que los grados iniciales están entre $D(q-1)\ge h$ y $Dq$. Hay a lo sumo $mDq\le2rh$ aristas para b grande, pues $m\le5r/4$ y $Dq/h\to1$ uniformemente en $D\ge1$. El grafo compatible completo de los núcleos tiene grados entre $Db$ y $Ds\le r$ para r grande, usando $D\le w/2$ y $w=o(r)$. Tiene al menos $mDb\ge2rh$ aristas. Se puede llegar al número exacto añadiendo aristas cualesquiera de este grafo.

Los déficits de grado hasta r en cada núcleo están entre 0 y $r-h=f$, con suma $mr-2rh=fr$. Para satisfacerlos, recorrer cíclicamente las f parejas de relleno del otro lado, asignando a cada pareja de núcleo tantas consecutivas como indica su déficit y continuando desde la siguiente. No hay repeticiones en un lote y cada relleno queda con grado r. Esto termina el grafo entre parejas y justifica el paso a las aristas centrales.

## 3. La tercera parte y los triángulos

Elegir enteros positivos $u_1,u_2$ con $t_1u_1+t_2u_2=r$. Basta elegir $1\le u_2\le t_1$ congruente con r módulo $t_1$ y despejar $u_1$, pues $t_1t_2=o(r)$. Para cada posición del bloque j y cada bit crear $u_j$ vértices en la tercera parte. Cada uno se une a las palabras en A y B que tengan ese bit en esa posición. No hay otras aristas.

La tercera parte tiene $2(2t_1u_1+2t_2u_2)=4r$ vértices. Cada palabra tiene $2r$ vecinos en ella, además de los $2r$ centrales. Cada vértice de la tercera parte ve una palabra de cada pareja de ambos lados, en total $4r$. En una arista central hay $t_1u_1+t_2u_2=r$ testigos por compatibilidad. En una arista a la tercera parte hay exactamente los r vecinos centrales que comparten el bit. Esto prueba todas las igualdades de grados y triángulos.

## 4. Marcas con un desplazamiento de paridad

Supongamos que se reduce el máximo a $r-1$. En cada palabra del núcleo marcar todas las posiciones en que se borró alguna arista suya hacia la tercera parte. El total de marcas es a lo sumo el número de borrados. Usar $\sigma=10^{-5}$. Supongamos por contradicción que se borraron menos de
$$
                              \sigma b W l/100                             \tag{2}
$$
aristas. En A llamar bueno a un índice $0\le i<b$ si las W palabras X con ese índice tienen a lo sumo $\sigma Wl$ marcas en total. Igual en B para Y. Hay menos de $b/100$ índices malos por lado.

Fijar dos índices buenos i,k que satisfagan (1). Escribir $T_x$ para las marcas de x en la copia i de A y $S_y$ para las de y en la copia k de B. Buscamos una arista central entre estas copias que haya perdido necesariamente su propia arista. Para cada x en X tomar las posiciones d del segundo bloque con $x_d\ne x_\alpha$. Hay $2p+1$ opciones y
$$
                          y(x,d)=\overline{x\oplus e_d}\in Y,
$$
porque cambiar dos bits opuestos mantiene el peso y complementar también conserva el equilibrio.

Quedan al menos $W/3$ palabras x para algún d fijo con las tres propiedades
$$
 x_d\ne x_\alpha,\qquad d\notin T_x\cup S_{y(x,d)},\qquad
 |T_x|+|S_{y(x,d)}|\le l/500.
$$
En efecto, sobre los $W(2p+1)$ pares iniciales se pierden a lo sumo $2\sigma Wl$ por d marcado, ya que para d fijo la correspondencia es inyectiva y cada marca se cobra una vez con su propia posición. Por exceder el número de marcas se pierden a lo sumo $(l+1)1000\sigma W$ pares, sumando primero para cada d. Dividir el remanente entre las $l+1$ posiciones distintas de $\alpha$ da la afirmación.

Fijar también los bits opuestos en d y $\alpha$ perdiendo a lo sumo la mitad. Quedan dos bloques equilibrados de longitud l, el segundo sin esas dos posiciones. Sea $C=\binom l{l/2}$. Una permutación uniforme de las l posiciones del primer bloque lleva su palabra a la del segundo con probabilidad $1/C$. Por promedio hay una permutación fija para la que quedan al menos $W/(6C)\ge C/6$ palabras de primer bloque z, que determinan x por esa permutación y los dos bits fijados.

Proyectar a las l posiciones de z todas las marcas de $T_x\cup S_{y(x,d)}$ salvo $d,\alpha$, usando la permutación para el segundo bloque. Llamar R al conjunto resultante, de tamaño a lo sumo $l/500$. Agrupar las z por R, sus bits en R y su primer bit. Existen dos palabras distintas $z,z'$ del mismo grupo a distancia $2p$. Para comprobarlo, si no hubiera tal pareja, en cada grupo las semidistancias entre dos palabras distintas estarían entre 1 y $2p-1$ y serían distintas de p. El primer bit fijado excluye la distancia $4p$. Los polinomios sobre $\mathbb F_p$
$$
                1-\left(2p-\sum_{a=1}^l z_a X_a\right)^{p-1}
$$
dan por evaluación la matriz identidad en el grupo. Al reducir las potencias positivas a grado uno en cada variable, el número de monomios acota el tamaño del grupo por
$$
 \sum_{j<p}\binom lj\le ((4/3)3^{1/4})^l.
$$
Es la [idea de Frankl y Wilson](extraccion.md#1-un-hecho-de-distancia-prescrita). El número de grupos es a lo sumo $2\sum_{j\le l/500}\binom lj2^j\le 2(1.01\cdot200^{1/500})^l$. El producto de ambas bases es menor que dos, así que la suma de tamaños sería $o(C)$, contradicción.

Sean $x,x'$ las palabras de X correspondientes a $z,z'$. Entre x e $y(x',d)$ hay exactamente $2p$ coincidencias en el primer bloque y $2p+1$ en el segundo. Son las posiciones donde $x,x'$ difieren, más d. Ninguna está marcada en $T_x$ ni en $S_{y(x',d)}$. En efecto, d quedó libre, $\alpha$ no es coincidencia y ambas proyecciones de marcas están en el mismo R donde los bits de $z,z'$ coinciden. Por (1) la arista central existe. Conserva todas las otras dos aristas de cada uno de sus r triángulos originales, así que ella misma tuvo que borrarse.

Entre $0\le i<\lfloor b/2\rfloor$ y $i\le k<i+\lfloor b/4\rfloor$ se cumple (1). Tras descontar los índices malos quedan más de $b^2/20$ parejas para b grande. Exigen borrados centrales distintos, más que (2) por $b/(Wl)\to\infty$. La contradicción prueba la pérdida $\Omega(rl)=\Omega(r\log r)$ en número de aristas.

## 5. Todas las reducciones y todos los r

Para pasar a máximo $r-j$ se pierden al menos $j e(G)/3$ triángulos pues inicialmente había $r e(G)/3$ y al final hay a lo sumo $(r-j)e(G)/3$. Cada arista borrada destruye a lo sumo r triángulos. La fracción perdida es al menos $j/(3r)$, que junto a la cota previa da el enunciado para r grande.

Para los restantes r, en número finito, usar el grafo de líneas del cubo tridimensional. Sus 12 vértices son las aristas del cubo, repartidas por las tres direcciones en clases independientes de tamaño cuatro. Tiene grado cuatro y cada arista está en un triángulo, el de las tres aristas del cubo incidentes en un vértice, porque no hay triángulos en el cubo. Sustituir cada vértice por r copias independientes con todas las aristas entre fibras adyacentes. Se cumplen las igualdades del enunciado y la cota $j/(3r)$, suficiente ajustando c a la baja. $\square$
