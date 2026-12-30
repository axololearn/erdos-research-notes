# Los cocientes de las permutaciones tampoco pueden casi coincidir con frecuencia cúbica

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Se refuerza [acciones §2](acciones.md) pasando de igualdad a proximidad en la distancia de Hamming. Se usa el [lema de escala vacía](escala.md).

## 1. Resultado

En una matriz propia del 810 con a lo sumo n filas, n columnas y n colores y sin colisión en esquinas opuestas de un rectángulo lleno, interpretar la relación de ternas en uno cualquiera de los seis órdenes como índices i, entradas u y salidas v. Completar por etiquetas sin uso hasta identificar entradas y salidas con $[n]$. Sean $p_i$ permutaciones arbitrarias de $[n]$ y sea I el conjunto de índices para los que al menos $\eta n$ ternas de la relación satisfacen $v=p_i(u)$, con $\eta>0$ fijo. Con
$$
        D(p,q)=\frac{|\{x\in[n]:p(x)\ne q(x)\}|}{n}
$$
y cualquier sucesión $\epsilon_n\to0$ se tiene uniformemente
$$
  |\{(i,j,k,l)\in I^4:
       D(p_i^{-1}p_j,p_k^{-1}p_l)\le\epsilon_n\}|=o(n^3).            \tag{1}
$$
No se exige una acción preconcebida ni que las permutaciones extiendan toda su lista de ternas. Esta cota no controla la cantidad de coincidencias en una fracción fija pequeña de los puntos.

Sea falso para una sucesión. Cada bola de radio $\eta/2$ contiene a lo sumo $2/\eta$ términos de la lista de los $p_i$, pues en la gráfica de su centro cada uno acierta al menos $\eta n/2$ ternas en entradas diferentes de las usadas por los demás, por unicidad del índice dada la entrada y la salida. Aplicar [escala §§1–5](escala.md) con esa lista y la distancia biinvariante D. Quedan $\gg n$ índices con $p_i\in Tg$ que dan clases distintas al dividir por g a la derecha. Cambiar los nombres de las entradas de u a $g(u)$ y las permutaciones de $p_i$ a $p_i g^{-1}$. Así podemos suponer $p_i\in T$. Conservar sólo los aciertos de esos índices. Hay $\gg n^2$ ternas.

## 2. Elevar las etiquetas en una base común

Usaremos la notación de [escala §5](escala.md). Escribir $U=[T]$, $Q=U^2$, $P_i=[p_i]\in U$, con los $P_i$ distintos. Para cada clase de Q fijar una permutación representante en $T^2$. Se quiere asignar etiquetas también a las entradas y salidas, sin alterar la lectura de las ternas.

Considerar los pasos
$$
                 (j,u,o),\quad(i,u,v)
$$
formados por dos aciertos de la misma entrada. Hay $\gg n^3$ por Cauchy sobre los grados de las entradas. Para cada paso usar las dos clases
$$
                   s=P_j^{-1},\qquad t=P_i P_j^{-1}.
$$
La permutación $p_j^{-1}$ envía o a u, y $p_i p_j^{-1}$ envía o a v. Exigir que el representante fijado de t también envíe o a v. Para cada par i,j se pierden a lo sumo $rn$ pasos, pues el representante dista a lo sumo r del producto real y cada o determina a lo sumo un paso para esos índices. Como $r\to0$, se pierden $o(n^3)$ pasos. Alguna base o conserva $\gg n^2$ pasos.

Con esa base, una entrada u determina j por la propiedad de que dos posiciones fijan la tercera. La clase s distingue esas entradas porque cada j tiene una única preimagen de o. Cada t identifica una sola salida v por evaluación del representante en o. Para dejar una sola etiqueta t por salida, descartar primero las salidas que usan más de K etiquetas. Son $O(n/K)$ al haber $O(n)$ etiquetas y cada salida participa en a lo sumo n de los pasos de la base, pues para cada u hay a lo sumo un índice i. Tomando K constante suficientemente grande quedan $\gg n^2$ pasos. Conservar en cada salida una etiqueta de frecuencia máxima. Siguen quedando $\gg n^2$ ternas, con etiquetas $s_u,t_v$ inyectivas cada una en su parte y
$$
                             P_i s_u t_v^{-1}=1.                      \tag{2}
