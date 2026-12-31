# Transición de escala en el coste de reparar el orden

31 de diciembre UTC. [Antecedentes](frontera3.md). Seguimos con cualquiera de las enumeraciones del [resultado de extracción](extraccion.md). En ellas cada etiqueta participa en finitas cuaternas en orden y hay pocas ternas. Estudiamos si basta quitar unas pocas etiquetas o cambiar unas pocas comparaciones.

## 1. Resultado

Usar $N\to\infty$, $L=\log_2(4+N)$, $u=f'(\log L)$ y
$$
    \rho=\log_3 2,\qquad
    R=(NL/u)^{\log_6 2},\qquad m(Y)=(NL/(uY))^\rho .
$$
En particular $R=m(R)$, $u=o(1)$ y $u\gg 1/\log L$. En el ejemplo inicial $u=1/\log L$. Sea I cualquier intervalo de Y enteros dentro de $[N,2N]$ o de $[-2N,-N]$, $1\le Y\le N$. Fijemos $k\ge3$. Los resultados siguientes son uniformes en la ubicación de I.

1. Para $Y=\lfloor cR\rfloor$ con c pequeño fijo, hay en I un subconjunto de tamaño $(1-o(1))Y$ cuyo orden inducido no contiene ni una terna en orden.
2. Para $Y/R\to\infty$, cualquier subconjunto de I cuyo orden inducido carece de progresiones de k términos en orden tiene $o(Y)$ puntos. En particular toda subsecuencia de la enumeración sin esas progresiones tiene densidad superior nula en ambas semirrectas.
3. Para $Y\ge C_k R$ con $C_k$ fijo suficientemente grande, el número de progresiones de k términos en orden, así como la mínima distancia de Kendall hasta un orden de I sin ellas, son ambos
$$
                        \asymp_k Y^2/m(Y).
$$

Se cuentan ambos signos de la diferencia, y para Kendall se cuentan parejas no ordenadas en las que cambió la comparación. En particular una proporción o(1) de comparaciones basta en una ventana larga, aunque al suprimir etiquetas hay que quitar casi todas. No se afirma que las reparaciones por ventanas se puedan pegar.

## 2. Clases buenas

Tomar una potencia de dos $q=2^e$ comparable a $m=m(Y)$, con constantes de comparación fijas, y suponer $q\ll Y$. Entonces
$$
       3^{-e}\asymp uY/(NL),\qquad q\gg L^\rho .
$$
Para cada clase C usar el numerador J de [extracción §2](extraccion.md). Su media en las q clases está acotada por una constante. En efecto para $a\notin C$ en el sumatorio, $\nu_2(x-a)<e$ para $x\in C$, y
$$
  \mathbb E_C J \le\sum_a w_a\sum_{j=1}^e 2^{-j}\ll1 .
$$
Declarar mala una clase si $J>\varepsilon u L$ o si contiene un entero de módulo menor que $q^{.9}$, con $\varepsilon>0$ absoluto pequeño. La proporción de puntos de I en clases malas es
$$
              O_\varepsilon((uL)^{-1}+q^{-.1})=o(u^\rho)
$$
pues cada clase ocupa a lo sumo $Y/q+1$ sitios. En las demás, cualquier posible ancla activa de extracción §4 tiene peso $O(q^{-1.8})$. Las demás anclas contenidas estrictamente en C pesan juntas $O(q^{-2})$.

Para $x\in I$ de clase buena comparar el sumatorio de su clave con ese mismo sumatorio evaluado en un parámetro fijo $L'\in[L,\log_2(4+2N)]$ con $|L'-L(x)|\le 2Y/N$. El cambio es a lo sumo
$$
       2\varepsilon uY/(NL)+O(q^{-1.8}) .
$$
En efecto sólo varían $J/L(x)$ y las anclas de peso pequeño. En el uso del parámetro común los términos de J siguen sin truncar para N grande pues $e\le\log_2 Y+O(1)$ y, en los regímenes considerados, $q\ll R\le N^{.4}$. El segundo error es $o(3^{-e})=o(uY/(NL))$.

Para $x,y\in I$ con $|y|>|x|$, el aumento de la parte radial satisface
$$
        f(\log L(y))-f(\log L(x))\asymp u (|y|-|x|)/(NL).
