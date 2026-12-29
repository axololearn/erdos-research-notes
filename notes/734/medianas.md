# Una ponderación de amplitud acotada limita la razón de los tamaños típicos

29 de diciembre de 2026 UTC. Condición para diseños abstractos, con [revisión independiente de IA](../review-734-18.md). Refuerza [pesos](pesos.md) sin limitar la cantidad de valores que pueden usarse. No se prueba que la condición espectral sea necesaria en todo diseño.

## Enunciado y recíproca parcial

Usar la notación de [esquinas](esquinas.md), con $q=\sqrt n$, $b\le Kn$, $k_L\le Kq$, y las casillas $I\times J$ de cada par de rectas grandes A,B. Sea $\mathcal U$ el subespacio de las funciones de la forma $u_i+v_j$. Se incluyen las constantes. Para $H>1$ fijo, suponer que al menos $\rho n^2$ pares ordenados de rectas distintas de tamaños al menos $\eta q$ admiten cada uno alguna elección de pesos $1\le w_{ij}\le H$ con
$$
 \langle x,G(w)x\rangle\ge -D q\|x\|^2\qquad (x\in\mathcal U),
 \qquad G(w)_{ij,kl}=w_{il}w_{kj}G_{ij,kl}.                                \tag{1}
$$
Entonces, siendo M la máxima multiplicidad de un tamaño, se tiene
$$
 M\ge \frac{3q}{1-H^{-3}}-O(q^{2/3}).                                        \tag{2}
$$
Las constantes pueden depender de $K,H,\rho,\eta,D$. Por ejemplo, $H=2$ exige al menos $(24/7)q-O(q^{2/3})$ rectas de un mismo tamaño. Para que se cumpla $M=(3+o(1))q$, toda corrección como (1) en al menos $\rho n^2$ rectángulos grandes tendría que usar razones de pesos no acotadas.

En sentido contrario, si **todas** las rectas tienen tamaños en $[l q,h q]$ con $0<l\le h$ fijos y $h/l\le H$, se cumple (1) en todos los rectángulos grandes con una constante D según los parámetros. Esta última conclusión se refiere a $\mathcal U$, no a la matriz completa.

## Muestreo de una cola de tamaños

Sea $t=k_{xy}/q$ para una pareja uniforme de puntos distintos. Sea $\mathcal D$ una familia de rectas de probabilidad p según esa ley. Vamos a usar la siguiente propiedad para $p\ge q^{-1/3}$. Fuera de como máximo $\rho n^2/8$ pares de rectas grandes, **todos** los subrectángulos con al menos la mitad de las filas y la mitad de las columnas contienen una proporción de casillas en $\mathcal D$ de al menos $p/2$. Se escoge $\mathcal D$ antes de excluir excepciones, pero los subrectángulos pueden elegirse después.

Como en [haces](haces.md), retirar los puntos de grado mayor que $2\sqrt b$. Son $O(q)$ y suman $O(q^2)$ incidencias, de modo que salvo $\rho n^2/16$ excepciones sólo se retiran $O(1)$ puntos por eje. En los puntos restantes Y usar
$$
 V_{xy}=\mathbf1_{L_{xy}\in\mathcal D}-p\quad(x\ne y),\qquad V_{xx}=0.
$$
Se tiene $\|V\|_F^2\ll q^4p$. Sea P la proyección perpendicular a las constantes en Y. La identidad para la incidencia de puntos por rectas N da $\|P N_Y\|_{\rm op}=O(\sqrt q)$. Usando $N_Y\operatorname{diag}(\mathbf1_{\mathcal D}-p)N_Y^*$ y quitando su diagonal de norma $O(q)$ se deduce $\|PVP\|_{\rm op}=O(q)$. Para $R_x=\sum_y V_{xy}$ se tiene
$$
 \sum_{x\in Y} R_x^2\ll q^5 p.
$$
En efecto, $R=N_Y w$ con $w_L=(|L\cap Y|-1)(\mathbf1_{L\in\mathcal D}-p)$ de norma al cuadrado $O(q^4p)$ por el conteo de pares y $k_L\ge2$. La proyección de R a constantes tiene norma $O(q^2)$, porque la suma completa era cero y se han eliminado $O(q^3)$ entradas. Como $p\ge q^{-1/3}$, queda la cota indicada. En particular
$$
 \|V\|_{\rm op}\ll q+q^{3/2}\sqrt p,\qquad
 \operatorname{tr}(V^4)\ll q^6p+q^7 p^2 .
$$

Al pasar al cuarto momento de las restricciones de V a los pares A,B sobre Y, los errores por una pareja de índices coincidentes cuestan a lo sumo
$$
 O\left(q\sum_x(\sum_y V_{xy}^2)^2\right)\ll q^7 p^2+q^6p
