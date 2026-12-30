# Dos filtraciones y la concentración de triángulos en un cuadrado

30 de diciembre UTC. Parte geométrica de una estimación para [Erdős 1146](frontera.md). Las coordenadas y los triángulos son los de [Davis](https://itsdavis.com/solved-conjectures/results/erdos-1146-expansion/subspace/) y [Javi Lopez, §2](https://github.com/Javilop/erdos-1146-digit-changes/tree/838096717f84f80472f8470f37ebc675e400031f). Invertimos los signos de sus tres coordenadas A, B, C. El objetivo es contar en ambas direcciones, incluso cuando los racionales encajan en subespacios excepcionales.

## 1. Datos

Fijar un entero positivo impar a y una altura H entera positiva. Para racionales distintos $\xi_i$ con denominador potencia de tres y numerador entero, tales que $\xi_i\ne a$, poner
$$
 x_i=\min(H,v_2(\xi_i)),\quad
 y_i=-\log_2(\operatorname{den}\xi_i),\quad
 z_i=-\log_2(4|a-\xi_i|),\quad r_i=x_i+y_i+z_i.
$$
Tomamos $v_2(0)=+\infty$, y el denominador reducido es positivo. Exigimos que los triángulos $X\ge-x_i,\ Y\ge-y_i,\ X+Y\le z_i$ tengan interiores disjuntos. Usaremos colecciones con
$$
 b\le r_i<2b,\qquad (x_i,y_i)\text{ en un cuadrado de lado }Kb                 \tag{1}
$$
con lados paralelos a los ejes, $b\ge1$ y $K\ge2$. Dos pares de coordenadas tienen distancia de máximo al menos $b/2$, pues en otro caso la esquina formada por los máximos de las cotas inferiores estaría estrictamente por debajo de ambas diagonales. De aquí una caja de lado $tb$ con $t\ge1$ tiene a lo sumo $(2t+2)^2$ puntos. También
$$
 P=\max x_i+\max y_i+\max z_i\le(2K+2)b,\qquad
 -\min x_i-\min y_i-\min z_i\le(2K+2)b.
$$
La primera desigualdad se obtiene desde el índice de máximo z, y la segunda desde el de mínimo z.

Para $c=x,y,z$ y los lugares $2,3,\infty$ respectivamente, las diferencias satisfacen
$$
 |\xi_i-\xi_j|_v\le 2^{-\min(c_i,c_j)}.
$$
Se normaliza $|p|_p=p^{-1}$. Para y la valoración de tres puede ser mayor que cero en los enteros. Esto mejora la cota.

## 2. Un lema de álgebra lineal

Sea $q_i$ una familia de vectores no nulos sobre los racionales. Vale cualquier dimensión. Para cada c entre x, y, z sea $W_c$ el peso máximo de una base extraída de la familia, con peso $c_i$ en $q_i$. Suponer que

* toda subfamilia con las x separadas dos a dos al menos $b/4$ es independiente,
* lo mismo vale para las y.

**Lema.** Con (1) y más de $10^5 K^{3/2}$ puntos se tiene
$$
                      W_x+W_y+W_z\ge 5Kb .                          \tag{2}
$$

Escribamos s para el rango. Usamos una base auxiliar $e_1,\ldots,e_s$ del espacio generado simultáneamente adaptada a las dos cadenas
$$
             F_{u}=\langle q_i:x_i\ge u\rangle,\qquad
             G_{v}=\langle q_i:y_i\ge v\rangle.
$$
Para verla, visitar los F de menor a mayor dimensión. En el cociente de cada F por el anterior, tomar una base adaptada a las imágenes de los $F\cap G_v$ y levantar cada elemento a la intersección más pequeña que le corresponda. Por inducción, en cada intersección estos levantamientos y los anteriores que contiene forman una base. Denotar por $\alpha_l,\beta_l$ los mayores umbrales de pertenencia de $e_l$ a cada cadena. Entonces
$$
             \sum_l\alpha_l=W_x,\qquad\sum_l\beta_l=W_y.
$$
En efecto, al ordenar los $q_i$ por una coordenada decreciente e incorporar cada vector que aumenta el rango, se alcanza el rango de cada nivel de la cadena. Ninguna base extraída puede exceder estos recuentos y éstos determinan su peso total, aun con pesos negativos.

Si I es **cualquier** base extraída, en su determinante relativo a la base auxiliar un término no nulo empareja biyectivamente $i\in I$ con índices $l=l(i)$ tales que
$\alpha_l\ge x_i,\ \beta_l\ge y_i$. En consecuencia
$$
 W_x+W_y+W_z\ \ge\ \sum_{i\in I}
     (r_i+\alpha_{l(i)}-x_i+\beta_{l(i)}-y_i).                      \tag{3}
$$

Supongamos que falla (2). Por (3), $s<5K$. Poner $t=K^{1/4}$. Dentro de distancia de máximo $tb$ de alguna posición $(\alpha_l,\beta_l)$ hay a lo sumo $5K(4t+2)^2$ puntos por separación. El resto tiene rango $d<5K/t$, pues cualquier subfamilia independiente del resto se extiende a una base I, donde cada uno de esos puntos cuesta más que $tb$ en (3). Cubrir las x del resto por d intervalos de radio $b/4$ abierto, tomando una subfamilia maximal separada al menos $b/4$. Hacer lo mismo con las y. Por separación en el plano cada una de las $d^2$ cajas contiene a lo sumo un punto. El total es menor que $10^5 K^{3/2}$, contradicción.

## 3. Uso de los pesos

Para n puntos, tomar un subespacio racional $V\subseteq\mathbb Q^{n-1}$ de dimensión d positiva que contenga la columna
$$
                    w=(\xi_i-\xi_1)_{2\le i\le n}.
$$
Parametrizar V por d coordenadas independientes de ese espacio ambiente, de modo que sus entradas sean formas $L_i$ en esas coordenadas y $L_1=0$. Tomar $q_i=(1,L_i)$, de rango $d+1$.

Si toda dependencia lineal minimal de estos vectores admite coeficientes enteros no nulos de módulo menor que $2^{b/8}$, las dos hipótesis de independencia se cumplen. En efecto, una dependencia da $\sum c_i=0$ y $\sum c_i\xi_i=0$. Con x separadas, el índice de mínima x es único, no está afectado por el tope H y da un término de valoración estrictamente menor que los demás. Para las y se aplica la misma cuenta con $v_3$ multiplicada por $\log_2 3$, pues el índice de y mínima en una dependencia con y separadas tiene denominador no trivial. En ambos casos se contradice la suma cero. Una dependencia tiene al menos dos términos.

Elegir para cada lugar una base de peso máximo por el orden decreciente de su coordenada. Contiene una raíz j de peso máximo. Restar su forma a las demás formas de esa base da d formas independientes $L_i-L_j$ en d variables. Evaluadas en las coordenadas de w son $\xi_i-\xi_j$. Por (2) el producto de los $3d$ valores absolutos en sus lugares respectivos está acotado por
$$
                    2^{P-W_x-W_y-W_z}\le 2^{-Kb}.                   \tag{4}
$$
No se supone que una misma base sea óptima en los tres lugares. La cota cuantitativa de las dependencias y la reducción de dimensión se dan en [subespacios](subespacios.md).
