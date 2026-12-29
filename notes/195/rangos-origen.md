# Se pueden prescribir ambos rangos del origen sin cuaternas

29 de diciembre de 2026 UTC. Barrera a un enfoque de [Erdős 195](https://erdosproblemaday.com/problem/195) por los lugares que ocupa un origen entre sus dos lados. Son órdenes auxiliares, no enumeraciones por los naturales. Usamos la idea de árboles opuestos de [Davis](https://github.com/1337isnot1337/solved-conjectures/blob/675654f67f240d08a3d9f348ec715cf3192c9b31/research/erdos-195-signed-monotone-progressions/SPLIT-TAILS.md).

## Resultado

Para todo N y cualesquiera enteros $0\le a,b\le N$ existe un orden de $[-N,N]$ sin progresión aritmética monótona de cuatro términos, en el que preceden a cero exactamente a positivos y b negativos. Se pueden tomar órdenes binarios opuestos en las dos semirrectas estrictas.

Para cualesquiera reales $0\le\alpha,\beta\le1$ existe además un orden de todos los enteros que sirve simultáneamente para todos los N. Evita cuaternas, es binario con preferencias opuestas al restringirse a los positivos y los negativos por separado y cumple
$$
 \#\{1\le u\le N:u\prec0\}=\alpha N+O(\log(2N)),\qquad
 \#\{1\le u\le N:-u\prec0\}=\beta N+O(\log(2N)).
$$
Se puede entrelazar arbitrariamente lo que queda a cada lado del corte de rango preservando los dos órdenes internos.

## El criterio exacto

En un orden binario T se comparan los enteros a partir de su primer bit diferente desde las unidades, eligiendo en cada clase módulo $2^j$ cuál de sus dos hijos módulo $2^{j+1}$ va antes. Usar T sobre los positivos y su inverso sobre las **etiquetas negativas**, sin cambiar su signo al comparar. Elegir en cada lado un segmento inicial que precederá a cero, y entrelazar como se quiera antes y después del cero.

Llamar temprana a la valoración j si en T los enteros de valoración exactamente j preceden a los múltiplos de $2^{j+1}$ y tardía en otro caso. Para cada $u>0$ con $2u\le N$ en el caso finito, o para todo u en el infinito, la condición necesaria y suficiente para que no haya cuaternas es
$$
\begin{array}{ll}
   -u\prec0\ \Longrightarrow\ u\prec0,&\nu_2(u)\text{ temprana},\\
   u\prec0\ \Longrightarrow\ -u\prec0,&\nu_2(u)\text{ tardía}.
\end{array}                                                     \tag{1}
$$

En efecto, tres términos consecutivos de una progresión de un mismo signo estricto no pueden ser monótonos por la alternancia binaria. Si hay dos negativos y dos positivos sin cero, la primera y la última comparación se hacen en el mismo nodo del árbol, con el mismo hijo de partida para ambas. La inversión en un lado hace que sus sentidos sean contrarios. Quedan sólo
$$
             (-2u,-u,0,u),\qquad(-u,0,u,2u).
$$
Si la valoración es temprana, $u\prec 2u$ y $-2u\prec-u$. En ambas progresiones sólo se puede dar monotonía en el sentido escrito y se da exactamente si $-u\prec0\prec u$. Si es tardía se invierten las dos comparaciones y sólo se puede dar el sentido inverso, exactamente si $u\prec0\prec-u$. Esto prueba (1) y la libertad de entrelazado.

## Elección de los rangos

Invirtiendo el orden completo si hace falta, basta tratar $a+b\le N$ o $\alpha+\beta\le1$. Entre positivos todos los de valoración temprana van antes que todos los de valoración tardía, por la comparación en el nivel menor. En negativos ocurre lo contrario. Se satisface (1) si antes de cero se usan sólo positivos de valoración temprana y negativos de valoración tardía.

Para el intervalo finito se puede elegir el conjunto de niveles tempranos de modo que entre 1 y N haya exactamente a enteros de esos niveles. En efecto, el nivel j tiene $\lceil M/2\rceil$ enteros donde $M=\lfloor N/2^j\rfloor$, mientras todos los niveles mayores reúnen $\lfloor M/2\rfloor$. Por inducción descendente sobre j se obtiene como suma de tamaños cualquier entero entre cero y M, porque los dos intervalos de posibilidades al omitir o incluir el nivel j son adyacentes o se solapan. Tomar todos esos a positivos y los primeros b negativos, posibles por $b\le N-a$.

Para todos los enteros, declarar tempranos los niveles j que tienen bit uno en una expansión $\alpha=\sum_{j\ge0} e_j2^{-j-1}$, usando todos unos para el número uno. Los positivos que preceden a cero serán los de nivel temprano. Son $\alpha N+O(\log(2N))$ hasta N por el redondeo de cada nivel de tamaño no nulo y la cola geométrica.

Para los negativos usar en el árbol invertido el corte de proporción $\beta$. En detalle, cada etiqueta determina una sucesión de bits al anotar cero si elige el primer hijo del nodo actual y uno si elige el segundo. Comparar estas sucesiones lexicográficamente con una expansión de $\beta$ y conservar las estrictamente menores. Constituyen un segmento inicial con $\beta N+O(\log(2N))$ miembros entre $-N$ y $-1$. En efecto, cada diferencia inicial favorable en la posición j selecciona una sola clase módulo $2^{j+1}$, y tras $\lceil\log_2(2N)\rceil$ bits la clase aún sin decidir tiene a lo sumo un representante. El camino de la etiqueta cero en este árbol invertido representa $1-\alpha$, pues sus bits son $1-e_j$. Para $\beta=1-\alpha$ usar esa misma expansión como corte. Para $\beta<1-\alpha$ cualquier expansión da un corte anterior. Por tanto los negativos elegidos preceden a cero en el árbol invertido y son de valoración tardía. Esto termina la construcción.

El [ensayo finito](../../experiments/195/ancla.py) motivó el caso de una clase temprana módulo cuatro en los positivos. La demostración no necesita el programa. Estas construcciones no abordan la exigencia de que toda etiqueta tenga sólo un número finito de predecesores.
