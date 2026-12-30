# Hasta dónde se pueden fijar las congruencias de un mismo n

30 de diciembre UTC. [Antecedentes](frontera.md). Combinación de [paridad](paridad.md) y [unidades](unidades.md). Esta vez se exigen las **verdaderas** congruencias $X_d\equiv n-d$ en todos los módulos hasta y. Los restos en las otras clases se exigen en esperanza. El peso es el inverso del índice d, no el de la distancia efectiva a n. Se obtiene una limitación de este método, sin contraejemplo al 1210.

## 1. Resultado

Existe un entero absoluto C con la siguiente propiedad. Tomar Y entero grande, $n=Y^C$, $L=\log\log Y$ y cualquier real y tal que
$$
             \sqrt{\log Y}\le y\le (\log Y)/10 .
$$
Hay una ley de enteros distintos $n(1-1/Y)<X_d<n$ para los índices $d_0\le d\le Y$, con $d_0=\lceil\exp(L^4)\rceil$, y una elección aleatoria S entre esos índices, tales que

1. $X_d\equiv n-d\bmod q$ siempre, para todo $q\le y$.
2. Para todo intervalo I de índices, todo módulo q y toda clase a,
$$
       \left|\sum_{d\in I}\Pr(X_d\equiv a\bmod q)-|I|/q\right|<1.
$$
3. En toda realización los $X_d$ para $d\in S$ son coprimos dos a dos, sin divisor primo hasta d inclusive, y
$$
         \mathbb E\sum_{d\in S}\frac1d\ge
                         2\log\log n-\log y-O(1).                   \tag{1}
$$

Por ejemplo con $y=(\log Y)/\log\log Y$ queda un exceso sobre $\log\log n$ de al menos $\log\log\log Y-O(1)$. En cambio imponer 1 incluso hasta $(1+\epsilon)\log n$, para cualquier $\epsilon>0$ fija, determinaría $X_d=n-d$ por el tamaño del mínimo común múltiplo. Allí la cuestión deja de ser una relajación, pues 2 es automática.

## 2. La distribución de los factores grandes

Poner $J=\lceil\log y\rceil$, $z=e^J$ y $W=\operatorname{mcm}(1,\ldots,\lfloor z\rfloor)$. Se tiene $L/2\le J\le L$ y $W\le Y$ por el teorema del número primo. En cada d escribir $x=\log d$, $h=\log x$, $v=\min(h,J)$, $r=v/J$. Tomar la distribución L de paridad §§2–3, aquí denominada $\mathcal L_d$, con J tal como se acaba de elegir y
$$
            N=\left\lceil\frac{x}{r}\left(1+\frac{K}{v}\right)\right\rceil ,
$$
para K absoluto grande a fijar. No se hace aquí la sustitución de paridad §4. Son primos asignados los consecutivos desde z a los que se otorgan grados j en $[J,N]$. El nuevo J sigue siendo entero y tendiendo a infinito. El argumento de asignación de paridad (2) no usa ninguna relación entre J y N.

