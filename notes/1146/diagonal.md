# Secciones diagonales y un umbral lineal

30 diciembre UTC. Con las hipótesis de [cajas §§1–2](cajas.md), basta $n\ge 20K/3$ para (2) y para el uso posterior en §3. Esta prueba reemplaza el [recuento por filas](filas.md). Sólo se necesita la condición de independencia por x.

**Lema.** Dados los triángulos de interiores disjuntos y las formas $q_i$ de rango s, supongamos independiente toda subfamilia cuyas x disten dos a dos al menos $h>0$. Si $r_i=x_i+y_i+z_i\ge0$ entonces
$$
                    W_x+W_y+W_z\ge\sum_i (r_i-h)_+ .
$$

**Prueba.** Poner $u_i=x_i+y_i$. Para cada real t considerar los subespacios
$$
      H_t=\langle q_i:u_i\ge t\rangle,\qquad
      G_t=\langle q_i:z_i\ge -t\rangle .
$$
Su suma es siempre el espacio total pues cada índice pertenece al menos a uno de los dos grupos. En particular
$$
    \dim(H_t\cap G_t)=\dim H_t+\dim G_t-s .
$$
Con los vectores de una base de peso máximo por u, escogida por el algoritmo voraz en orden decreciente de u, se alcanza simultáneamente cada una de las dimensiones de $H_t$ al contar los de peso al menos t. Lo mismo vale por separado para z y $G_t$. Así, integrando en $[-A,A]$ con A mayor que todos los módulos de u y z, la primera dimensión de la derecha aporta $As+W_u$ y la segunda $As+W_z$. Queda
$$
       \int_{-A}^A \dim(H_t\cap G_t)\,dt = W_u+W_z\le W_x+W_y+W_z ,
$$
por descomponer el peso de cualquier base óptima para u.

Ahora fijar t y seleccionar todos los índices con $-z_i<t\le u_i-h$. Sus vectores están en $H_t\cap G_t$. Sobre la recta $X+Y=-t$, las secciones de los interiores de sus triángulos son los intervalos abiertos en X
$$
                            (-x_i, y_i-t).
$$
Todos tienen longitud al menos h y son disjuntos, luego sus extremos izquierdos están separados al menos h. Por hipótesis los vectores seleccionados son independientes. Así en **cada sección** se tiene
$$
       \#\{i:-z_i<t\le u_i-h\}
         \le \dim H_t+\dim G_t-s .
$$
La integral de la izquierda es $\sum_i(r_i-h)_+$, como se quería.

Con $h=b/4$ y $r_i\ge b$, la cota es $3nb/4$, suficiente para $5Kb$ desde $20K/3$. No se usó la pertenencia al cuadrado ni una base común a dos órdenes ni la condición de separación en y. Cuando sólo se exige independencia para distancias estrictamente mayores que h, basta aplicar el lema para $h+\epsilon$ y pasar al límite en la suma finita.
