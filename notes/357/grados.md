# Uniones con interceptos polinómicos de grado fijo

Conservamos las [hipótesis de las filas](filas.md), incluida la banda $|A_i-H-Ti|\le Cpd$. Sustituimos la condición de las segundas diferencias por la siguiente, para un entero fijo $r\ge1$. Existe un polinomio real G de grado a lo sumo r y números reales $D_i$ para $0\le i<d-1$ tales que
$$
     |D_i-(A_{i+1}-A_i)|\le Cp,\qquad D_i-G(i)\in P\mathbb Z,\qquad P\ge cpd.
$$
**Se mantiene $m\ll_{r,c,C}p^2$.** Esto incluye interceptos dados, módulo P, por un polinomio de grado a lo sumo $r+1$, incluso con errores cuyos incrementos son $O(p)$. La consecuencia para multiplicadores $\gg p^2$ sigue siendo $m\ll N^{2/3}$ cuando d es suficientemente grande.

## Un lema de levantamiento

Sea $F_i$ una sucesión real en $0\le i<L$, congruente módulo P con un polinomio de grado a lo sumo r. Escribamos $\|x\|_P=\operatorname{dist}(x,P\mathbb Z)$. Si L es suficientemente grande en función de r y
$$
   \sum_{i<L}\|F_i\|_P \le EL,\qquad E\le\delta_r P
$$
para cierta constante positiva suficientemente pequeña, entonces hay un polinomio real Q de grado a lo sumo r con $F_i-Q(i)\in P\mathbb Z$ y
$$
   \sup_{0\le x\le L-1}|Q(x)|+L\sup_{0\le x\le L-1}|Q'(x)|\ll_r E.
$$

Para cada índice i escoger un signo $\sigma\in\{-1,1\}$ que permita avanzar al menos $(L-1)/2$ posiciones. Para todo entero $1\le h\le\lfloor(L-1)/(2(r+1))\rfloor$ la diferencia de orden $r+1$ y paso $\sigma h$ es nula módulo P. Luego
$$
 \|F_i\|_P\le \sum_{j=1}^{r+1}\binom{r+1}{j}\|F_{i+j\sigma h}\|_P.
$$
Para cada j los índices recorridos por h son distintos. Promediar en h da $\max_i\|F_i\|_P\ll_r E$. Tomemos los representantes $Q_i$ de mínimo valor absoluto. Ahora las diferencias consecutivas de orden $r+1$ son múltiplos de P y tienen valor absoluto menor que P para $\delta_r$ pequeño. Se anulan, de modo que $Q_i=Q(i)$ por interpolación en las primeras $r+1$ posiciones y recurrencia. En la variable $y=x/(L-1)$ se puede interpolar ese mismo polinomio en los nodos $\lfloor j(L-1)/r\rfloor/(L-1)$, con $0\le j\le r$. Su separación mínima es al menos $1/(2r)$. Las bases de Lagrange y sus derivadas en $[0,1]$ quedan acotadas en función de r. Volviendo a x obtenemos las dos cotas.

## Prueba para las filas

Podemos suponer $d\ge C_0 p$ con $C_0$ suficientemente grande. Como en [el caso cuadrático](filas.md), para $k_i=t_i+1-s_{i+1}$ se obtiene
$$
  D_i=k_iB_i+O(p),\quad |k_i|\le p,\quad m=\sum_i k_i+O(p).
$$
Si $\Delta$ denota diferencia hacia adelante, las pendientes varían $O_r(1)$ en r pasos, de modo que
$$
                  \Delta^r D_i=B_i\Delta^r k_i+O_r(p).
$$
Los valores V del lado izquierdo son congruentes módulo P y $O_r(pd)$, luego sólo hay $O_r(1)$ posibles. Si $a=\Delta^r k_i\ne0$, entonces $|a|\asymp_r|V|/d$ por $d\ge C_0 p$. Para cada V que admite tal a, hay $O_r(|V|/d)$ opciones de a, cada una con $O_r(1+p/|a|)$ índices por la separación de las pendientes. En total hay $O_r(p)$ índices con $a\ne0$. Las constantes pueden depender también de c y C.

Cortar justo después de cada uno de esos índices. Dentro de cada tramo todas las diferencias de orden r de D que caben en él son $O_r(p)$ y congruentes, luego iguales. Así $F_i=D_i-T$ es polinómica de grado a lo sumo r en cada tramo, incluidos los cortos por interpolación. En cada uno se descompone en $O_r(1)$ intervalos de signo débil constante por el número de raíces, tratando aparte el polinomio nulo. En cualquier intervalo la suma de F vale $O(pd)$ por telescopaje de la banda afín, con $O(pd)$ más por los errores admitidos en D. Sumando,
$$
                  \sum_i |F_i|\ll_r p^2 d.
$$
Se aplica el lema con $L=d-1$ y $E=C_1p^2$, tomando $C_0$ suficientemente grande una vez fijado $C_1$. Se obtiene $|Q(i)|<P/2$. Si $F_i\ne Q(i)$ se tiene $|F_i|\ge P/2$. Esto ocurre en $O_r(p)$ posiciones, que se descartan a un coste total $O_r(p^2)$ en $\sum |k_i|$.

En las $O_r(p)$ rachas restantes de posiciones consecutivas se tiene $D_i=T+Q(i)$. Por ello $|\Delta D_i|\ll_r p^2/d$ dentro de cada racha. De $B_i|\Delta k_i|\ll_r p+p^2/d$ se deduce que k es constante en ella por integridad. Para una racha $[v,w]$, comparar los extremos da
$$
      (w-v)|k|\ll_r (w-v)p^2/d+p.
$$
Añadiendo el último $|k|\le p$ de cada una y sumando todas las rachas se obtiene $\sum |k_i|\ll_r p^2$, como se quería.

## Alcance en Lean

[P357Lift](../../lean/Erdos/P357Lift.lean) verifica cuatro pasos finitos. En average se promedia una desigualdad con aplicaciones inyectivas separadas para cada sumando. En vanish se deduce la anulación de una combinación lineal congruente con cero bajo la cota estricta sobre los representantes. En deviations se acota el número de posiciones discrepantes y en join se usa la separación al comparar los dos extremos de una racha. La deducción de las identidades de diferencias de orden alto, la interpolación, la cuenta de cortes y la conclusión asintótica quedan en el texto. Se revisaron [los grados](../review-357-grados.md) y [el levantamiento](../review-357-levantar.md).
