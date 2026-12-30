# Muchos multiplicadores admisibles y un exponente exacto

30 diciembre UTC. Complemento de [matrices](matrices.md). Se puede conceder libertad total de selección de los multiplicadores dentro de un intervalo corto manteniendo la exclusión de $K_{2,3}$. La independencia óptima de este modelo tiene exponente $3/4$ en el orden del grafo, muy lejos del $1/2$ buscado.

## 1. Filas sin relaciones cortas

Sea Q primo tendiendo a infinito y M entero positivo $Q^{o(1)}$. Escribir $H=M^2$. Existe un conjunto B de $Q^{1-o(1)}$ elementos no nulos de $\mathbf F_Q$ sin relación lineal no trivial entre dos o tres elementos distintos con coeficientes enteros de módulo a lo sumo H.

En efecto, tomar los enteros desde $A=\lfloor Q/(8H)\rfloor$ hasta $A+N-1$ con $N=\lfloor A/(8H)\rfloor$. Toda relación modular entre ellos con dichos coeficientes es una igualdad ordinaria por la cota $3H(A+N)<Q$. La suma de coeficientes es cero por $3HN<A$. Aplicar ahora la esfera de Behrend a los desplazamientos desde A. Poner
$$
 d=\left\lfloor\sqrt{\log N/\log(10H)}\right\rfloor,\qquad
 R=\lfloor N^{1/d}\rfloor.
$$
Usar d cifras en base R de 0 a $\lfloor R/(6H)\rfloor$, con la suma de cuadrados de cifras fijada en el valor más frecuente. Se obtienen al menos
$$
    \frac{(R/(6H))^d}{1+dR^2}=Q^{1-o(1)}
$$
posibilidades, pues $d\to\infty$, $d\log(10H)=o(\log Q)$ y $R\ge N^{1/d}/2$. Una igualdad se lee cifra por cifra por reducción módulo R. Con dos coeficientes no nulos exigiría cifras idénticas. Con tres, un vector sería combinación convexa estricta de otros dos distintos sobre su misma esfera. Ambas cosas son imposibles.

## 2. Elegir por pareja

Tomar $I=\{v^{-1}:v\in B\}$. Para **cualquier** elección simétrica de enteros $1\le a_{ij}\le M$ en $I^2$, tomar vértices $(i,x)\in I\times\mathbf F_Q$ y unir vértices distintos cuando
$$
                    x+y=a_{ij}ij.                            \tag{1}
$$
No hay $K_{2,3}$. Por [matrices §1](matrices.md) basta probar que, para $i\ne k$ fijados y cualquier c, hay a lo sumo dos índices j con
$$
                  a_{ij}i-a_{kj}k=c/j.
$$
Si c es cero, dividir entre ik da una relación prohibida en B. Si tres índices distintos sirven para el mismo c no nulo, tomar una dependencia entera de las tres filas de dos entradas $(a_{ij},a_{kj})$ con coeficientes de módulo a lo sumo $M^2$. Sirven los menores de orden dos con signos alternados, salvo que se anulen todos, en cuyo caso usar dos filas proporcionales y sus primeras entradas. Aplicando la dependencia a los segundos miembros y dividiendo por c se contradice de nuevo §1.

Para toda elección y todo recorte a $Q^{2-o(1)}$ vértices, [matrices §§2–4](matrices.md) con $W=2$ da independencia al menos $Q^{3/2-o(1)}$.

## 3. Exponente superior

Elegir ahora los multiplicadores uniformes e independientes para los pares no ordenados, incluida la diagonal. Con probabilidad tendiente a uno la independencia no supera $O(Q^{3/2})$. Por tanto el exponente es exacto incluso en todos los recortes anteriores simultáneamente.

Incluir los bucles de (1) en la matriz de adyacencia A. Sea $\chi_s(x)=\exp(2\pi i sx/Q)$. La acción sobre funciones $v_i\chi_s(x)$ pasa a la frecuencia $-s$ por la matriz
$$
               T_s=\left[\chi_s(a_{ij}ij)\right]_{i,j\in I}.
$$
La frecuencia cero da la matriz de unos. Para s no nula la norma euclídea de la esperanza no supera $\sqrt Q$, por ser promedio de restricciones de matrices de Fourier de ese tamaño en norma, ya que $M<Q$.

Para vectores unitarios complejos fijos u y v, la forma $u^*(T_s-\mathbf E T_s)v$ es suma de variables centradas independientes en pares no ordenados. Los multiplicadores complejos de esas variables son $\bar u_i v_j+\bar u_j v_i$ fuera de la diagonal y $\bar u_i v_i$ en ella. La suma de sus módulos cuadrados es a lo sumo dos. Por Hoeffding en ambas partes la probabilidad de exceder t en módulo es a lo sumo $4\exp(-t^2/8)$.

Tomar una red de radio $1/4$ en la esfera unitaria compleja de dimensión $|I|$, con a lo sumo $9^{2|I|}$ puntos por empaquetar bolas disjuntas de radio $1/8$ de un conjunto maximal separado. Con $t=12\sqrt Q$ se puede sumar la probabilidad anterior sobre todas las parejas de red y las $Q-1$ frecuencias no nulas. Da $o(1)$. Aproximar ambos vectores de la norma por la red cuesta a lo sumo la mitad de esa misma norma. Luego $\|T_s\|\le25\sqrt Q$ para toda s no nula con la probabilidad anunciada.

En el ortogonal a las constantes globales se tiene entonces $\|A\|\le25\sqrt Q$ por ortogonalidad de frecuencias y por la acción nula del bloque cero sobre las funciones de media cero de las filas. Para un independiente U la única contribución interna viene de los bucles, así que proyectando sobre las constantes, de valor propio $|I|$,
$$
          |U|\ge\mathbf1_U^* A\mathbf1_U
                \ge |U|^2/Q-25\sqrt Q |U|.
$$
Esto prueba lo afirmado. La cota superior de exponente también se obtiene con la elección determinista constante por la misma matriz de Fourier sin concentración.
