# Un prefijo prolongable puede exigir arbitrariamente muchos bloques de paridad

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 195](https://erdosproblemaday.com/problem/195). Se estudia la diferencia entre admitir una prolongación por un orden auxiliar y hacerlo con pocas partes binarias. Los [tres bloques](tres-partes.md) y la [reserva final](cola-finita.md) permiten a lo sumo tres partes de paridad constante en la cola si se agrupan las dos partes centrales de la misma paridad. El ejemplo siguiente obliga a un número arbitrario, incluso al mirar sólo las comparaciones que impone el prefijo.

**Teorema.** Para todo entero $n\ge1$ hay una palabra de $2(n-1)$ enteros distintos que admite una prolongación a un orden lineal de todos los enteros sin progresiones aritméticas de cuatro términos en orden. Sin embargo, en **cualquier** prolongación así, después de esa palabra aparecen en orden n etiquetas concretas cuyas paridades alternan. En particular se necesitan al menos n partes consecutivas de paridad constante para ordenar las etiquetas restantes. La prolongación exhibida puede escogerse densa y sin extremos dentro de la cola.

El orden auxiliar no es una enumeración por los naturales. No se afirma que el prefijo del ejemplo pueda empezar una enumeración que evite las cuaternas.

## 1. Regla para prolongar

Sea P una palabra sin ternas aritméticas en orden y T un orden de los enteros. Usar primero P y luego las etiquetas que no están en P según T. Bastan las tres condiciones siguientes.

* T no contiene cuaternas en orden.
* Para $a\in P$ y todo paso q no nulo, en T no ocurre $a+q\prec a+2q\prec a+3q$.
* Para cada a anterior a b en P, en T vale $3b-2a\prec 2b-a$.

En efecto, en una cuaterna el número de etiquetas iniciales en P sería cero, una, dos o al menos tres. Las condiciones excluyen los tres primeros casos y la hipótesis sobre P excluye el último. Se puede sustituir P por cualquier subpalabra conservando T, puesto que se imponen las condiciones aun para etiquetas de P que luego puedan quedar en la cola.

En dirección necesaria, para cada pareja a,b en P en ese orden, si $c=2b-a$ y $d=3b-2a$ están fuera de P, toda prolongación sin cuaternas exige d antes de c, pues de otro modo aparecen $a,b,c,d$ en orden.

## 2. Una plantilla cíclica

Usar en la raíz las clases módulo 13. El orden de las etiquetas puestas en P entre clases distintas y el de las etiquetas de T entre clases distintas serán, respectivamente, los siguientes.
$$
 \mathcal A=(2,3,0,1),\qquad
 \mathcal B=(6,3,1,7,2,5,4,10,12,0,9,11,8).
$$
Se cumplen las condiciones de la sección 1 en $\mathbb Z/13\mathbb Z$, entendiendo en la primera y segunda sólo los pasos no nulos módulo 13.

1. En $\mathcal A$ no hay terna en orden. El diámetro de los cuatro dígitos descarta envolturas en la igualdad de la terna y el orden excluye ambas ternas posibles.
2. En $\mathcal B$ no hay cuaterna en orden, y para cada a de $\mathcal A$ tampoco hay terna en las posiciones $a+q,a+2q,a+3q$ para ningún q no nulo.
3. Para los seis pares de $\mathcal A$ en el orden de su enumeración por parejas, los pares $(3b-2a,2b-a)$ son
$$
               (5,4),(9,11),(12,0),(7,10),(10,12),(3,2),
$$
todos en orden en $\mathcal B$.

Para verificar el punto 2 basta recorrer los $13\cdot12$ pares de residuos a,q, rechazando si las posiciones de $a+q,a+2q,a+3q$ crecen estrictamente y además a pertenece a $\mathcal A$ o está antes de $a+q$. El [comprobador directo](../../experiments/195/gris.py) reproduce las cuentas sin solucionador. También se puede usar la plantilla reflejada mediante la aplicación afín $d\mapsto5-d$ a cada residuo, reduciendo módulo 13.

## 3. Construcción por niveles

Para cada altura k construiremos dos palabras $P_k^+,P_k^-$ y dos listas de etiquetas libres $C_k^+,C_k^-$, siendo la segunda lista el reverso de la primera. En cada signo se cumplirán las condiciones de la sección 1 para un orden T de ese signo. Las etiquetas de la lista C aparecerán forzosamente en el orden indicado en cualquier prolongación sin cuaternas, por una cadena de exigencias entre pares vecinos. La distancia entre esos vecinos será una potencia de 13, incluida la unidad.

A altura cero ambas palabras P son vacías y las dos listas C consisten en la sola etiqueta cero. Tomar como T un orden binario sin ternas. A altura $k+1$ sea f la identidad para el signo positivo y $f(d)=5-d$ para el negativo. En las fórmulas se aplica a los dígitos de 0 a 3. Escribir $[d;W]$ para la palabra que reemplaza cada x de W por $f(d)+13x$. Llamar h al último término de $C_k^+$, que es el primero de $C_k^-$. Formar por concatenación
$$
 \begin{aligned}
     P_{k+1}^{\pm}&=[2;P_k^-]\ [3;P_k^+]\ [0;(h)]\ [1;(h)],\\
     C_{k+1}^{\pm}&=[3;C_k^+]\ [2;C_k^-].
 \end{aligned}
$$
La segunda fórmula describe un código Gray, donde a cada paso cambia un solo dígito entre 2 y 3. Las dos listas C siguen siendo reversas, ya que en el signo negativo los dígitos 2 y 3 se intercambian. No hay repeticiones ni intersección entre P y C del mismo signo. Sus longitudes a altura k son $2(2^k-1)$ y $2^k$.

Para T ordenar primero por la plantilla $f(\mathcal B)$ de residuos. Dentro de las clases $f(2),f(3)$ usar los órdenes de altura k con los signos indicados, en las coordenadas de esas clases. Dentro de las otras once clases usar órdenes binarios sin ternas. Las condiciones de la sección 1 y la ausencia de ternas en P se comprueban según el paso. Si es no nulo módulo 13 las decide la plantilla. Si es múltiplo de 13, todos los puntos están en una misma clase y se aplica la hipótesis inductiva o la construcción binaria para una palabra de longitud a lo sumo uno.

Para las exigencias entre vecinos de C, dentro de cada hijo se aplican las exigencias previas a escala trece. En la unión de los hijos se pasa de $f(3)+13h$ a $f(2)+13h$. Son precisamente d y c de la sección 1 para los dos últimos términos de la palabra, $f(0)+13h$ y $f(1)+13h$. La distancia en esta unión es uno. Esto completa la inducción.

Para una longitud n cualquiera, escoger $2^k\ge n$ y usar las primeras n etiquetas de $C_k^+$. Conservar en P sólo las dos anclas de cada una de las primeras $n-1$ exigencias. Son parejas de etiquetas disjuntas, pues cada unión de hijos usa sus dos etiquetas nuevas y las demás uniones están en clases distintas o en descendientes. La subpalabra conserva la prolongación y todas las exigencias pedidas.

## 4. Espacio de órdenes

En los órdenes binarios terminales se pueden preferir, en niveles sucesivos, alternativamente los bits cero y uno. Cada entero tiene cifras binarias eventualmente constantes, usando la expansión 2-ádica también para los negativos. Su ruta de preferencias es pues eventualmente alternante. Entre dos rutas que difieren por primera vez se interpone otra ruta realizable cambiando, en la menor y más allá de esa divergencia, una elección preferida por la otra. Todo prefijo finito de bits se realiza por infinitos enteros. También hay infinitas opciones por debajo y por encima de cada etiqueta. Estas propiedades se conservan al concatenar un número finito de clases y al quitar P. La cola así obtenida es densa y carece de extremos.

En la topología de comparaciones sobre los órdenes, imponer un prefijo fijo P es una condición cerrada, pues además de su orden incluye que cada etiqueta de P precede a todas las restantes. Las exigencias de nuestro ejemplo son finitas y comunes a toda la parte de ese cerrado que evita cuaternas. La existencia de tales partes cerradas con colas de complejidad creciente no proporciona una sucesión anidada de prefijos que cubra todos los enteros.

La [lectura independiente](../review-195-ciclos.md) sugiere además distancias con valoraciones crecientes y varios restos prescritos. Los [prefijos anidados](anidados.md) adaptan esa sugerencia con un orden distinto de los dígitos. En la exploración, [ciclos.py](../../experiments/195/ciclos.py) y [pasos_ciclicos.py](../../experiments/195/pasos_ciclicos.py) buscaron órdenes de cocientes cambiando las clases utilizadas en cada etapa. El ensayo [separa_ciclos.py](../../experiments/195/separa_ciclos.py) encontró el primer ejemplo de cuatro etiquetas futuras con alternancia, tras el prefijo $(0,1,4,5)$. Esas búsquedas no forman parte de la prueba.
