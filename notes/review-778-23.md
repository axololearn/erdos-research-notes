# Auditoría de la promoción de centros en el tablero grande

29 de diciembre de 2026 UTC. Lectura de [promoción](778/promocion.md) frente a [exposición](778/exposicion.md), [reloj](778/reloj.md) y las reglas de [cascada](778/cascada.md). No veo fallo invalidante. Incluyo una variante que permite $D=(1.1+\epsilon)n/s$ salvo redondeo.

1. **Activación adaptativa.** La clasificación usada para los precios debe fijarse al comenzar el ciclo grande. Con la regla escrita la promoción ocurre después de la roja, y el activador no puede convertir en activa retrospectivamente la última roja neutra. El grafo de registros entre B y U es bipartito porque todas las aristas entre centros empiezan activas. En la variante abstracta aclárese si se conserva esta última condición o si E puede incluir aristas de U. También se usan dos letras D, el umbral de 64 de cascada y el umbral de promoción. Conviene distinguirlos.
2. **Tiempo y gasto.** Los aumentos tienen exactamente una roja neutra posterior a la apertura. Mientras no se llegue a un umbral de reloj, en B quedan suficientes aristas grandes para terminar un ciclo aunque Bob elija fuera. Las respuestas obligadas en parejas reservadas no cambian el orden del tablero grande. Se promueven a lo sumo $(1+L)/D$ centros porque cada registro se carga a un único centro. La cota de actividad es correcta con cualquier $0<\tau<1-\gamma$.
3. **Saldo.** Las aristas aún grandes libres del núcleo comparten todos los multiplicadores anteriores de F. En un aumento la suma de sus $r_e$ en el F del ciclo pasa a $M+1$ si la azul fue interior y queda en M en caso contrario. La deducción con $c(M+\alpha)/M$ tiene el signo correcto en ambos casos. Si la apertura es activa, el saldo empieza en $-1$. La desigualdad de capacidades y el recorte dan (2), que limita W y R usando el potencial V incluso cuando I es negativo.
4. **Crecimiento y defensa.** En los ciclos sin aumento, incluyendo si una o ambas aristas son activas exteriores, el saldo sólo aporta las cargas individuales y no hay término doble suyo. Las penalizaciones dobles en W son favorables. Una roja neutra puede congelar descripciones pero no aumenta W. La actualización de T aplica al I posterior, con signo favorable al sustituirlo por el anterior. Las duplicaciones omitidas están limitadas sólo hasta la entrada de cada miembro vigilado, precisamente cuando cesan las exigencias de sus aristas por él. Las reservas restan cargas en el núcleo y no cuestan saldo adicional. La inducción por prefijos se mantiene con los exponentes de exposición.
5. **Momentos.** El error total con $b_e$ en (4) sigue siendo $O(x^{-4})aT$ aunque el saldo sea mayor, porque la desigualdad con signo usa $S+TI/N$ completo. Al pasar a coeficientes sin $b_e$ en (13)–(15) sólo se precisa $O(x^{-1-\xi})$ y se cumple por el presupuesto. Para (16) el orden de las operaciones es el necesario. En particular, sustituir T por S antes de restringir a H podría perder demasiado. Las aristas de los centros que nunca se activaron no pueden contener una azul grande anterior. Al excluir también todas sus reservas quedan exactamente los radios que necesita el argumento de exposición.

## Refuerzo por una discrepancia exterior proporcional

Se puede retirar la cota sobre el número de activaciones si se conserva un conjunto suficientemente grande de centros aptos al final. Para la promoción concreta basta, con $0<\epsilon<0.06$ fijo,
$$
                            D=\lceil(1.1+\epsilon)n/s\rceil .
$$
El total de aristas exteriores posibles es $O(hn)=O(N\log x/x)$. En consecuencia $|I|/N=O(\log x/x)$ y se mantienen (1)–(4) de promoción. Para justificar los momentos hace falta el siguiente cambio.