$$
Este paso evita presuponer que los representantes de permutaciones próximas coinciden en un punto o fijado de antemano.

## 3. Extraer el cuadrado en un grupo local

Las etiquetas en (2) están en Q. Se pueden rotar los factores en el producto que da la identidad, o invertirlo invirtiendo cada factor y su orden, porque todos los productos de hasta 200 factores de Q están definidos sin ambigüedad. Con el orden fila, columna, color se obtiene así, en una matriz de $\gg n^2$ casillas,
$$
                         x^{-1} y=z ,
$$
donde las etiquetas x,y,z están en Q y son inyectivas en su propia clase. En particular el conjunto $E\subset Q\times Q$ de las parejas de etiquetas de fila y columna tiene tamaño $\gg n^2$, y la igualdad de productos en E implica igualdad del color original.

Para entender las direcciones disponibles en el caso local aplicar [Breuillard, Green y Tao, teorema 2.10 y definición 2.9](https://arxiv.org/pdf/1110.5008#page=13). Como en [productos §3](productos.md), para todo m fijo y n suficientemente grande se obtienen $2^m$ elementos distintos $w_S\in Q^4$, indexados por subconjuntos de $[m]$, con $w_\varnothing=1$ y
$$
              w_R w_S=w_{R\cup S}\qquad(R\cap S=\varnothing).
$$
En efecto la nilprogresión de clases tiene tamaño comparable con n, rango y constante de forma normal acotados. Si el subgrupo genuino H es grande se trabaja en un subgrupo abeliano de H. Si es pequeño, en el cociente local se usa un generador de parámetro grande, con potencias distintas de 0 a $2^m-1$ y productos definidos para cualquier suma en ese intervalo por las definiciones de progresión y de producto bien definido. Levantarlo a un elemento w del entorno W del cociente, en la notación de la definición 2.9. Cuando dos clases del cociente admiten producto, hay dos representantes con producto en W por la construcción del [lema B.12](https://arxiv.org/pdf/1110.5008#page=83). Cambiar de representantes introduce factores de H. Como $WH=HW=W$, W normaliza H y $W^6$ está definido dentro del entorno de normalización, todos los representantes dan producto en W de la misma clase. Así por inducción las potencias de w hasta el límite considerado están definidas, con cualquier asociación. En detalle, para una potencia de grado b, cualquier corte en dos potencias positivas más cortas ya definidas da producto en W por la propiedad del cociente. Los resultados de cortes consecutivos son iguales por asociatividad local con los tres factores de grados $j,1,b-j-1$. Todas esas potencias están en la preimagen de la progresión, por tanto en $Q^4$. Los índices de sus exponentes se codifican en binario por S.

Para cada palabra de m pares de bits, con S y T sus conjuntos de unos respectivos, formar casillas $(w_S a,w_T b)$ con bases en $Q^5\times Q^5$. Para cada palabra hay al menos $|E|$ bases que dan casillas de E, despejando $a=w_S^{-1}x$, $b=w_T^{-1}y$. Los productos usados pertenecen a la zona de asociatividad de Q. Puesto que $|Q^5|=O(n)$, la fracción media de palabras por base es positiva con cota independiente de m. Para m suficientemente grande, [Hales–Jewett de densidad](https://arxiv.org/abs/0910.3926) da una línea de tales palabras para una base. Si I es ahora su conjunto no vacío de posiciones variables, las cuatro casillas son
$$
                  (x,y),\quad (w_I x,y),\quad
                        (x,w_I y),\quad (w_I x,w_I y).
$$
La cancelación y el producto del inverso por el directo sólo usan un número acotado de factores de Q, muy inferior a 200. Las esquinas primera y última tienen el mismo producto. El rectángulo es no degenerado porque $w_I\ne1$, lo que contradice la propiedad de la matriz y prueba (1).
