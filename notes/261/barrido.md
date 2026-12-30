# Barrido simultáneo de los inicios diádicos

30 de diciembre UTC. [Comparación con los algoritmos anteriores](frontera.md). La clave es mantener juntas las trayectorias sin confundir las dos posibilidades de una misma trayectoria con los signos de dos trayectorias distintas. Usamos el [teorema A de Yi Yu](https://zenodo.org/records/25107538/files/main.pdf), cuyo paso elemental recordamos.

## 1. Regla de decisión

Para $n\ge3$ todos los términos de una solución deben tener índices mayores que n, pues $i/2^i$ decrece estrictamente desde 2 y los dos primeros son iguales. En el instante K, empezando en $K=n$, usar el resto y el estado firmado
$$
      R_K=2^K\left(n/2^n-\sum_{i=n+1}^K\epsilon_i i/2^i\right),
      \qquad s_K=2R_K-(K+2).
$$
Al comienzo $s_n=n-2$. Una solución exige $0\le R_K\le K+2$ por la suma de la cola y los estados tienen la paridad de K. Los extremos inferior y superior corresponden respectivamente a haber terminado y a necesitar toda la cola infinita. Sólo conservamos los interiores, con $|s_K|\le K$. El paso al instante K desde $K-1$ es
$$
                       s_K=2s_{K-1}\pm K .
$$
El signo menos corresponde a usar el término K.

La única salida inferior desde el interior es desde $s=-1$. Si el conjunto de estados aún disponibles para n contiene ese signo, se retira el inicio por estar resuelto. Se llega al valor cero de R por una elección concreta del nuevo dígito, así que los dígitos usados constituyen una solución. El conjunto tiene al menos dos términos, porque un término posterior solo nunca iguala al de n.

Desde $s=0$ se conservan los dos signos de K. Desde $s=\sigma u$ con $1\le u\le K-1$ y $\sigma=\pm1$ la única continuación interior es $\sigma(2u-K)$. La otra alternativa da módulo $2u+K\ge K+2$. Por tanto, para un mismo inicio no resuelto el conjunto interior es de uno de tres tipos, $\{u\},\{-u\},\{u,-u\}$ con $u>0$, o bien es $\{0\}$. Para 1 y 2 hay solución directa con los índices 3, 6 y 8, pues $3/8+6/64+8/256=1/2$.

## 2. Las tres banderas

El [programa C++17](../../experiments/261/clases.cpp) registra únicamente qué conjuntos interiores están presentes. Por cada valor u mantiene una máscara con pesos 1, 2 y 4 para los tres tipos en el orden indicado. Para u cero usa sólo el peso 4. Así una máscara 3 con $u>0$ indica dos clases con un solo signo cada una, mientras que una máscara 4 indica una clase con ambos signos. Si dos inicios tienen idéntico conjunto de estados, sus posibilidades futuras son las mismas. Nunca se necesita guardar su número ni reconstruir el prefijo.

Se empieza sin inicios a tiempo 2. En cada paso hacia K se actualizan todas las máscaras previas. Si $u=1$ se borran las banderas de pesos 2 y 4, las únicas que admiten salida. Si $2u<K$ se intercambian las banderas de pesos 1 y 2. Si $2u\ge K$ se conserva el orden. La nueva magnitud es $|2u-K|$. Las máscaras que llegan al mismo valor se unen con OR bit a bit, y si éste es cero y la unión no es vacía se registra el peso 4. Al final del paso se añade la bandera 1 en magnitud $K-2$ si $K\le N$.

Por inducción el registro contiene exactamente las clases de los inicios desde 3 hasta $\min(K,N)$ todavía sin solución hasta K. El vaciado una vez introducido el último inicio certifica todas las existencias y el K del primer vaciado es el menor límite superior simultáneo para los finales.

En la implementación las magnitudes se mantienen ordenadas de forma estricta. A cada paso se mezclan las anteriores con $2u<K$ en orden inverso y las restantes en orden directo. En cada mitad los nuevos valores son estrictamente crecientes. El centinela $K+1$ excede a todos ellos porque $u\le K-1$ al comenzar el paso. Por paridad sólo K puede quedar estrictamente encima de $K-2$ en la inserción final. Los enteros con signo de 32 bits bastan bajo el límite de pasos $10^9$ para las coordenadas, incluidos los productos por dos y las posiciones en las listas. El número acumulado de actualizaciones, inferior a $10^{18}$, usa enteros de 64 bits sin signo.

## 3. Verificación de diez millones

Con $N=10^7$ se certifican todos los inicios hasta N inclusive. El menor límite superior simultáneo para los finales es
$$
                           753\,950\,542 .
$$
Se procesaron 30 736 662 413 entradas de magnitud en total, con un máximo de 4547 entradas vivas y sólo cuatro en el instante veinte millones. El registro aún contiene una en el instante setecientos millones. [Salida completa](../../experiments/261/clases.txt). Comandos desde la raíz del repositorio con un solo hilo de cálculo.

```sh
c++ -O3 -std=c++17 experiments/261/clases.cpp -o work/clases261
work/clases261 10000000
```

## 4. Segundo programa en coordenadas de resto

[restos.cpp](../../experiments/261/restos.cpp) sigue directamente las coordenadas positivas R, sin máscaras ni signo. Conserva dos listas ordenadas sin repeticiones. S registra los inicios con un solo resto, P los que tienen dos restos complementarios y sus eventuales coincidencias en el punto medio. En P se guardan ambos miembros. El compañero de R a tiempo $K-1$ es $K+1-R$, de modo que una sola entrada de P determina todo el conjunto. La marca de pareja se puede conservar incluso al coincidir ambos en el punto medio porque en el paso siguiente ambos signos vuelven a estar disponibles.

Para cada lista se calcula el paso desde $1\le R\le K$.

* Si $2R<K$, sólo se conserva $2R$.
* Si $2R=K$, se ha resuelto el inicio. Si $2R=K+2$ y R estaba en P, se quita también, porque su compañero acaba de dar solución. Si estaba en S, se conserva $2R-K=2$.
* Si $2R=K+1$, aparecen los dos restos $1,K+1$ en P. Basta un indicador común para la existencia de ese caso en cualquiera de las listas.
* Si $2R>K+2$, sólo se conserva $2R-K$.

Los dos recorridos de cada lista se mezclan en orden directo. Las salidas ordinarias quedan entre 2 y K, por lo que los valores especiales se insertan en los extremos. Cuando $K\le N$ se añade K en S si falta. El programa usa enteros con signo de 64 bits y el mismo límite de pasos.

[Salida del segundo programa](../../experiments/261/restos.txt), compilado con las mismas opciones y ejecutado con el mismo argumento. Se obtuvo el mismo primer instante de vaciado. Las columnas intermedias registran K y las tallas de S y P por separado.

## 5. Un inicio que exige ese final

Para $n=10^7$ el [comprobador directo](../../experiments/261/testigo.cpp) encuentra el primer instante de terminación en $753\,950\,542$ usando sólo una coordenada firmada y la memoria de si se pasó por cero. En cualquier cero toma el signo positivo, pues después de la primera visita los dos signos son posibles simultáneamente. Antes del final hay exactamente dos visitas a cero, en los instantes $15\,817\,706$ y $302\,467\,994$. El [recuento de las cuatro palabras](../../experiments/261/cuenta.cpp) comprueba que los dígitos 00 y 10 en esas dos bifurcaciones permiten terminar en el instante mínimo y dan respectivamente 371 968 413 y 371 964 237 términos. En las otras dos palabras el estado preterminal es positivo. Aquí se minimiza el último índice, sin afirmar optimalidad en número de términos.

## 6. Todos los inicios hasta cincuenta millones por reunión simultánea

**Resultado más amplio.** Sea $N=50\,000\,000$. Todo diádico $x=m/2^N\in(0,2)$ admite una suma finita de términos distintos con índices a lo sumo $753\,950\,542$. En particular todos los $n\le N$ admiten soluciones de la pregunta finita con al menos dos términos y ese mismo límite, que es óptimo para el conjunto de tales n por §5.

En efecto, comenzando con $R_0=x$ se puede mantener $0<R_K<K+2$ hasta el instante N. Si el resto anterior es interior, el doble está en $(0,2K+2)$, unión de los intervalos $(0,K+2)$ y $(K,2K+2)$, donde sirven respectivamente los dos dígitos. En N el resto ya es entero, y por ello $|s_N|$ tiene la paridad de N y está entre cero y N. Para $n/2^n$ con $3\le n\le N$ se exige en cambio comenzar directamente con $R_n=n$ y los n dígitos iniciales cero. La misma regla da en N un entero interior. En los dos primeros índices basta la solución del §1.

El [programa de reunión](../../experiments/261/todos.cpp) comienza con **todos** los valores de esa paridad en $[0,N]$. Cada paso hacia k sustituye el conjunto por su imagen bajo $u\mapsto|2u-k|$, sin admitir todavía ninguna salida. Usa la misma mezcla estrictamente ordenada del §2 pero sin banderas ni inserciones. Según §1 el resultado exacto conserva la magnitud de toda trayectoria que siga por el interior. Una vez que hay un único valor, basta continuar una sola órbita. Si llega a cero, desde ese instante todas las trayectorias disponen de ambos signos para los valores posteriores. La primera vez posterior que la magnitud es uno puede elegirse el signo negativo y salir en el paso siguiente.

[Registro para N igual a cincuenta millones](../../experiments/261/todos50.txt). Se alcanza la magnitud única 168 373 664 a tiempo 246 621 114. El cero se observa a tiempo 302 467 994 y la salida en 753 950 542. En las líneas numéricas se indica la cantidad de pasos desde N y el número de magnitudes al final de ese paso. [Registro para diez millones](../../experiments/261/todos.txt). Las dos últimas fechas coinciden.

~~~sh
c++ -O3 -std=c++17 experiments/261/todos.cpp -o work/todos261
work/todos261 50000000
~~~
