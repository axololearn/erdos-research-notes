# Emparejar casi todos los enteros mediante partes suaves

29 de diciembre de 2026 UTC. Lema para el control de ternas en [Erdős 195](https://erdosproblemaday.com/problem/195). La progresión del enunciado empieza en un origen marcado que se deja fijo. Se emparejan dos términos consecutivos de ella a posiciones acotadas, usando progresiones distintas según la pareja.

## Lema

Dados $\epsilon>0$ y un entero $L\ge2$, existe un entero B fijo tal que, para todo M suficientemente grande y todo intervalo entero $J\subseteq[1,M]$, es posible emparejar todas salvo a lo sumo $\epsilon M$ etiquetas de J en parejas disjuntas de la forma
$$
                      iq,\ (i+1)q,\qquad
               L\le i<B,\quad q>0\text{ impar}.                       \tag{1}
$$
Cada pareja contiene un par y un impar. Se admite que B dependa de $\epsilon,L$ sin restricción de tamaño. La cota de restos es respecto de M y es simultánea para cada elección de J.

## Prueba

Escribir $s_Y(n)$ para la parte Y-suave de n, el producto de las potencias completas de sus factores primos a lo sumo Y. Fijados unos enteros grandes $Y_1<\dots<Y_k$, escoger para cada n el último j para el que
$$
                       s_{Y_j}(n)<\sqrt{Y_j}.
$$
Si hay tal j, poner $i=s_{Y_j}(n)$, $q=n/i$. Emparejar i impar con $i+1$ y i par con $i-1$, dejando q intacto. Denotemos por $i'$ el compañero de i.

Elegir $K\ge L+1$ con $K\ge 16/\epsilon$. Mostraremos que se pueden fijar los umbrales para que, salvo $\epsilon M/2$ enteros de $[1,M]$, haya un último j como arriba y se cumpla
$$
   K\le i<\sqrt{Y_j}/2,\qquad
   s_{Y_l}(n)>2\sqrt{Y_l}\quad(l>j).                                   \tag{2}
$$

Veamos primero que esto basta. El nuevo número $n'=i'q$ tiene parte $Y_j$-suave $i'$ pues $i'<\sqrt{Y_j}$ y q no tiene factores primos hasta $Y_j$. Para $l>j$ se cumple
$$
                  s_{Y_l}(n')=(i'/i)s_{Y_l}(n)>\sqrt{Y_l}.
$$
El último índice elegido para $n'$ es también j, de modo que el procedimiento aplicado a $n'$ devuelve n. Aunque $n'$ no cumpla (2), dos parejas propuestas por etiquetas que sí lo cumplen no pueden solaparse salvo igualdad. Poner $B=Y_k$. Los dos multiplicadores son al menos L y a lo sumo B. Como $|n'-n|=q\le M/K$, al conservar sólo las parejas incluidas en J se pierden a lo sumo $2M/K+2$ etiquetas adicionales cerca de los extremos. Esto demuestra el lema.

## Existencia de umbrales

Trabajamos primero con las valoraciones $\nu_p$ en el modelo de densidad natural. Para cada conjunto finito de primos son independientes con $\Pr(\nu_p\ge a)=p^{-a}$ para todo entero $a\ge0$. Las probabilidades de sucesos con valoraciones acotadas se deducen por el teorema chino del resto. Truncar a altura H altera las densidades superior e inferior en a lo sumo $\sum_p p^{-H}$ sobre la lista finita, que tiende a cero. Así el cálculo en el modelo se traduce a densidad natural para todos los sucesos siguientes, una vez fijados los umbrales.

Para Y entero, la estimación
$$
               \sum_{p\le Y}\frac{\ln p}{p-1}\le4\ln Y
$$
se obtiene de $\ln(Y!)\ge \sum_{p\le Y}\lfloor Y/p\rfloor\ln p$, usando $\lfloor Y/p\rfloor\ge Y/(2p)$. Sea $Y_0=1$, tomar $\delta=1/100$ y elegir $Y_j^\delta>Y_{j-1}$. Considerar el suceso simultáneo en el bloque de primos $(Y_{j-1},Y_j]$:

* ninguno de los primos de $(Y_j^\delta,Y_j]$ divide a n,
* el logaritmo del producto de las potencias para los demás primos de ese bloque es como máximo $(\ln Y_j)/5$.

La primera condición tiene probabilidad al menos $\exp(-8/\delta)$, por $\ln(1-1/p)\ge-2/p$ y la estimación anterior. La esperanza del logaritmo de la segunda es a lo sumo $4\delta\ln Y_j$ pues $\mathbb E\nu_p=1/(p-1)$. Por Markov y la independencia dentro del bloque el suceso tiene probabilidad al menos $(1-20\delta)\exp(-8/\delta)>0$. Los sucesos de distintos bloques son independientes. Fijar k tan grande que la probabilidad de que ninguno ocurra sea menor que $\epsilon/16$.

Elegir ahora cada $Y_j$ después de los anteriores, tan grande que la probabilidad de $s_{Y_{j-1}}(n)>Y_j^{1/5}$ sea menor que $\epsilon/(16k)$, y $Y_j^{2/5}<\sqrt{Y_j}/2$. Por tanto, salvo probabilidad $\epsilon/8$, en algún bloque se tiene $s_{Y_j}(n)<\sqrt{Y_j}/2$.

Además se pueden hacer tan grandes los mismos $Y_j$ que para cada uno
$$
        \Pr\left(s_{Y_j}<K\ \text{o}\
          \sqrt{Y_j}/2\le s_{Y_j}\le2\sqrt{Y_j}\right)<\epsilon/(16k).
$$
En efecto, la probabilidad de un valor Y-suave a es $a^{-1}\prod_{p\le Y}(1-1/p)$, y es cero para otros valores. El producto es a lo sumo $(\sum_{h=1}^Y1/h)^{-1}$, desarrollando su recíproco en serie. Las sumas de $1/a$ en los dos intervalos están acotadas en términos de K. Con esto se obtiene (2) fuera de un suceso de probabilidad a lo sumo $3\epsilon/16$. Pasando a la densidad en $[1,M]$ queda margen suficiente para el error $\epsilon M/2$. $\square$
