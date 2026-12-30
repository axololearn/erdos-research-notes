# Ocupación simultánea de clases de residuos y de arcos

30 de diciembre de 2026 UTC. [Problema 749 y antecedentes](frontera.md). Para A infinito de enteros no negativos escribir
$$
 M_N=|A\cap[0,N]|,\qquad \lambda=\limsup_{N\to\infty}M_N^2/N.
$$
Suponemos $\lambda>0$ y $r_A(n)\le g$ para todo n, contando representaciones **ordenadas** de n como suma de dos elementos de A. Esto implica $\lambda\le 2g$ por conteo. Basta incluso $\overline d(A+A)>0$ en lugar de exigir $\lambda>0$, pues $|(A+A)\cap[0,N]|\le M_N(M_N+1)/2$.

## 1. Condición necesaria

Poner $K_m=\min_{q\ge m}|A\bmod q|$, con módulos enteros positivos. Entonces
$$
         \sum_{m=1}^\infty \frac1{K_m^2}\le\frac{8(g-1)}{\lambda},
 \qquad \sum_{m=1}^\infty
   \left(\frac1{K_m}-\frac{2}{\lambda m}\right)_+^2
                           \le\frac{8(g-2)}{\lambda}.                  \tag{1}
$$
Para una secuencia de Sidon la segunda desigualdad vuelve a dar una cota lineal de ocupación. Para el [problema 158](https://erdosproblemaday.com/problem/158), con a lo sumo dos representaciones sin ordenar, se puede tomar $g=4$. En el 749 se puede sustituir $\lambda$ en las consecuencias de (1) por $2(1-\epsilon)$ si la densidad inferior es al menos $1-\epsilon>0$.

Vale además (1) al permitir en cada m cualquiera de las siguientes formas de repartir **A** en k partes, tomando el menor k que admita alguna de ellas.

* Clases módulo $q\ge m$.
* Para un real irracional $\alpha$, conjuntos cuyos valores de $\alpha a\bmod 1$ están cada uno en un arco de longitud a lo sumo $1/(2m)$, pudiendo cambiar el arco con la parte. El mismo $\alpha$ debe servir para las k partes, y puede variar con m.
* En general, una partición tal que **la unión** de los conjuntos de diferencias positivas internas a las partes tenga densidad superior a lo sumo $1/m$.

En efecto, para el módulo las diferencias internas son múltiplos de q, y en el segundo caso $\|\alpha d\|\le1/(2m)$ para todas las diferencias d de la unión. Usar equidistribución de la rotación irracional. La formulación general abarca las dos primeras.

En particular para cualquier sucesión de enteros $m_{j+1}\ge2m_j\ge2$ se tiene
$$
             \sum_j m_j/K_{m_j}^2\le16(g-1)/\lambda .                 \tag{2}
$$
Sumar (1) sobre los enteros de $(m_j/2,m_j]$ y usar la monotonía. Así, **uniformemente** cuando $q\to\infty$,
$$
                  |A\bmod q|/\sqrt q\longrightarrow\infty .
$$
En particular no sirve una restricción a $O(\sqrt{q_j})$ residuos en infinitos módulos altos, ni aunque no se dividan entre sí. Tampoco sirve $O(\sqrt{q_j j})$ a lo largo de una sucesión con cocientes al menos dos. Una restricción a los primeros k dígitos desde la derecha en una base fija da una prueba directa de uso de este criterio. Para llenados de horizontes finitos se da abajo una desigualdad separada.

## 2. Un cálculo discreto

Sea $f_1,\ldots,f_N\ge0$. Entonces
$$
 \sum_{m=1}^N \left(\sum_{i\le N/m} f_i\right)^2
            \le 4N\sum_{i=1}^N f_i^2 .                               \tag{3}
$$
Esta es la estimación de Hardy para sumas parciales en una forma discreta. Se incluye el argumento. Al expandir, el coeficiente para el par ordenado $i,j$ es $\lfloor N/\max(i,j)\rfloor$. Para el núcleo $1/\max(i,j)$ usar los pesos $w_1=1$, $w_{i+1}=w_i(1-1/(2i))$. Por inducción
$$
 \sum_{j\le i}w_j=(2i-1)w_i,\qquad
 \sum_{i<j\le N}\frac{w_j}{j}=2(w_{i+1}-w_{N+1}).
$$
Así $\sum_{j\le N}w_j/\max(i,j)\le4w_i$. Usar
$2 f_i f_j\le f_i^2w_j/w_i+f_j^2w_i/w_j$ y sumar, lo que da (3).

## 3. Horizonte finito

Sea $B=A\cap[0,N]$ con $M=|B|>0$. Para cada $1\le m\le N$, repartir B en $k_m$ partes de modo que la unión de las diferencias positivas internas tenga a lo sumo $\lfloor N/m\rfloor$ elementos. No se exige ninguna compatibilidad entre particiones. Se obtiene
$$
 \begin{split}
 \sum_{m\le N}\left(\frac M{k_m}-1\right)_+^2 &\le 8(g-1)N,\\
 \sum_{m\le N}\left(\frac M{k_m}-1-\frac{2N}{mM}\right)_+^2
                      &\le 8(g-2+1/M)N.                             \tag{4}
 \end{split}
$$

Para $1\le d\le N$ poner $D_d=|\{(a,b)\in B^2:a-b=d\}|$. La identidad de energía al intercambiar sumandos da
$$
 M^2+2\sum_d D_d^2=\sum_s r_B(s)^2\le gM^2,\qquad
                 \sum_d D_d=M(M-1)/2.
$$
Así $\sum_d (D_d-1)_+^2\le\sum_d D_d(D_d-1)\le ((g-2)M^2+M)/2$. Las partes de la partición m aportan al menos $(M^2/k_m-M)/2$ parejas con diferencia positiva, por Cauchy. La suma de los $\lfloor N/m\rfloor$ mayores $D_d$ domina esta cantidad, y para los mayores $(D_d-1)_+$ basta restar además $N/m$. Aplicar (3) a las dos listas reordenadas por separado prueba (4).

Por ejemplo, si para $m_j=2^j\le N$ podemos usar $k_{m_j}\le C\sqrt{m_j}$, esto restringe también M. Para cada j tal que $C\sqrt{m_j}\le M/2$, usar la misma partición sobre $(m_j/2,m_j]$. Su aportación a la primera suma es al menos $M^2/(8C^2)$. Con esa condición de recubrimiento en **todas** las escalas diádicas se obtiene $M\ll_C\sqrt{gN/\log(2N)}$. Basta separar el caso $M\le N^{1/4}$. La misma cuenta sirve si se controlan las escalas de una base entera fija mayor que dos, con una constante que puede depender de la base.

## 4. Paso al infinito

Para las clases de residuos basta restringir las particiones y pasar en (4), después de dividir por $M^2$, al límite a lo largo de $M^2/N\to\lambda$, primero para un número fijo de términos. Para la variante de densidad superior las partes pueden aportar unos pocos valores más que $\lfloor N/m\rfloor$. En cada m fijo ese exceso es $o(N)$, luego el exceso de suma de los $D_d$ es $o(N)$ por Cauchy y la identidad de energía. El mismo control vale para los valores truncados. Por tanto en el argumento de (4) sólo se pierde $o(1)$ en cada término una vez normalizado. Tomar cualquier número finito de términos y después el supremo prueba (1).

## 5. Alcance

El requisito de densidad en las diferencias afecta a la unión, no a cada parte por separado. En la aplicación a residuos se puede tomar la mejor cobertura para cada m por separado. Una restricción en una sola escala no da la condición de sumabilidad. La estimación de [Erdős, Sárközy y Sós](frontera.md) también usa la energía de diferencias para una cobertura. Aquí se reordenan los mismos números una sola vez para cobrar todas las escalas. No se ha demostrado que una lista de crecimiento de raíz deba admitir las particiones baratas que se excluyen. Un conjunto que ocupe todos los residuos de cada módulo pasaría la prueba modular.

## 6. Controles reproducibles

El [programa de residuos](../../experiments/749/modulos.py) calcula ambos lados de (4) con racionales para los 2035 pares de un horizonte $1\le N\le9$ y un subconjunto no vacío de $[0,N]$. Minimiza el número de residuos entre $m\le q\le N$. Para $q>N$ no mejora la respuesta. Incluye además cuatro conjuntos de números que sólo usan cero y uno en base cuatro. Estas comprobaciones son ejemplos.

En [P749Hardy](../../lean/Erdos/P749Hardy.lean) se verifica el recuento finito completo de (4). Se consideran las diferencias en ambas orientaciones y $R=2N$. El lema tests aplica el mismo núcleo de (3) directamente a los conjuntos $U_i$ de diferencias permitidas. Los productos internos de sus indicadores son a lo sumo $R/\max(i+1,j+1)$. Se prueba la cota de la matriz y se usa Cauchy para la aplicación transpuesta. En covers las etiquetas pertenecen a conjuntos de tamaños $k_m$, con $m=i+1$. Dividir por $M^2$ da las dos fórmulas con $b=0,1$.

En [P749](../../lean/Erdos/P749.lean), simultaneous demuestra para cualquier $L>0$ y cualquier n la cota de la primera serie modular hasta n con L en vez de $\lambda$, dados subconjuntos $B\subset A\cap[0,N]$ de tamaño arbitrariamente grande que satisfacen la cota de representaciones y $|B|^2\ge L N$. Basta tomar $L<\lambda$. El paso al supremo en L y n, la segunda suma infinita y la formulación general se justifican en papel. [Revisión de las particiones](../review-749-hardy.md) y [contraste de las constantes y de Lean](../review-749-escalas.md).
