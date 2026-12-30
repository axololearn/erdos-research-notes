# Desplazamientos de filas y una obstrucción por proyecciones

30 diciembre UTC. [Antecedentes](frontera2.md). Se trata de refutar el 667 mediante una igualdad en p igual a cuatro o cinco. No se logra. Sí se puede separar el problema de conseguir pocos vecinos comunes del de evitar conjuntos independientes grandes.

## 1. Qué bastaría

Un grafo sin $K_{2,3}$ tiene cada arista en a lo sumo dos triángulos. Se puede hacer libre de triángulos multiplicando la independencia por $O(\log n)$. En efecto, marcar uniformemente una arista por cada triángulo, independientemente, y borrar toda arista marcada. Cada arista sobrevive con probabilidad al menos $4/9$. En los e lados de cualquier inducido se pueden seleccionar al menos $e/5$ de supervivencias mutuamente independientes. Basta no repetir triángulo y cada lado impide escoger a lo sumo otros cuatro.

Si la independencia inicial es a y se fijan m vértices, hay al menos $m(m/a-1)/2$ aristas internas. Para $m=\lceil100 a\log n\rceil\le n$, la probabilidad de que alguno de esos conjuntos quede independiente es a lo sumo
$$
             n^m (5/9)^{m(m/a-1)/10}<1
$$
para n grande. Si m excede n la cota de independencia es automática.

