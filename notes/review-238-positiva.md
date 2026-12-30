# Revisión independiente del 238. Mayorante y pendientes

30 de diciembre de 2026 UTC. No encuentro objeción invalidante. La conclusión es condicional y para un límite superior a lo largo de una sucesión, como se declara en [pendientes](238/pendientes.md).

## La clase positiva

Cotejé (7) de [Granville](https://dms.umontreal.ca/~andrew/PDF/SievingSiegel.pdf#page=9) y el lema 17 de [Tao](https://terrytao.wordpress.com/2015/01/21/254a-notes-4-some-sieve-theory/). En [positiva](238/positiva.md) las alturas necesarias superan toda potencia fija de q y el margen para restar dos extremos es absoluto ya que ambos son O(qN) con distancia qN. La condición de Mertens de dimensión dos vale también al omitir primos arbitrarios de q porque los factores inversos son mayores que uno en los primos restantes.

Al agrupar por divisores l de r sale el coeficiente φ(l)χ(l)/(rl), por lo que el error por r es O(q/√(qN)). Los cortes de hipérbola son uniformes en b y las progresiones coprimas en q. Para (5) se usa la desigualdad con la criba inferior aun cuando sea negativa punto a punto. Cada entero de la media en las clases se cuenta a lo sumo una vez. En el término sin cuadrados la extracción de un primo puede cobrar varias veces cada producto, lo cual aumenta la cota superior. La suma sobre el resto tiene producto de Euler acotado porque δ log X es acotada y la cota de (3) sirve ya en z, con umbral de validez dependiente de e.

Para (6), por cada j múltiplo de l exactamente un modo se reduce a cada a/l. El factor de la progresión es de módulo 1/j. La suma de los divisores al cuadrado con peso 1/j es a lo sumo y^{o(1)}/l. La misma estimación dividida entre N vale al derivar. Los módulos no sobrepasan K=y^{1+3e/5+o(1)}, por lo que BK/N es potencia negativa. El coste de integrar las derivadas se compensa con la longitud 2N. El término medio cuadrático pierde K²/N=y^{e/5+o(1)} frente a B de orden y^e. Este ahorro permite incluso Chebyshev a altura δ con o(δ²N) excepciones. Es esencial que e sea fijo en este límite.

## La matriz

Contrasté el [lema 3.1 de Ford, Maynard y Tao](https://arxiv.org/pdf/1511.04468#page=6). Al trasladar una columna una posición se pierde a lo sumo una fila en el total de primos. Las parejas que cruzan W se cubren por la criba escrita, también con dos residuos a cada primo mayor que y. Cada pieza de la lista obtenida al romper en huecos prohibidos es de primos consecutivos porque se conserva la fila entera como intervalo.

La retención en §3 sólo elimina elecciones sin primos auxiliares y tiene probabilidad al menos 1−∑p⁻²−O((log D)/N). Tras fijar d e i, el intervalo en j tiene la forma de (1) con t=N+di−1. Para pares se puede ampliar hasta [N,3N] antes de promediar d, mientras el factor aleatorio está acotado por O_H(1/R_q²) uniformemente. El posible primo omitido no altera esa cota.

Si A_i es compuesto superviviente y la elección se retuvo, su menor factor primo satisface la alternativa del texto y no divide qd. Al acotar la suma sobre j en su progresión se pueden olvidar las demás restricciones de retención. La pendiente ql de ambas formas es invertible en los primos de criba y no se fusionan sus ceros. El nivel y^{1/3} da una potencia de margen respecto a N/l. Los primos adicionales omitidos 2,h,l,b₀ cuestan en conjunto una constante dependiente sólo de H. Al multiplicar por (2) puede usarse para cada d su factor exacto centrado en φ(qd)/(qd). El ahorro por el posible factor b₀ es O(1/log y), y el otro intervalo cuesta log(1+e/2)+o(1), suficiente al fijar e=s². Las constantes de los dos momentos quedan independientes de K y s después de enviar y al infinito. No hace falta elegir una realización que optimice ambos momentos por separado, basta dividir los totales de primos y piezas sobre la ley conjunta.
