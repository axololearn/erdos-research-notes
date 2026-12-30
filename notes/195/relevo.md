# Desde tres anclas a una progresión entera de predecesores en el signo opuesto

30 de diciembre de 2026 UTC. [Erdős 195](https://erdosproblemaday.com/problem/195). Usamos la terminología de [Roma-Shem, §10](https://github.com/Roma-Shem/erdos-195-partial-results/blob/main/notes/t2_analysis.md). En una progresión mixta
$$
          -(x+2z),\quad -z,\quad x,\quad 2x+z \qquad(x,z>0)
$$
hay inversión simultánea si cada extremo precede a su centro vecino. Los signos del paso de las progresiones prohibidas son libres.

## 1. El corte

Sea $T$ una enumeración de los enteros sin progresiones de cuatro en orden, medida por tiempos naturales. Para una etiqueta $e\in\{0,1,2\}$ y un umbral temporal t definir
$$
 I=I_e(t,N)=\{y\in[N,3N]: T(2y-e)<T(y)\le t\}.
$$
Usar $N\ge3$. Para cada entero fijo $m\ge1$ y $\delta>0$ hay constantes $c>0$, $r\ge1$, independientes de N, con la siguiente propiedad si $|I|\ge\delta N$. Llamar bueno a un paso $h\ge 2$ si para **cada** $1\le j\le m$ vale una de las alternativas siguientes, con $z=2jh-e$.

1. Se tiene $T(-z)\le t$.
2. Hay al menos $cN$ valores $x\in I$ con inversión simultánea en $(x,z)$.

Si $h_1,\ldots,h_r$ son enteros al menos dos y $3m\sum h_i\le N$, alguna suma de una sublista no vacía es buena. Además hay al menos $cN$ pasos buenos en $[cN,N/(3m)]$ para N suficientemente grande.

En particular, o hay $\gg_{\delta,m} N^2$ inversiones simultáneas distintas con ambos centros de magnitud $\gg_{\delta,m}N$ y los cuatro puntos de magnitud $\le7N$, o para $\gg_{\delta,m}N$ pasos distintos $h\asymp_{\delta,m} N$ han aparecido ya todas las etiquetas
$$
                      e-2h, e-4h,\ldots,e-2mh.                       \tag{1}
$$
Si se especifican los pasos en vez de promediarlos, la primera parte garantiza la intersección con toda familia de sumas de sublistas de la longitud indicada, con la salvedad correspondiente a inversiones simultáneas.

## 2. Prueba

Si $x,x+jh,x+2jh,x+3jh$ pertenecen a I, alguna comparación consecutiva desciende en tiempo, pues se prohíben las cuaternas en orden. Sea u el extremo izquierdo de esa pareja. Por definición de I,
$$
           2u+z=2(u+jh)-e\ \prec\ u+jh\ \prec\ u .
$$
Cuando $T(-z)>t$ se tiene también $u\prec -z$. Para evitar el orden de cuatro términos empezando por $2u+z$ queda forzado $-(u+2z)\prec-z$, que es precisamente la segunda inversión. Un u dado es posible en a lo sumo tres de las cuaternas de paso jh. El mismo razonamiento vale para una progresión de $3m+1$ elementos en I al tomar las posiciones $0,j,2j,3j$.

Aplicar [Hales–Jewett de densidad](https://arxiv.org/abs/0910.3926) con alfabeto $\{0,\ldots,3m\}$ y densidad $\delta/8$, obteniendo r. Para un entero $b\in[0,3N]$ tomar las palabras $a$ con
$$
                      b+\sum_{i=1}^r a_i h_i\in I .
$$
Cada palabra da exactamente $|I|$ elecciones de b por la cota del desplazamiento. La densidad media es al menos $\delta/4$. Así para $\gg_\delta N$ traslaciones hay una recta combinatoria entre las palabras admitidas. Hay un número fijo de rectas posibles, de modo que para $\gg_{\delta,m}N$ traslaciones se repite la misma recta. Ésta da progresiones de longitud $3m+1$ con primer punto distinto para cada b y el mismo paso h, suma de los $h_i$ en las coordenadas variables. Aplicar el primer párrafo a cada j. Esto prueba la afirmación sobre sublistas sin suponer que las palabras tienen imágenes distintas.

Dar a todos los $h_i$ un mismo valor d entre $N/(6mr)$ y $N/(3mr)$. Alguno de $d,2d,\ldots,rd$ es bueno, y cada resultado puede provenir de a lo sumo r elecciones de d. Disminuir c si procede. Para la disyuntiva final, si al menos la mitad de los pasos producidos falla (1), elegir en cada uno un j testigo. Cada z aparece a lo sumo m veces. Las magnitudes extremas se acotan con $x\le3N$, $z\le2N/3$.

## 3. Aplicación sin hipótesis de crecimiento

Elegir N suficientemente grande para que los tres puntos $0,1,2$ aparezcan antes de todos los de $[N,3N]$. Esto vale finalmente para cualquier enumeración porque antes de esos tres tiempos sólo se han visto finitos enteros. Por [tres anclas](tres-anclas.md) hay un e tal que al menos $2\delta N$ de los y cumplen $T(2y-e)<T(y)$, con $\delta$ absoluta. Tomar t al aparecer el primero de los tres conjuntos que alcance $\lceil\delta N\rceil$ inversiones. Vale entonces la disyuntiva, sin tener que esperar a que se cubra una franja completa. Se puede reflejar el orden o aplicar el argumento en coordenadas de toda progresión bilateral fija.

Esta conclusión no impone que las ternas de una semirrecta sean escasas como en [simultáneas](simultaneas.md). En cambio permite la alternativa (1), que no es una contradicción. No se deduce que una inversión simultánea fuerce por sí sola una cuaterna en orden.