$$
Las constantes finales pueden tomarse absolutas por la condición de Lipschitz de $1/f'$. La variación total de la clave a parámetros reales respecto de la comparación a parámetros iguales puede así estimarse usando $L'$ igual al menor de los dos parámetros.

## 3. La ventana corta

Elegir $q\in[Y,2Y)$ en el primer enunciado. Todos los puntos están en clases distintas. El salto en G entre clases es al menos $3^{-e}$. A parámetro común el resto de la clave apoya esa comparación. En las clases buenas, la variación al restaurar los parámetros se acota por $O(uY/(NL))+o(3^{-e})$ con constante absoluta. Pero
$$
        (uY/(NL))3^e \le 2^{1/\rho}(Y/R)^{1+1/\rho}.
$$
Con c pequeño, estas clases conservan el orden binario. En toda terna en progresión sus comparaciones sucesivas son opuestas por alternancia entre los hijos en el nivel de separación, así que no hay ternas en orden.

## 4. Monotonía en la ventana larga

Para dos puntos de una misma clase buena separados por h, el coste al restituir el parámetro en uno de ellos es a lo sumo
$$
          2\varepsilon u h/(NL)+O(q^{-1.8}),
$$
por el mismo argumento con $|L'-L(x)|\le2h/N$. Con parámetros iguales la oscilación de G es a lo sumo $3^{-e}$ y la del sumatorio $O(q^{-1.8})$. Por tanto, eligiendo $\varepsilon$ pequeño, hay una constante absoluta K de modo que la comparación se hace en orden creciente de módulos si
$$
                            u h/(NL)\ge K 3^{-e}.                 \tag{2}
$$
Esto requiere sólo $q\ll Y$, $L^\rho\ll q\ll R$, sin exigir $q\asymp m(Y)$ para las cuentas elementales de §2 con J, el número de clases malas y el tamaño de los pesos.

Con $Y/R\to\infty$ tomar $q\in[KR,2KR)$ potencia de dos, aumentando K a más de uno. Ya con $h=q$ se cumple (2), pues $u R/(NL)=R^{-1/\rho}$. En cada clase buena las $Y/q+O(1)$ posiciones forman una progresión en orden, con el signo apropiado. Para evitar las progresiones de longitud k en una subsecuencia los índices elegidos allí no pueden formar ninguna progresión de k términos. Por el [teorema de Szemerédi](https://arxiv.org/abs/math/0405251) su fracción es $o(1)$ uniformemente, pues hasta el mínimo tamaño de clase tiende a infinito. Esto da la segunda afirmación al añadir las clases malas. Para la conclusión sobre semirrectas basta sumar en intervalos diádicos.

## 5. Costes exactos en orden de magnitud

Elegir $q\asymp_k m(Y)$ con coeficiente suficientemente grande para que (2) se cumpla con $h\ge Y/(4k)$. Esto es posible por $3^{-e}=q^{-1/\rho}$. Fijar entonces $C_k$ de modo que $Y\ge C_k R$ implique $Y\ge 20 k q$. Hay $\gg Y$ orígenes de clase buena en el primer cuarto de I en orden creciente de módulo y $\gg_k Y/q$ pasos de tamaño entre $Y/(4k)$ y $Y/(2k)$ divisibles por q. Se obtienen $\gg_k Y^2/m$ progresiones. En cualquier reordenación que las evite al menos una pareja consecutiva de cada una cambia de sentido, y cada pareja dada aparece en ese papel a lo sumo $2(k-1)$ veces.

Para la cota superior basta comparar el orden con el binario. En toda pareja de desacuerdo, con $d=\nu_2(x-y)$, el salto de G es al menos $3^{-d-1}$. Si ambos puntos están en clases buenas, al igualar parámetros como en §3 se ve que $3^{-d}\ll_k uY/(NL)$ y por tanto $2^d\gg_k m$. Esto deja $O_k(Y^2/m)$ parejas. Para las parejas con algún punto de clase mala se puede usar la cota general de cambio de [finito §2](finito.md), con lo que $3^{-d}\ll Y/(NL)$ y $2^d\gg m u^\rho$. Dado un extremo, los demás están en una sola clase de módulo la menor potencia de dos admitida por esta cota. Hay $O(Y/(mu^\rho))$ opciones. Multiplicar por el número $o(Yu^\rho)$ de puntos malos completa la cuenta de Kendall. Como toda progresión contada debe perderse en el orden binario, la cuenta de parejas consecutivas da también la cota superior de progresiones.
