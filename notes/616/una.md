# Una omisión extra en cualquier número de filas

31 diciembre UTC. Misma notación de [desfase](desfase.md), con M de $3t-a$ puntos y a fijo no negativo. Se supone $\tau>t$ y la hipótesis local del 616. Toda fila omite a lo sumo $t+1$ puntos de M.

**Teorema preliminar (§§1–5).** Para t suficientemente grande se tiene $3r\ge16t$, con la posible excepción de $t\equiv1\pmod3$, $r=5t+(t-1)/3$. Incluso en esta excepción se obtiene contradicción si la proporción de t-partes de M para las que no hay una fila que omita exactamente esa parte en M es $o(1)$. Esto último cubre, por ejemplo, permitir la omisión adicional en un número subexponencial de filas arbitrarias.

## 1. Ajustes a desfase

En una supuesta sucesión de contraejemplos, para cada t-parte T escoger una respuesta que la evite, sin exigir plenitud. Sus omisiones en M son T y posiblemente un punto adicional $x(T)$, con $b_T=1$ si lo hay y 0 si no. La etiqueta sigue siendo el exterior de M. Se tiene $\delta\ge-1$ para toda fila y se conserva (1) de desfase.

Verificamos (2) de desfase para todo h acotado fijo. Supongamos tres filas que evitan J de talla k y tres pétalos disjuntos de tallas al menos $t-h-k$ fuera de J, sin restringir las otras omisiones. Si $l\le k+d+a-3h$, se puede añadir una cuarta respuesta evitando la intersección triple y hasta $\min(k,k+d+a-3h-l)$ puntos de J. Por tanto
$$
            2l\le f\le 6+3a+(l+3h-d-a)_+ ,
$$
donde l y f son el cruce común y exceso de las tres etiquetas. En particular $f\le12+6a+6h$.

Con $h=0$ se propaga como en desfase §1 un cruce de más de $12+6a$ entre respuestas a dos t-partes con intersección J. Se llega al mismo absurdo del mínimo E,F. En detalle, con G de pétalo de talla $t-k$ disjunto de todas las omisiones de E,F fuera de J, se tiene
$$
 |E\cap F\cap G|\le (2t+3k+1)/2-(t-k)<t.
$$
Añadir a E y G otra respuesta con pétalo disjunto de todas sus omisiones exteriores a J en M. Al repetir el recuento anterior con los dos pétalos de talla $t-k$ y las omisiones efectivas de E, se reemplaza $3h$ por $\delta(E)$ en la condición sobre l y en el término positivo. Si $l\le k+d+a-\delta(E)$, conviene conservar el coste de E. Resulta
$$
   2l\le f\le 5+3a-\delta(E)+(l+\delta(E)-d-a)_+\le 12+6a
$$
por $\delta(E)\ge-1$ y la cota deducida para l en la rama positiva. Imposible por la propagación. Así E y G tienen más de $k+d+a-\delta(E)$ puntos comunes exteriores. Vale también para F y G. Como $\delta(E)+\delta(F)\le(k+1)/2+a$, añadiendo una cuarta que evite su cruce triple se excede (1), aun pagando cuatro unidades por defectos negativos.

Para h general se sigue (2) de desfase con $C_{a,h}=12+6a+6h$. Un cruce mayor con $|W\cap W'|=k$ se extendería a un cruce triple de talla mayor que $k+d+a-3h$ con una respuesta G a un pétalo disjunto de talla $t-k$. Volviendo a extender el par $H_W,G$ con otra respuesta a un pétalo de talla $t-k$, se forzaría en el par de estas dos respuestas el cruce ya prohibido para $h=0$. Así vale todo el control de colas de [desfase §3](desfase.md).

## 2. Reservar espacio

Necesitaremos un hecho sobre $V\subset P\subset M$ uniformes anidados de tallas $t,\lfloor 11t/10\rfloor$. Si en algunas V se marca un único punto y la máxima probabilidad de cualquier marca particular tiende a cero, entonces
$$
      \mathbb E_P\max_z\Pr(V\text{ marcada con }z\mid P)=o(1).   \tag{2}
$$
En efecto para familias de V y de P de densidades p,q, respectivamente, la probabilidad conjunta se acota por $C(pq)^\beta$ con $\beta>1/2$. Usar [partición §2](particion.md) con los tres colores $V,M\setminus P,P\setminus V$ y probabilidades límite positivas $(1/3,19/30,1/30)$. Basta verificar allí la desigualdad de una posición con los dos coeficientes estrictamente mayores que $1/2$.

