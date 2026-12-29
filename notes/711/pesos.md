# Una desigualdad funcional de proyecciones y un índice común para los saltos

29 de diciembre de 2026 UTC. Ampliaciones de [multiplicidad](multiplicidad.md) para [Erdős 711](fuentes.md). La separación por pesos y el argumento de progresiones de índices fueron propuestos en la [revisión independiente 30](../review-711-30.md#dos-variantes). Aquí se da también una versión funcional y la consecuencia para los extremos de [dos saltos ligados](brazos.md). [Revisión independiente 32](../review-711-32.md) sin objeción invalidante.

## 1. Potencia fraccionaria con pesos fijos

Fijar $1<\alpha\le2$, $\gamma=\alpha-1$ y pendientes enteras $j_1,\ldots,j_s$. Suponer para todo conjunto finito no vacío $G\subseteq\mathbb Z^2$ la cota
$$
                |\{u:(a,u)\in G\}|
                 \le C \max_i|\{a+j_i u:(a,u)\in G\}|^\alpha .
$$
Entonces existen pesos $w_i\ge0$, de suma uno y dependientes sólo de las pendientes y de $\alpha$, tales que para cualesquiera funciones de soporte finito $f_i:\mathbb Z\to[0,\infty)$,
$$
 \sum_{u\in\mathbb Z}\left(\sum_{a\in\mathbb Z}
         \prod_{i:\,w_i>0} f_i(a+j_i u)^{\alpha w_i/\gamma}
             \right)^\gamma
 \ \le\ \prod_{i:\,w_i>0}\left(\sum_{x\in\mathbb Z} f_i(x)\right)^{\alpha w_i}.
                                                                      \tag{1}
$$
En particular, para $m_u=\#\{a:(a,u)\in G\}$ y $A_i=\{a+j_i u:(a,u)\in G\}$, usando las indicadoras de $A_i$,
$$
                        \sum_u m_u^\gamma\le\prod_i |A_i|^{\alpha w_i}.
                                                                      \tag{2}
$$
La suma de (1) para esas indicadoras puede incluir parejas adicionales a G, lo que preserva (2). Se recupera la hipótesis con constante uno porque cada término no nulo de (2) es al menos uno.

### Elección de los pesos

Para cada ley conjunta de variables enteras finitas A,U considerar el vector
$$
           v_i=\alpha H(A+j_i U)-H(U)-\gamma H(A\mid U).
$$
Por [(3) de multiplicidad](multiplicidad.md#versión-en-entropía), cada vector tiene alguna coordenada no negativa. Lo mismo ocurre para su envolvente convexa. De lo contrario se podría aproximar una combinación convexa estrictamente negativa en todas las coordenadas por una combinación con pesos racionales con la misma propiedad. Al multiplicar por un denominador común quedaría una suma entera de vectores. Tomar copias independientes de las leyes con esas multiplicidades, y codificar los vectores de A y U con una misma forma lineal entera que sea inyectiva en los dos soportes y en cada soporte de las formas de entrada. Existe tal forma pues sólo hay que evitar un número finito de igualdades lineales no triviales. Así las entropías se suman exactamente y se obtiene un vector estrictamente negativo de una sola ley, imposible.

Por separación de convexos frente al ortante abierto estrictamente negativo hay un funcional no nulo cuya cota superior en ese ortante es a lo sumo su ínfimo en la envolvente. Sus coeficientes son no negativos pues en caso contrario la cota superior sería infinita. El supremo en el ortante vale por tanto cero. Normalizar por la suma de los coeficientes produce los pesos y la desigualdad
$$
               H(U)+\gamma H(A\mid U)
                      \le\alpha\sum_i w_i H(A+j_iU).                    \tag{3}
$$
Para cada pendiente $j$ el peso total de los índices con $j_i=j$ es a lo sumo $1-1/\alpha$. Para verlo tomar U equiprobable en dos enteros y $A=-jU$. En particular al menos dos pendientes distintas tienen peso positivo. Eso garantiza la finitud de la suma izquierda de (1), pues dos valores de las formas correspondientes determinan a,u.

### Deducción de la forma funcional

Sea $g(a,u)$ el producto interior de (1), $Z_u=\sum_a g(a,u)$ y $Z=\sum_u Z_u^\gamma$. Si Z es cero la conclusión es inmediata. En otro caso tomar $\Pr(U=u)=Z_u^\gamma/Z$ y $\Pr(A=a\mid U=u)=g(a,u)/Z_u$ para $Z_u>0$. La definición de entropía da
$$
       \log Z=H(U)+\gamma H(A\mid U)
                    +\alpha\sum_{i:w_i>0} w_i\,\mathbb E\log f_i(A+j_i U).
$$
Sólo intervienen valores positivos de las funciones de peso positivo. Por (3) el lado derecho no supera
$$
       \alpha\sum_{i:w_i>0} w_i
          \big(H(A+j_i U)+\mathbb E\log f_i(A+j_i U)\big)
         \le \alpha\sum_{i:w_i>0}w_i\log\sum_x f_i(x).
$$
La última desigualdad es Jensen aplicado a $f_i(X)/\Pr(X)$, con $\Pr(X)$ la masa del valor observado de $X=A+j_iU$. Exponenciar da (1).

## 2. Un índice para todas las transiciones

Mantener las hipótesis de [brazos](brazos.md), su conjunto E de transiciones y el límite $\Lambda=4+3/\alpha_0-1/\alpha_0^2$. Fijar $\lambda<\Lambda$. Sea B un entero que tiende a infinito con $B=L^{o(1)}$, por ejemplo $\lceil\log L\rceil$. Se puede reemplazar la elección de j dependiente de $(p,q)$ por **un único j para todas las parejas** si se permite que cambie con L. De hecho para casi todos los enteros $1\le j\le B$ se cumple
$$
 \sup_{F\subseteq U^2,\ |F|\le L^\lambda}
 \Pr[(x-jtp,x+tq)\in F]=o(1),\qquad 1\le t\le K=\lfloor L/(10B)\rfloor.   \tag{4}
$$
Se sortean uniformemente e independientemente la pareja en E y t en su intervalo. La afirmación «para casi todos» significa que hay un subconjunto de $[1,B]$ de tamaño $(1-o(1))B$ con error uniforme $o(1)$. No se garantiza el resultado para un j constante prefijado.

**Prueba.** Elegir $\alpha>\alpha_0$ y $\delta>0$ como en [brazos](brazos.md), de modo que $a=3-1/\alpha+\delta$ admita la desigualdad estricta usada allí. Considerar mala una pareja $(p,q)$ en el índice j si el valor $q+jp$ tiene más de $L^a$ representaciones en E. Para toda progresión de s índices $b+d,b+2d,\ldots,b+sd$ con $d>0$ dentro del intervalo, a lo sumo $L^{5-\alpha\delta+o(1)}$ parejas son malas en todos ellos a la vez. Basta aplicar [(2) de multiplicidad](multiplicidad.md#transferencia-exacta) en esa restricción con $(A,U')=(q+bp,dp)$ y las formas $A+iU'$, $1\le i\le s$. El cambio es inyectivo y la multiplicidad de la salida sigue acotada por $L^{2+o(1)}$. Cada entrada tiene cardinal a lo sumo $|E|/L^a$. El error es uniforme en b,d.

Si una pareja es mala en una fracción fija positiva de los B índices, participa en $\gg B^2$ progresiones de s índices enteramente malas para ella por [el recuento de Szemerédi](listas.md#dos-resultados-previos). Sumando el límite anterior sobre las $O(B^2)$ progresiones se ve que hay sólo $o(|E|)$ parejas de este tipo. Dejando bajar la fracción fija, la proporción total de elecciones malas de pareja e índice es $o(1)$. Por Markov, para casi todos los índices la fracción de parejas malas es $o(1)$ uniformemente.

Para tales índices se aplica el argumento de [brazos](brazos.md) en las parejas restantes, agrupando sólo por $h=q+jp$. Se mantiene $K=L^{1-o(1)}$, los vectores de las progresiones son $(-jp,1)$ con distintas primeras coordenadas dentro de cada grupo, su diámetro es polinómico y las constantes del lema denso no dependen de j. El número de grupos por pareja de extremos sigue acotado por el número de divisores de una diferencia no nula. La estimación del exponente es idéntica. Si el error en (4) no fuera uniforme, se tomaría una sucesión de esos índices y conjuntos F que contradijera dicho argumento. ∎

## 3. Control finito de la potencia y los grupos

El [ensayo](../../experiments/711/multiplicidad.py) se ejecuta con

    python3 -B experiments/711/multiplicidad.py

Comprueba la forma de (2) con el máximo en lugar del producto, para las formas de entrada $a,b,a+b$ con exponente $11/6$ y $a,b,a+b,a+2b$ con $7/4$, salida $b-a$. Se usa [Katz y Tao, teorema 1.1](https://arxiv.org/pdf/math/9906097#page=1) mediante el cambio de variables $(a,b)\mapsto(6a,b-a)$, con pendientes $0,6,3,4$ para las cuatro entradas. La cota para esas pendientes sobre cualquier par entero $(x,u)$ se obtiene aplicando el teorema a $(x,x+6u)$. Las otras dos entradas quedan $2(x+3u)$ y $3(x+4u)$, y la salida es $6u$. Al volver al ejemplo con $(6a,b-a)$ la multiplicidad de salida se conserva. Se comprueban también los límites con D. Para la suma de potencias se redondea cada término hacia arriba a múltiplos de $10^{-8}$ mediante comparación íntegra de potencias y se verifica que incluso esta suma satisface el límite. Para los tamaños de D y N sólo se usan enteros.

En los 65535 subconjuntos no vacíos de la cuadrícula $0,\ldots,3$ por sí misma, 62656 tienen salidas repetidas y no hay fallos de esos límites. Sí se refuta el exponente $3/2$ para cardinalidad de salida con las tres entradas en 30 casos. Por ejemplo, al tomar las seis parejas ordenadas distintas de dos elementos de $\{0,1,3\}$ las tres entradas tienen tamaño tres y la salida tiene tamaño seis. Este ejemplo clásico también aparece en el trabajo citado.

En las filas del [testigo de 761](ternaria.md) hay 134 transiciones ordenadas entre pasos distintos que coinciden en la posición central. Para $j=t=1$ se producen 39 grupos por suma de pasos, con grupo máximo de tamaño doce. Los extremos distintos son 107 y la máxima repetición es tres. Esta prueba finita comprueba la correspondencia de los grupos y permite ver que los extremos no determinan siempre las transiciones. No ensaya la afirmación asintótica con B creciente.
