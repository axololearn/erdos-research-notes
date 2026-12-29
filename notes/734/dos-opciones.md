# Obstrucción por dos opciones con traslaciones dispersas

Borrador del 29 de diciembre de 2026 UTC. Se trata de un resultado parcial. La cuestión original pide una construcción sin hipótesis adicionales. Véase la [formulación de Erdős y Purdy de 1978, pp. 207–208](https://users.renyi.hu/~p_erdos/1978-42.pdf).

## Enunciado

Sea $G$ un grupo finito de orden $q$, sin condición de conmutatividad. Para $1\le i\le m$ sea $f_i:G\to\{0,1\}$. Supóngase que $m\asymp q$ y que, para cada pareja de índices distintos, hay un $t_{ij}=t_{ji}\in G$ tal que
$$
 f_i(h)f_j(h)+f_i(t_{ij}h)f_j(t_{ij}h)=1\qquad(h\in G).
$$
Supóngase además que, fijado $i$, cada valor de $t_{ij}$ se repite a lo sumo $L$ veces, con $L$ constante. No es necesario que $t_{ij}$ sea una involución.

**Conclusión.** Para algún entero $k\ge m/2$ existen $\gg\log m$ elementos $h$ con $\sum_i f_i(h)=k$. Las constantes dependen sólo de $L$ y de la comparación entre $q$ y $m$.

Aplicación a diseños desarrollados. Considérense $m$ filas de puntos de la forma $\{i\}\times D$, con $D$ otro grupo, de orden $q/2$. Para cada $h$ hay etiquetas $a_i(h)\in D$. Formar, para cada $h$ y $z\in D$, el bloque
$$
 \{(i,a_i(h)z):f_i(h)=1\},
$$
descartando tamaños inferiores a dos. Para cada par $i\ne j$ poner $p_{ij}(h)=a_i(h)a_j(h)^{-1}$. Exigir, **para todo $h\in G$**, que $p_{ij}^{-1}(p_{ij}(h))=\{h,t_{ij}h\}$ sea un conjunto de cardinal dos. Esto fuerza $t_{ij}^2=1$ en esta aplicación. Si cada par entre filas se cubre exactamente una vez contando los índices $(h,z)$, se cumple la identidad. En efecto, para etiquetas $x,y$ de las filas $i,j$ la condición es $xy^{-1}=p_{ij}(h)$ con ambas filas activas, y queda determinado $z=a_i(h)^{-1}x$. La [revisión](../review-734-1.md) explica con un testigo por qué se exige el cuantificador sobre todo $h$. Los pares en una misma fila pueden cubrirse por separado. Bajo la dispersión anterior, algún tamaño se repite $\gg\sqrt n\log n$ veces, con $n=mq/2$. En efecto, por la unicidad de los pares no se duplican bloques desarrollados de tamaño al menos dos. No se supone que las etiquetas procedan de rectas ni que el grupo de etiquetas coincida con el de parámetros. La aplicación de campo obtenida al proyectar rectas por un subgrupo aditivo de orden dos ya queda excluida por el [resultado de López Sanz sobre cubiertas por rectas](https://github.com/llopez-s/erdos-734-sloped-designs/tree/main/projective).

## Prueba

Todas las medias son uniformes. En las parejas se usan índices ordenados distintos. Escribamos $v(h)=m^{-1}\sum_i f_i(h)$, $F_{ij}=f_i f_j$ y $w=\mathbb E_{i\ne j} F_{ij}$. Entonces
$$
 w=(m v^2-v)/(m-1),\qquad \mathbb E_h w=1/2.
$$
Cada producto tiene media $1/2$ porque la traslación es biyectiva.

### Una cota vectorial

Para cualquier función $b(h)$ con valores en un espacio euclídeo y norma puntual a lo sumo uno,
$$
 \mathbb E_{i\ne j}\big\|\mathbb E_h (F_{ij}(h)-w(h))b(h)\big\|^2\le C/m. \tag{1}
$$
En efecto, la matriz de Gram de los $f_i$ para el producto escalar de media es $J/2+\operatorname{diag}(\mathbb E f_i-1/2)$. Al centrar $r_i=f_i-v$ desaparece el primer sumando y la norma de operador queda acotada por uno. Bessel, aplicado en cada componente, da $\sum_i\|\mathbb E_h r_i b\|^2\le1$. Para índices independientes, con repeticiones, expandir $F_{ij}-v^2=r_i f_j+v r_j$ y aplicar la misma cota con $j$ fijo al primer término. Condicionar a $i\ne j$ cuesta un factor $m/(m-1)$. Reemplazar $v^2$ por la media condicional $w$ sólo reduce la media del cuadrado.

### Recuperar los soportes de promedios suavizados

Definir
$$
 g_i(h)=\frac1{m-1}\sum_{j\ne i}(1-f_i(t_{ij}h)).
$$
Si $f_i(h)=0$ entonces $g_i(h)=0$. Fijado $h$, para dos índices con $f_i(h)=f_j(h)=1$ al menos uno aporta un cero en el lugar trasladado común. Por ello el conjunto $S=\{i:f_i(h)=1,\ g_i(h)\le u\}$ satisface $\binom{|S|}{2}\le |S|(m-1)u$. En particular
$$
 m^{-1}|S|\le m^{-1}+2u. \tag{2}
$$

Llamaremos coste de una función $a(h)$ a cualquier cota $K$ para la que exista una representación $a(sh)=\langle A(s),B(h)\rangle$ con $\sup_s\|A(s)\|\cdot\sup_h\|B(h)\|\le K$. Los costes se suman al sumar funciones y se multiplican al multiplicarlas, por suma directa tras equilibrar las dos normas, y por producto tensorial, respectivamente. La constante uno tiene coste uno. Cada $g_i$ tiene coste $K_0=\sqrt{Lq/(m-1)}$: en $g_i(sh)$ usar como primera componente el vector de probabilidades de $t_{ij}s$ para $j$ uniforme, de norma a lo sumo $\sqrt{L/(m-1)}$, y como segunda el vector $(1-f_i(xh))_{x\in G}$ de norma a lo sumo $\sqrt q$.

Para un entero $d\ge2$ usemos el polinomio
$$
 P_d(u)=\left|d^{-1}\sum_{r=0}^{d-1} e^{ir\theta}\right|^4,\qquad \cos\theta=1-2u.
$$
Es el cuadrado de $d^{-2}(d+2\sum_{r=1}^{d-1}(d-r)T_r(1-2u))$, con $T_r$ los polinomios de Chebyshev. Satisface $P_d(0)=1$ y $0\le P_d(u)\le\min(1,d^{-4}u^{-2})$ en $(0,1]$ por la suma geométrica. La recurrencia $T_{r+1}=2xT_r-T_{r-1}$, con $T_0=1,T_1=x$, da coste a lo sumo $(2(1+2K_0)+1)^r$ para $T_r(1-2g_i)$. Así $1-P_d(g_i)$ tiene coste a lo sumo $C_0^d$ con $C_0>1$ uniforme.

Póngase $V=\mathbb E_i(1-P_d(g_i))$. Tenemos $0\le V\le v$ y, **uniformemente en $h$**, $v-V=O(d^{-2}+m^{-1})$. En efecto, sobre $f_i=0$ el error es cero. Para los demás sumar primero $g_i\le d^{-2}$ usando (2) y luego los intervalos $2^a d^{-2}<g_i\le 2^{a+1} d^{-2}$ para $a\ge0$, donde el peso es a lo sumo $2^{-2a}$. En particular $W=V^2$ aproxima $w$ con ese mismo error uniforme y tiene coste $C_0^{2d}$.

### Las traslaciones casi intercambian la densidad con su complemento

Para toda función $a$ de coste $K$ y cualesquiera $s_{ij}$, (1) y Cauchy–Schwarz implican
$$
 \mathbb E_{i\ne j}\left|\mathbb E_h(F_{ij}-w)(h) a(s_{ij}h)\right|\le C K/\sqrt m.
$$
Usar $a=W$ y $s_{ij}=t_{ij}^{-1}$, reemplazando $W$ por $w$ con el error uniforme anterior. Ahora bien,
$$
 \mathbb E_h F_{ij}(h)w(t_{ij}^{-1}h)=\mathbb E_h (1-F_{ij}(h)) w(h).
$$
Tras promediar sobre las parejas resulta
$$
 \mathbb E_{i\ne j,h} w(h)w(t_{ij}^{-1}h)
 =\tfrac12-\mathbb E_h w^2+O(C_0^{2d}/\sqrt m+d^{-2}+m^{-1}).
$$
Al desarrollar el cuadrado y elegir $d=\lfloor c\log m\rfloor$ con $c>0$ suficientemente pequeño queda
$$
 \mathbb E_{i\ne j,h}|w(h)+w(t_{ij}^{-1}h)-1|^2\ll (\log m)^{-2}. \tag{3}
$$

Como $w\le v^2$ y $\mathbb E w=1/2$, la proporción con $v\ge1/2$ es al menos $1/3$. Por (3) existe un $h$ fijo tal que para una fracción positiva de parejas se cumplen a la vez $v(t_{ij}^{-1}h)\ge1/2$ y $|w(t_{ij}^{-1}h)-(1-w(h))|\le C'/\log m$, tomando $C'$ grande. Cada imagen se repite a lo sumo $Lm$ veces. Así hay $\gg q$ imágenes distintas de ese tipo. En ellas $v^2$ dista de $1-w(h)$ a lo sumo $O(1/\log m)$ y $v\ge1/2$. Por lo tanto los tamaños $mv$ ocupan un intervalo de longitud $O(m/\log m)$. El palomar da la conclusión.

## Alcance por comprobar

No hay revisión externa ni afirmación de prioridad. El paso de coste usa sólo la factorización de las traslaciones de los $g_i$. Podría aplicarse a otras permutaciones si se prueba esa factorización y una cota uniforme para la concentración de sus imágenes. Un diseño abstracto no proporciona por sí mismo dos candidatos por pareja.