Con coeficientes $1/2$ se sigue de que ambos costes marginales son a lo sumo el total. La igualdad simultánea exige que las razones de las tres probabilidades respecto a la referencia dependan sólo del primer indicador y también sólo del segundo, luego sean constantes. Lo mismo ocurre a segundo orden en la diagonal, pues la forma $\sum v_i^2/Q_i$ no crece al agrupar y la igualdad exige iguales razones $v_i/Q_i$ en cada grupo. Por compacidad y continuidad como allí se obtiene el margen. Para (2), particionar los P según qué z maximice y aplicar la cota a cada par, sumando. Se extrae $\max p_z^{2\beta-1}$ y se aplica Hölder con potencias $1-\beta,\beta$.

## 3. Elección del tipo

Ordenar índices de etiqueta como en desfase y, por separado, ordenar puntos de M por frecuencia como $x(T)$. Pasar a una ley límite conjunta de la lista de etiqueta I, del indicador b de omisión extra y del índice de la misma si existe, permitiendo valor infinito si el índice escapa. Basta tomar límites en cada lista inicial fija. Como en desfase, I es finito y de talla acotada casi seguramente. Podemos escoger cortes $N_t\to\infty$ tan lentos que al tomar sólo las etiquetas de índices hasta $N_t$ y sustituir por infinito los índices de omisión mayores que $N_t$, la ley converge en variación total a esa ley numerable. En efecto para cada corte fijo hay convergencia en un conjunto finito y la ley límite difiere de su recorte con probabilidad tendente a cero al crecer el corte.

Fijar un tipo de probabilidad límite positiva que maximice $h-2e$, donde $h=|I|$ y e indica la omisión extra de índice infinito. Poner $j=b-e$ y denotar por R el conjunto de j puntos de omisión extra de índice fijo. Sea $\mathcal A$ la clase de T de ese tipo tras el recorte, de densidad separada de cero. Para V uniforme tenemos salvo probabilidad $o(1)$
$$
                     h_V-2e_V\le h-2e,                         \tag{3}
$$
con parámetros tras el mismo recorte. Además
$$
                             h\ge a+1+b .                       \tag{4}
$$
En efecto, para T y V disjuntas uniformes, con probabilidad separada de cero T tiene el tipo escogido y V evita la posible omisión extra de T. Por tanto las etiquetas comparten al menos $a+1+b$ puntos, contando en V sólo sus t omisiones prescritas y usando que cada cruce de filas tiene más de t puntos. El control de colas de desfase da (4).

## 4. Un vecino simultáneo

Para W de talla $t-h-j$ en $M\setminus R$, elegir $H_W$ que evite $W,R,I$. Afirmamos que con probabilidad $1-o(1)$
$$
                   \delta(H_W)\ge2a+2+b+2e-h .                 \tag{5}
$$
Supongamos que falla con probabilidad separada de cero. Podemos definir también las respuestas en W que cortan R para usar el control de colas sin condicionar. Elegir T y W uniformes independientes en todo M e imponer el tipo escogido en T, y en W que no corte R y falle (5). Añadir el requisito $t/4<|T\cap W|<t/2$. El evento tiene probabilidad separada de cero.

Condicionando al principio **sólo** por el intervalo del cruce, elegir P uniforme de talla $\lfloor11t/10\rfloor$ disjunto de ambas, y V uniforme dentro de P de talla t. La probabilidad del evento anterior con la condición adicional de que P evite todas las omisiones en M de las dos respuestas sigue separada de cero. En efecto fuera de la unión hay más de $1.2t$ puntos y se piden sólo un número acotado de exclusiones adicionales.

Afirmamos que con probabilidad separada de cero se puede pedir además que, si $e_V=1$, entonces $x(V)$ quede también fuera de todas esas omisiones. Aplicar (2) marcando sólo en ese caso. La probabilidad de cada marca es a lo sumo $1/N_t$. Dado P, las masas $w_z$ de las marcas tienen máximo $o(1)$ en media y dependen sólo de P. Dadas P y la talla del cruce, la unión $T\cup W$ es una parte uniforme de $M\setminus P$ de densidad menor que $.95$ para t grande. Por muestreo sin reemplazo,
$$
       \sum_{z\in T\cup W} w_z\le .95+o(1)
