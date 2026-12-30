# Tres franjas y dos cruces

**Resultado principal.** En [la ampliación](#ampliación-hasta-42-grupos) se obtiene $f(N)\le (341/720)N+O(\sqrt N)$. La cuestión de si $f(N)=o(N)$ permanece abierta. Primero presentamos una demostración con un cálculo más corto.

**Teorema.** Para el [problema 357](frontera.md), sin hipótesis adicionales,
$$
             f(N)\le \frac{23}{48}N+O(\sqrt N).
$$
La constante $23/48=0.479166\ldots$ es menor que $44273/90000$ de [Snively, teorema 1.1](https://aixiv.online/pdf/2610.02761#page=1). También mejora $35/72$ de [grigiq y Claude](https://github.com/grigiq/erdos-357-upper-bound/blob/bf336abb9434f28649ef922381d65a3dc0f10f58/EXPLANATION.md), quienes ya compararon las mismas tres escalas mediante un autómata. La [comparación de métodos](frontera.md#comparación-con-grigiq) detalla esa coincidencia. Se usan los cruces de sumas de sufijos de su sección 4 y la observación de que términos seleccionados en un intervalo de valores forman una porción consecutiva de la lista. Aquí cobramos dos cruces con pesos distintos a términos menores que el tercio. Además de rachas completas, comparamos todas las configuraciones suficientemente pobladas en tres franjas simultáneas. El paso finito se detalla abajo.

## Dos cruces

Tomemos $N=24n-1$ con n entero positivo. Para N general basta redondear hacia arriba hasta esa forma. Sea A el conjunto de términos de una lista válida, escrita siempre en orden creciente. Usamos los intervalos semiabiertos
$$
 S=[1,8n),\quad L=[8n,9n),\quad B=[9n,12n),\quad
 M=[12n,16n),\quad W=[16n,18n),\quad U=[18n,24n).
$$
Minúsculas $s,l,b,m,w,u$ denotan el número de términos en cada franja respectiva.

Cada entero en M tiene capacidad uno y en $W\cup U$ tiene capacidad dos. Usar una suma ocupa toda su capacidad. Las sumas de un término en estas tres franjas ocupan $m+2w+2u$. Cada pareja consecutiva de términos de L tiene suma en W y cada pareja consecutiva de B tiene suma en U. Así se ocupan al menos $2(l+b-2)$ unidades adicionales.

Para cada término de S cuya suma prefija hasta él sea al menos $24n$, tomar el sufijo más corto del prefijo con suma $V\ge12n$. Tiene al menos dos términos. Si $V<16n$, añadir por la izquierda hasta alcanzar $16n$ por primera vez, quedando por debajo de $24n$. Así se usan al menos tres unidades entre ambos sufijos. Si $V\ge16n$, tiene al menos tres términos, ya que dos de S no llegan. Al retirar el primero quedan menos de $12n$ y éste es menor que la mitad de lo que queda. Luego $V<18n$ y el primero es menor que $6n$. Hay término precedente por la suma prefija. Al añadirlo la nueva suma sigue por debajo de $24n$, y se usan cuatro unidades. Se excluyen a lo sumo $\sqrt{48n}$ términos iniciales por la cota triangular para sus prefijos.

Todas las sumas usadas corresponden a bloques distintos, por sus términos finales y longitudes. Por validez no se repite ningún entero. Se sigue que
$$
3s+m+2(w+u+l+b)\le20n+4+3\sqrt{48n},\qquad l+w\le 2n+1.
$$
La segunda desigualdad usa sólo las parejas de L y los términos de W. Luego
$$
       3|A|\le 22n+2m+b+u+5+3\sqrt{48n}.                  \tag{1}
$$

## Tres franjas

Para cada entero $k=3n,\ldots,4n-1$ agrupamos los trozos de B, M, U que empiezan en $3k,4k,6k$ y tienen respectivamente anchos 3, 4, 6. Sea el coste de este grupo
$$
        c=14-\#B_k-2\#M_k-\#U_k,
$$
donde se cuentan las entradas de A seleccionadas en cada trozo. Cada coste es al menos $-1$, pues las parejas consecutivas del primer trozo suman dentro del tercero, de modo que $\#B_k+\#U_k\le7$.

**Lema finito.** En ocho grupos consecutivos, algún prefijo de longitud $j\in[1,8]$ tiene coste total al menos $3j/2$.

En efecto, para j grupos que empiezan en k, restar $3k,4k,6k$ en las respectivas listas. Quedan tres subconjuntos de $[0,3j),[0,4j),[0,6j)$. En cada uno registrar por cada bloque consecutivo la pareja
$$
           (\text{factor de la lista por longitud},\quad
             \text{suma de las entradas después de restar}).
$$
Los factores son 3, 4 y 6. Dos listas diferentes no pueden compartir pareja. Volviendo a sumar la primera coordenada multiplicada por k a la segunda, se obtendrían dos sumas iguales en A. Esta condición necesaria basta para el recuento, incluso si se ignoran otros conflictos.

Partir de la terna vacía. Para prolongar de j a $j+1$, adjuntar todos los subconjuntos posibles de los tres trozos siguientes. Retener sólo si el coste acumulado es estrictamente inferior a $3(j+1)/2$ y se cumple la condición de parejas. Se puede descartar antes toda terna de un grupo que viole por sí sola esa condición. La traslación al nuevo origen cambia las segundas coordenadas por un mismo múltiplo de las primeras.

| j | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Ternas retenidas | 1 | 80 | 310 | 992 | 538 | 574 | 120 | 29 | 0 |

La enumeración se hace con enteros. Al no quedar ternas en el paso ocho se obtiene el lema. Aplicarlo, retirar el prefijo garantizado y repetir mientras queden ocho grupos. Los siete posibles sobrantes tienen coste al menos $-1$ por grupo, así que
$$
              14n-b-2m-u\ge 3n/2-35/2.
$$
Sustituir en (1) da $3|A|\le69n/2+45/2+3\sqrt{48n}$, como se quería.

## Ampliación hasta 42 grupos

Se puede mejorar la cota incondicional a
$$
              f(N)\ \le\ \frac{341}{720} N+O(\sqrt{N}).                 \tag{2}
$$
En efecto, si al llegar a D grupos no queda ninguna terna con todos sus prefijos de coste medio **menor** que $a/b$, se retiran tramos de a lo sumo D grupos y coste medio al menos $a/b$. La cola sin tratar cuesta $O(D)$. Por (1), la constante principal para N es $(36-a/b)/72$.

| D | a/b | Cota del coeficiente | Verificador |
| --- | --- | --- | --- |
| 8 | 3/2 | 23/48 | ambos |
| 11 | 17/11 | 379/792 | ambos |
| 22 | 9/5 | 19/40 | C++ |
| 26 | 11/6 | 205/432 | C++ |
| 42 | 19/10 | 341/720 | C++ |

La [reproducción independiente](../../experiments/357/bandas_ind.py) en Python cubre las dos primeras filas. Para el verificador [bands.cpp](../../experiments/357/bands.cpp), desde la raíz del repositorio, en un entorno con Clang o GCC y soporte C++17, ejecutar

~~~sh
mkdir -p work
c++ -std=c++17 -O3 experiments/357/bands.cpp -o work/bands357
work/bands357 8 3 2
work/bands357 11 17 11
work/bands357 22 9 5
work/bands357 26 11 6
work/bands357 42 19 10
~~~

La [salida de la última orden](../../experiments/357/prefix42.txt) contiene el número de ternas en cada profundidad. Puede tardar varios minutos. Cada retorno exitoso indica que se llegó a cero, no sólo que se alcanzó el último nivel solicitado.

El programa mantiene las sumas prefijas de las tres listas tras quitar el origen. Al comparar dos de ellas sólo se requieren longitudes en razón $2:1$ para B y U, $3:2$ para M y U, y $4:3$ para B y M. Para cada múltiplo de estas razones, las sumas de bloques están ordenadas estrictamente por su posición final. Se comparan las dos mayores y se retrocede sólo en la lista de la mayor si difieren. Si ambas posiciones ya eran antiguas se puede terminar pues el prefijo anterior pasó el control. Esto justifica la función de separación aunque las listas estén vacías o se prolonguen de modo desigual.

Las tres máscaras nuevas seleccionan $0$ a $3,4,6$ entradas respectivamente. Se prueban las de U, luego se guardan las opciones de B compatibles con U y finalmente se cruzan con las opciones de M compatibles con U, examinando la relación pendiente entre B y M. Sólo se omiten elecciones si, incluso completando las entradas restantes, el coste acumulado al nivel j sería superior a $\lfloor(aj-1)/b\rfloor$. El orden de visita no afecta al recuento.

## Formalización

[P357Cross.lean](../../lean/Erdos/P357Cross.lean) prueba el recuento de cruces para sumas prefijas con huecos estrictamente crecientes, la cota triangular para la pérdida inicial, la desigualdad de capacidad y la retirada iterada de prefijos. El recuento formal emplea además las sumas de W con una tercera restricción de capacidad. Se cobra una pareja a cada término entre $8n$ y $12n-1$ salvo, como mucho, al primero de todos ellos. Así el término 5 de (1) se reduce a 3. Extender los huecos por enteros estrictamente mayores tras el último índice permite usar la hipótesis global de crecimiento del archivo Lean.

La conclusión de Lean para D igual a 42 es $30|A|\le341n+7170+30\lfloor\sqrt{48n}\rfloor$ **bajo la hipótesis de prefijo**. El archivo formaliza el paso desde esa hipótesis y el caso de 26. La enumeración finita que la certifica usa código independiente de Lean.

## Segunda comprobación de (2)

[digits.cpp](../../experiments/357/digits.cpp) recorre por separado la presencia o ausencia de cada una de las 546 posiciones en orden de coordenada dividida por el factor de franja. Al marcar una posición añade exactamente los sufijos no vacíos que terminan en ella. La tabla almacena las parejas de coeficiente y suma. Como dos sufijos o bloques en la misma lista con el mismo coeficiente tienen la misma longitud y sumas estrictamente ordenadas por posición final, encontrar una entrada ocupada es exactamente el conflicto entre listas diferentes. Al volver de una rama se borran sólo las claves añadidas en ella. Una rama se corta por falta de crédito si ni marcando todos los candidatos restantes del grupo se podría superar $121j/10$.

~~~sh
mkdir -p work
c++ -std=c++17 -O3 experiments/357/digits.cpp -o work/digits357
work/digits357 > work/digits357.txt
diff -u experiments/357/prefix42.txt work/digits357.txt
~~~

Los dos ejecutables produjeron las mismas 43 filas, incluido el cero final. En particular el control evita depender de la comparación desde el final de dos listas de sumas o de la restauración de longitudes del otro programa. Se revisaron por separado los argumentos de [capacidad](../review-357-cruces.md), [la tabla pequeña](../review-357-bandas.md), [las ampliaciones](../review-357-prefijos.md) y [la segunda enumeración](../review-357-digitos.md). Son revisiones internas por IA.
