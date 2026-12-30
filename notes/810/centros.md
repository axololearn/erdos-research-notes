# Emparejamientos inducidos en los extremos de caminos de un mismo color

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Usar la [notación de paletas](paletas.md) para una matriz propia A de orden n. Pedir ahora que cada rectángulo lleno tenga sus cuatro colores distintos. Escribir $e=\rho n^2$ para su número de entradas y
$$
 D=\sum_c\|M_c A^\top-A^\top M_c\|_F^2=\gamma n^3.
$$
Una identificación fija cualquiera hace de cada entrada un arco. No se requiere una cota de la paleta total en la demostración.

## 1. Cotas uniformes en la identificación

* Para $\rho\ge2/5+\epsilon$ con $\epsilon>0$ fijo, $D=\Omega_\epsilon(n^2\log n)$.
* Para $\rho\ge (1-\lambda/\log_2 n)/2$ con $0\le\lambda<1$ fijo, $D=\Omega_\lambda(n^3/(\log n)^2)$.

Se usa respectivamente [Fox, Huang y Sudakov, teorema 1.4](https://arxiv.org/pdf/1512.07852) y [Song, teorema 2.3](https://hexagonmath.org/pdf/2612.06547v1). En el segundo caso la dependencia es de un preprint. Para matrices con a lo sumo n colores y densidad positiva fija, [Davis](https://itsdavis.com/solved-conjectures/results/erdos-810-typical-latin/commutation/) exige $n^2\exp(c_\epsilon\log^* n)$ sin umbral de dos quintos. No se excluyen matrices densas con grandes discrepancias.

## 2. Centros con muchas continuaciones

Fijar $\delta>0$, $\rho\ge\delta$ y $\sqrt\gamma\le\delta/8$. Sea $r_y=|O_y\cap I_y|$ el número de caminos de dos aristas del mismo color con centro y, admitiendo coincidencias de índices. Existe un conjunto S de centros con $s=|S|\ge\delta n/4$ tal que
$$
          \frac1s\sum_{y\in S}r_y\ge (\rho-14\sqrt\gamma/\delta)n.       \tag{1}
$$

En [paletas §3](paletas.md) usar ahora $\theta=\delta/4$ para la poda por grado y borrar al comienzo los arcos con suma de las dos distancias de paleta mayor que $\sqrt\gamma n$. Por (3) de esa nota son a lo sumo $2\sqrt\gamma n^2$, lo que vale también si $D=0$. Conservar como S los vértices supervivientes y como B sus componentes, sin el paso final de seleccionar una paleta. La poda por grado cuesta a lo sumo $2\theta n(n-s)$ arcos. Llamar R al número total de arcos retirados. Quedan al menos $\delta n^2/4$ arcos, así que $s\ge\delta n/4$. Dentro de cada componente la suma de distancias de las dos paletas originales entre cualquier par es a lo sumo $3\sqrt\gamma n/\theta$ por el argumento de caminos de la misma nota.

Usar los vectores de incidencia $o_i,b_i$ de las paletas originales de salida y entrada, respectivamente. Denotar con barra sus promedios en B. Sea $h_B$ el número de arcos originales con exactamente un extremo en B. La suma de $o_i-b_i$ en B cancela todos los arcos internos, por lo que $|B|\,\|\bar o-\bar b\|_1\le h_B$. Por la desigualdad triangular y la media de distancias dentro de B,
$$
 \sum_{i\in B}|O_i\triangle I_i|
       \le 3|B|\sqrt\gamma n/\theta+h_B .
$$
Además $\sum_{i\in B}(|O_i|+|I_i|)$ es el doble de las aristas internas de B más $h_B$. Al restar se cancelan los términos de borde, incluso si un arco retirado une dos componentes supervivientes. Sumando,
$$
 \sum_{i\in S}r_i\ge e-R-3s\sqrt\gamma n/(2\theta)
   \ge s\rho n-2\sqrt\gamma n^2-3s\sqrt\gamma n/(2\theta),
$$
usando $2\theta\le\rho$ en la última desigualdad. Esto da (1).

## 3. El coste de un camino alternativo

Para cada y formar el emparejamiento $E_y$ de pares $(x,z)$ en dos copias distintas de los n índices, por cada $x\to y\to z$ de un mismo color c. La propiedad de coloración propia garantiza que no se repite un extremo en una copia fija y que hay $r_y$ aristas. Considerar las incidencias
$$
    (y,x,z,w),\qquad (x,z)\in E_y,\quad w\ne y,\quad
                         A(x,w)A(w,z)=1 .
$$
Su número es a lo sumo D. En efecto $(M_c A^\top)(y,w)=A(w,z)=1$. Si $(A^\top M_c)(y,w)=1$, habría $u\to w$ de color c con $A(u,y)=1$. Se tiene $u\ne x$ por $w\ne y$ y la propiedad de fila. El rectángulo de filas x,u y columnas y,w contradice la condición. El color c y la posición $(y,w)$ recuperan x y z por unicidad. Ésta es una versión para coloraciones propias del conteo de rutas alternativas usado en la [prueba de Davis](https://itsdavis.com/solved-conjectures/results/erdos-810-typical-latin/commutation/).

Tomar uniformemente t centros de S sin reemplazo, $1\le t\le s$, con $s\ge2$. Borrar de cada $E_y$ elegido los pares que tengan una incidencia con otro centro w elegido. Los restantes son disjuntos en aristas y cada uno es inducido en la unión. En efecto los extremos de $E_w$ están entre los que entran en w a izquierda y los que salen de w a derecha. Toda arista de otro emparejamiento con ambos extremos ahí se habría borrado. Esto elimina también cualquier duplicado. Por esperanza hay una elección con tamaño medio restante al menos
$$
     (\rho-14\sqrt\gamma/\delta)n
              -\frac{t-1}{s(s-1)}D .                                      \tag{2}
$$
Para este cálculo se carga cada incidencia a su par de centros, cuya probabilidad de elección simultánea es $t(t-1)/(s(s-1))$.

## 4. Conclusiones

Para la primera cota, si hubiese una sucesión con $D=o(n^2\log n)$, tomar $t=\lfloor C n/\log n\rfloor$ con C fijo arbitrariamente grande. La pérdida en (2) sería $o(n)$. Así una fracción fija de los emparejamientos tiene tamaño al menos $(2/5+\epsilon/2)n$, por la cota individual n. Recortar éstos a un mismo tamaño $\lceil (2/5+\min(\epsilon/2,.04))n\rceil$ y prescindir del resto. Sobre $2n$ vértices cada tamaño supera en una proporción fija la quinta parte y es menor que la cuarta. El teorema 1.4 citado impone $O_\epsilon(n/\log n)$ emparejamientos, contradicción al elegir C.

Para la segunda cota, si $D=o(n^3/(\log n)^2)$, tomar $t=\lceil C\log_2 n\rceil$. Las dos pérdidas de (2) son $o(n/\log n)$. Por tanto el tamaño medio es al menos
$$
      \frac{2n}4 \left(1-\frac{\lambda+o(1)}{\log_2(2n)}\right).
$$
Se puede retirar cualquier emparejamiento vacío sin reducir la media. Para asegurar que no se reduce sustancialmente t, obsérvese que por (1) y la elección de S se tiene además una cota individual n. Por tanto quedan al menos $t/3$ emparejamientos. Por el teorema 2.3 de Song el límite superior del número de éstos dividido por $\log_2(2n)$ es a lo sumo $2/(1-\lambda)$. Basta tomar $C>6/(1-\lambda)$.
