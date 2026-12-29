# Revisión adversarial de la pendiente y el peso logarítmico del 153

29 de diciembre de 2026 UTC. Lectura independiente por otro agente de [ponderado](153/ponderado.md), con la notación de [cambios §2](153/cambios.md). Sin objeción invalidante. Esta revisión escrita no comprueba el refinamiento en Lean ni equivale a una revisión humana.

## Selección de las dos pendientes

Los saltos consecutivos se concatenan hasta un índice aceptado. El siguiente tramo empieza **después** de ese índice. Así los intervalos de índices asociados a los tramos son disjuntos, su número es y y sus tamaños suman n. Cada diferencia de orden h en un tramo corresponde a un par distinto incluso al combinar órdenes y tramos, de modo que Sidon impide cualquier repetición. Cada hueco se usa a lo sumo h veces para el orden h. La suma de todas las diferencias es al menos $N(N+1)/2$ y a lo sumo $R(R+1)n(n-y)/(2c)$. Las desigualdades siguen valiendo si R supera los tamaños de los tramos. De aquí
$$
  1-\frac{(R+1)y}{2n}
  \le \sqrt{(1+1/R)/c}
  \le \sqrt{1-\epsilon/4}\le 1-\epsilon/8 .
$$
En particular $y\ge n\epsilon/[4(R+1)]\ge n\epsilon^2/16$. En el segundo paso usé $1/R\le\epsilon/2$ y $1+\epsilon\le2$.

Al elegir X se cuenta el primer récord en la marca cero, incluida cuando $x=0$. El último valor y los incrementos máximos n dan la cota para $nF(x)$. Si dos parejas de $X\times Y$ usan la misma suma de índices, sus dos diferencias de índices tienen igual tamaño y signo opuesto. La separación de pendientes deja distancia espacial mínima $n\epsilon/(bc)$ por unidad. Esto excluye también las parejas duplicadas por inversión y permite sumar sobre los $T+1$ tramos. Los coeficientes de $T+1$ y $D/n$ en la mayoración por $192A_0/\epsilon^3$ son admisibles porque $bc\le6$ y $n\ge2$. Al reflejar, los rangos pasan a $n-1-i$ y se conserva T.

## Paso de las marcas a las sumas

Con la elección de L se tiene $x\epsilon^4=256A_0$, que cubre el coeficiente 192. Es importante usar la misma pendiente para todos los u hasta x. La convolución de los recuentos suma dos veces cada pareja de marcas distintas y sólo una vez cada doble, y por tanto se añade $F(x/2)$ para recuperar $2N(x)$. Tras integrar y dividir, la corrección del doble es a lo sumo $(n/x)(b+\epsilon)/2\le\epsilon(b+\epsilon)/2$. La cuenta completa da $1/4+(5/2)\epsilon+5\epsilon^2$ y el uso de $\epsilon\le1/16$ justifica $1/4+3\epsilon$.

## Huecos recortados y redondeos

El sumando de Cauchy asociado a un hueco de extremo izquierdo s que toca la banda en longitud positiva lleva peso $1/\max(s,L)^2$. Incluir todos los $s\le D$, aunque el recorte esté vacío, da una cota superior. La integración por partes escrita se comprueba sumando para cada s la integral desde $\max(s,L)$ hasta D más $1/D^2$. El término de frontera cuesta a lo sumo $7/(16n^2)$ y el error de la integral a lo sumo $24/(16n^2)$. En el reflejo el recorte corresponde a la banda original $[D,2D-L]$. Si un hueco aporta a dos recortes, sus longitudes suman a lo sumo el tamaño del hueco y los cuadrados se suman sin duplicar coste. La normalización por $t=n(n+1)/2$ da el coeficiente ocho.

Si $H>0$ se pierde a lo sumo $31+8H/(n+1)$ al sustituir el factor racional por $8H$ porque $H^2/(H+a)\ge H-a$. Para $H\le0$ se usa sólo $Q\ge0$. Finalmente $A_0/D=(n+T)/D+1/n\le5(n+T)/n^2$ por $D\ge n^2/4$. La constante 190 tiene margen, pues $39+8\log(5\cdot2^{24})<185$. Se obtiene una obstrucción asintótica cuando $T=o(n^2)$ y no una resolución del caso general.
