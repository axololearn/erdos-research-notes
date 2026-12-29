# Una desigualdad de proyecciones con multiplicidad de la salida

29 de diciembre de 2026 UTC. Lema general motivado por las transiciones en [Erdős 711](fuentes.md). [Revisión adversarial de IA](../review-711-30.md) sin objeción invalidante. El antecedente usado en la aplicación es la [desigualdad de proyecciones de Katz y Tao](listas.md#dos-resultados-previos). La combinación de potencias cartesianas con proyecciones aleatorias es clásica en Kakeya aritmética, véase por ejemplo [Green y Ruzsa](https://arxiv.org/pdf/1712.02108). No se afirma prioridad.

## Transferencia exacta

Fijar enteros $j_1,\ldots,j_s$, $s\ge1$. Para todo conjunto finito no vacío de parejas de enteros $G\subseteq\mathbb Z^2$ poner
$$
 A_i(G)=\{a+j_i u:(a,u)\in G\},\quad
 N(G)=\max_i |A_i(G)|,\quad
 D(G)=\max_u\#\{a:(a,u)\in G\}.
$$
Suponer que hay constantes $C>0$, $1\le\alpha\le2$ tales que para todo G
$$
                   |\{u:(a,u)\in G\}|\le C N(G)^\alpha.              \tag{1}
$$
Entonces se tiene, para todo G,
$$
                          |G|\le N(G)^\alpha D(G)^{2-\alpha}.          \tag{2}
$$
El factor constante en (2) es uno. Si G ya tiene salida inyectiva, (2) sólo elimina la constante de (1). En el otro extremo, $G=[1,n]^2$ da tamaños de orden $n^2,n,n$ para $|G|,N,D$, así que no se puede rebajar la potencia de D manteniendo la de N.

**Prueba.** Fijar G y escribir $N=N(G)$, $D=D(G)$. Se tiene $1\le D\le N$ porque sobre cada u fijo cada forma de entrada distingue todos los a. Primero, (1) se aplica también a parejas de vectores de $\mathbb Z^m$ con la misma constante, para todo m. Basta aplicar la misma forma lineal entera en ambas coordenadas, elegida de manera que sea inyectiva en la lista finita de vectores de salida. Por ejemplo, al usar $v\mapsto\sum_{i=1}^m v_i T^i$, sólo se prohíben las raíces de una cantidad finita de polinomios no nulos. Ninguna proyección de entrada aumenta en cardinalidad.

Fijar un primo P suficientemente grande para que la reducción módulo P sea inyectiva sobre los valores a de G y sobre cada uno de los conjuntos $A_i(G)$. P se mantiene fijo al variar m. Considerar el producto cartesiano de m copias de G, con elementos $(\boldsymbol a,\boldsymbol u)$. Elegir un entero $k\ge0$ tal que
$$
                    D^m\le Q=P^k<P D^m
$$
y una aplicación lineal aleatoria $\pi:\mathbb F_P^m\to\mathbb F_P^k$ con matriz de entradas independientes uniformes. Escribir $\pi$ también para la composición con la reducción entera. Para dos vectores distintos después de reducir, la probabilidad de igualdad de sus imágenes es $1/Q$, por independencia de las filas de la matriz. Esto incluye el caso $k=0$.

Para cada elemento fijo del producto preguntar lo siguiente.

* Cuántos vectores de $A_i(G)^m$ tienen la misma imagen que $\boldsymbol a+j_i\boldsymbol u$, para cada i. La esperanza de cada número es a lo sumo $1+N^m/Q\le 2(N/D)^m$.
* Cuántos elementos del producto tienen el mismo $\boldsymbol u$ **entero** y la misma imagen de $\boldsymbol a$. La esperanza es a lo sumo $1+D^m/Q\le2$.

Con $B=4(s+1)$, Markov y la cota de la unión muestran que hay una matriz para la que al menos la mitad del producto cumple simultáneamente los límites $B(N/D)^m$ en las primeras preguntas y B en la última. Conservar sólo esos elementos y agruparlos por $(\pi(\boldsymbol a),\pi(\boldsymbol u))$. Son a lo sumo $Q^2$ clases. En cada una las formas de entrada tienen imágenes respectivas constantes por linealidad de $\pi$, así que cada conjunto de valores enteros de entrada tiene tamaño a lo sumo $B(N/D)^m$. Cada salida entera aparece a lo sumo B veces dentro de la clase. Aplicar (1) en vectores dentro de cada clase da
$$
                 |G|^m/2\le Q^2 B C \big(B(N/D)^m\big)^\alpha
                           \le P^2 B^{1+\alpha} C
                                 \big(N^\alpha D^{2-\alpha}\big)^m.
$$
Tomar raíces de orden m y hacer $m\to\infty$, con G y P fijos, prueba (2). ∎

## Versión en entropía

Sean A,U variables enteras de soporte finito, de ley conjunta arbitraria. Al escribir H para entropía con logaritmos naturales, resulta
$$
       (\alpha-1)H(A,U)+(2-\alpha)H(U)
              \le \alpha\max_i H(A+j_i U).                            \tag{3}
$$
Para probabilidades racionales, tomar el conjunto G de pares de vectores de longitud m donde cada pareja $(a,u)$ aparece exactamente $m\Pr[(A,U)=(a,u)]$ veces. Usar m múltiplo de todos los denominadores. La desigualdad (2) vale también en vectores, por la misma prueba de codificación lineal eligiendo la forma inyectiva tanto en las a como en las u de la familia finita. El recuento multinomial y la fórmula de Stirling dan
$$
  \log|G|=m H(A,U)+o(m),\quad
  \log N(G)\le m\max_i H(A+j_iU)+o(m),\quad
  \log D(G)\le m H(A\mid U)+o(m).
$$
Para la última cuenta, en cada subconjunto de coordenadas de u fijo en el vector prescrito se disponen las a según sus multiplicidades en ese u. En la de N, la distribución de toda proyección ya está fijada. Sustituyendo en (2) y usando $H(A\mid U)=H(A,U)-H(U)$ se obtiene (3). El paso a probabilidades reales es por continuidad de las entropías en el simplex finito.

## Para transiciones entre pasos

Sea $\alpha_0=1.67513\ldots$ la mayor raíz de $x^3-4x+2$, y sea $\alpha_0<\alpha<2$ fija. Usamos (1) con las pendientes enteras $1,\ldots,s$ para algún s fijo que depende de $\alpha$. En [listas](listas.md#dos-resultados-previos) se dan $0,\ldots,s_0$, y basta trasladar a por u para tomar $s=s_0+1$.

Considerar un conjunto E de $L^{5+o(1)}$ parejas ordenadas de pasos distintos $(p,q)$ donde cada primer paso ocurre a lo sumo $L^{2+o(1)}$ veces. Entonces para cada $\epsilon>0$ fijo, salvo $o(|E|)$ parejas, hay algún $1\le j\le s$ tal que el valor $q+jp$ ocurre en E a lo sumo
$$
                         L^{3-1/\alpha+\epsilon}                        \tag{4}
$$
veces. En efecto, las salidas más frecuentes de cada una de esas formas de entrada constituyen en conjunto, por forma, a lo sumo $L^{2+1/\alpha-\epsilon+o(1)}$ valores. Aplicar (2) a $G=\{(q,p)\}$ restringido a las parejas frecuentes en todas las formas simultáneamente. Su cantidad es a lo sumo
$$
              L^{\alpha(2+1/\alpha-\epsilon)+2(2-\alpha)+o(1)}
                         = L^{5-\alpha\epsilon+o(1)} .
$$
Si la restricción es vacía se termina directamente. La forma que se usa en (4) puede depender de la pareja. No se ha demostrado (4) con un único j fijo que sirva para casi todas ellas.
