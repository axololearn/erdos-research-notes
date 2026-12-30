# Una intersección exterior acotada por el primer ensayo

30 de diciembre UTC. En las hipótesis de [dobles](dobles.md), esto es, familia r-uniforme del 616 de transversal mayor que el entero positivo t, $r\ge3$, se tiene
$$
                    13501t<2700r.                                \tag{1}
$$
Así $T(r)\le\lceil2700r/13501\rceil$. Queda lejos de alcanzar $1+\lfloor3r/16\rfloor$ en general. Usaremos [equilibrio](equilibrio.md) y [ajuste](ajuste.md) para mejorar la selección inicial de [Osorio Oviedo](frontera.md), junto con sus lemas en las condiciones allí comprobadas y el cierre por movimientos de [dobles](dobles.md).

## 1. Parámetros

Si (1) fallara, en la reducción de dobles §1 tendríamos $t\ge2700u$, pues $u=r-5t-2s+2\le r-5t$. Fijar el estado y los soportes de equilibrio (5). El coste de la compleción se justifica en ajuste. Ordenar por esos costes nuevos $C_1\le C_2\le C_3$ y usar los mismos nombres de dobles §§2–4, con
$$
 C_i=j_i+4a_i+24\Delta+7s,\quad \sum C_i\le 198\Delta+185s,\quad
 \rho\le135\Delta+126s,\quad \rho+\sigma\le270\Delta+251s .
$$
En (4) de dobles ahora $\rho'\le\rho-14\Delta-7s$. Siguen valiendo (3) y (5) de dobles. En la diagonal de su §3 hace falta $h>4\rho+4\sigma$, cierto para $h=\lfloor t/2\rfloor$, y $h>k+2\sigma+2\rho$ con $k=2\rho+\rho'+1$, también cierto por las cotas indicadas.

El recuento de la unión en esa prueba da la contradicción porque
$$
 12\rho+4\sigma+4\rho'
 \le (40/3)\sum C_i+20(2s+3\Delta)-56\Delta-28s
 \le2644u<t-4 .
$$
Así se obtiene (6) de dobles. Poner $b=\lfloor t/3\rfloor\ge900u$. Como
$$
   j_1\le42\Delta+55s,\qquad j_1+j_2\le84\Delta+110s ,
$$
se tiene $b>5\rho$, $j_2+4\rho\le650u<b$ y hay espacio suficiente para la elección simultánea de W y N y de las dos b-partes de Y de intersección $Y\setminus R_1$, pues $j_1+j_2+b<t$ y $2b\le t$. Se conserva (7) de dobles y las dos respuestas $H_1,H_2$ de su §4. En particular en $K\setminus W$ cada $H_i$ ocupa al menos $2t-j_i-\Delta-2\rho$ posiciones. Por tanto
$$
             |H_1\cap H_2\cap K|\ge t+b-j_1-j_2-2\Delta-4\rho\ge t .
$$

## 2. Dos ensayos con la tercera lista

Se usan $v,w_0$ de dobles §5. Retener esta vez las entradas D con $|S_3\setminus D|\le100u$, que son más de $.668$ de su lista por (4) de equilibrio. La media condicional de $|D\cap(U\setminus S_3)|$ está acotada por
$$
           u+(25\Delta+33.16s)/.668\le39\Delta+51s .
$$
El tercer parámetro $x_3$ puede ser tan grande como $\Delta$. Aun así la suma de los cuadrados de las frecuencias condicionales exteriores a U es a lo sumo
$$
      \Delta+x_3+3.02(s+x_3)/.668\le6.53\Delta+4.53s\le6.53u,
$$
por el recuento de coincidencias de entradas distintas y repeticiones de dobles §5.

Por Cauchy, con $M=|(H_1\cap H_2)\setminus K|$ la media de $v+w_0$ es a lo sumo
$$
                 51u+\sqrt{6.53u M}.                              \tag{2}
$$
En efecto $S_3=Y+Z$ es disjunto de X y $K\subset U$, de modo que los puntos dentro de U cobrados en los dos términos se descuentan de una sola vez.

Primero usar $M\le r\le5t+3u$. Entonces (2) es menor que b, pues
$$
   51u+\sqrt{6.53u(5t+3u)}+1<t/3 .
$$
Así para alguna entrada la intersección triple de $H_1,H_2,D$ tiene a lo sumo $v+w_0+2b\le t$ puntos. Dentro de Y y Z queda en J y N, por las omisiones de $H_1,H_2$. La cota (tri) de O implica ahora $|H_1\cap H_2|\le2t+u$. Por §1 resulta $M\le t+u$.

Segundo usar (2) con este valor mejorado, **sobre la misma lista**, permitiendo una entrada nueva. Como
$$
           51u+\sqrt{6.53u(t+u)}+5\rho+1<t/3 ,
$$
se obtiene D con $v+w_0<b-5\rho$. Para las dos raíces se puede dividir todo por t y usar $u/t\le1/2700$, $1\le u$ y $\rho\le135u$.

## 3. Cierre

Aplicar dobles §6 con $100u$ en vez de $120u$ en el déficit de la tercera fila. La misma cuenta de las cuatro filas da
$$
        b\le4\rho+j_1/2+(j_1+j_2)+(C_1+j_1)+100u+4\Delta+3s+\Delta .
$$
Como $(j_1+j_2)+(C_1+j_1)\le(4/3)\sum C_i-3(24\Delta+7s)\le192\Delta+226s$, resulta $b\le858\Delta+861s<900u$. Esta contradicción prueba (1).
