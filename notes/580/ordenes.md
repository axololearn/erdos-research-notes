# Carga de varios terminales en el recuento de órdenes

29 de diciembre de 2026. Versión en vértices del 580. El punto de partida y los lemas de órdenes son de [Mingchang Liu, §§2 y 7](https://hexagonmath.org/2612.05424v1). Aquí se retiene la pérdida en una rotación de §2, se cobra la densidad de aristas por cargas múltiples y se combinan exclusiones de vértices con el ahorro de §7. Se obtiene una condición explícita para todos los tamaños, con restricciones en el árbol.

## 1. Enunciado

Sea T un árbol de k vértices, con $\ell$ hojas. Llamemos N al árbol inducido por las no hojas. Los terminales son las hojas de N y la carga t de un terminal es el número de hojas de T que cuelgan de él. Para una de las dos maneras de nombrar las clases A y B, ponemos
\[
 a=|A|,\quad \tau=a-1,\quad \sigma=a-3-\ell,\quad d_0=\ell+2=\tau-\sigma.
\]
Entre los terminales de B, p cuenta los de carga uno, P los de cualquier carga y $X=\sum(t-1)$ suma sus excesos sobre uno.

**Criterio.** Si $\sigma\ge1$ y
\[
 X>\sigma,\qquad p d_0(d_0-1)>\sigma k(k+d_0-2),                 \tag{1}
\]
todo grafo de 2k vértices con al menos k vértices de grado al menos k contiene T. También funciona en orden $2k+1$ con al menos $k+1$ vértices de grado al menos $k+1$, quitando un vértice.

En el caso $\sigma\le0$ basta ya el teorema 1.2 de Liu. Se añade una hoja en la clase mayor colgándola de una no hoja de la menor. Si no existe tal no hoja el árbol es trivial. Así se tienen k aristas y al menos el tamaño de la clase menor menos dos hojas.

## 2. El presupuesto

Supongamos que T falta. Elijamos un huésped mínimo en aristas del mismo orden. Si hay más de k altos, toda arista debe unir dos altos de grado k, por minimalidad. No pueden sobrar dos altos, pues se podría borrar una arista. Con $k+1$ altos se tiene una clique de ese tamaño y ya cabe T. Por tanto hay k altos H y k ordinarios O. El conjunto O es independiente por minimalidad y cada alto toca O, luego tiene grado exactamente k.

La desigualdad $\sigma\ge1$ asegura que N no es estrella, pues en ese caso T tiene diámetro a lo sumo cuatro y cada clase tiene tamaño a lo sumo $\ell+1$ (una está formada por el centro y algunas hojas, la otra por los terminales y las hojas del centro). Así hay un vértice de B que no es terminal en N. Se toma como raíz. Usamos las reglas de Liu. Las imágenes permitidas de A son $U=H$ y las de B son $W=H\cup R$, para cualquier $R\subseteq O$. Se exige incluir todo hijo que no sea hoja original, y cada hoja original sólo cuando la imagen del padre es ordinaria. Una copia permitida de T se ampliaría a una copia real añadiendo las hojas que faltan de una en una en altos, sin mantener restricciones de color para las añadidas.

Para recordar el recuento, $C_F$ suma, sobre las aristas de una pieza F orientadas de padre a hijo, el número de imágenes permitidas del padre que hacen obligatorio ese hijo. D cuenta aristas dirigidas de U a W. Para cada imagen permitida x de la raíz de F se toma un orden uniforme de los demás vértices después de x. Las marcas elegibles son los vecinos de x en el conjunto del color opuesto. El coste $b_F$ cuenta las marcas hasta el final del primer prefijo que permite F en x, incluido el último vértice si es marca. En caso de fallo se cuentan todas más uno. Un salto es una marca tal que el prefijo estrictamente anterior permite F en x. Se suman sobre x las esperanzas de $b_F$ y del número de saltos, dando $B_F$ y $J_F$. Ponemos $\Delta(F)=J_F-D+C_F$.

Al cortar por una arista de la raíz u a un hijo w, obteniendo L en u y Q en w, se tiene
\[
 C_F-B_F\ \ge\ C_L-B_L+\Delta(Q).                            \tag{2}
\]
En efecto se aplica la inversión de cola del lema 2.1 de Liu. En su rotación $(x,L_1,y,L_2)\mapsto(y,L_2,x,L_1)$, las marcas y cuyo sufijo falla para Q corresponden biyectivamente a marcas x que no son saltos para Q. La inversa corta en x y rota en sentido contrario. Su recuento normalizado es exactamente $D-J_Q$, que sustituye la cota $B_Q$ en ese lema. Si la arista cuesta c queda $B_F\le B_L+D-J_Q+c$, lo que da (2).

Aplicando (2) a todas las aristas de la raíz, y el lema 2.2 de Liu dentro de cada rama (superaditividad en una raíz común y monotonía al añadir padre), se obtiene
\[
 \sum_{w}\Delta(F_{t_w})\le C_T-B_T.
\]
Aquí w recorre los terminales de B. Su fragmento $F_t$ consta del padre en A, el propio terminal y sus t hojas. Los fragmentos están enteros bajo los hijos de la raíz porque ésta está en B y no es terminal. Pueden compartir padre sin compartir arista.

Como T falla, $B_T=D+|W|$. Si $I_A,I_B$ cuentan no hojas y $M_B$ las hojas con padre en B, el recuento del lema 2.3 de Liu da
\[
 C_T-B_T=(I_B-1)k+(I_A-1)|W|+M_B |R|-D
 =\sigma k-\sum_{y\in O\setminus R}(\tau-d_y),                \tag{3}
\]
donde $A_y=N_H(y)$ y $d_y=|A_y|$. En efecto, $D=k^2-\sum_{y\in O\setminus R}d_y$ e $I_A+M_B=a$.

## 3. Cobro por vecino

Para $y\in R$ y $x\in A_y$ escribimos
\[
 d=d_y,\quad c=|A_y\cap N_H(x)|,\quad u=d-1-c,\quad
 b=|N_H(x)\setminus A_y|.
\]
Sea $\delta_y=2e(A_y)/(d(d-1))$ si $d\ge2$ y cero si $d<2$. Se definen
\[
 \beta_y=\sum_{x\in A_y}\frac{b}{d(d+b)},\qquad
 \nu_y=\sum_{x\in A_y}\frac{u}{(d+b)(k+u-1)} .
\]
Las sumas vacías son cero. Vamos a demostrar
\[
 \Delta(F_t)\ge\sum_{y\in R}
   \left((t-1)\delta_y+\beta_y+{\bf1}_{t=1}\nu_y\right).       \tag{4}
\]

En un orden que comienza en x alto se llama inválida una marca y cuando no puede desempeñar el papel del terminal usando como hojas sólo vértices estrictamente anteriores a y distintos de x. Las marcas altas siempre son válidas. Una marca ordinaria es inválida cuando tiene menos de t vecinos altos distintos de x antes de ella. Si I cuenta las inválidas, su esperanza sumada en x es $\sum_{y\in R}\min(d_y,t)$ por el rango de y entre ella y $A_y\setminus\{x\}$. Como $C_{F_t}=k+t|R|$, la definición de salto da
\[
 \Delta(F_t)=\sum_{y\in R}(t-d_y)_+
    +\sum_{x\in H}\mathbb E\,[I+1-b_{F_t}+{\bf1}_{\rm fallo}].
                                                                    \tag{5}
\]
El corchete cuenta las inválidas estrictamente posteriores al primer éxito y una unidad adicional si el éxito acaba en una marca inválida o en vértice no marcado. Si el primer éxito acaba en una marca válida, ésta es la primera válida. Si hay fallo el corchete vale uno.

Cobramos primero cada marca inválida y que ya tenga una marca alta anterior. Está estrictamente después del éxito. Basta contar dos sucesos disjuntos para cada incidencia.

* Que y sea primera entre ella y $A_y\setminus\{x\}$ y que antes de ella haya un alto vecino de x externo a $A_y$. La probabilidad es $1/d-1/(d+b)$.
* Que el rango de y en esa misma lista esté entre 2 y $\min(t,d)$ y que el primer vértice de la lista sea vecino alto de x. Para $d\ge2$ la probabilidad es $(\min(t,d)-1)c/(d(d-1))$. La suma en x da $(\min(t,d)-1)\delta_y$. Con $(t-d)_+$ de (5) alcanza $(t-1)\delta_y$.

Si $t=1$, cobramos además y cuando es primera entre ella, $A_y\setminus\{x\}$ y $N_H(x)$, y antes de la siguiente marca aparece un punto de $A_y\setminus N_H[x]$ (se usa el final si no hay más marcas). Así y es inválida sin marca alta anterior, y su fragmento queda completo antes de la siguiente marca. El primer requisito tiene probabilidad $1/(d+b)$. Dado cualquier prefijo que lo cumple hasta y, restan los u puntos indicados y a lo sumo $k-1$ marcas. Por uniformidad del resto la probabilidad condicional del segundo requisito es al menos $u/(k-1+u)$.

Esta última clase de cobro es simultánea. De las y cobradas por ella que no sean estrictamente posteriores al primer éxito hay a lo sumo una, porque el éxito se produce antes de la marca siguiente. En tal caso termina en esa marca inválida o en un vértice no marcado, y se usa la unidad adicional de (5). Esto demuestra (4).

## 4. Eliminación del huésped

Se puede elegir R por separado para cada y en (3) y (4). Resulta la condición necesaria para la omisión
\[
 \sum_{y\in O}\max\{\tau-d_y,\ X\delta_y+P\beta_y+p\nu_y\}\le\sigma k.
                                                                    \tag{6}
\]
Si $d<d_0$ el primer término supera $\sigma$. Si $d\ge d_0$, entonces $d+b\le k$, $u\le d-1$ y
\[
 \nu_y\ge\frac{d(d-1)}{k(k+d-2)}(1-\delta_y).
\]
El coeficiente crece con d para $d\ge2$ por ser producto de $d/k$ y $(d-1)/(k+d-2)$. Bajo (1) se obtiene más de $\sigma$ por cada uno de los k ordinarios, contradicción.

## 5. Mejor constante e igualdad

De hecho para $\sigma\ge1$ basta
\[
 X\ge\sigma,\qquad p(d_0-1)\ge\sigma(k+d_0-2).                \tag{7}
\]
Para la segunda condición usamos [la mejora de la revisión](../review-580-ordenes.md). Escribiendo $q_x=u/(k-1+u)<1$, se tiene
\[
 P\beta_y+p\nu_y\ge p\sum_{x\in A_y}\frac{b/d+q_x}{d+b}
 \ge\frac p d\sum_{x\in A_y}q_x
 \ge p\frac{d-1}{k+d-2}(1-\delta_y).
\]
La segunda desigualdad exige $b=0$ para la igualdad en cada incidencia. La última la exige en $u=0$ o $u=d-1$.

Bajo (7) cada ordinario paga al menos $\sigma$ en (6), y la igualdad obliga a $d_y\ge d_0$ y $b=0$ en toda incidencia. Por tanto $A_y$ es unión de componentes de H. Si algún $x\in A_y$ tiene $u=d-1$, entonces $h_x=d_H(x)=0$, y por grado k pertenece a todo $A_z$. Para tal z se tiene $\delta_z<1$ y por estricta monotonía de $(d-1)/(k+d-2)$ se debe tener $d_z=d_0$. Pero entonces $2e(H)=k(k-d_0)$ y $k-d_0=k-\ell-2=|N|-2$. Además cada $A_z$ contiene ese vértice aislado. En $H$ sin él quedaría el mismo número de aristas, que viola $2e(S)\le(|N|-2)|S|$ para ese subconjunto S (lema 2.1 de Liu aplicado a N dentro de S, seguido de la restitución de hojas).

En consecuencia se tiene $u=b=0$ en todas las incidencias. Cada $A_y$ es una clique componente de H, y cada alto está en alguna de ellas. Todos los vecinos ordinarios de una clique de tamaño d la ven entera y sólo a ella, de modo que son exactamente $k-d+1$. Así el huésped es unión disjunta de componentes de orden $k+1$, imposible en orden $2k$. Esto prueba (7).
