# Valor exacto para secciones densas

29 de diciembre de 2026 UTC. Esta nota afina la [cota de las trazas](trazas.md) con la mejora de redondeo de su [revisión](../review-644-22.md). Se refiere al [problema 644](https://erdosproblemaday.com/problem/644). Se usan la construcción completa de [Fon-Der-Flaass, Kostochka y Woodall](https://kostochk.web.illinois.edu/docs/2000/dm1999FlaWoo.pdf#page=2) y la [clasificación en el plano de Fano](https://erdosproblems.ai/wiki/research/erdos_644/fano_classification_extension) de Plasma. Incluimos el argumento necesario para esta última, que es un caso del teorema de [Füredi sobre emparejamientos fraccionarios](https://doi.org/10.1007/BF02579271) en su caso de ternas intersectantes.

**Teorema.** Para $k\ge9$, entre las familias de k-conjuntos con la propiedad de siete, sobre un suelo finito $T\sqcup O$ con $|T|\le\lfloor3k/4\rfloor$, suponer que cada traza realizada X en T admite más de $6/7$ de todas las extensiones por $k-|X|$ puntos de O. El máximo de la transversal mínima es
$$
 t(k)=\begin{cases}
 3u & k=4u,\\
 3u+2 & k=4u+1,\\
 3u+2 & k=4u+2,\\
 3u+3 & k=4u+3.
 \end{cases}
$$
Lo alcanza una familia completa. La restricción sobre las secciones importa. Por ejemplo, el primer artículo citado da $\tau=3u+1$ para una familia con $k=4u$ y $u\ge10$ sin la restricción.

## Cota superior

Seguir el [argumento de las trazas](trazas.md) con $t=t(k)$, de modo que $\tau>t\ge6$ implica que la familia tiene al menos siete miembros. Los residuos cero y tres ya quedan cubiertos allí. En los otros dos mantener $m=|O|$ y $\rho=k+t-m$. Toda exclusión de s puntos de T permite una traza de tamaño al menos $\rho-s$ disjunta de esos puntos, completando la exclusión hasta t en O. La traza vacía es posible. Los índices de fila $1,5$ usan la traza A, los $2,6$ la B, los $3,7$ la C y el índice 4 la vacía. Evitar la mitad de los puntos de A, redondeando hacia arriba, para elegir B y luego la intersección de A y B para elegir C asegura $a+b+c\ge2\rho$ y que ningún punto está en las tres trazas.

**Residuo uno.** Poner $q=u+1$, con $k=4q-3$, $t=3q-1$, $|T|\le3q-3$ y $m\ge k+t-|T|\ge4q-1$. Evitar inicialmente $\max(0,|T|-2q+2)\le q-1$ puntos para asegurar $a\le 2q-2$. Se evitan a lo sumo $q-1$ puntos también en cada una de las otras dos elecciones. Las tres trazas tienen tamaño al menos $\rho-q+1$.

Reservar en O $q-1$ etiquetas 4 y q etiquetas de cada tipo 5, 6 y 7. Así el índice 4 puede usar al menos k puntos y cada otro índice al menos $2q-1$. Quedan $M=m-4q+1$ puntos. Para cada grupo X de dos filas la demanda $\max(0,k-|X|-(2q-1))$ es a lo sumo M. Si las tres demandas son positivas su suma no supera $3k-6q+3-2\rho=2M$.

**Residuo dos.** Ahora $k=4u+2$, $t=3u+2$, $|T|\le3u+1$ y $m\ge k+1$. Evitar al comienzo $\max(0,|T|-2u-1)\le u$ puntos para que $a\le2u+1$. Se obtiene $a\ge\rho-u$ y $b,c\ge\rho-u-1$. Reservar en O u puntos por cada etiqueta de 4 a 7 y dos adicionales, uno con etiqueta 4 y el otro con etiqueta 6. El índice 4 puede usar los k reservados. Las capacidades mínimas de los dos índices de cada grupo son $2u$ para A y $2u+1$ para B y para C. Cada demanda residual es a lo sumo $M=m-k$. Si las tres son positivas su suma es a lo sumo $3k-6u-2-2\rho=2M$.

En ambos casos, si alguna demanda se anula, la suma no supera $2M$ por las cotas individuales. Las M etiquetas restantes se reparten entre 1, 2 y 3, omitiendo un grupo en cada punto. Después de recortar y de permutar O en común, el argumento de probabilidad de [la nota anterior](trazas.md#extensiones-incompletas) permite elegir las siete filas dentro de la familia sin una transversal de dos puntos. Esto prueba la cota.

## Ejemplos con igualdad

Tomar $T=\varnothing$ y todos los k-conjuntos en $n=k+t(k)-1$ puntos. Su transversal mínima es $n-k+1=t(k)$ y las secciones tienen densidad uno. Para los residuos 0, 2 y 3 se tiene $7k>4n$. Algún punto pertenece a cinco o más de siete filas cualesquiera. Como $n<2k$, un segundo punto basta para las demás.

Para $k=4u+1$ se tiene $n=7u+2$ y $4n-7k=1$. Suponer que siete filas no admiten transversal de dos puntos. Ningún punto tiene grado mayor que cuatro como antes. Uno solo tiene grado tres y los demás grado cuatro. Para cada punto de grado cuatro, considerar la terna de índices donde no aparece. Estas ternas son intersectantes, pues dos ternas disjuntas darían una transversal de dos puntos.

Verificamos la clasificación aquí con el argumento de la [revisión](../review-644-23.md). Poner en cada terna distinta su multiplicidad dividida por $3u+1=n-k$. Las cargas de sus siete índices son a lo sumo uno y el peso total es $(7u+1)/(3u+1)>2$ para $u\ge2$. Maximizar el peso total sobre los pesos no negativos con esas mismas siete cotas de carga, eligiendo un vértice del politopo. Cada peso positivo es menor que $1/2$, pues la suma de las cargas de su terna es a lo sumo tres y al menos el peso total más dos veces el peso de esa terna. Si hay s pesos positivos, hay al menos s índices de carga uno. De lo contrario una perturbación no nula sobre esos s pesos conservaría todas las cargas activas y en pequeña escala estaría permitida en ambos sentidos. Cada índice de carga uno tiene al menos tres incidencias positivas. Como sólo hay $3s$ incidencias con peso positivo, todos esos índices tienen exactamente tres, son s y los demás no tienen ninguna. El peso total es $s/3>2$, luego $s=7$.

Cada terna de peso positivo toca a las otras seis en exactamente un punto, pues sus tres índices aportan dos incidencias ajenas cada uno. Cada pareja de índices está así en una única terna de peso positivo. Se trata del plano de Fano. En detalle, elegir tres índices no colineales y asignarles los vectores de una base binaria de dimensión tres. En las tres rectas determinadas por las parejas de la base, etiquetar el tercer punto por la suma correspondiente. Queda el punto con etiqueta suma de los tres. Sus rectas deben unirlo a cada vector de la base y a la suma de los otros dos, pues las parejas restantes que incluyen un vector de la base ya están ocupadas. La recta final es la de las tres sumas por parejas. No hay otra terna en el sistema inicial. En efecto, una terna no colineal de vectores $a,b,c$ es disjunta de la recta $a+b,a+c,b+c$. Por tanto los patrones de grado cuatro son los siete conjuntos $\{z:z\cdot l=1\}$ con l no nulo, todos presentes.

Los tres índices donde aparece el punto restante no pueden formar una recta, pues existe un punto de patrón complementario de esa recta. Por tanto son independientes y hay una etiqueta que da producto uno en los tres. Completar el patrón a tamaño cuatro con esa etiqueta.

Los siete tamaños resultantes $m_z$ valen k salvo uno, que vale $k+1$. Para cada etiqueta l no nula su multiplicidad es
$$
 \frac14\left(\sum_{z\cdot l=1}m_z-\sum_{z\ne0,\ z\cdot l=0}m_z\right).
$$
En efecto, el patrón de l aporta cuatro al numerador y cualquier otro aporta cero por el tamaño dos de la intersección. Si l da uno en el índice de tamaño $k+1$, el valor es $(k+1)/4$, que no es entero. Esta contradicción completa la prueba.