Para una muestra $m'_d$ de $\mathcal L_d$ se tiene, uniformemente en d y Y grandes,
$$
 \begin{split}
 &m'_d\le Y^2,\qquad (m'_d,W)=1,\qquad
                 \sup_m\Pr(m'_d=m)\le \epsilon_d,\\
 &\sup_{(q,W)=1}\left|\Pr(q\mid m'_d)-1/q\right|\le\epsilon_d,
                 \qquad \epsilon_d=d^{-1}\exp(-x/J),\\
 &\Pr(m'_d\text{ primo mayor que }d)
              \ge \frac{2e^\gamma J}{x}\big(r-O(1/J)\big).           \tag{2}
 \end{split}
$$
Para comprobarlo, $v\ge4\log L$ para L grande y $N\gg L^4$. En las cotas de coeficientes sustituir el radio de paridad §3 por $R=\exp(r-c/J)$, con c absoluta suficientemente grande. Igual que allí $X_p(R)\le1/2$ para los monomios de grado $\ell_p$, y $V(R)=O(J)$. Se tiene
$$
  U(R)\le \sum_{j<J}e^{rj}/j
            \ll e^{v/2}\log J + e^v/(Jr)\ll x/v .
$$
Para la primera suma se separa en $J/2$ y para la última cota se usa $e^v\le x$, $v\ge4\log L$. Por tanto los errores por coeficientes en paridad (4) y en las masas puntuales son a lo sumo
$$
        \exp(-Nr+cN/J+O(x/v))\le \exp(-x-2x/J)
$$
tomando primero c y luego K grande, pues $N/J=(x/v)(1+o(1))$. Esto permite absorber el coste de normalización. Cuando $\ell(q)>N$ o hay un primo no asignado mayor que z, el coste $1/q\le\exp(-N+O(N/J))$ obedece la misma cota al ampliar K. El soporte está en $[1,\exp(N+O(N/J))]$. Como $x/v$ crece con x para $h>1$ y $v=J$ en el extremo superior, $N\le(1+o(1))\log Y$ uniformemente.

Para la última línea de (2) bastan de nuevo los grados entre $N-\sqrt N$ y N. El logaritmo de todos sus primos es al menos $(1-O(1/J))(N-\sqrt N)>x$ por la elección de K. La masa de $e^U$ en grados superiores a $\sqrt N$ es una fracción $O(J/\sqrt N)=O(1/J)$ del total. Como $e^{U(1)}=e^\gamma J(1+O(1/J))$, se obtiene una probabilidad al menos $2e^\gamma J(1-O(1/J))/N$. Finalmente $x/N\ge r-O(1/J)$ pues $r/v=1/J$. Esto da (2).

## 3. Fijación de W y de las otras clases

Se tiene $\sum_{d=d_0}^Y\epsilon_d=o(1)$ por integración, ya que $\log d_0\ge L^4$. Como en paridad §5, acoplar los $m'_d$ de modo que sean distintos. Para cada primo $p\mid W$ escribir $e=v_p(W)$ y $s=\min(v_p(n-d),e)$. Si $s<e$ fijar $b_p=s$. Si $s=e$ poner $b_p=e+Z_p$ con $\Pr(Z_p\ge k)=p^{-k}$ para $k\ge0$. Tomar estos incrementos independientes entre sí y de $m'_d$. Son las valoraciones de una elevación uniforme de $n-d\bmod W$ a potencias superiores de esos primos.

Escribir $b=\prod_{p\mid W}p^{b_p}$. Podemos exigir $b\le Y^3$ resorteando los incrementos cuando se exceda este límite. El cambio de probabilidad en cada suceso es $O(Y^{-3/2+o(1)})$. En efecto, la parte sin incrementos es a lo sumo W, y
$$
  \mathbb E\left[\left(\prod_{s=e}p^{Z_p}\right)^{3/4}\right]
       \le\prod_{p\le z}(1-p^{-1/4})^{-1}
       \le\exp(O(z^{3/4}))=Y^{o(1)} .
$$

Poner $m_d=bm'_d\le Y^5$. Tomar $T=Y^{16}$ y $C=32\lceil B+1\rceil+30$, con B el exponente de unidades §1. Para cada d aplicar unidades §§1–2 con los dos intervalos de extremos
$$
      (1-1/(3Y))\sqrt{n/m_d},\qquad (1-1/(4Y))\sqrt{n/m_d},
$$
de longitud al menos $T^B$. Condicionar esa ley de $(u_d,v_d)$ a
$$
                 m_du_dv_d\equiv n-d\bmod W .                         \tag{3}
$$
La condición es posible ya que coinciden los máximos comunes divisores con W. Su probabilidad previa es al menos $1/W$. Tomar estas parejas independientemente entre los d dados los $m_d$ y escribir $X_d=m_du_dv_d$. La parte de $X_d$ soportada en primos entre z y T inclusive recupera $m'_d$, por lo que hay distinción. Se cumplen el intervalo y las congruencias pequeñas.

Para $q\le Y^{14}$ poner $g=(q,W)$. La distribución en cada clase a difiere en a lo sumo $2\epsilon_d+O(Y^{-3/2+o(1)})$ de
$$
       \frac gq\,\mathbf1_{n-d\equiv a\bmod g}.                      \tag{4}
$$
En efecto $\operatorname{mcm}(q,W)\le T$, por lo que antes de (3) el producto de unidades es uniforme en ese módulo. Las componentes primas son independientes y (3) las condiciona por separado. Para los primos de W, ignorando por ahora el recorte en b, se obtiene la elevación uniforme de $n-d\bmod W$. Cuando $s<e$ la parte invertible queda fija módulo $p^{e-s}$ y uniforme en las cifras posteriores. Cuando $s=e$, la parte invertible es uniforme y los ceros extra tienen la cola geométrica indicada. Esta ley no depende de $m'_d$. Para el mayor divisor h de q coprimo con W, la ley de la clase es la de $m'_d$ por una unidad uniforme módulo h. El mismo argumento de inclusión-exclusión de unidades §3 y (2) da una diferencia a lo sumo $2\epsilon_d$ con $1/h$ para cada clase. El coste del recorte es el de cambiar la ley de los incrementos antes de aplicar el núcleo condicional. No se multiplica por W.

Si $q\mid W$ la ley es determinista y el error en el intervalo es menor que uno. En caso contrario, al sumar (4) sobre un intervalo I, el error con $|I|/q$ es a lo sumo $g/q\le1/2$, quedando margen para los errores sumables.

## 4. Módulos restantes y peso

Para $q>Y^{14}$ con factores primos a lo sumo $Y^6$ tomar un divisor en $[Y^8,Y^{14}]$. Para éste basta la estimación (4), con $g\le W\le Y$. Para q con un primo $P>Y^6$, m es invertible módulo P. La cota de unidades §4 antes de imponer (3) es $O((\log Y)/Y^6)$ por clase, de modo que después de imponer (3) es $O((\log Y)/Y^5)$ aun con los m fijos. Todas estas cotas se suman a $o(1)$ sobre los índices. En particular el argumento de unidades §4 permite condicionar para cada lista de m a que los productos $u_dv_d$ sean coprimos por parejas. Cada producto tiene $O_C(1)$ factores primos, todos mayores que T, y la pérdida en probabilidad por la unión sobre parejas es $O_C((\log Y)/Y^3)$. Esto no perturba las congruencias en W y cabe dentro del margen en los demás módulos.

Seleccionar
$$
     S=\{d:(n-d,W)=1,\ m'_d\text{ primo mayor que }d\}.
$$
En cada uno de esos índices $b=1$ y los primos $m'_d$ son distintos. Se obtienen las dos propiedades de los factores del punto 3 del enunciado.

En cada intervalo diádico $[D,2D)$ desde $d_0$, incluyendo los prefijos, contar los d con $(n-d,W)=1$ por el lema fundamental de criba en dimensión uno, con nivel $\sqrt D$ y corte z. El recuento es la longitud por
$$
        \prod_{p\le z}(1-1/p)=e^{-\gamma}J^{-1}(1+O(1/J))
$$
más error aditivo $O(D/J^3)$. En efecto el resto por divisor tiene módulo a lo sumo uno y el parámetro $\log D/(2J)$ es $\gg L^3$. La misma cota vale para los tramos inicial y final del recorrido. Aplicar (2) y sumar por partes en esas bandas con el peso decreciente
$$
        \frac{2e^\gamma}{d\log d}\big(\min(\log\log d,J)-C_0\big)
$$
para $C_0$ grande fijo. El error del recuento cuesta a lo sumo $O(L/J^2)$ por suma de $O(1/(J^2\log D))$ en diádicos. El error relativo de Mertens y el término constante del peso cuestan $O(L/J)=O(1)$. Al comparar con la integral de variable $h=\log\log d$ queda
$$
   \mathbb E\sum_{d\in S}1/d\ge
          \int_{4\log L}^{L} 2\min(h/J,1)\,dh-O(1)
          = 2L-J-O(1),
$$
pues $(\log L)^2/J=o(1)$. Esto prueba (1) al sustituir $n=Y^C$ y $J=\log y+O(1)$.

## 5. En orden

Las realizaciones pueden incluso satisfacer $X_d>X_{d+1}$ para todo d. Basta cambiar los dos intervalos de §3 por el de extremos
$$
    \left(1-\frac{d+1/2}{3Y^2}\right)\sqrt{n/m_d},
   \qquad
    \left(1-\frac d{3Y^2}\right)\sqrt{n/m_d}.
$$
Su longitud sigue siendo mayor que $T^B$. Los intervalos resultantes para $X_d$ están en orden estricto y dentro de la ventana anunciada. El nivel de las posiciones queda fijado a escala $n/Y^2$, que es grande comparada con la distancia uno entre enteros consecutivos.

## 6. Variante determinista para divisibilidad

Si se tolera una pérdida en los restos de **divisibilidad**, se obtienen enteros y S deterministas. Se conservan el orden de §5, las congruencias de §1.1 y toda la conclusión de §1.3 sin esperanza. En lugar de §1.2, para todo intervalo I de índices y $q\ge1$,
$$
  \left|\#\{d\in I:q\mid X_d\}-|I|/q\right|
  \le \begin{cases}
      O((\log Y)^3), &q\text{ potencia prima},\\
      Y^{O(1/\log\log Y)}, &\text{siempre}.
      \end{cases}                                                     \tag{5}
$$
Para $q\mid W$ se mantiene el error menor que uno. En particular (5) no aborda las clases distintas de cero fuera de W.

Retener las distribuciones marginales de $m_d$ y los indicadores de S de §4 antes del redondeo. Puesto que $m_d$ determina ambos, se puede trabajar por filas d, cada una de las cuales distribuye una unidad de peso entre las opciones m. Recordar que $q\mid X_d$ equivale a $q\mid m_d$ para $q\le T$. En una opción marcada, es decir aquella donde $d\in S$, reemplazar m por un primo fijo $P_d$ del intervalo $(Y^6,Y^7)$, distinto por fila. Hay suficientes por el teorema del número primo. Esto preserva el hecho de ser una unidad módulo W y conserva el objetivo
$\sum_{d\in S}1/d$. El cambio de los recuentos esperados es menor o igual que uno en cada módulo y cada intervalo, pues sólo cambia la divisibilidad por el primo eliminado o el insertado. Cada primo eliminado como opción marcada tenía masa sumada sobre las filas a lo sumo $\sum_d\epsilon_d<1$ por (2), y los nuevos son distintos. En las demás opciones se conserva m.

Para cada intervalo diádico de índices del árbol binario sobre $[1,2^{\lceil\log_2 Y\rceil}]$ y cada $2\le q\le T$, registrar el recuento de opciones en esas filas que son múltiplos de q, con sus pesos. Separar los recuentos para potencias primas del resto. Una columna, es decir una opción en una fila, participa en a lo sumo
$$
         D_1=O((\log Y)^2),\qquad
         D_2=Y^{O(1/\log\log Y)}
$$
restricciones respectivas. Se pueden tomar los máximos efectivos o al menos uno. Cada entero es menor que $Y^7$, luego tiene $O(\log Y)$ divisores potencia de primo y en total $Y^{O(1/\log\log Y)}$ divisores. Para esta última estimación los primos hasta $\sqrt{\log Y}$ aportan a lo sumo $(1+7\log_2 Y)^{\sqrt{\log Y}}$ y los mayores figuran con multiplicidad total $O(\log Y/\log\log Y)$. Hay $O(\log Y)$ intervalos del árbol que contienen un índice dado.

Aplicar el argumento de redondeo de Beck y Fiala a las variables aún estrictamente entre cero y uno. Si hay f variables así, conservar las sumas de las filas correspondientes, que son a lo sumo $f/2$ restricciones porque sus sumas son enteras. En cada familia i conservar las restricciones que aún tocan a más de $5D_i$ variables fraccionarias. Son a lo sumo $f/5$ por incidencias en cada familia. Hay por tanto una dirección no nula que conserva todas esas igualdades si $f>0$. Escoger su signo para no disminuir el objetivo lineal y avanzar hasta fijar alguna variable en cero o en uno. Las variables ya fijadas no se mueven. Una vez que una restricción deja de conservarse, el cambio total respecto de su valor original es a lo sumo $5D_i$, pues sólo quedan esas variables en su soporte. Al final queda una opción por fila. Cualquier intervalo se descompone en $O(\log Y)$ intervalos del árbol, lo que da los errores de (5) para $q\le T$.

Por último usar los intervalos de §5 con los m definitivos, aún de longitud superior a $T^B$. Elegir sucesivamente las parejas imponiendo (3) y evitando todos los primos grandes usados en las anteriores. La cota de §4 para la clase cero de cada primo mayor que T, junto con $O_C(Y)$ prohibiciones, asegura probabilidad positiva. Los nuevos $P_d$ también son menores que T. Para $q>T$ sólo puede haber un múltiplo, pues cada m es menor que T y ningún primo superior a T se repite entre las parejas. El orden de §5 garantiza distinción sin usar la inyectividad de las opciones no marcadas. Las marcadas dan números coprimos por construcción y la selección alcanza la cota inferior (1).
