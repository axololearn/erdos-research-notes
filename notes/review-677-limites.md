# Revisión de la rama real de las cónicas

30 de diciembre de 2026 UTC. Leí [cónicas](677/conicas.md) §§1–5, [P677Jet](../lean/Erdos/P677Jet.lean), el §8 y los enunciados relevantes de la copia local del trabajo de Cheung y Perplexity Computer. Consulté el [teorema 3.1 de Evertse y Ferretti](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf#page=12). No encuentro objeción a los tres enunciados bajo esas entradas.

## Rama e inversión

El producto centrado es $2^{-k}x^k$ por el producto de las correcciones de cada pareja opuesta. Las correcciones son positivas y estrictamente crecientes en el rango de (1), luego $1<v<\lambda$. Cada punto tiene $Y$ en $(0,(1+\sqrt b)^{-1})$, sin que haga falta acotar d lejos de cero.

Al dividir por d se usa $(1-b^i)/d\le i$ y en la cola binomial cada potencia $d^j$ con $j\ge1$ contribuye como $d^{j-1}\le1$. Así se pueden mayorar las series por la suma geométrica de razón $4/9$ en el disco de la nota. El margen de Rouché es positivo porque $1/24+(1/3+4/5)/6=83/360<1/4$. Para t real la unicidad en el disco implica realidad y, en todo el intervalo de Y hasta el extremo superior real permitido, $b/(1-dY)^2\le1$. El logaritmo y los términos variables de la suma decrecen allí, el primero estrictamente. Esto identifica la rama, aunque todavía no se supiera que los valores reales físicos estaban en el disco.

Con radio $1/8$ la cota para $a_j$ da $2,16,128,1024,8192$ para los cinco índices que se usan. Para $k\ge7$ se tiene $t<2^{-62}$, $A\ge8/49$ y $a_1$ conserva el signo por el control en 32 de su derivada. Da **una única** inversa en toda la imagen real. Puntos de diferente altura dan valores Y distintos. Los tres Rolle aplicados después de restar una cuadrática en Y sí producen dos ceros distintos de la tercera derivada si se parte de cinco. Si el coeficiente de t es cero, el cambio $v=\lambda(1-dY)$ es afín de pendiente no nula y queda una cuadrática no idénticamente nula.

## Cálculo de la separación

La fórmula para la tercera derivada de la inversa usa $Y''=2a_2$, $Y'''=6a_3$, dando exactamente $-6K/a_1^5$. Al diferenciar respecto de t los límites de $|K'|$ y $|K''|$ son 28672 y 1343488 por los módulos anteriores. Por los ceros de K y de su derivada, en cero se tienen los umbrales $2^{-47}$ y $2^{-41}$ para K y su derivada, de donde (4) con $A<1/6$, $|B|<1$. Los factores de F y G pierden a lo sumo las potencias de $48/49$ y el factor $45/49$ respecto de los coeficientes en h cero, suficientes para ambos umbrales decimales. La cota $10^5$ de Q por valores absolutos sigue holgada con $h=1/40$. La condición de k entero es necesaria para el control dado de L. Los signos en (5) y en la identidad con r coinciden con los del módulo formal.

Tras extraer $X_i^2$ de cada fila, el cambio afín aporta un determinante de módulo $(\lambda d)^3$. El cambio de la última columna aporta $1/k^2$. Para la resta en Y sirve $|Y-At|\cdot|Y+At|\le48t^3$ y $|B|/A^2<40$. El producto máximo se obtiene asignando los grados $3,2,1,0$ por ese orden a las alturas crecientes. El coste numérico es $24\cdot 8192\cdot64<2^{24}$ y queda $k^{12}/k^2=k^{10}$. La extracción de cuatro filas entre cinco puede aumentar $X_1,X_2$ y disminuir $X_4$ respecto de $x_5$, todo en la dirección requerida.

## Alcance formal y recuento por cociente

Para comprobar la correspondencia de las definiciones del módulo desarrollé la parte de (3) que se resta de los términos sin Y en el miembro de la serie después de dividir por d. Los cuatro grados necesarios usan
$$
 M_1 b t (Y+3dY^2/2+2d^2Y^3)
 +M_2 b^2t^2(Y+5dY^2/2)
 +M_3b^3t^3Y.
$$
Los términos del logaritmo añaden $Y+dY^2/2+d^2Y^3/3+d^3Y^4/4$. Igualando coeficientes de uno a cuatro se obtienen las definiciones de A a D del archivo. Los cuatro momentos iniciales se obtienen por suma de potencias pares de desplazamientos. En Lean las hipótesis de separate son suficientes sin imponer nada más a b. Su uso en papel sí requiere establecer la cota de Q. Los otros teoremas son identidades polinómicas o cubren la alternativa de k entero en el parámetro h. No atribuyo a esos teoremas la demostración analítica ni la aplicación diofántica. Ejecuté [conicas.py](../experiments/677/conicas.py) sin desactivar aserciones y reproduje las 361 pruebas exactas y los dos racionales de [la salida](../experiments/677/conicas.txt). La identidad utilizada allí equivale a elevar al cuadrado los productos por parejas, incluyendo el desplazamiento cero cuando corresponda.

Las formas de (63) de la fuente tienen determinante de módulo $2\lambda$. Por (62) y las identidades del §8 ambas primeras evaluaciones tienen módulo a lo sumo $9k^4/x^2$, que admite la cota $320k^4/y^2$. El vector es primitivo por la última coordenada, su altura es $y^2$ y los puntos conjugados no cambian por ser racionales. Las alturas inhomogéneas de los coeficientes quedan acotadas por $6k^2\cdot16$ como allí. La suma de exponentes es $-4-1/5$, el multiplicador del determinante en (3.7) supera uno y la altura excede $4^{20}$ y $100k^2$. Sustituir $n=R=4,D=k,\varepsilon=1/5$ en (3.10) da el $T_k$ escrito. La novedad del paso es sustituir los $2k$ puntos por cuatro **en este tramo**. El teorema A anterior se toma como entrada para $m\le k^6$ a partir de k suficiente. Suprimir ese tramo permite el recuento asintótico indicado sin un resto adicional. No hay uniformidad afirmada en el número de cocientes y no se localiza la última altura.
