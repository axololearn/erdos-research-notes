# Colas exponenciales desde la raíz del cardinal para todos los momentos a la vez

29 de diciembre de 2026 UTC. Candidata de IA para [Erdős 153](https://erdosproblemaday.com/problem/153). Refinamiento de [crítico](critico.md), con la misma construcción, el mismo corte $T=\lfloor n^{3/2}\rfloor$ y los datos allí atribuidos a [Davis con OpenAI Codex](https://itsdavis.com/solved-conjectures/results/erdos-153-sidon-gaps/gap-tail/) en la cuenta simultánea de filas excepcionales.

## 1. Resultado

Hay constantes absolutas $b,C>0$ tales que para todo n suficientemente grande existe un conjunto de Sidon de n enteros de diámetro $O(n^2)$ que cumple para el número $N_A(h)$ de huecos de longitud al menos h entre sus sumas, incluyendo dobles y contando huecos con multiplicidad,
$$
 N_A(h)\le C\frac{n^2}{h^2}\exp(-b h/\sqrt n)\quad(h\ge1),
 \qquad
 N_A(h)\ge C^{-1}\frac{n^2}{h^2}\quad(1\le h\le\sqrt n).           \tag{1}
$$
En particular, para los mismos conjuntos y todo r positivo fijo, si $g_i$ son los huecos y $t=n(n+1)/2$,
$$
 \frac1t\sum_i g_i^r\asymp_r
 \begin{cases}
 1 & 0<r<2,\\
 \log n & r=2,\\
 n^{(r-2)/2} & r>2 .
 \end{cases}
$$
Se integra $r h^{r-1}N_A(h)$ hasta $\sqrt n$ con la primera potencia de (1), y desde allí se toma $h=u\sqrt n$ para usar el exponencial. El máximo es $O(\sqrt n\log n)$ por integridad. Para esta secuencia el segundo momento crece y la pregunta general sigue abierta.

## 2. El fallo de las sumas mixtas en una ventana fija

Seguimos [crítico, §§1–3](critico.md). El cambio será conseguir para ventanas de longitud $k=\lceil u\sqrt n\rceil$, $1\le u\le A_1\log n$, un fallo de probabilidad $O(e^{-b_2 u})$ en vez de trabajar sólo en el extremo alto de ese rango. La constante $A_1$ es cualquiera fija. Se emplearán u potencias de dos. Las estimaciones son uniformes condicionadas a los bits de las cuatro familias.

Para cada ventana de k enteros en $[T,W]$ se tiene con las mismas elecciones de z y de S del §3 de crítico
$$
    S\subset[T/4,3T/4],\quad |S|\asymp un,\quad
    \mu=\sum_{x\in S}p_x\asymp c u .
$$
Cada z elegida tiene exactamente k sitios asociados y las listas de sitios son disjuntas. Las otras ventanas en $[W,2W-T]$ se tratan por reflexión. Sigue valiendo el primer control del §3.1 de crítico sobre la fracción de vértices de grado grande, simultáneamente para estas listas, por (5) de esa nota y una unión de tamaño polinómico. Conservamos asimismo el control de grados de los grafos de sitios, pero sustituimos el control de las ternas externas.

### 2.1. Un polinomio no negativo para los certificados

Para cada S, sobre la **muestra inicial**, contar los datos siguientes por medio de una variable aleatoria Y. Tomar de uno a tres sitios elegidos distintos $v_1,\ldots,v_j$ en $[0,T]$, distinguiendo las etiquetas, y coeficientes enteros no nulos $\alpha,\beta_i$ de suma de módulos a lo sumo cuatro. Contar uno si se cumple
$$
                 \alpha x=\sum_{i=1}^j\beta_i v_i
                            \quad\text{para algún }x\in S.             \tag{2}
$$
En la igualdad se toma el valor numérico del sitio. Se cuenta con el orden de los sitios. Como x queda determinado, Y es un polinomio de coeficientes no negativos en los indicadores de los sitios. Todas las constantes que siguen pueden tomarse independientes del c pequeño y fijo para n suficientemente grande según c.

Se tiene $\mathbb E Y\le C_0 c^3|S|$. Algún sitio tiene valor al menos $T/12$. Fijar todos los demás y recorrer S deja a lo sumo $2|S|$ posibilidades para ese sitio con sus etiquetas, de probabilidades $O(c/n)$. La suma de las probabilidades de todos los sitios hasta T es $O(c\sqrt n)$, incluidos los dos ceros. El producto, usando a lo sumo dos sitios libres más, da el resultado.

Necesitamos más que la media. Si se fija de antemano **al menos uno** de los sitios, la suma ponderada de los términos que lo contienen, usando como pesos sólo el producto de las probabilidades de los sitios que quedan libres, es
$$
                   O(1+\sqrt n\, |S|^{1/3}).                    \tag{3}
$$
La misma cota vale si se han fijado dos o tres sitios. En efecto, con todos fijados hay un número acotado de permutaciones y coeficientes. Si quedan uno o dos libres, elegir todos salvo el último cuesta como máximo $O(\sqrt n)$ en la suma de los pesos. El último tiene a lo sumo $2|S|$ posibilidades y el máximo de la suma de las probabilidades de tantos sitios se obtiene en los menores valores. Es $O(|S|^{1/3})$.

Tomar el momento entero $j_0=\lceil(\log n)^2\rceil$. Al desarrollar $Y^{j_0}$, dados los términos de los primeros i factores ya elegidos, hay a lo sumo $3i$ sitios cuyo indicador ya figura en el producto. Para añadir el siguiente término, sobre las elecciones disjuntas se paga a lo sumo la media de Y. Para las demás se escoge la intersección no vacía con los sitios usados de tamaño a lo sumo tres, se toman a uno los factores correspondientes y se usa (3) en el resto. Ésta es una cota superior para la razón de esperanzas de los productos al añadir un término porque los indicadores son independientes e idempotentes. Así
$$
 \mathbb E Y^{j_0}
 \le \left(C_0 c^3 |S|
          +O\big(j_0^3(1+\sqrt n\,|S|^{1/3})\big)\right)^{j_0}
 \le (2C_0c^3|S|)^{j_0}.
$$
La última desigualdad vale pues $|S|\gg n$. Por Markov $Y\le 4C_0 c^3 |S|$ salvo probabilidad $2^{-j_0}$. Se exige este control para todas las ventanas de las longitudes k indicadas, con fallo total $o(1)$. Es hereditario al quitar sitios.

### 2.2. Aplicación del argumento de dos colores

Llamar $\mathcal R$ al suceso de que se cumplen únicamente los tres controles superiores hereditarios. Se exige en cada lista presente la cota de fracción de z con $D_z\ge D_*/16$, en cada grafo de sitios la cota de grado $b_0$, y en cada S la cota $Y\le4C_0c^3|S|$ del §2.1. La cota inferior de $\mu/2$ aciertos iniciales en S se usa sólo por ventana en (4), con error $e^{-\Omega(\mu)}$, y no se incluye en $\mathcal R$. Así $\mathbb P(\mathcal R)=1-o(1)$ uniformemente condicionada sobre los bits. En este paso no se exige uniformidad de ninguna probabilidad condicionada sobre $\mathcal R$.

Cada posible certificado de que se borró el sitio x del paquete determina una de las relaciones de (2), con los sitios del conflicto distintos de x. Al condicionar sólo en las posiciones azules, en las configuraciones que cumplen los controles hay a lo sumo $4C_0 c^3|S|$ sitios x del primer tipo certificables por azules. A esto se añaden como antes $\rho|S|$ por descarte de z. La misma elección de constantes suficientemente pequeñas y la prueba de [crítico, §§3.1–3.2](critico.md#31-certificados-azules) dan
$$
 \mathbb P(\mathcal R\ \text{y ventana sin acierto mixto conservado}
                     \mid \text{bits}) \ll \exp(-b_2 u)                  \tag{4}
$$
con $b_2>0$ fijo, usando sólo las tres primeras familias no descartadas. Para u acotado basta aumentar la constante multiplicativa. No se suma (4) directamente sobre todas las ventanas. Se aplicará a las filas cuyo núcleo carece de una buena progresión.

## 3. Uso conjunto de las dos coberturas

Todavía sin efectuar el reescalado por P, trabajar en los dos tramos interiores $[T,W]$ y $[W,2W-T]$. Considerar en ellos las sumas de las tres primeras familias no descartadas y las sumas mixtas de éstas con los paquetes en sus posiciones sin etiquetas bajas. No se requiere que la unión sea Sidon en estas coordenadas. Añadir las fronteras de cada tramo. Queremos acotar el V de esta unión, suma de las partes positivas de las longitudes de huecos menos la longitud de prueba.

Para la prueba en $k=\lceil u\sqrt n\rceil$ de cada ventana elegir una subventana de longitud diádica h, con $k/(8L)<h\le k/(4L)$, en la coordenada B de las filas de Davis, dentro de un bloque. Se pide que los h sitios de esa subventana multiplicados por L y desplazados por cualquier suma de las etiquetas de familia y paridad aterricen en la ventana original. En efecto, al exigir que quepa el bloque entero de desplazamientos de 0 a $L-1$ para cada sitio B se obtiene un intervalo de al menos $k/L-2$ sitios consecutivos. Como $k/L=o(p)$ sólo puede tocar dos bloques. El tramo de B recorrido está dentro de los bloques por el margen T en los extremos. Cada bloque recibe así a lo sumo $O(p)$ ventanas originales asignadas, pues cada comienzo dista a lo sumo k de alguna posición reescalada del bloque y L es fijo. La asignación se fija antes de los bits. Poner $J=p/h\asymp\sqrt n/u$.

Para cada bloque usado su fila s tiene $t_s\gg T/p\gg\sqrt n$, porque toca el interior y su posición inicial difiere de $2ps$ en $O(p)$. Por la selección determinista de coeficientes de [crítico, §1](critico.md#1-datos-y-elección-en-dos-etapas), hay $O(J)$ filas poco profundas o con la doble excepción a la longitud h. Esta lista depende de la longitud pero no de los bits. Para las ventanas asignadas a tales filas usar (4). El número esperado de ventanas vacías de este tipo, multiplicado por el indicador de $\mathcal R$, es
$$
                    O(pJ e^{-b_2 u}).
$$

En las otras filas se pueden elegir $v=\min(\lfloor t_s/(4J)\rfloor,\lceil C_5\log n\rceil)$ parejas candidatas disjuntas en etiquetas del núcleo para la subventana de longitud h. Por (7) de [crítico, §4](critico.md#4-la-cola-del-núcleo-después-de-los-descartes), antes de condicionar, la probabilidad de no obtener ninguna suma conservada es
$$
                    O(e^{-b_3 t_s/J}+n^{-10}).
$$
Se escoge $C_5$ bastante grande y $b_3>0$ bastante pequeño. Al usar la cota $O(p)$ de ventanas por bloque y no más de dos filas de cada profundidad, el número esperado de estas ventanas vacías es
$$
            O(pJ e^{-b_4 u}+n^{-8})
$$
con $b_4>0$, por la suma geométrica desde una profundidad $\gg\sqrt n$.

Denotar por $V_{\rm int}(k)$ la suma de V en los dos tramos para la unión indicada. Para algún $b_5>0$ suficientemente pequeño resulta
$$
       \mathbb E\big[{\bf1}_{\mathcal R}V_{\rm int}(k)\big]
                       \ll (n^2/k)e^{-b_5 u}.                  \tag{5}
$$
Se puede tomar $b_5$ también menor que $1/A_1$ para absorber $n^{-8}$. Sumando (5) con los factores $(k/n^2)\exp(b_5u/2)$ sobre u potencias de dos en $[1,A_1\log n]$ se obtiene una cota absoluta. Así, por Markov con probabilidad al menos $3/4$ queda acotada la suma ponderada con el indicador. Se intersecta este suceso con $\mathcal R$ y con las estimaciones de crítico, que se lograban con probabilidad tendente a uno. En ellas se tiene un máximo interior para esas sumas de a lo sumo $C_6\sqrt n\log n$ con $C_6$ fijo. Elegir $A_1>4C_6$. La monotonía de V entre los umbrales y la cota para el máximo prueban entonces para todo h real con $h\ge 2\sqrt n$,
$$
                  V_{\rm int}(h)\ll(n^2/h)e^{-b_6 h/\sqrt n}
$$
para algún $b_6>0$. Para $1\le h\le 2\sqrt n$ basta (8) de crítico, ya que recortar por tramos e introducir más posiciones sólo disminuye V. Los parámetros pequeños de §2 se eligen antes de fijar $A_1$, pues las condiciones de los momentos y las probabilidades de fallo valen para cualquier $A_1$ fijo.

## 4. Los extremos y las etiquetas

En los dos tramos restantes $[0,T]$ y $[2W-T,2W]$ incluir las sumas propias de los paquetes, reflejando el segundo. Por (1) de [paquetes](paquetes.md), la suma de $\exp(b_7 g/\sqrt n)$ por los huecos g de cada tramo es $O(n)$ con $b_7>0$ pequeño. En efecto, en cada banda diádica de radio X la escala $X^{1/3}$ es a lo sumo $\sqrt n$ y el presupuesto es $O(X^{2/3})$. Si la banda final se recorta, la parte recortada de un hueco no es mayor que el hueco entero. Al reunir las bandas suficientemente grandes se unen a lo sumo dos piezas por hueco, y se usa $\exp(b_7(g+g')/\sqrt n)\le\exp(2b_7 g/\sqrt n)+\exp(2b_7 g'/\sqrt n)$. Los primeros tramos fijos, incluida su unión con la primera banda regular, se absorben casi seguramente para todo n suficientemente grande. Así el control tiene probabilidad tendente a uno y puede añadirse a la intersección del §3.

Usando $g{\bf1}_{g>h}\ll\sqrt n\exp(b_7g/\sqrt n-b_7 h/(2\sqrt n))$ resulta en estos tramos $V(h)\ll n^{3/2}e^{-b_7 h/(2\sqrt n)}$. Disminuyendo el exponente se obtiene la forma $(n^2/h)e^{-b_8 h/\sqrt n}$, pues $u e^{-b_7u/4}$ está acotado para $u\ge0$.

Reunir los cuatro tramos y sus listas de posiciones, suprimiendo las fronteras artificiales. Cada hueco se compone de a lo sumo cuatro piezas. Para $h\ge4$ basta sumar los cuatro V individuales a umbral $h/4$, por subaditividad de la parte positiva. La cota trivial de longitud total cubre los h acotados. Al incorporar todas las posiciones y aplicar las etiquetas de [crítico §5](critico.md#5-coloración-y-cierre), cada suma elegida en las coordenadas antiguas pasa a P veces su valor con error no negativo menor que P. Si hay varias formas de obtenerla se elige una y se conservan los extremos 0 y $2PW$. Como P es fijo, para $h\ge4P$ el V final está acotado por P veces el original en $h/(2P)$, y se usa la longitud total por debajo. Por $N_A(h)\le(2/h)V(h/2)$ queda la cota superior de (1), con el rango acotado por el número total de sumas. La inferior es exactamente la de crítico.
