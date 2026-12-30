# Seis omisiones con suma arbitraria

29 de diciembre de 2026 UTC. Segundo cambio del 475, continuación de [parejas](parejas.md). [Comparación previa](frontera.md). El [anuncio de Stolzberg](https://erdosproblemaday.com/submission/8wf9tr) ya cubría seis omisiones para los primos hasta 101. La prueba siguiente combina el orden por radios con intercambios cíclicos de pasos vecinos.

## 1. Reducción

Sea p un primo al menos 11. Se quiere ordenar cada subconjunto de $p-7$ residuos no nulos de modo que las sumas de sus prefijos no vacíos sean distintas. Basta el caso de suma cero **del mismo tamaño**, como en [Tormo Costa](https://erdosproblemaday.com/submission/hx29xm). En efecto, si el total s no es nulo, buscamos $a\in A$ con $a-s\notin A\cup\{0\}$. Si no lo hubiera, al dividir A por s, todo elemento salvo el uno tendría su predecesor en el conjunto. Queda un intervalo inicial de $n=p-7$ elementos cuya suma es uno módulo p. Así $(n-1)(n+2)=0$ módulo p, imposible pues $1<n<p-2$.

Sustituir a por $a-s$ da un conjunto de suma cero. Tras ordenarlo, se rota para poner primero el elemento nuevo y se lo cambia por a. Como en [espejo §1](espejo.md) se obtiene el orden pedido, ya que el cambio suma s a cada suma parcial de longitud positiva. El caso $p=7$ da el conjunto vacío.

En adelante B es el conjunto de seis omisiones entre los $p-1$ residuos no nulos. Se exige $\sum B=0$, equivalente a suma cero en su complemento. Es suficiente un representante por órbita bajo multiplicación por escalares no nulos, porque escalar los pasos escala también todas sus sumas parciales.

## 2. Censo

En [seis.cpp](../../experiments/475/seis.cpp) se enumeran los conjuntos normalizados $\{1,b,c,d,e,f\}$ con entradas crecientes menores que p y suma cero. Se recorren b,c,d,e y el único candidato para f es el residuo de $-1-b-c-d-e$. Para cada normalizado se comprueba si es lexicográficamente mínimo entre los normalizados de su órbita. Éstos son exactamente las seis divisiones por un elemento de B, con posibles repeticiones. Se puede descartar una división si **prueba que B no es mínimo**, para lo que basta encontrar en ella un residuo distinto de uno y estrictamente menor que b. Si no se encuentra se ordena la división completa para comparar.

Para cada mínimo, el número de divisiones que dejan el conjunto igual es el orden g de su estabilizador. Se acumula $(p-1)/g$ para contar el tamaño de la órbita. Hay dos controles. La cantidad total de normalizados es seis veces el acumulado dividido por $p-1$, por simetría multiplicativa. El acumulado debe valer
$$
                     \frac{\binom{p-1}{6}+p-1}{p}.
$$
Para verlo, filtrar la suma cero mediante un promedio sobre las raíces p-ésimas de la unidad. Para una raíz no trivial $\zeta$, el producto $\prod_{a=1}^{p-1}(1+t\zeta^a)=(1+t^p)/(1+t)$ tiene coeficiente de grado seis igual a uno. La raíz trivial aporta el binomial.

Un [tercer control](../../experiments/475/seis-control.py) calcula el número de órbitas por Burnside. Para que un escalar no trivial estabilice seis elementos, su orden d debe dividir seis. Sus ciclos multiplicativos no nulos tienen d elementos y cada ciclo suma cero. Para cada $d=2,3,6$ que divide $p-1$ hay $\varphi(d)$ escalares de orden d y cada uno fija $\binom{(p-1)/d}{6/d}$ posibilidades. Se suman estas cuentas y la de la identidad y se divide por $p-1$.

## 3. Cómo se encuentra y se comprueba cada orden

El primer ensayo conserva el representante de §2. Se ordenan las parejas completas de suma uno como en [parejas §1](parejas.md), se agregan los elementos sueltos y se intenta eliminar las colisiones. Para un nuevo ensayo se puede dividir todo por otro escalar, variar los pasos sueltos o barajar la lista completa. El número máximo de ensayos es 128. Las elecciones auxiliares afectan a la búsqueda y se hacen con un generador determinista cuya semilla se reinicia con p para cada primo.

Para reparar una lista cíclica de suma cero, mantener un propietario para cada posición ocupada y una lista de los índices que comparten posición sin ser propietarios. El vértice de índice i es el anterior al paso de índice i. Al intercambiar ese paso con su predecesor sólo se mueve el vértice i. Incluso en el cierre cíclico esto es consistente manteniendo la posición del resto de vértices y permitiendo que el vértice inicial deje de ser cero. Tomar un índice pendiente i, efectuar el intercambio y asignarle su posición nueva. Si estaba ocupada, continuar desde el antiguo propietario que ahora carece de posición exclusiva. Si se llena un hueco, pasar al siguiente índice pendiente. Se interrumpe el ensayo si se necesitan más de $10p$ intercambios.

La suficiencia de la prueba **no depende** de que los intercambios funcionen siempre. La función verify recibe únicamente el conjunto escalado de omisiones y la lista final de pasos. Vuelve a calcular desde cero que se usan $p-7$ residuos distintos en el rango $1,\dots,p-1$ y fuera de las omisiones, y que sus $p-7$ sumas de longitud positiva no se repiten y acaban en cero. Se aborta si una aserción falla o si se agotan los ensayos para algún representante.

## 4. Resultado y reproducción

**Para todo primo $7\le p\le251$ y todo subconjunto de tamaño $p-7$ de los residuos no nulos, existe una ordenación con sumas parciales positivas en longitud distintas.** Para p igual a siete se usa el vacío. El cálculo cubre las otras cincuenta posibilidades para el primo. Las 28 de 103 a 251 son la ampliación respecto al antecedente localizado de Stolzberg.

~~~sh
mkdir -p work/475
c++ -O3 -std=c++17 -Wall -Wextra experiments/475/seis.cpp -o work/475/seis
work/475/seis 11 251 > work/475/seis.txt
python3 experiments/475/seis-control.py 251 work/475/seis.txt
~~~

La ejecución se dividió en cinco intervalos de extremos primos, 11–151, 157–181, 191–211, 223–233 y 239–251, con a lo sumo cuatro procesos simultáneos. Tardó en total unos 510 segundos de procesador. Se pueden comparar las [líneas del registro](../../experiments/475/seis.txt). Las columnas son p, conjuntos normalizados, órbitas, conjuntos de suma cero antes de normalizar, reintentos, máximo de intercambios en un ensayo exitoso y la indicación de finalización correcta. El código exige aserciones activadas. Los productos para calcular coeficientes binomiales intermedios son menores que $520^6<2^{64}$. Las tablas de residuos y los vértices emplean índices no negativos menores que 520.

| Primos | Cantidad | Normalizados | Órbitas | Peso total |
|---|---:|---:|---:|---:|
| 11–251 | 50 | 283 447 229 | 47 261 278 | 9 926 592 071 |
| 103–251 | 28 | 280 436 215 | 46 757 988 | 9 883 934 726 |

La verificación entera de tamaños no vuelve a construir los caminos. Los 47 261 278 testigos se verificaron individualmente dentro del programa de búsqueda. La conclusión sobre los conjuntos de suma arbitraria usa §1. No se afirma que la reparación siempre termine o que seis omisiones estén resueltas para todos los primos.

## 5. Otra prueba de la conservación de cardinal

Hay una prueba de la reducción de §1 que sólo usa los dos primeros momentos, sin ordenar por predecesores. Sea A de cardinal n y suma $s\ne0$ en el cuerpo primo, con $0\notin A$. Si $A-s\subseteq A\cup\{0\}$, la diferencia entre este último conjunto y el trasladado consta de un único elemento w. Comparando sumas,
$$
                  w+\sum_{a\in A}(a-s)=\sum_{a\in A}a,\qquad w=ns.
$$
Comparando ahora sumas de cuadrados se obtiene
$$
              0=w^2-2s^2+ns^2=(n-1)(n+2)s^2.
$$
La identidad también vale en cualquier anillo conmutativo con unidad. En el cuerpo primo se descarta si $1<n<p-2$, por lo que existe el cambio de un paso que se necesita en §1. Se trata de una demostración alternativa de la reducción de Tormo Costa. El [módulo de Lean](../../lean/Erdos/P475Size.lean) verifica esta prueba junto con la rotación y sustitución de §1. No formaliza el censo.

[Dictamen independiente de §§1–4](../review-475-seis.md), con lectura de los programas, recuento externo para las cincuenta filas y reproducción de los doce primeros primos contados.
