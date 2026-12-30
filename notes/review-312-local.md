# 312 · Control independiente de la estimación local del tensor

30 de diciembre UTC. Lectura de [potencias](312/potencias.md) §§1–5, versión con pérdidas polilogarítmicas. Sin defecto invalidante.

1. En el primer paso que alcance la dimensión acumulada $n/6$, el espacio generado aún tiene dimensión a lo sumo $n/3$ y las etiquetas borradas fueron distintas. Si nunca se alcanza, el número final de etiquetas borradas también cabe en el cupo aplicando la hipótesis al espacio generado.
2. La dimensión de las evaluaciones cuadráticas es la del espacio generado por las columnas de productos, que coincide con el rango de las filas tensoriales. El minimizador U existe porque sólo se comparan pares de dimensiones enteras acotadas. Las evaluaciones que anula todo U tienen rango a lo sumo la codimensión dentro de V. En el incremento de UVZ el mapa $b\mapsto zb$ desde UV al cociente por UVY anula todo $U'V$, incluso si z tiene ceros. Tras elegir una función u de U que no se anule en las etiquetas conservadas, el rango de $uV^k$ antes de retirar etiquetas domina la dimensión restringida de $V^k$. Esto permite aplicar (1) en su dominio original en las k iteraciones.
3. El determinante disminuye por el factor positivo $1-b_j$ y los valores propios quedan entre $n^{-100}$ y $n^{10}$ incluso tras borrar. Por ello se retiran a lo sumo $110N/1000$ etiquetas. Las filas restantes exceden el máximo permitido en dimensión $n/3$. Si la mitad de los valores propios positivos de la submatriz de r filas independientes fuesen menores que $n^{-50}$, el producto sería menor que uno. La monotonía al sumar matrices semidefinidas se aplica valor a valor. Se recupera la traza y de ahí la cantidad de centros.
4. Por simetría, cada j figura en a lo sumo $1000l(N/n)\sigma^{-2}$ de los conjuntos $E_i$. Los dos descartes en (3) cuestan $o(N/l)$ cada uno. El vector de la fila elevada al cuadrado pertenece al espacio proyectado porque el centro está fijo. La cola de su norma cuadrática queda acotada por $\tau^2$ veces la norma cuadrática de la fila original. De aquí $|F_i|\gg N/(nl^{A+7})$.
5. Para el operador de restricción, las imágenes de los dos grupos de vectores singulares son ortogonales sobre E. Como también lo eran antes de restringir, ocurre lo mismo en su complemento. Esto justifica la estimación del error de Frobenius sin suponer que cada columna sea un vector singular. Al deshacer los factores sobre F sólo se multiplica la cota por $\tau^{1-k}$. Hay $r'$ filas independientes por la primera poda y su producto de valores singulares no puede estar por debajo de uno.

## Mayor margen de parámetros

El lema admite reemplazar cada pérdida $l^A$ de su enunciado por $n^{1/50}$. Se conserva $l=\log n$ en la poda del determinante y en las holguras logarítmicas de (3). En la poda inicial se reemplaza el umbral por $6rn^{0.02}$. Tomar
$$
 K=12n^{0.02},\quad k=21,\quad
 \sigma=n^{-0.235},\quad \tau=n^{-0.012}.
$$
En (3) exigir $p_{2i}\le n^{1.02}l^3/N$ y suma sobre $E_i$ a lo sumo $n^{0.91}$. La dimensión de $V^k$ queda en $O(n^{1.42})$, de modo que la suma media sobre E es $O(l n^{0.42+0.47})$, suficiente. La cola de cuarta potencia es $O(n^{-0.024}lN/n)=o(N/(n^{1.02}l^3))$. Entonces
$$
 |F_i|\gg n^{0.96}/l^7>n^{0.95}.
$$
Con $r'=\lfloor n^{0.925}\rfloor$ se cumple $6r'n^{0.02}<n^{0.95}$ eventualmente. El error después de quitar los factores es a lo sumo $2n^{4.01-20(0.235-0.012)}\le n^{-0.4}$ para n grande. Los primeros $4n^{0.91}$ valores singulares de la matriz de filas independientes cuestan a lo sumo $n^4$ cada uno y los restantes a lo sumo $n^{-0.4}$. El producto sigue siendo menor que uno.

## Aplicación a quintos §§1–3

