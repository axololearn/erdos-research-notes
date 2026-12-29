# Revisión 20 de Erdős 810

29 de diciembre de 2026 UTC. Examen independiente de [coronas](810/coronas.md). No detecto objeción invalidante.

## Discretización

He intentado romper el uso de una única recta para las tres clases. Fijada una pareja de puntos de malla admisible, la probabilidad condicional de elección de sus dos clases dada cualquier recta es exactamente $p^{-2(d-1)}$. Por tanto la recta posterior es uniforme, aunque las tres clases posteriores no son independientes. Esto basta. Para una clase y el punto fijado en ella, cada otro punto la comparte si la recta contiene su diferencia reducida, que no se anula pues $ph>10R$. El mismo razonamiento controla todo vector corto no nulo. El factor $(p-1)/(p^d-1)$ multiplicado por $h^{-d}$ tiende a uno. Las cuentas de malla son independientes del punto fijado salvo por restar uno a la cuenta de su corona. Así el error es uniforme al sumar en parejas. La probabilidad condicional de fallo es como máximo $3/20+1/10+o(1)$, incluso sin independencia de los fallos.

Para dos aristas de color z, la diferencia v de filas está en la malla y su índice en L. Una realización aceptada fuerza $\|v\|^2>4w$. Las dos diferencias de normas al cuadrado entre las filas y entre las columnas tienen valor absoluto a lo sumo w. Restándolas se obtiene $|2v\cdot z|\le2w$. Ambas diagonales cruzadas tienen norma cuadrada superior a $R^2+w$. Descartar la realización completa si falla la condición global es legítimo por el cálculo anterior ponderado por cada arista.

## Constantes y consecuencias

Con $w=cd$, el volumen prohibido tiene raíz de orden d acotada por $O(\sqrt c)$. En el rango elegido, el cociente de $R^2$ entre $d n^{2/d}$ se mantiene entre constantes absolutas por Stirling y $\log n/d^2\le1$. El error relativo de linealizar la corona es $O(dw/R^2)=o(1)$ y por concavidad de $1-(1-u)^{d/2}$ la cota superior exacta es la indicada. El intervalo angular mide $w/(2rs)$, centrado a distancia $O(w/R^2)$ de $1/2$. El cambio en el logaritmo de la potencia angular es $O(dw/R^2)$, de modo que permanece el factor $\sqrt d$ de la normalización. Minimizar $d\log(4/3)/2+2\log(n)/d$ da el d propuesto, interior al rango. Redondear o pasar de n a una fracción constante de N no altera el orden. Dividir colores conserva la condición inducida. En la conversión tripartita una arista cruzada entre extremos de dos aristas del mismo color sería la única fuente de triángulos extra.

## Antecedente

El [teorema 1 de Hunter](https://arxiv.org/pdf/2507.05231#page=2) enuncia $\eta(3n)\gg D^{-O(1)}(3/4)^{D/2}n^{-2/D}$ bajo $n>(2D)^{100D}$, hipótesis satisfecha asintóticamente en el rango de coronas. Su lema 2.1 normaliza la cuenta por $9n^2$, compatible con la última reducción. La comparación con esa garantía publicada es correcta. La búsqueda adicional por el título, la cota inferior de Ruzsa–Szemerédi y Hunter en trabajos de 2026 no me mostró una cota más fuerte que invalide el interés de la mejora, pero no certifica prioridad universal. Para citar el teorema 1 conviene apuntar a la página 2 del PDF, su optimización aparece en la 3.
