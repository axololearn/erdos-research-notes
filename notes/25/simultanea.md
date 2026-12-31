# Comprimir varias uniones y medir su intersección

31 de diciembre UTC. [Antecedentes](frontera.md). Se puede comparar el solapamiento de uniones de clases con testigos en **muestras independientes** de múltiplos. La comparación usa primos suficientemente grandes para dar un residuo distinto a cada familia. Incluye módulos con potencias arbitrarias. No presupone que se use una sola clase por módulo.

## 1. Una cota sin término de error

Dados s sistemas de clases con uniones $U_i$ en $\widehat{\mathbb Z}$, sean $D_i$ sus listas de módulos. Suponer $p\ge s$ para todo primo que divide algún módulo. Sean $Y_1,\ldots,Y_s$ copias independientes del vector de órdenes de Haar. Entonces
$$
 \mu\left(\bigcap_{i=1}^s U_i\right)\ \ge\
 \Pr\{\exists q_i\in D_i:\ q_i\mid Y_i\text{ para todos los i y }
         \gcd(q_i,q_j)=1\text{ para todos los }i\ne j\}.              \tag{1}
$$
Si los primos son mayores que h y $\alpha_i=\Pr(\exists q\in D_i:q\mid Y_i)$, se sigue
$$
       \mu\left(\bigcap U_i\right)\ \ge\
            \prod_i\alpha_i-\binom{s}2\sum_{p>h}p^{-2}.               \tag{2}
$$
En efecto, salvo que algún primo esté activo en dos muestras, se pueden elegir los testigos independientemente. También se puede sumar el error de cada pareja sólo sobre los primos que aparecen en sus dos listas, multiplicando por el producto de los $\alpha_\ell$ con $\ell$ ajeno a esa pareja, por independencia de las otras muestras. Si todos los módulos tienen un factor primo común las clases podrían ser disjuntas, de modo que no se puede en general prescindir del requisito de coprimalidad en (1) y usar directamente el producto sin error.

## 2. Dos operaciones por primo

Basta tratar sistemas finitos por continuidad creciente. En un primo p reemplazar dentro de cada sistema i todos los restos de las potencias de p por $i-1$ a la precisión correspondiente, dejando iguales todas las demás coordenadas. Para ver que la intersección no aumenta fijar las otras coordenadas compartidas. Si en algún sistema ninguna clase es posible ya, ambos tamaños son cero. Los sistemas que se pueden satisfacer sin usar p dan la fibra entera. Cuando dos o más necesitan p, al reemplazar queda intersección vacía porque los nuevos restos módulo p son distintos. Si lo necesita sólo uno, se pasa de una unión de bolas a bolas anidadas y la mayor determina el nuevo tamaño. Esto prueba el descenso. Repetir en todos los primos.

En el sistema nuevo, los órdenes de $z-(i-1)$ en el primo p satisfacen la ley geométrica habitual en cada i por separado. A lo sumo uno de ellos es positivo. Como resultado cualquier elección simultánea de testigos es automáticamente coprima por parejas. Estos vectores de s órdenes son independientes entre primos.

Conservar explícitamente la condición de coprimalidad y cambiar, un primo cada vez, su vector de s órdenes por s órdenes independientes. Este cambio tampoco aumenta la probabilidad. Para verlo condicionar en todos los demás vectores y probar todas las listas coprimas de testigos permitidas por esas coordenadas. Una que no pida el primo p da éxito seguro, y la ausencia de listas da fallo seguro. En el resto cada lista pide que un solo orden i alcance un umbral positivo. Para cada i con peticiones tomar el umbral mínimo $e_i$. Con la ley exclusiva los éxitos son disjuntos, de probabilidad total $\sum_i p^{-e_i}$. Con órdenes independientes la unión tiene probabilidad a lo sumo esa suma. Tras todos los cambios hemos llegado al lado derecho de (1).

## 3. Aplicación a secciones

Fijar las coordenadas hasta h de s maneras arbitrarias $x_i$, con $h\ge s$. En cada sección del suceso U, conservar las clases compatibles con $x_i$ y quitar de sus módulos todas las potencias de primos hasta h. El resultado sobre los primos restantes cumple (1). Si las s secciones no admiten simultáneamente ningún vector común de coordenadas altas, en particular
$$
       \prod_i\alpha_i\le \binom{s}2\sum_{p>h}p^{-2},