Comprobé los parámetros de [quintos](312/quintos.md) contra [la compresión de Davis](https://itsdavis.com/solved-conjectures/results/erdos-312-unit-fractions/frequency-count/) y su [cota en la sección 4 de prime spectrum](https://itsdavis.com/solved-conjectures/results/erdos-312-unit-fractions/prime-spectrum/). Se usan como resultados externos, sin verificar de nuevo la prueba de Fourier. En particular el recuento global $O(D^2)$ está en la segunda fuente, para los primos $\ge x^{7/4}$ a partir de sus tres primeras secciones, y los menores se cuentan trivialmente. La fórmula (2) de [heavy primes](https://itsdavis.com/solved-conjectures/results/erdos-312-unit-fractions/heavy-primes/) sólo cubre umbrales logarítmicos desde $16\log x$, de modo que el enlace a prime spectrum es importante.

Para $\lambda\in[L^{-1/2},1]$ y $C_0\ge1$ fijo se tiene uniformemente $D^2/L\le T\le 2C_0D^2$, $\log T\sim2L$. Los dos extremos descartados en §2 cuestan $o(1)$ incluso con este T mínimo. Así el $U_d$ elegido está por encima de un múltiplo absoluto de $1/D$, suficiente para independizar $C_3$ de $C_0$. La masa $\lambda$ se intercambia entre dos coordenadas, distribuyendo lo que resta entre todas las demás, sin exigir que ningún primo alcance su capacidad completa. La condición del tensor $P/R^2\gg C_0$ y la de subespacios se satisfacen simultáneamente. Como $D/L^3\ll n\ll D$, $R\ll D\sqrt L$, $N=T$ y $b\ll x$, las hipótesis de potencias con $A=20$ tienen holgura. La integral para la masa es $O(D^2/\sqrt L)$ sumando los dos tramos, de donde $K\ll x^2/L^{5/2}$ y el exponente declarado. Sin objeción a la aplicación con las entradas especificadas.

## Adenda al promedio de parejas

[Quintos §4](312/quintos.md) y la referencia ajustada pasan. Hay etiquetas suficientes para las $2s+1$ posiciones pues $s\le L$. La masa residual tras las parejas queda en $[0,\lambda)$, y $s\lambda\ge1/2$ contradice la cota del promedio con el radio propuesto si las s distancias lo superan. Una colección maximal elimina sólo $O(L)$ puntos. Para verificar la dimensión se usa toda la familia y la desigualdad $P^{2/3}>R_0$, no la de los cuadrados. Se imponen cotas superiores a las subfamilias heredadas en la misma dimensión y el rango cuadrático se acota tomando sólo las etiquetas conservadas. Se tiene $P/R_1^2\gg C_0$ y el rango queda acotado por $O(x)$. La integral desde $1/L$ paga $(\log L)/L$ y $\log K\ll L$ basta para invertir $L^3/\log L$, de modo que (4) se sigue con la raíz de $\log\log K$.

## Adenda de correspondencia formal

[P312Powers](../lean/Erdos/P312Powers.lean) frente a [potencias §2](312/potencias.md) y [alcance](312/lean.md), por lectura del texto compilado por el autor. Los seis teoremas concuerdan. El núcleo restringido coincide antes y después de pasar al solapamiento, así que la cuenta por incrementos también vale con divisores de cero. El espacio de solapamiento se transporta por inclusión, suficiente en el sentido requerido para la penalización. La condición Minimal usa sólo subespacios de U, y select toma el mínimo entre todos los de V. Las restas naturales son de dimensiones comparables y no recortan el coste. powers incluye k cero. El entero redondeado hacia arriba conserva la pérdida de dimensión y su logaritmo sigue siendo $\le (A+1)\log\log n$ para n grande en el régimen de la nota. La elección de función que no se anula es posterior y usa el cuerpo real. No se formaliza para cuerpos finitos. Sin objeción.

## Adenda a quintos §6

El ejemplo de diámetros se sostiene. Sumando la progresión geométrica hay a lo sumo $2D^2$ etiquetas, menos que $q^5$ para q grande. Para dos polinomios distintos el solapamiento se limita por las cuatro raíces posibles de la diferencia y, en una escala fija, $(2-8/q)D^2/\lambda\ge D^2/\lambda$ si $q\ge8$. El presupuesto de masa da $\sum b_i^2/\lambda_i\le1$ y la suma cruzada cuesta como máximo $4L/q$ en unidades de $D^2$. Por convexidad no se pierde esta cota para promedios. La cota inferior de varianza vale para el mejor centro en cada escala por separado, que favorece cualquier elección de ancla global. Cada escala aporta al menos un múltiplo fijo de $D^4/L$ incluso tras tomar partes enteras y hay orden $\log L$ de ellas. La conclusión se limita al modelo de diámetros sin las hipótesis aritméticas y de volumen.
