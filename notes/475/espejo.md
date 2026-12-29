# Sumas parciales distintas para todos los subconjuntos módulo 59

29 de diciembre de 2026 UTC. Propuesta de prueba asistida por ordenador para el 475. [Antecedentes y límites de la comparación](frontera.md). Se adapta el método de Cameron Lyons, descrito y aplicado por [Juan Beltran a 61](https://erdosproblemaday.com/submission/ycbhu4). Para 59 las [capas de tamaños 50 a 58](https://erdosproblemaday.com/submission/qnfr76) ya se habían comprobado. Aquí se tratan todas las capas juntas, sin usar esos cálculos como premisa.

**Proposición.** Para todo $T\subseteq\mathbb F_{59}^*$ hay una ordenación de T en que las sumas de los prefijos de longitud positiva son distintas dos a dos. No se pide evitar el cero. No hay conclusión aquí para todos los primos.

## 1. Reducción a ciclos

Recordamos la reducción de Atomicium y Lyons, según la atribución de Beltran. Basta resolver los conjuntos de suma cero. El vacío es inmediato. Si $s=\sum T\ne0$ poner $X=T\cup\{0\}$. Existe $a\in X$ con $b=a-s\notin X$, pues en caso contrario X sería estable por traslación de paso no nulo y por tanto todo el cuerpo. Pero entonces T serían todos los residuos no nulos y su suma sería cero.

Formar S sustituyendo a por b si $a\ne0$ y añadiendo b si $a=0$. El conjunto S tiene suma cero. Una ordenación válida de S se puede rotar hasta colocar b primero, porque rotar un ciclo de suma cero sólo permuta y traslada sus sumas parciales. Cambiar b por a suma la misma cantidad a cada suma parcial. Si a era cero, quitar después ese primer elemento mantiene distintas las sumas restantes.

Los 58 residuos no nulos tienen ordenación explícita $1,2,2^2,\ldots,2^{57}$, pues $2^{29}=-1$ y $2^2\ne1$ módulo 59, así que 2 tiene orden 58. Las sumas son $2^j-1$ para $1\le j\le58$.

## 2. Una normalización cuando el opuesto de un cuadrado no es cuadrado

Sea $p=2q+1\equiv3\pmod4$ primo, $p\ge7$. Poner Q y N para los cuadrados no nulos y los no cuadrados. Son de tamaño q y $-Q=N$. Cada uno suma cero pues multiplicar por un cuadrado no nulo distinto de uno lo permuta.

Todo S no vacío de suma cero que no sea todo $\mathbb F_p^*$ puede escribirse tras escalarlo como $A\sqcup(-B)$ con $\sum A=\sum B=1$, $|A|,|B|\le q-1$, en uno de los dos casos
$$
          A,B\subseteq Q,\qquad\text{o bien}\qquad
          A\subseteq N,\quad B\subseteq N\cup\{1\}.
$$
En efecto, tomar $X=S\cap Q$ e $Y=-(S\cap N)$, ambos dentro de Q y con suma común t. Si t no es cero, escalar ambos por $1/t$. Ninguno era todo Q. Si t es cero, negar S si hace falta para que $|X|\ge |Y|$, lo que sólo intercambia X e Y. Así Y es parte propia de Q y le faltan al menos dos elementos, pues su suma es cero. Tomar $x\in X$ y pasar a $X\setminus\{x\}, Y\cup\{-x\}$. Se mantiene la unión disjunta con signo y ambas partes tienen suma $-x\in N$. Dividir ambas por $-x$ da el segundo caso con las cotas pedidas.

## 3. Un mismo conjunto de vértices permitidos para los dos caminos

Sea $U\subseteq\mathbb F_p\setminus\{0,1\}$ con $U\cap(1-U)=\varnothing$. Llamaremos camino de A en U a una ordenación que acaba en suma uno y cuyas sumas parciales propias no vacías son distintas entre sí y están en U. Si A y B tienen caminos **en el mismo U**, concatenar el camino de A y los opuestos de los pasos del de B, en el mismo orden. Las sumas son primero las internas del camino de A, luego uno, después uno menos cada suma interna del de B y por último cero. Se tienen cuatro partes disjuntas. Se obtiene así una ordenación válida de $A\sqcup(-B)$. Ésta es la versión por reflexión del pegado de Lyons. Deshacer el escalamiento no afecta a la validez.

## 4. El cálculo para 59

El [programa](../../experiments/475/espejo.cpp) utiliza once conjuntos U de tamaño 28. Para cada par $\{i,60-i\}$, $2\le i\le29$, se elige uno de sus elementos. Se omiten 0, 1 y el punto fijo 30. El programa comprueba la disjunción por reflexión. Las elecciones son reproducibles. Probar estas once posibilidades es suficiente con la comprobación directa de las excepciones que sigue.

Para cada una de las dos familias se enumeran las partes C de tamaño a lo sumo 28 y suma uno de Q o de $N\cup\{1\}$ respectivamente. Para ello se divide el conjunto ambiente en dos mitades, se enumera cada una por submáscaras y se empareja cada parte de la segunda con todas las partes de la primera de suma complementaria. Cada C aparece exactamente una vez al tomar sus dos intersecciones. Se le asigna el patrón de los índices para los que se encontró y se **volvió a comprobar** un camino. El límite de exploración de la búsqueda sólo puede quitar índices del patrón. No es necesario saber si los caminos descartados existen.

Para una pareja con patrones que comparten algún índice se aplica §3. Ningún patrón es vacío, así que las parejas que incluyen un patrón completo quedan resueltas. Se conservan en listas todos los demás conjuntos. Por cada pareja **ordenada** de patrones disjuntos se recorren todas las parejas de sus listas. En la segunda familia se descartan las que tienen $1\in A$. En ambas se descartan las que tienen $A\cap(-B)\ne\varnothing$. Para cada pareja restante se construye y verifica una ordenación directa de $A\cup(-B)$ con sumas internas distintas fuera de cero y suma final cero.

La verificación de cada camino vuelve a leer cada paso, exige que pertenezca a los elementos restantes, lo quita y recalcula la suma parcial por reducción módulo 59. Para los pasos internos exige que la suma siga disponible y la elimina de los permitidos. Siempre comprueba la última suma por separado. El código usa enteros sin signo de 64 bits y desplazamientos menores que 64. Las operaciones de mezcla sólo seleccionan U y no integran la verificación de caminos.

Desde la raíz, con aserciones activas,

~~~sh
mkdir -p work/475
c++ -O3 -std=c++17 -Wall -Wextra experiments/475/espejo.cpp -o work/475/espejo
work/475/espejo
~~~

En la ejecución del 29 de diciembre de 2026 UTC se obtuvo la salida final `OK` y los recuentos siguientes, en unos cien segundos con un hilo.

| Ambiente | Conjuntos C | Patrón vacío | Patrón completo | Parejas con patrones disjuntos | De ellas, directas admisibles |
|---|---:|---:|---:|---:|---:|
| Q | 9 099 507 | 0 | 8 756 063 | 142 | 142 |
| $N\cup\{1\}$ | 18 199 012 | 0 | 17 846 701 | 150 092 | 30 961 |

Así se cubren todas las parejas admisibles y con ellas todos los subconjuntos por §§1–3. La parte de cómputo no está comprobada en el núcleo de Lean.

## 5. Segunda implementación y controles

Se repitió la prueba con [retroceso](../../experiments/475/retroceso.cpp), una segunda implementación local. Usa doce conjuntos U distintos de la primera selección, enumera las mitades mediante índices de posición y tablas por cardinal y suma, y construye los caminos desde el destino hacia atrás. El conjunto de permitidos se guarda negado. Si el destino actual es g y se retira el último paso t, la posición anterior $g-t$ debe estar disponible, de modo que en la máscara se busca $t-g$. La verificación vuelve a recorrer los pasos hacia delante y comprueba las sumas sucesivas con un registro de valores ya vistos. Para un patrón u de b bits se recorren las submáscaras no vacías de su complemento entre esos b bits, que son precisamente los patrones disjuntos no nulos.

~~~sh
c++ -O3 -std=c++17 -Wall -Wextra experiments/475/retroceso.cpp -o work/475/retro
work/475/retro
~~~

Esta ejecución tardó unos 172 segundos con un hilo y dio los dos mismos tamaños de familia, sin patrones vacíos. Los nuevos conjuntos permitidos dejaron 46 y 7 572 parejas para verificación directa, todas exitosas. Se conservan las revisiones independientes de [la reducción](../review-475-espejo.md) y [el primer programa](../review-475-programa.md).

El [alcance de Lean](lean.md) comprende las operaciones de listas de §§1 y 3, la normalización de §2 y la reducción a las dos familias. Queda fuera la enumeración exhaustiva.
