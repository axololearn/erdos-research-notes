# Criterio exacto para uniones de cubos paralelos de dimensión tres

29 de diciembre de 2026 UTC. Se usa (1) de [paralelos](paralelos.md). La necesidad fue deducida en la [sección 3 de la revisión 40](../review-810-40.md). La suficiencia usa los signos del [ejemplo de grado ocho](ocho.md).

**Teorema.** Sean $G=\mathbf F_2^r$, $H\le G$ de dimensión tres y $B\subset G/H$. Para $D=\bigcup_{a\in B}a$ existen funciones $f_i:G\to\mathbf F_2$, $i\in D$, tales que
$$
               f_i(c)\ne f_i(c+i+j)\quad\text{o}\quad
               f_j(c)\ne f_j(c+i+j)                                   \tag{1}
$$
para todo $c\in G$ y todo par distinto $i,j\in D$, si y sólo si B es afínmente independiente. En el sentido suficiente se pueden tomar funciones lineales. En particular el máximo de clases completas en una misma dirección es $r-2$.

## Necesidad

Supóngase una relación afín no vacía entre clases de B. En una de ellas fijar u y elegir en las restantes representantes $v_1,\ldots,v_m$ que sumen u. El número m es impar, las clases son distintas y se puede corregir la suma con un vector de H en el primer representante. Por [paralelos, §§1 y 2](paralelos.md#1-equilibrio-forzado-por-dos-clases) todas esas clases están equilibradas en cada clase de colores y entre dos clases diferentes hay exactamente un cambio en (1).

Para cada i usar la matriz de permutación con signos $P_i$ que en cada fila c tiene un único signo, $(-1)^{f_i(c)}$ en la columna $c+i$. El cambio único implica $P_i P_j^\top+P_j P_i^\top=0$ para índices de clases distintas de la relación. Por tanto las matrices $A_x=P_{u+x}P_u^\top$ para $x\in H$ y $B_j=P_{v_j}P_u^\top$ satisfacen
$$
       B_j^\top=-B_j,\qquad A_xB_j=B_j A_x^\top,\qquad
                             A_x^\top B_j=B_j A_x .
$$
La última identidad se deduce de la segunda por $B_j^2=-I$. Para $C=B_1\cdots B_m$ resulta $A_xC=CA_x^\top$ porque m es impar. Como $\sum_j(v_j+u)=0$, la matriz C es diagonal con signos $d(c)$. Si $d(c+x)=d(c)$ y $x\ne0$, los signos de $A_x$ en las posiciones $(c,c+x)$ y $(c+x,c)$ tienen que coincidir. Sus exponentes son respectivamente $f_{u+x}(c)+f_u(c+x)$ y $f_{u+x}(c+x)+f_u(c)$. De la igualdad se deduce que los dos cambios de (1) para los índices $u,u+x$ son iguales, luego ambos ocurren. En cada clase de H el par $(d(c),f_u(c))$ distinguiría así los ocho colores con sólo cuatro valores, imposible.

## Suficiencia

Identificar $G=H\oplus K$ por un complemento lineal y considerar B dentro de K. Para cada $a\in B$ tomar una forma lineal $\lambda_a$ en K tal que $\lambda_a(a+b)=1$ para todo $b\in B$ distinto de a. Existe porque los vectores pedidos son linealmente independientes. En H, identificado con $\mathbf F_2^3$, tomar los vectores
$$
                 (v_0,\ldots,v_7)=(0,1,3,6,7,4,5,2)
$$
en notación de bits. Para $h\ne k$ satisfacen $(v_h+v_k)\cdot(h+k)=1$, según [ocho, §1](ocho.md#1-construcción). Usar las funciones
$$
                 f_{(h,a)}(y,z)=v_h\cdot y+\lambda_a(z).
$$
Para dos índices $(h,a),(k,b)$, si $h\ne k$ los dos cambios suman uno en el cuerpo porque las dos contribuciones de las formas lineales en $a+b$ son iguales. Si $h=k$ y $a\ne b$, ambas contribuciones son uno y ambos cambios ocurren. Queda probado (1). En el cociente de dimensión $r-3$, una base junto con el cero da exactamente $r-2$ clases.

