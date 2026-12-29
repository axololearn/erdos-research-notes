# El coste en columnas de mantener dos tercios de las entradas

29 de diciembre de 2026 UTC. Restricción para la [versión rectangular](anchas.md) del problema 810. Se trabaja sin presuponer regularidad.

## Teorema

Sean m el número de filas y n el número de columnas, con a lo sumo n colores en una coloración propia con todo rectángulo lleno multicolor. Si la densidad $\rho$ de entradas presentes es al menos $2/3$, entonces
$$
                   n\ge \frac{(2m/3-5)_+^2}{9}.                        \tag{1}
$$
Aquí $v_+=\max(v,0)$. Más generalmente, si $1/2\le\rho\le1$, $a=m\rho$ y $b=2m+1-3a$, se tiene
$$
       n\ \ge\
       \frac{8\big((\rho-1/2)a-1/2-(1-\rho)b\big)_+^2}{1+b}.           \tag{2}
$$
En particular, si $\rho\ge 2/3-O(1/m)$, es necesario $n=\Omega(m^2)$. Si $m=3k+1$ y se alcanza la igualdad en el [teorema de la anchura](anchas.md), con $k\ge1$, se obtiene la estimación más fuerte
$$
                     n\ge 2k+1+\frac{3k^3}{2k+1}.                      \tag{3}
$$
Son condiciones necesarias. La [cota local de un medio](mitad.md) es asintóticamente más fuerte para m comparable con n.

## 1. Dos matrices de segundos momentos

Usar los conjuntos de filas $S_y,U_c$ y los tamaños $s_y,u_c$ de [anchas](anchas.md). Las listas de columnas y colores, con vacíos si se requieren, tienen ambas longitud n. Denotar también por S y U las matrices de tamaño $m\times n$ de sus indicadores y escribir
$$
                 M=SS^\top/n,\qquad N=UU^\top/n.
$$
La diagonal común p registra las proporciones de llenado de las filas. En efecto el número de entradas de una fila es el número de colores que ve. Poner
$$
             L=p\mathbf1^\top+\mathbf1p^\top+
                            \operatorname{diag}(p)-2M-N .
$$
La diagonal es cero. En dos filas distintas i,j, las columnas comunes usan $2nM_{ij}$ colores diferentes. Hay $n(p_i+p_j-N_{ij})$ colores en la unión de las dos filas. Por tanto $0\le L_{ij}\le1$. Para las varianzas $V_s,V_u$ de los tamaños bajo elección uniforme, sumar las entradas da
$$
        \sum_{i,j}L_{ij}=(2m+1)a-3a^2-2V_s-V_u=ab-2V_s-V_u.            \tag{4}
$$
En particular $V_u+2V_s\le ab$ y $b\ge0$.

Sean $P=I-\mathbf1\mathbf1^\top/m$, $M_0=PMP$, $N_0=PNP$. Para un color c y una columna y **independientes y uniformes** tomar
$$
       Z_{cy}=|U_c\cap S_y|-u_c s_y/m .
$$
Al desarrollar el cuadrado del producto de las dos columnas proyectadas resulta
$$
 \begin{aligned}
 8\,\mathbb E Z_{cy}^2
 &=8\operatorname{tr}(M_0N_0)
    =\|2M_0+N_0\|_F^2-\|2M_0-N_0\|_F^2\\
 &\le\|P(\operatorname{diag}(p)-L)P\|_F^2
 \le\sum_i p_i^2+\sum_{ij} L_{ij}^2
 \le a(1+b).
 \end{aligned}                                                       \tag{5}
$$
Las proyecciones ortogonales no aumentan la norma de Frobenius.

## 2. Si el color se usa en la columna

Llamar E al conjunto de parejas $(c,y)$ donde el color c aparece en y. Hay $na$ parejas distintas porque la coloración es propia. A color fijo, al sumar $|U_c\cap S_y|$ en sus $u_c$ columnas, cuentan sus $u_c$ propias celdas y a lo sumo una cruzada para cada pareja de ellas. Así
$$
             \frac1n\sum_E|U_c\cap S_y|
                       \le (a^2+V_u+a)/2.                              \tag{6}
$$
Por otro lado
$$
 \frac1{mn}\sum_E u_c s_y
      \ge a^3/m+(\rho-1/2)(V_u+V_s).
$$
En efecto, al escribir $u_c=a+(u_c-a)$ y $s_y=a+(s_y-a)$, los términos lineales suman $\rho(V_u+V_s)$ después de dividir por mn, pues cada c aparece $u_c$ veces y cada y aparece $s_y$ veces. El término cruzado se acota por abajo por el negativo de la semisuma de los cuadrados de las desviaciones, y cada tamaño es a lo sumo m.

Restando (6), usando $\rho\ge1/2$ y (4),
$$
   -\frac1n\sum_E Z_{cy}
   \ge (\rho-1/2)a^2-a/2-(1-\rho)V_u+(\rho-1/2)V_s
   \ge a\big((\rho-1/2)a-1/2-(1-\rho)b\big).
$$
Cauchy–Schwarz y (5) dan
$$
       \left(\frac1n\sum_E Z_{cy}\right)^2
                     \le na\,\mathbb E Z_{cy}^2
                     \le na^2(1+b)/8.
$$
Esto demuestra (2). Para $\rho\ge2/3$, $b\le1$ y el término entre paréntesis de (2) es al menos $(a-5)/6$, lo que da (1).

## 3. Igualdad cuando m es congruente con uno

Si $m=3k+1$ y $a=d=2k+1$, se tiene $b=0$. Por (4), $L=0$ y todos los tamaños valen d. En cada fila i sumar la identidad de L a lo largo de esa fila da $0=(m+1-3d)p_i+d$, luego $p_i=d/m=\rho$. Se sigue que
$$
       2M_0+N_0=\rho P,\qquad
       \operatorname{tr} M_0=\operatorname{tr} N_0
                          =d-d^2/m=\rho(m-1)/3 .
$$
En particular
$$
  \operatorname{tr}(M_0N_0)=
  \rho\operatorname{tr}M_0-2\operatorname{tr}(M_0^2)
     \le \rho^2(m-1)/9
$$
por Cauchy–Schwarz en el espacio de dimensión $m-1$.

Para c e y elegidos independientemente volver a las ausencias. Poner $R=|U_c^c\cap S_y^c|$ con complementos dentro de las m filas. Se tiene $R=k^2/m+Z_{cy}$ y $\mathbb E Z_{cy}=0$ por la constancia de p. Cuando $(c,y)\in E$ se tiene $R=0$, pues la igualdad en [anchas, (1)](anchas.md#1-dos-cuentas-de-ausencias) obliga a que cada ausencia en y corresponda a una fila del color c. Por tanto $\mathbb P(R=0)\ge d/n$. La desigualdad de Cauchy–Schwarz aplicada a $R\mathbf1_{R\ne0}$ implica
$$
  \frac dn\le\frac{\operatorname{Var} R}{(\mathbb E R)^2+\operatorname{Var} R}
   \le\frac{\rho^2(m-1)/9}{k^4/m^2+\rho^2(m-1)/9}.
$$
Reordenar da (3).

Todavía puede redondearse el miembro derecho de (3) hacia el siguiente múltiplo de m si no lo fuera ya, como señala el [dictamen 35](../review-810-35.md). Cada fila tiene exactamente $nd/m$ entradas y $3d-2m=1$ implica que m y d son coprimos.