$$
porque $\sum_y V_{xy}^2=(1-2p)R_x+(|Y|-1)p(1-p)$. Por coincidencia doble el coste es $O(q^2\sum V_{xy}^4)=O(q^6 p)$. La expansión se detalla en (3) de [haces](haces.md). Por Markov, excluyendo los otros $\rho n^2/16$ pares, cada restricción tiene norma de operador $O(q^{3/4}\sqrt p)$ ya que se divide la cota de cuarto momento entre una cantidad de orden $q^4$. Un subrectángulo como el indicado tiene ambos lados de orden q. Por Cauchy la discrepancia relativa a su número de casillas, reponiendo los puntos pesados, es
$$
 O(q^{-1/4}\sqrt p+1/q)=o(p)
$$
uniformemente para $p\ge q^{-1/3}$. Esto da la propiedad.

## Dos medianas y dos cuantiles

Poner $\delta=q^{-1/3}$. Tomar $t_-$ mínimo valor con $\Pr(t\le t_-)\ge\delta$ y $t_+$ máximo valor con $\Pr(t\ge t_+)\ge\delta$. Por tanto $\Pr(t_-\le t\le t_+)\ge1-2\delta$. Aplicar la propiedad anterior a ambas colas, con las igualdades incluidas.

Por (7) y la identidad de recuperación de [pesos](pesos.md), salvo a lo sumo $\rho n^2/2$ excepciones, todo rectángulo que satisfaga (1) admite factores no negativos $u_i,v_j$ tales que
$$
 \sum_{ij}\left(w_{ij} k_{ij}/q-u_i v_j\right)^2\ll q,                       \tag{3}
$$
donde $k_{ij}=k_{L_{ij}}$. En efecto, en la congruencia de esa prueba las dos familias de vectores y sus combinaciones pertenecen a $\mathcal U$, que es el único sitio en que se usa la cota de la forma. No se usó el número de pesos distintos para recuperar los factores. Queda al menos un rectángulo apto para (3) y ambas colas.

Sean u y v medianas de sus factores. En las filas y columnas con factores respectivamente $\le u,\le v$ hay al menos una proporción $\delta/2$ de casillas con $k_{ij}/q\ge t_+$. En cada una el error en valor absoluto de (3) es al menos $(t_+-uv)_+$. En el subrectángulo con factores $\ge u,\ge v$ hay al menos esa proporción con $k_{ij}/q\le t_-$, con error al menos $(uv-H t_-)_+$. Como ambos rectángulos tienen $\gg q^2$ casillas, se obtiene
$$
 t_+\le H t_- +O((q\delta)^{-1/2})=H t_-+O(\delta).                             \tag{4}
$$

Por otra parte $t_+\le1+\delta$ para q grande. De existir s rectas de tamaño mayor que $(1+\delta)q$, elegir $r=\lceil(1+\delta)q\rceil$ puntos de cada una da $(sr)^2\le n(sr+s(s-1))$ por Cauchy e intersección a lo sumo uno. Así $s=O(q/\delta)$, que sólo aporta $O(1/(q\delta))=o(\delta)$ a la ley de t. Finalmente, por (4) y el conteo por tamaños enteros,
$$
 1-2\delta
 \le\frac M{n(n-1)}\sum_{q t_-\le k\le q t_+} k(k-1)
 \le\frac Mq\left(\frac{t_+^3-t_-^3}{3}+O(1/q)\right)
 \le\frac Mq\left(\frac{1-H^{-3}}3+O(\delta)\right).
$$
Esto prueba (2).

## Si todos los tamaños están en una banda

Tomar $w_{ij}=h q/k_{ij}$, que cae en $[1,H]$. Todos los grados de punto son $O_l(q)$ por la partición de sus otros $n-1$ compañeros. Por ello en el argumento de [esquinas](esquinas.md) se pueden conservar todos los puntos y usar $Z=X\setminus(A\cup B)$. El vector que genera el término de rango uno, escrito como matriz, es
$$
 B'_{ij}= w_{ij}(k_{ij}-2)/\sqrt{|Z|}=h+O(1/q).
$$
Sustituirlo por la matriz constante h cambia el producto exterior en norma de Frobenius a lo sumo $O(q)$, incluso tras intercambiar esquinas, operación que sólo permuta entradas. La parte constante produce una matriz semidefinida positiva. La diagonal retirada cuesta $O(q)$ en norma de operador. Para el resto $WRW$ de la nota de pesos, las dos compresiones por eje y el bloque cruzado tienen norma $O(q)$ después del intercambio. Este cálculo no necesita centrado de los dos ejes, pues el término de rango uno ya se retiró. Descomponer $\mathcal U$ en las funciones de fila más las de columna de media cero, dos subespacios ortogonales, da (1).
