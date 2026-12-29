# El residuo de siete por columnas de tamaño tres

Propuesta de argumento para la parte de igualdad de [secciones densas](exacto.md). El enunciado de Erdős 644 para familias generales permanece sin decidir.

**Lema.** Sean $u\ge1$ entero y $n=7u+2$. Siete conjuntos de tamaño $4u+1$ en n puntos, sin exigir que sean distintos, admiten una transversal de a lo sumo dos puntos.

En los complementos, de tamaño $3u+1$, habría que cubrir todas las parejas de puntos, permitiendo la pareja de un punto consigo mismo, para que fallase la conclusión. Escribir $D_x$ para la lista de índices de complementos que contienen x. Como $2(3u+1)<7u+2$, todo $D_x$ tiene por lo menos tres índices. Sumando los tamaños se obtiene $7(3u+1)=3n+1$. Hay exactamente un punto con cuatro índices, de conjunto Q, y los $W=7u+1$ restantes tienen ternas $T_x$. Estas ternas, contadas con multiplicidad, se cortan entre sí y cortan a Q.

Para cada índice i la carga $d_i$ entre las ternas es $3u$ si $i\in Q$ y $3u+1$ en otro caso. Para $i\ne j$ sea $m_{ij}$ el número de ternas que contienen ambos. Se cuentan parejas **ordenadas**. Escribir $z_{xy}=|T_x\cap T_y|$ y $s_x=|T_x\cap Q|$. Se cumplen
$$
\begin{split}
\sum_{x,y}z_{xy}&=\sum_i d_i^2=63u^2+18u+3,\\
\sum_{x,y}z_{xy}(z_{xy}-1)&=\sum_{i\ne j}m_{ij}^2,\qquad
\sum_{i\ne j}m_{ij}=6W.
\end{split}
$$
Para enteros m vale $m^2\ge(2u+1)m-u(u+1)$. Para $1\le z\le3$ vale $z(z-1)\le3(z-1)$ con igualdad sólo en uno o tres. Se obtiene
$$
(2u+1)6W-42u(u+1)
\ \le\sum_{i\ne j}m_{ij}^2
\ \le 3(63u^2+18u+3-W^2).
$$
Los dos extremos coinciden, de modo que cada $z_{xy}$ es uno o tres. Para cada x se tiene entonces
$$
2\,\#\{y:T_y=T_x\}=\sum_y(z_{xy}-1)=\sum_{i\in T_x}d_i-W=2u+2-s_x .
$$
En particular $s_x$ es par. Como cada terna corta a Q, resulta $s_x\ge2$. Pero la suma de los $s_x$ vale $12u<2W$, imposible.

Todo el argumento sólo emplea identidades de incidencias e integridad. En particular incluye $u=1$ sin invocar la clasificación por emparejamientos fraccionarios. Esta última tiene otras aplicaciones que la cuenta presente no sustituye.