$$
salvo probabilidad $o(1)$, pues la varianza condicional es a lo sumo $\sum w_z^2$. Incluir las omisiones adicionales cambia la suma en $o(1)$ en probabilidad. Este control previo sigue sirviendo al imponer el evento de probabilidad separada de cero. V sigue uniforme en P antes de exigir su condición final.

Por simetría previa las parejas V,T y V,W eran uniformes disjuntas, de modo que podemos exigir también (3) y que ambas intersecciones de etiquetas estén en el recorte por [desfase (3)](desfase.md). Contando en V sus t omisiones y la adicional sólo si $e_V=1$, encontramos en su etiqueta al menos $a+1+b+e_V$ puntos de I y al menos $a+1-\delta(H_W)+e_V$ fuera de I. Por (3) esto prueba (5).

## 5. Cierre

Tomar $v=\max(0,\lceil(h-a-d)/3\rceil)$. Trabajar en $M\setminus R$ y como en [desfase §5](desfase.md) tomar tres t-partes con núcleo común de $k-v$ puntos y pétalos disjuntos. Añadir W de talla $t-h-j$ que cubra todo lo restante e incluya el núcleo, posible por
$$
                3(t-k+v)\ge2t+h-a .
$$
Con probabilidad separada de cero las tres partes son de $\mathcal A$ por la misma construcción de hiperplanos, pues el nuevo tamaño del universo sólo difiere en una constante y todos los T de esa clase evitan R. Conservar (5) y exigir que el primer par de etiquetas no se corte más allá del recorte. Esto último sigue de desfase §3 para intersección $k-v$, pues condicionar a que ambas partes eviten R sólo cuesta una constante. La cuarta respuesta evita I, y las omisiones cubren M. Hay al menos $k-v+j$ omisiones comunes porque las tres partes del tipo elegido omiten R en sus respuestas.

Con $g=5t+k-r\ge0$, por (1) de desfase restando g del lado derecho resulta
$$
 k+2+3a-g\ge k-v+j+2h-3b+2a+2+b+2e-h ,
$$
es decir $h-a-j+g\le v$. Por (4) y $b=j+e\le1$ esto fuerza $g=0$, $j=1$, $h-a=2$ y $d=1$. En efecto para $h-a\ge3$ se tiene $v<h-a-1$, y para $h-a=1$ se tiene $v=j=0$. Queda sólo la excepción anunciada.

Si se puede escoger una respuesta plena salvo para una proporción $o(1)$ de las T, la ley límite sólo contiene tipos con $b=0$, descartando también esa excepción. Cada fila de defecto negativo sirve sólo para $t+1$ elecciones de T. Esto da el último enunciado. No se ha obtenido el núcleo M para una familia general.

## 6. Eliminar también la excepción por borrados

**Refuerzo.** Tampoco existe la excepción del teorema. Se mantiene la conclusión $3r\ge16t$ en todas las filas, sin condición sobre el número de omisiones adicionales, para t suficientemente grande según a.

Trabajar en el caso pendiente con una sola elección de las respuestas para cada T. Mantener los índices y cortes de §3 para toda la prueba. Fijar n entero y sea D el conjunto de los n primeros puntos del orden de las omisiones adicionales. Llamar $\mathcal B_n$ al conjunto de T con
$$
      T\cap D=\varnothing,\qquad b_T=1,\quad n<\operatorname{ind}(x(T))\le N_t,
          \qquad h_T=a+2 .
$$
Su densidad entre las t-partes de $M\setminus D$ está separada de cero para n fijo.

En efecto, si tendiese a cero en una subsucesión, aplicar §§1–5 al universo $M\setminus D$, parámetro $a+n$, conservando las respuestas elegidas. La condición sobre todas las filas se conserva. Usar los mismos órdenes, quitando D del de las omisiones y anteponiendo D al de las etiquetas. Las leyes recortadas siguen ajustadas, pues se condiciona T a un evento de probabilidad separada de cero y se modifican sólo n posiciones más el indicador de si la omisión pertenece a D. Se puede pasar a una subsucesión con convergencia conjunta en variación total, incluyendo el subconjunto de D en la etiqueta nueva.