Para cada interior o corte de vértices de B, llamar A a su conjunto de aristas y $p_A=|A|/N$. En el término correspondiente de la discrepancia R, usar como antes los factores $1\pm\rho$ en las aristas interiores a A y factor uno en el resto del núcleo. En cada arista exterior activa usar $1\pm\rho p_A$ con los signos respectivos de roja y azul, independientemente del instante de activación. En las neutras y reservas usar factor uno. Incluir la nueva carga $R_u$ en el máximo de Bob también para las activas, y la variación de R en la apertura activa, que es despreciable. Las cargas de R y sus dobles son no negativas y durante cada ciclo se usan los pesos al inicio del mismo. Así la comparación en ciclos normales se conserva. En aumento la roja no modifica R, la comparación por promedio sigue usando sólo aristas interiores y el cálculo de (8) de reloj no cambia.

Escribir J para la cantidad de reservas, $I_0$ para el exceso de azules grandes activas exteriores sobre rojas grandes activas exteriores **sin** factores c, y $\alpha=1-I/N$. Se tiene $|I-I_0|=O(N x^{-1.9})$. De $R\le2T$ se sigue, en los instantes de ciclo acabado y al cambio,
$$
     \#\{\text{rojas grandes en A}\}-\#\{\text{azules grandes en A}\}
                 -p_A I_0\le O(n^{3/2}).
$$
La estimación logarítmica sigue siendo uniforme porque todos los pesos están en $[0,1]$. Por tanto
$$
   \sum_{e\in A}r_e\ge\alpha |A|-O(n^{3/2}+J+N x^{-1.9}).
$$
Para A igual a todo el núcleo la diferencia en ambos sentidos se acota por $O(1+L+J+N x^{-1.9})$, contando las jugadas de ambos colores. Restar las cotas inferiores del interior complementario y del corte, o de los dos interiores en caso de corte, da para toda A
$$
                    \sum_{e\in A}r_e=\alpha |A|+O(N x^{-1.9}).
$$
La última absorción usa $L=O(N\log x/x^2)$ y el límite previo para J. No hace falta esta precisión para los conjuntos históricos $F_t$, donde la cuenta directa da $O(N\log x/x)$ de error y basta.

Por (2)–(3) se tiene $S/T=\alpha+O(x^{-4})$. Tras normalizar en (4), las cargas de parejas divididas por S se aproximan en suma absoluta, salvo error $O(a x^{-1.9})$, por
$$
                          \frac aN\frac{r_e}{\alpha}.
$$
La matriz $r_e/\alpha$ está acotada y cumple las versiones ponderada y de vértices de (11) de reloj con error $O(N x^{-1.9})$. Para extender los pesos de dos a una constante mayor basta reescalar. Así el error total en las cargas de vértices es $O(kx^{-1.9})=o(1)$, que da (13) y el primer momento de (16). En (14) usar $t_{uv}=(r_{uv}/\alpha)\mathbf1_{uv\in F}$. El término de ternas, al sustituir los tres factores por la matriz normalizada, introduce $\alpha^3T/S=1+O(\log x/x)$, absorbido por $O(x^{-1/5})$. Para (15) el error en la proporción histórica es $O(x^{0.060}\log x/x)$, menor que el ya permitido. En (16) retener (4) sin normalizar primero las parejas, usando que $|H|^2\asymp N/x^2$. La cota **inferior** sobre A da el error $O(n^{3/2}+J+|A|x^{-1.9})$ allí, ya que el coste de cambiar $I_0$ por I está multiplicado por $p_A$, no por uno. Esto es $o(|H|^2)$ para el interior de H. Se mantiene $F_2\ge y^2-o(1)$ y el resto de (16).

Con este D, los centros no promovidos son al menos $(1-1.1/(1.1+\epsilon)-o(1))h$, una proporción positiva. Cada uno tiene menos de D vecinos registrados y el gasto adicional de reservas $2J=o(hn/s)$ permite excluir sólo $o(h)$ centros para conservar $|H_v|\le1.16n/s$. Se cumplen así las hipótesis de la segunda etapa. La variante aún permite que un centro solo aporte los $d+1$ registros.
