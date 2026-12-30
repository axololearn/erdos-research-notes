# Límite de uniones de filas con interceptos cuadráticos

30 de diciembre de 2026 UTC. [Construcción de Davis y contexto](frontera.md). La posibilidad de usar más filas que columnas sugiere un intento de mejorar el orden $N^{2/3}$. Aquí se aísla el coste de las uniones incluso cuando la identificación de diferencias dentro de las columnas ya está resuelta.

## Resultado

Sean d y p enteros positivos, $d,p\ge2$. Para $0\le i<d,\ 0\le j<p$ tomar números reales
$$
          X_{i,j}=A_i+B_i j+R_{i,j}.
$$
Suponemos cotas uniformes, con $c,C>0$ fijos.
* $cd\le B_i\le Cd$ y $c\le B_{i+1}-B_i\le C$.
* $|R_{i,j+1}-R_{i,j}|\le C$ y $|R_{i,0}|\le Cp$.
* Para algunos T y H reales, $|A_i-H-Ti|\le Cpd$. Todas las segundas diferencias de los $A_i$ son congruentes entre sí módulo un mismo real $P\ge cpd$. Esto significa que difieren en múltiplos enteros de P.

De cada fila retener un intervalo $s_i\le j\le t_i$ de al menos dos entradas. Concatenar las filas en orden creciente de i y dentro de ellas en orden creciente de j. Si los huecos de la lista son positivos y estrictamente crecientes, entonces el número m de entradas cumple
$$
                            m\ll_{c,C} p^2 .                      \tag{1}
$$

Esto incluye cualquier secuencia de interceptos obtenida sumando una función afín a residuos de un polinomio cuadrático de coeficientes arbitrarios, si el módulo es comparable con $pd$ y los representantes son acotados a esa escala. Ni los cortes ni el número de entradas retenidas por fila tienen que ser iguales. Tampoco se presupone la unicidad de diferencias.

Si las marcas enteras para el problema 357 se obtienen multiplicando toda esta lista por $M\gg p^2$ y trasladando, con d suficientemente grande en función de c y C, el mayor hueco N es $\gg p^2d$ por un hueco interior. Por tanto
$$
              m\ll\min(dp,p^2)\le (p^2d)^{2/3}\ll N^{2/3}.
$$
Esta deducción presupone explícitamente la escala inferior de M.

## Prueba

Basta tratar $d\ge C_0p$ con $C_0$ suficientemente grande. Definir, para $0\le i<d-1$,
$$
 D_i=A_{i+1}-A_i,\qquad k_i=t_i+1-s_{i+1}.
$$
Entonces $|k_i|\le p$ y $m=\sum_i k_i+O(p)$. El hueco de unión está entre los últimos huecos interiores de la primera fila y los primeros de la segunda. Luego vale $B_i+O(1)$. Al sustituir la fórmula de X, usando $|R_{i,j}|\ll p$, se obtiene
$$
                        D_i=k_i B_i+e_i,\qquad |e_i|\ll p.        \tag{2}
$$
En particular $|D_i|\ll pd$. Restando dos ecuaciones sucesivas resulta
$$
          D_{i+1}-D_i=(k_{i+1}-k_i)B_i+O(p).
$$

Por la hipótesis del módulo las segundas diferencias sólo admiten $O(1)$ valores distintos. Para cada valor V, hay $O(p)$ índices con ese valor y $k_{i+1}\ne k_i$. En efecto si $a=k_{i+1}-k_i\ne0$, la desigualdad $|V-aB_i|\ll p$ impone $|a|\asymp |V|/d$ por $d\ge C_0 p$. Hay $O(|V|/d)$ opciones de a y para cada una $O(1+p/|a|)$ posiciones por separación de las $B_i$. La suma es $O(p)$ porque $|V|\ll pd$.

Por tanto salvo en $O(p)$ lugares vale $k_{i+1}=k_i$. En todos los demás la segunda diferencia vale un mismo número r, pues es $O(p)$ y $P\ge cpd$. Aumentando $C_0$ podemos suponer que existen dichos lugares. Llamemos cortes a los lugares donde $k_i$ cambia.

En cada tramo de constancia de $k_i$, la sucesión $D_i-T$ es aritmética de paso r, de modo que cambia de signo a lo sumo una vez, ignorando los ceros. La suma sobre cualquier subtramo de ella es $O(pd)$ por la banda afín de los interceptos y el telescopaje. Así, al sumar sobre $O(p)$ tramos,
$$
                          \sum_i |D_i-T|\ll p^2d.                   \tag{3}
$$
Por otro lado, para $h=\lfloor\delta d\rfloor$ con $\delta>0$ suficientemente pequeña y fija se tiene $h\le d/3$ y $h|r|\le P/2$, usando $|r|\ll p$. Para todo par de índices disponibles,
$$
              D_{i+h}-D_i\equiv hr\pmod P,\qquad
              |D_{i+h}-D_i|\ge h|r|,
$$
incluso al cruzar cortes. Sumando y usando (3) se obtiene $d^2|r|\ll p^2 d$.

Por último en un tramo $v\le i\le w$ de constancia con valor k,
$$
                 k(B_w-B_v)=(w-v)r+e_v-e_w.
$$
Luego $(w-v)|k|\ll(w-v)|r|+p$, incluso para un tramo unitario. Sumando y cobrando también el último $|k|\le p$ de cada tramo, resulta $\sum_i |k_i|\ll d|r|+p^2\ll p^2$. Esto prueba (1).

[Revisión de la identificación de k](../review-357-uniones.md), [segundo control](../review-357-filas.md) y [ampliación a grado fijo](grados.md).