Los controles de colas de desfase siguen valiendo sin reordenar porque el recorte contiene todos los puntos de D y la masa de cualquier etiqueta exterior anterior crece a lo sumo por un factor fijo, así las sumas de la cola usadas en (3) siguen tendiendo a cero. También para (2) de esta nota la mayor probabilidad de marca tras el corte sigue siendo $o(1)$. Por §5 todo tipo que maximiza en este universo tiene omisión adicional de índice finito y $a+n+2$ etiquetas. Al tener la omisión fuera de D sus filas contienen todos los puntos de D, de modo que las partes de ese tipo pertenecen a $\mathcal B_n$, contradicción.

## 7. Clausura

Tomar T uniforme de $\mathcal B_n$ y V uniforme disjunta de $T\cup\{x(T)\}$ con $V\cap D=J$ prescrito arbitrariamente. Con probabilidad $1-o(1)$ se cumplen
$$
        V\in\mathcal B_0,\qquad x(V)\in T\cup\{x(T)\}.          \tag{6}
$$
En efecto, se tiene dominación por un múltiplo fijo de la pareja uniforme disjunta inicial. Cada condición, incluida evitar un punto adicional fuera de D, tiene coste acotado para n fijo al sortear V. El cruce de etiquetas está dentro del recorte salvo probabilidad $o(1)$. Exige $a+2$ puntos y exigiría $a+3$ si V tuviera una omisión adicional fuera de $T\cup\{x(T)\}$, imposible por $h_T=a+2$.

También $e_V=0$ salvo probabilidad $o(1)$. Para verlo, sortear antes P uniforme de talla $\lfloor1.1t\rfloor$ en $M\setminus(D\cup T\cup\{x(T)\})$ y añadir a J una parte uniforme de P de talla $t-|J|$. Esto da exactamente la ley requerida. Como en §4, las masas $w_z$ condicionales a P de marcas $x(V)$ de índice mayor que $N_t$ tienen máximo $o(1)$ en media. Se aplica (2) con los mismos parámetros límite en $M\setminus D$ y con J fijo añadido después, pues para V uniforme condicionada a ese J la máxima probabilidad inicial de marca sigue tendiendo a cero. El ensayo T,P está dominado por un múltiplo fijo del ensayo uniforme disjunto en $M\setminus D$. En este último T es uniforme fuera de P, así que por la misma estimación de varianza de §4
$$
      \sum_{z\in T\cup\{x(T)\}} w_z\le .6\sum_z w_z +o(1)
$$
en media de la parte positiva de la diferencia, y vale lo mismo por dominación. Como la probabilidad de marcar fuera de ese conjunto tiende a cero, la masa media de marcas tiende a cero.

Así con probabilidad $1-o(1)$ se tiene $h_V\ge a+2$ y $e_V=0$. En la ley límite original el máximo de $h-2e$ es $a+2$ y todo tipo maximizador tiene $b=1$ por §5. La convergencia en variación total y la dominación dan (6).

## 8. Uniformidad y contradicción

Sea p la densidad de $\mathcal B_n$ en las t-partes de $M\setminus D$. Para la pareja uniforme disjunta en este universo la probabilidad de que ambas partes pertenezcan a $\mathcal B_n$ es al menos $p(1/2-o(1))$ por (6) con J vacío, pues evitar $x(T)$ cuesta un factor asintótico de dos. Por [capa §5](capa.md) la cota superior correspondiente es $p^2+(1/4+o(1))p(1-p)$, usando sólo los valores propios **positivos** no constantes. En grado i el valor es $(-1)^i(t)_i/(2t-a-n)_i$. Resulta $p\ge1/3-o(1)$, para cada n fijo.

Finalmente sortear T uniforme en las t-partes de $M\setminus D$ y J independientemente con la ley de intersección con D de una t-parte uniforme de todo M. Elegir V uniforme con ese J y disjunta de T. Su marginal es uniforme en todo M por simetría. Si T pertenece a $\mathcal B_n$, con probabilidad $1/2+o(1)$ V evita también $x(T)$, y entonces (6) exige que su respuesta tenga omisión adicional de índice estrictamente entre n y $N_t+1$, pues ni T ni $x(T)$ están en D. La probabilidad límite inferior para V de tal índice es al menos $1/6$ para cada n fijo. Esto contradice la convergencia en variación total del §3, pues los índices finitos de la ley límite tienen cola que tiende a cero.