Así basta para p igual a cinco una sucesión de grafos sin $K_{2,3}$ con independencia $n^{1/2+o(1)}$, por [la reducción previa](frontera2.md). Para cuatro se pide en cambio no tener cuadrados. Tras limpiar los triángulos, cuatro vértices generan a lo sumo tres aristas, lo que daría $\gamma(4,3)\le1/2=\gamma(4,4)$. Es la limpieza de [Ivaj](https://erdosproblemaday.com/submission/h347ee) con la misma pérdida logarítmica.

En un cuerpo K de tamaño Q, para una matriz simétrica S con filas indexadas por un subconjunto de K, tomar vértices $(i,x)$ con $x\in K$ y unir vértices distintos si
$$
                       x+y=S_{ij}.
$$
Si para $i\ne k$ la lista de $S_{ij}-S_{kj}$ al recorrer j tiene multiplicidad a lo sumo dos, el grafo no contiene $K_{2,3}$. De hecho el índice j de un vecino común de $(i,x)$ y $(k,z)$ debe realizar la diferencia $x-z$ y entonces la otra coordenada está determinada. Para i igual a k no hay vecino común de vértices distintos en esa fila. Si la multiplicidad es a lo sumo uno se excluye el cuadrado.

## 2. Familia que no puede dar la igualdad

Sean $d_1,\ldots,d_l$ enteros positivos fijos y $W=\sum d_h$. Para K de característica impar y Q tendiendo a infinito, sean $c_h\in K$ y T un conjunto de tamaño $Q^{o(1)}$ en K. Sea M un entero positivo $Q^{o(1)}$. Se admiten recortes a voluntad, tomando cualquier conjunto de vértices
$$
                U\subset K^2,\qquad |U|=Q^{2-o(1)}.
$$
En cada pareja se admiten como aristas todas las que satisfagan
$$
         x+y\in f(i)+f(j)+T+
                   \sum_{h=1}^l c_h P_h(i,j).                      \tag{1}
$$
Aquí f es arbitraria y cada $P_h$ puede ser cualquier polinomio homogéneo de grado $d_h$ con coeficientes enteros de módulo a lo sumo M, reducidos a K. La elección puede incluso depender de los dos vértices completos. Se refiere al conjunto de aristas posibles en cualquiera de los dos órdenes.

**Proposición.** Incluso el grafo de todas esas aristas tiene un independiente de tamaño
$$
                          Q^{1+1/W-o(1)}.                          \tag{2}
$$
Por ejemplo en $S_{ij}=\lambda_{ij}ij+t_{ij}$ con multiplicadores enteros positivos de tamaño $Q^{o(1)}$ y traslaciones elegidas de una paleta cualquiera de tamaño $Q^{o(1)}$ se obtiene exponente $3/2$ en Q. En (1) se pueden introducir partes de grados diferentes separándolas en sumandos, pagando W según esos grados.

## 3. Bloques de filas

Trasladar las etiquetas dentro de cada fila por $x\mapsto x-f(i)$. Poner
$$
 \rho=|U|/Q^2,\qquad
 R=(1+M+|T|+\rho^{-1}+\log Q)^{100(1+W)},\qquad
 H=Q^{1/W}/R^2.
$$
Se tiene $R=Q^{o(1)}$, $R\to\infty$. Escribir $Q=p^n$ en esta sección, con p la característica impar, desvinculada del tamaño local del 667. Fijar un generador de la extensión sobre el cuerpo primo, $\theta$, de modo que $1,\theta,\ldots,\theta^{n-1}$ sea base.

Tomar m con $p^m\le H<p^{m+1}$ y $L=\lfloor H/p^m\rfloor$. Si $p\le R$, reemplazar L por uno. Sea B el conjunto de sumas
$$
       \sum_{a<m} z_a\theta^a+t\theta^m,
       \qquad z_a\in\mathbf F_p,\qquad 0\le t<L .
$$
Tiene tamaño $p^m L\ge H/(2R)$ y $m<n$. Algún dilatado $\lambda B$, $\lambda\ne0$, retiene al menos $\rho |B|Q/2$ vértices de U. Basta promediar sobre las filas no nulas y usar que la fila cero aporta a lo sumo Q.

En esas filas poner $C_h=c_h\lambda^{d_h}$ y sea V el subespacio sobre el cuerpo primo engendrado por
$$
                    C_h\theta^j,\qquad 0\le j<m d_h .
$$
Su dimensión es a lo sumo mW. Al desarrollar (1), toda suma permitida de etiquetas está en
$$
      T + V + \sum_h t_h C_h\theta^{m d_h},\qquad
      |t_h|\le M(d_h+1)L^{d_h},                                   \tag{3}
$$
con los $t_h$ enteros. Sólo el término de mayor grado en $\theta$ puede quedar fuera del espacio por cada h. Si L es uno todos los $t_h$ se pueden tomar nulos.

## 4. Una proyección que separa las sumas

Si $p\le R$, por $mW\le \log_p Q-2W\log_p R$ se puede escoger un cociente aditivo que mate V, de tamaño entre R y $pR$. En él las sumas prohibidas para el independiente quedan en la imagen de T. Descartar las etiquetas cuyo doble cae en esa imagen. La fracción perdida entre todas las etiquetas es a lo sumo $|T|/R=o(\rho)$, pues dos es invertible. En las filas elegidas se pierde por tanto $o(\rho |B|Q)$ vértices. Una fibra del cociente entre los restantes da un independiente de tamaño al menos $\rho |B|Q/(3R^2)$ para Q grande.

Si $p>R$, considerar los caracteres aditivos de K triviales en V, vistos como funciones aditivas $\chi:K\to\mathbf R/\mathbf Z$. Su número es al menos $Q/p^{mW}$. Por palomar existe uno no trivial con
$$
              \|\chi(C_h\theta^{m d_h})\|
                    \le 1/(R L^{d_h})\quad(1\le h\le l).
$$
En efecto dividir cada círculo en $\lceil R L^{d_h}\rceil$ intervalos iguales y restar dos caracteres que caigan en la misma caja. Hay a lo sumo $(2R)^l L^W$ cajas, inferior al número de caracteres por $p^m L\le H$ y $l\le W$.

Por (3) toda suma prohibida se proyecta a distancia a lo sumo $2MW/R$ de algún miembro de $\chi(T)$. Descartar las etiquetas x con $2\chi(x)$ a distancia a lo sumo $(2MW+2)/R$ de $\chi(T)$. La proporción de etiquetas perdida es
$$
               O_W\big(|T|(M/R+1/p)\big)=o(\rho)
$$
por uniformidad de la imagen de orden p y por ser p impar. Entre los restantes tomar el intervalo de mayor ocupación de una partición del círculo en $\lceil R\rceil$ partes iguales. Si dos vértices están en esa parte, la suma proyectada dista a lo sumo $1/R$ de la proyección del doble de la primera etiqueta, así que no se permite la arista. Quedan al menos $\rho |B|Q/(3\lceil R\rceil)$ vértices. Esto da (2) en ambos casos.

En particular esta obstrucción no exige haber controlado previamente el número de vecinos comunes. La característica importa, pues $2x$ se usa para excluir las sumas cerca de la diagonal.
