# El caso libre de cuadrados con hasta ocho primos en Erdős 470

30 de diciembre de 2026 UTC. [Fuentes y alcance](frontera.md). El argumento de extensión del intervalo central es una adaptación del de [Plasma](https://erdosproblems.ai/wiki/research/erdos_470) y de [Yu](https://aixiv.online/abs/2612.00372). Se usan dos traslaciones y un control de todos los sufijos posibles. La [comprobación de siete primos](https://isitsolved.com/journal/2611.00114/erdos-problem-470-odd-weird-numbers-literature-synthesis) es anterior.

**Proposición.** Todo entero impar, libre de cuadrados y con a lo sumo ocho factores primos, si es abundante, es suma de divisores propios distintos. No se impone límite al mayor primo. En particular no puede ser raro.

Escribimos $\sigma(m)$ para la suma de todos los divisores positivos de m y $S=\sigma(m)-m$ para la de los propios. Por complementación en los propios basta y es necesario representar el exceso $E=S-m$. Todos los múltiplos de un número que admite la representación de sí mismo la admiten por dilatación. Sólo importa pues el primer prefijo abundante del producto de primos en orden creciente. En un prefijo perfecto basta tomar todos los divisores propios. Consideramos abundancia estricta para lo que sigue.

## 1. Certificados por intervalo

Sea B el conjunto de sumas de subconjuntos de los divisores propios de $m>1$, incluida la suma vacía. Un certificado $(L,g)$ verifica $0\le L\le m$, $S\ge2L$, $[L,S-L]\subseteq B$ en enteros y huecos entre sumas sucesivas de tamaño a lo sumo g. Basta comprobar estos huecos hasta L por la simetría respecto de $S/2$. Para un primo nuevo p, las sumas de divisores propios de $mp$ forman
$$
                     B+p B+\{0,m\}.
$$
Esto es exacto porque los divisores propios de m, los mismos multiplicados por p y el divisor m son disjuntos. Escribir $T=S-2L+1$ y $D=m-S$. Partimos de un prefijo deficiente.

* Si $pg\le T$ y $m\le T+pS$, las traslaciones de $[L,S-L]$ por $px$ con $x\in B$ se solapan o son contiguas, y su unión lo hace con su traslación por m. El nuevo intervalo va de L a $(1+p)S+m-L$.
* También basta
$$
 D+2L-1\le p\le T,\qquad pg\le m+T .
$$
Para cada $x\in B$ están disponibles las dos copias del intervalo trasladadas por $px$ y por $px+m$. Si hay hueco entre ellas, cabe rellenarlo entero. En efecto $x$ tiene en B un vecino a distancia uno, pues en cualquier representación se puede quitar o añadir el divisor uno. Si el vecino es $x+1$, se usa su primera copia y si es $x-1$, su segunda. Para ambos casos las separaciones que hay que salvar son $p$ y $m-p$, a lo sumo T por las hipótesis. Una vez rellenas, las parejas sucesivas se alcanzan por $pg\le m+T$. Resulta el mismo nuevo intervalo.

En ambos casos los huecos hasta L no crecen, puesto que todos los sumandos antiguos siguen disponibles. Luego se mantiene el certificado con los mismos L y g. Se mantiene asimismo $m\le T+3S$ al sustituir m por $mp$ y S por $S'=(1+p)S+m$. En efecto $T'=S'-2L+1$ da $T'+3S'-mp\ge4S+4m+(p-1)(2L-1)>0$, usando $p\le T\le S+1$ incluso para $L=0$.

## 2. Certificado para toda una rama

Supongamos que quedan a lo sumo $t\ge1$ primos nuevos. Fijamos $G=\gcd(\sigma(m),2m)$. Por multiplicatividad, G divide todos los déficit y excesos posteriores. Suponemos que ya hay al menos tres primos, de modo que los excesos son congruentes con 2 módulo 4. Verificamos que todos los múltiplos positivos de G menores que L y congruentes con 2 módulo 4 ya estén en B. Si conservamos el intervalo hasta la primera abundancia, cualquier exceso mayor o igual a L queda en el intervalo porque el nuevo m supera L. Los menores están cubiertos por la verificación anterior.

En cualquier etapa deficiente, usando m, S, D y T para los datos actuales y manteniendo G y t fijos, si el siguiente primo p permite llegar a una abundancia estricta, entonces
$$
              p< 2tm/D=2t(S/D+1)\le2t(S/G+1).
$$
En efecto los factores inversos de abundancia de los primos nuevos son al menos $1-1/p$ y su producto es al menos $1-t/p$. Se compara con $\sigma(m)/(2m)$.

Exigimos $m\le T+3S$. Si
$$
                  2tg(S+G)\le GT
$$
el primer método de §1 funciona siempre. Si no, aceptamos la rama cuando se verifican simultáneamente
$$
 2t(S+G)\le GT,\qquad 2tg(S+G)\le G(S+T),\qquad
 S\ge4L,\qquad T\ge g(2t(2g+1)+2L-1).
$$
Estas desigualdades, así como la del primer método, persisten al crecer S, por comparación de pendientes o dividiendo por $S+G$. Sólo falta estudiar el caso $pg>T$. Entonces $S/T\le2$ y, por integridad, $p\ge2t(2g+1)+2L$. De $pD<2t(S+D)$ deducimos
$$
 D<\frac{2tS}{p-2t}=2t\,\frac S p\,\frac p{p-2t}\le 2t(2g+1).
$$
Así $p\ge D+2L-1$, y las otras condiciones del segundo método se siguen de las dos primeras desigualdades y $m>S$. Se llega por inducción a la primera abundancia.

## 3. Cuando quedan a lo sumo dos primos

Puede quedar una lista H de múltiplos de G congruentes con 2 módulo 4 por debajo de L que no hayamos representado. Si $4mg\le DT$, el primer método garantiza la extensión al primo siguiente r siempre que sea posible la abundancia con r y a lo sumo un primo posterior. También exigimos $m\le T+3S$. Para cada r en orden, poner $A=\sigma(m)(r+1)$, $M=mr$, $J=2M-A$.

Si $J\le0$ se comprueba que $-J$ no está en H. Si $A(r+1)\le2Mr$ y $J>0$, ni r ni ningún primo mayor podría ser el primero de dos que lleven a la abundancia. En el caso restante se exige
$$
            Ag\le J(A-M-2L+1).
$$
En efecto el último primo $q>r$ necesitaría $q<A/J$ para obtener una abundancia estricta, de modo que se aplica de nuevo el primer método. Si el exceso final coincidiera con algún $e\in H$, tendríamos $A-e=Jq$. Para cada e basta comprobar que $J$ no divide $A-e$ o que el cociente es a lo sumo r.


## 4. Raíz de la enumeración

El [certificado completo en Python](../../experiments/470/ocho.py) se ejecuta con Python 3 sin dependencias. Partimos del producto vacío. En cada nodo todos los divisores figuran en una lista ordenada. Si hay abundancia se comprueba directamente el exceso y se corta. Si quedan cero posiciones para nuevos primos se corta también. Si con los t primos siguientes menores posibles no se llega a la abundancia estricta, tampoco se llegará escogiendo otros ni usando menos. En los demás nodos se intenta el criterio de §2 desde el tercer primo y, si quedan dos y ese criterio no se aplica, se comprueba §3. En el resto se ramifica por el siguiente primo hasta que la misma cota por los t primos siguientes hace inútil todo el resto. La criba hasta 80000 sólo abastece al programa. Agotar la lista sin haber justificado el corte detiene la comprobación con un error.

Para calcular B de una lista de divisores se parte del bit cero y se une la máscara a su traslación por cada divisor d. Si la suma procesada es s, tomar L uno más que el mayor hueco de la mitad inferior, o cero si no hay huecos. Por simetría se dispone de $[L,s-L]$ si $2L\le s$. Una vez que el intervalo es bastante largo puede sustituirse la operación por la sola comprobación $d\le s-2L+1$ en cada paso, actualizando s. Se conserva la máscara de las sumas antiguas para dar una cota a los huecos bajos. El umbral para intentar el atajo se escogió por coste. Al usar el atajo la posición del bit de mayor peso ya no coincide con la suma de los divisores procesados, por lo que el programa impide retomar la ruta exacta. La falta de certificado nunca valida una rama.

Los cierres efectivos fueron 10288 por extensión directa uniforme, 11545 por el criterio de dos traslaciones, 6463 por prefijo semiperfecto y 652 por el análisis de dos primos. También hay cortes por déficit. Las cifras se refieren a nodos de prueba y no cuentan enteros. Esto no trata todos los exponentes ni todos los tamaños de soporte.
