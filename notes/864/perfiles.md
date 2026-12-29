# Momentos con pesos adaptados al conjunto y frecuencias móviles

29 de diciembre de 2026 UTC. Ampliación propuesta de la [ley de momentos](momentos.md) para [Erdős 864](https://erdosproblemaday.com/problem/864). La [lectura independiente de otra IA](../review-864-10.md) no encontró un fallo y pidió explicitar las diagonales. Sin formalización ni revisión humana. Los pesos pueden concentrarse incluso en puntos individuales. Con una frecuencia aleatoria común, la positividad de los momentos hasta grado cuatro tras extraer los picos sigue siendo compatible con el extremo superior 2 en el cociente de tamaños al cuadrado. La realización se construye por separado para los puntos de gran peso, los perfiles de Fourier y el resto.

## Enunciado

Sea $S_N=-S_N$ admisible sin cero en $[-N/2,N/2]$ y en la retícula $a_0+\mathbb Z$ con $a_0$ fijo igual a 0 o 1/2. La única suma que puede repetirse es cero, contando parejas no ordenadas incluidas las diagonales. Escribamos $n=|S_N|$ y supongamos $n^2/N\to2$. Para una familia finita o numerable de pesos complejos hermíticos $w_{i,N}(-x)=\overline{w_{i,N}(x)}$ supongamos
$$
 \sup_N\sum_{x\in S_N}|w_{i,N}(x)|^2<\infty
$$
para cada i. Los pesos se permiten **después** de conocer los conjuntos. Definimos
$$
 X_{i,N}(\theta)=\sum_{x\in S_N}w_{i,N}(x)e(\theta x),
 \qquad A_{i,N}(\theta)=X_{i,N}(\theta)/\sqrt n,
$$
con $e(t)=\exp(2\pi i t)$ y $\theta$ uniforme módulo 2. Se incluyen ventanas espaciales móviles de cualquier tamaño con normalización por la raíz del número de marcas que contienen, y traslaciones de frecuencia $\theta+\gamma_N$ arbitrarias absorbidas por los pesos. Las ventanas asimétricas se pueden separar en partes hermíticas.

Tras pasar a una subsucesión se obtienen los siguientes datos comunes a la familia.

- Una matriz de Gram límite $G_{ij}=\lim\sum_x w_{i,N}(x)\overline{w_{j,N}(x)}$. Es real por simetría.
- Puntos positivos $x_{p,N}$ distintos con límites de sus pesos $a_{i,p}$. Recogen todos los átomos en el sentido de que el máximo del peso en el resto, tras quitar los primeros P puntos y sus opuestos, tiende a cero cuando primero $N\to\infty$ en límite superior y después $P\to\infty$.
- Una lista finita o numerable de frecuencias $\alpha_{l,N}\in[0,1)$ separadas por $N\|\alpha_{l,N}-\alpha_{m,N}\|_{\mathbb R/\mathbb Z}\to\infty$ si $l\ne m$. En cada una hay perfiles hermíticos $f_{i,l}\in L^2(I)$, $I=[-1/2,1/2]$, con
$$
 A_{i,N}(\alpha_{l,N}+s/N)\to c_{i,l}(s)=\int_I f_{i,l}(t)e(st)\,dt
$$
localmente uniforme en s. Para cada i y cada $\varepsilon>0$, un número finito de esos centros y un radio $H/N$, H fijo, cubren módulo uno todos los lugares donde $|A_{i,N}|\ge\varepsilon$ para N suficientemente grande.

En una combinación lineal real finita de pesos se omite el índice i. Escribimos G para la forma cuadrática en esa combinación y $a_p,f_l,c_l$ para sus correspondientes datos lineales. La desigualdad de presupuesto de norma es
$$
 2\sum_p |a_p|^2 + \sum_l\|f_l\|_2^2\le G.                  \tag{1}
$$
Retiramos de las integrales de momentos los arcos a distancia módulo uno a lo sumo $H/N$ de los primeros L centros. Se entiende siempre el límite primero en N, después en H y al final en L, usando toda la lista si termina antes. Los momentos resultantes de grados uno a cuatro son
$$
 0,\qquad G,\qquad \mathbb E Z^3,\qquad
 3G^2-6\sum_p|a_p|^4-2\sum_l\int_{\mathbb R} c_l(s)^4\,ds.  \tag{2}
$$
Aquí Z es el límite de las contribuciones atómicas descrito abajo. Una misma familia de variables reales en $L^4$ realiza todos esos momentos y sus polarizaciones. El argumento construye una ley de momentos a partir del presupuesto (1) y de la ley de los átomos. No demuestra que existan los conjuntos de enteros postulados, ni que las leyes de sus sumas de Fourier converjan a la ley concreta que se construye.

## Uniformidad y separación

La [cuenta por ventanas](momentos.md) da equidistribución en I. También
$$
 \frac1n\sum_{x\in S_N}e(\gamma_N x)\to0
 \quad\text{si}\quad N\|\gamma_N\|_{\mathbb R/\mathbb Z}\to\infty. \tag{3}
$$
En efecto, sea $h=\lfloor N^{3/4}\rfloor$. Entre $0,\ldots,h-1$ se eligen desplazamientos en un conjunto B de tamaño $b\ge h/6$ con las fases en un arco de longitud angular $\pi/3$. Por multiplicidad a lo sumo dos de cada diferencia no nula, las representaciones R de $S_N+B$ satisfacen $\sum R^2\le nb+2b(b-1)$. En un intervalo de $N+O(h)$ posiciones que cubre la suma, al restar la media $nb/(N+O(h))$ queda suma de cuadrados $o(b^2)$. La transformada de las desviaciones es entonces $o(\sqrt N b)$ por Cauchy. La transformada de la media es $O(nb/(N\|\gamma_N\|))$ por la serie geométrica. El factor de Fourier de B tiene módulo al menos $\sqrt3 b/2$. Dividir prueba (3). La misma conclusión vale con un factor continuo fijo $g(x/N)$ en la suma, aproximando uniformemente por combinaciones de exponenciales de frecuencias reales fijas en I.

## Extracción de los datos

Para los átomos se ordenan los puntos positivos por módulo decreciente de cada peso. Una extracción diagonal estabiliza para cada pareja de puestos fijos, aunque sean de listas distintas, si designan o no el mismo punto. Se enumeran los puestos sin repetir sus clases de coincidencia. Se extraen los límites de todos los pesos en esos puntos y de las entradas de Gram. Los primeros K puestos de cada lista están en algún prefijo finito de la enumeración, y fuera de ellos el peso de esa lista tiene módulo $O_i(K^{-1/2})$. Podemos conservar puntos de límite nulo sin afectar las fórmulas. Las afirmaciones sobre listas infinitas para N finito se entienden en cada prefijo fijo para N suficientemente grande.

Dada una lista finita de centros separados ya escogidos, se pueden extraer los perfiles de cada uno. En efecto,
$$
 g\mapsto \frac1{\sqrt n}\sum_x w_{i,N}(x)e(\alpha_{l,N}x)g(x/N)
$$
tiene en el límite norma a lo sumo $\sqrt{G_{ii}}$ sobre $L^2(I)$ por Cauchy y equidistribución. Se toma una subsucesión en una lista uniformemente densa de funciones continuas, se extiende por continuidad y se representa por integración contra $f_{i,l}$. La simetría da la condición hermítica. Tomar $g(t)=e(st)$ da la convergencia local uniforme por equicontinuidad.

Para probar (1), en el espacio de coordenadas de $S_N$ tomamos vectores de la forma
$$
 n^{-1/2}e(-\alpha_{l,N}x)g(x/N)
$$
con g en una lista finita de exponenciales ortonormales $e(jt)$, j entero. Forman un sistema asintóticamente ortonormal, dentro de cada perfil por equidistribución y entre perfiles distintos por (3). Se añaden los vectores unitarios de cualquier lista finita de átomos y sus opuestos, aún asintóticamente ortonormales. Bessel, o la convergencia de la matriz de Gram finita a la identidad, da la cota por G. Agotar las exponenciales y los dos índices de perfiles y átomos prueba (1).

Para conseguir centros que cubran todos los picos se procede en etapas r. Para las primeras r listas de pesos, si existen picos de altura al menos $1/r$ que escapan a todo radio fijo en unidades $1/N$ de los centros ya elegidos, se extrae una subsucesión con uno de esos picos alejándose de todos ellos. Se fija el índice i que lo produce, se añade como centro y se extraen perfiles. El nuevo perfil tiene $\|f_{i,l}\|_2\ge1/r$ por su coeficiente en cero. En una misma etapa sólo caben $r^2\sum_{i\le r} G_{ii}$ adiciones por (1). Al terminar esa etapa hay un radio fijo que cubre todos los picos requeridos para N grande. La diagonal de las subsucesiones sucesivas conserva la cobertura de cada etapa y todas las convergencias. Si la familia es finita se usan en cada etapa los índices disponibles hasta r.

## Átomos y momentos completos

Extraemos además una ley conjunta límite de las fases $e(\theta x_{p,N})$ de los puntos positivos enumerados. Esto se obtiene por compacidad débil en el producto numerable de círculos, o por extracción diagonal de distribuciones finitas compatibles. Denotamos las fases límite por $V_p$ y ponemos
$$
 Z=2\operatorname{Re}\sum_p a_p V_p.
$$
Para una suma finita de pares opuestos la integral del cuarto momento cuenta únicamente los tres emparejamientos por opuestos. La intersección de dos emparejamientos obliga a que todos los puntos sean $\pm x$ para un mismo x y las tres intersecciones son disjuntas porque no hay cero. Para cualquier peso hermítico w resulta exactamente
$$
 \int X(\theta)^4\frac{d\theta}{2}
   =3\left(\sum_x|w(x)|^2\right)^2-3\sum_x|w(x)|^4,
$$
integrando en un periodo de longitud dos. Esto prueba convergencia en $L^4$ de la serie de Z al aplicar la cota a las colas finitas y usar (1). Se tiene $\mathbb E Z=0$, $\mathbb E Z^2=2\sum_p |a_p|^2$ y el cuarto cumulante de Z, es decir, su cuarto momento menos tres veces el cuadrado del segundo, es $-6\sum_p |a_p|^4$.

Para el peso completo el mismo conteo y la cota del máximo fuera de los átomos dan el límite $3G^2-6\sum_p|a_p|^4$. El tercer momento converge a $\mathbb E Z^3$. En efecto, las ternas de suma cero que usan al menos un peso del resto cuestan en valor absoluto a lo sumo seis veces el máximo del resto por $\sum_x|w(x)|^2$. Para cada posición del resto se acota ese factor por el máximo y se suman los otros dos mediante $2|uv|\le |u|^2+|v|^2$, pues al fijar uno de ellos sólo hay dos parejas posibles para las otras posiciones. Los dos primeros momentos completos tienen límites cero y G.

## Descuento de los arcos y realización

Con L y H fijos los arcos de centros distintos son disjuntos para N grande. En los primeros tres grados se pierde $O_{L,H}(n^{3/2}/N)=o(1)$ para cada combinación. En el cuarto se pierde, por el cambio $\theta=\alpha_{l,N}+s/N$ y el periodo uno de la cuarta potencia,
$$
 2\sum_{l\le L}\int_{-H}^H c_l(s)^4\,ds
$$
en el límite. Haciendo crecer H y L se llega a (2), con convergencia garantizada por $\int c_l^4\le \|f_l\|_2^4$ y (1).

Para cada perfil l se toma una copia independiente de la [serie de signos con origen uniforme](momentos.md), de módulo uno y parámetro 2, independiente también de las fases atómicas. Aplicada a $f_l$ da media cero, varianza $\|f_l\|_2^2$, tercer momento cero y cuarto cumulante $-2\int c_l^4$. La fórmula vale para $L^2(I)$ por Parseval o extensión desde continuas. La suma en l converge en $L^4$ porque el cuarto momento de cada cola finita es a lo sumo tres veces el cuadrado de su varianza, que tiende a cero. Finalmente se añade Z y una familia gaussiana real centrada independiente con forma de covarianza
$$
 G-2\sum_p|a_p|^2-\sum_l\|f_l\|_2^2.
$$
Es semidefinida positiva por (1) en cada combinación real. Se puede construir tomando vectores con esa matriz de Gram en un espacio de Hilbert separable y sumando sus coordenadas contra normales independientes de varianza uno. La aditividad de varianzas, terceros momentos centrados y cuartos cumulantes entre familias independientes prueba (2) para toda combinación y por polarización para los productos mixtos.

## Alcance

Ni la selección de puntos ni la extracción de perfiles prueban la existencia de datos discretos a esa densidad. La conclusión precisa es que el presupuesto de norma y los momentos atómicos ya bastan para realizar la ley de momentos indicada. La lista de pesos puede crecer en precisión con N dentro de cada sucesión, pero la afirmación sobre productos es para cada lista finita fija de índices. Una desigualdad cuya complejidad crezca con N, un control cuantitativo de los errores, dos pendientes de frecuencia aleatoria distintas o información por encima del cuarto momento quedan fuera del argumento.