$$
con las medidas de múltiplos de esas listas residuales. Para s fijo y h creciente, unas secciones de medidas comprimidas separadas de cero no pueden ser disjuntas conjuntamente. La estimación permite comparar secciones en la alternativa de trayectorias de [transporte](transporte.md). Allí se admiten probabilidades que decaen y la existencia de un punto de intersección no constituye una contradicción.
## 4. Error dependiente de las densidades

Para dos listas hay otra estimación. Sea P el menor primo que aparece en **ambas**. Si no lo hay, usar $P=\infty$ e interpretar el coeficiente como cero. Entonces
$$
 \mu(U_1\cap U_2)\ge \alpha_1\alpha_2-
       \frac{\sqrt{\alpha_1(1-\alpha_1)\alpha_2(1-\alpha_2)}}{P-1}.       \tag{3}
$$
Este error es a menudo menor que el de (2). En particular, para una intersección vacía se recupera $\alpha_1\alpha_2\le P^{-2}$, pues $(1-\alpha_1)(1-\alpha_2)\le(1-\sqrt{\alpha_1\alpha_2})^2$. Esta última consecuencia también se obtiene del teorema de [Suda, Tanaka y Tokushige](https://arxiv.org/abs/1504.00135) para familias que se cortan, al proyectar los soportes en los primos comunes.

Más generalmente, en la ley exclusiva del §2 escribir $b_j$ para la probabilidad de satisfacer las j primeras familias. Sea $P_j$ el menor primo de la lista j que aparece en alguna de las anteriores. Para $2\le j\le s$,
$$
 |b_j-b_{j-1}\alpha_j|
   \le \sqrt{\frac{j-1}{(P_j-1)(P_j-j+1)}}
        \sqrt{b_{j-1}(1-b_{j-1})\alpha_j(1-\alpha_j)}.             \tag{4}
$$
Cuando no hay tal primo hay independencia. Basta probarlo para listas finitas y aplicar continuidad creciente. En cada primo compartido p mirar de un lado el orden j y del otro el vector de los primeros $j-1$ órdenes. Los indicadores de actividad, esto es orden positivo en el primer lado o algún orden positivo en el segundo, tienen medias $1/p,(j-1)/p$ y producto nulo. Condicionando a sus dos valores, los datos de cada lado se generan por separado, con ley que depende sólo de su propio indicador. Por tanto las funciones centradas de varianza uno de estos dos indicadores dan toda la correlación no nula entre las partes centradas en p. Su producto tiene esperanza
$$
           -\sqrt{(j-1)/((p-1)(p-j+1))}.
$$
Tomar los órdenes truncados a la precisión que se pide, conservando al menos el indicador de actividad en los j órdenes del primo compartido, aunque alguno se ignore al evaluar su lista. En cada lado completar la constante uno y dicha función de actividad, si existe en ambos lados, a bases ortonormales locales. Al tomar productos de bases, dos términos no constantes sólo se pueden correlacionar si usan los mismos primos y en ellos únicamente las actividades estandarizadas. Cada coeficiente diagonal resultante tiene módulo a lo sumo el del primo compartido más pequeño. Cauchy aplicado a las dos expansiones centradas da (4). Como $b_s\le\mu(\bigcap_i U_i)$ por la primera operación del §2, se obtiene en particular (3).
La [revisión](../review-25-simultanea.md) sugirió una consecuencia para más listas. Si $\beta_j$ es el primer radical de (4), entonces
$$
  \sqrt{b_j}\ge \sqrt{b_{j-1}\alpha_j}-\beta_j .
$$
En efecto, escribir $u=\sqrt{b_{j-1}\alpha_j}$. Basta considerar $u\ge\beta_j$, y en ese caso $b_j\ge u^2-\beta_j u\ge (u-\beta_j)^2$. Por inducción,
$$
  \sqrt{b_s}\ge\sqrt{\prod_i\alpha_i}-
        \sum_{j=2}^s\beta_j\prod_{i>j}\sqrt{\alpha_i}.
$$
Si la intersección es vacía y P es el menor primo compartido por alguna pareja resulta $\prod_i\alpha_i\ll_s P^{-2}$.

## 5. Comprobación finita

[Programa](../../experiments/25/copiers.py) y [salida](../../experiments/25/copiers.txt). Para dos sistemas con módulos elegidos de 2, 3, 4 y 6 y tres sistemas con módulos elegidos de 3, 5 y 15 se recorren todas las elecciones de una o ninguna clase. Para cada multiconjunto de listas se comprueba que el primer cambio del §2 alcanza el mínimo de la intersección y que se cumple (1) por recuento directo en los períodos completos. En 21 de los 136 multiconjuntos del primer ensayo la desigualdad (1) sigue siendo estricta en el mínimo.
