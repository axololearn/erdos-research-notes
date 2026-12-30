# Control de la franja por caracteres del 963

30 de diciembre UTC. Leí §§1–3 de [dilataciones](963/dilataciones.md). El argumento se sostiene con el peso de potencia par de coseno.

Para caracteres uniformes del cociente por el signo, los monomios no constantes sólo podrían promediar distinto de cero si el producto en el grupo es la clase de uno. Cada parte positiva y negativa de los exponentes da un entero a lo sumo $M^{BM}$, y $BM\log M=o(\log p)$ pues $M\le8\cdot 2^{(1/2+\epsilon/16)U}$. Hasta la suma de esos dos enteros es menor que p, lo que elimina el signo menos. En el signo más la igualdad entera y la factorización única imponen el vector cero. Las traslaciones de fases no alteran la cancelación.

El peso es un polinomio trigonométrico de grado B, de integral $\binom{2B}B/4^B\ge1/(2B+1)$. Para cobrar un fallo se reduce sólo su propio grado a la mitad, quedando en la comparación una potencia de coseno con exponente al menos B. Se puede promediar exactamente el producto resultante y se pierde un solo factor $2B+1$ por fallo al dividir, antes de unir los sucesos. La exponencial en $U^3$ cubre el coste. Un entero hasta M usa a lo sumo $\log_2 M$ primos contando repeticiones, por lo que la desigualdad triangular en el círculo basta para la precisión solicitada.

En la segunda parte no se presupone uniformidad de la imagen del carácter. El promedio de arcos es sobre sus comienzos. La malla desplazada de J puntos siempre alcanza el intervalo cerrado de longitud $1/J$ indicado. Por (1) la suma parcial en j términos es al menos $2^j-1$ y los términos posteriores al de índice $j+1$ duplican estrictamente la suma. Se sigue el intervalo para $v_{j+1}$ y se puede levantar la fase dentro del arco porque el margen inferior resultante es al menos $1/J$ y el extremo superior queda por debajo de $(L+6)/J$. La simetría hace legítimo usar los residuos absolutos módulo el máximo. En §3, $(1-\delta/8)(1+\delta/2)>1$ para $0<\delta<1$ y el intervalo primo asegura $\lfloor\log_2p\rfloor=d$.

Con las mismas cuentas se puede tomar
$$
 J=\left\lfloor\frac{U-12\log_2U}{1+\epsilon}\right\rfloor,\qquad
 L=\lfloor\epsilon J-7\rfloor.
$$
Para $0<\epsilon<1/4$ y $\epsilon U\to\infty$ se mantiene $J\asymp U$, $M\ll2^U/U^{12}$ y $BM\log M=o(\log p)$ con el B original. El margen sigue siendo estricto. Para $\epsilon$ fija se pierde de esta manera $(\epsilon/(1+\epsilon)-o(1))U$. En la aplicación a cardinal exacto mantengo $\delta$ fija como en la nota.

## Dos criterios a la vez

§4 se sostiene con J,L originales. Con $D=\lfloor\log_2p\rfloor$ y $a\ge D-J+1$, el impar w queda estrictamente por debajo de $2^J$ y la fase acumulada de sus primos impares tiene error $<J\eta$. La parte par admite el mismo coste tras anclar la malla en la primera posición, pues sólo se aproximan los incrementos siguientes. La franja recortada en $2/J$ por ambas puntas contiene al menos $J\epsilon/2-5$ posiciones, cada una de las cuales prohíbe íntegramente la correspondiente valoración. Se parte de $D+1$ posiciones posibles y se eliminan estrictamente más de $L+1$. Los promedios de los dos arcos se hacen por separado y luego se unen los dos conjuntos de excluidos, sin suponer independencia de caracteres.

## Dos coordenadas

Leí [dos](963/dos.md) §§1–5 contra [Davis, §2](https://itsdavis.com/solved-conjectures/results/erdos-963-dissociated-subsets/dense/). Allí m vale 32 y se exige en vectores $|Z_l|\ge c X2^{-l}$. La regla de redondeo y la eliminación por el nivel mayor son las mismas. Si el presupuesto nominal es exactamente uno, los errores reales suman estrictamente menos que uno por la desigualdad de (1). La versión cíclica nueva se restringe a p primo.

El recuento de cuerdas de §2 conserva el coeficiente uno del área. El vector mínimo tiene ambas entradas no nulas módulo p y es primitivo en la red por minimalidad, por lo que la separación transversal es la indicada. En §3 el coste para la pérdida de media se estima por $O(pR+p\sqrt R)$ dentro de la suma antes del factor $n/(p-1)^2$, pues la suma de $1/\sigma_r$ hasta $1/\sqrt R$ es $O(p/\sqrt R)$. Tras doblar las fases el determinante de los dos vectores en cada coordenada tiene módulo a lo sumo $2R\sqrt p\,s_r<p$, y el vector primitivo común tiene primera entrada invertible módulo p. Esto permite comparar los dos multiplicadores enteros por la razón $m'$. Los extremos estrictos de (4) no se omiten. Por cada banda $T\le s_r<2T$ hay $O(T^2)$ valores, coste $O(\sqrt p T)$ para la primera suma y $O(p)$ para la segunda. Las bandas restantes para esta última son $O(\log(2R))$ incluso si se solapan los dos rangos. Al expandir (3) los dos errores son $O(nR^3/p+nR^2\log(2R)/p)$, absorbibles con $n\ge cp$. El principal difiere de $\mu^2$ en $O(\mu^2/p)$.

Con una coordenada el impar w se produce restando un múltiplo impar de p y se acota por $p2^{l-h}<2^{J+L+1}$. La segunda franja de dilataciones §4 basta. Las fases posibles quedan cerca de los centros con signo negativo, que siguen formando una malla al invertir la orientación. No se necesita controlar una potencia larga en el carácter. Con dos coordenadas vectores, §5, las fases dobladas de dos vectores proporcionales pierden la congruencia entera sólo cuando $s'$ deja de ser pequeño. En el rango excluido, los dos enteros restados a las fases son de la forma $(u b,v b)$ con b entero para cada coordenada por coprimalidad. En consecuencia se retira al menos el vector de coeficiente mayor. El recuento por cocientes permite ambos signos y la suma en bandas hasta R y desde $\sqrt n/(4R)$ cuesta $O(n\log(2R))$ aun si se solapan. El último término de la varianza es $O(R^2\log(2R))$, menor en orden que $R^3=\mu^2/R$. No encuentro error en las cinco secciones.

## Variante variable con una forma

Dos §6 también pasa. Tras extraer el factor común $2^{d+1}$ de la fase doblada se resta un entero impar. En una pareja de niveles consecutivos comenzando en par, $(w_l,w_{l+1})$ tiene paridades distintas, por lo que el determinante con los dos impares no puede anularse. Ambos pesos son menores que $2^{d-l+1}$, suficiente para el factor 4. La suma de los presupuestos es a lo sumo dos. Si $h\le d/2$ ya vale la conclusión, y en otro caso hay $\gg d$ parejas, lo que da la pérdida logarítmica. Se requieren conjuntos variables como en la formulación.

En la variante simplificada por impares anidados se dobla sólo la segunda elección para cada pareja, tras sacar $2^{l+1}$ de la fase. Se preservan las cotas de tamaño y la imparidad del determinante. La altura indicada se lee para $l<d$.
