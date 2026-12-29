# Inversiones de razón mayor que 3.505 en cada semirrecta

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 195](https://erdosproblemaday.com/problem/195). La pregunta es si una biyección de los naturales sobre todos los enteros tiene que contener en orden una progresión aritmética de cuatro términos. Se admiten ambos signos del paso y las posiciones pueden estar separadas. Esta nota impone una condición a cada semirrecta por separado, sin fijar el orden en que se entrelazan.

## Resultado

Existen constantes absolutas $c,\eta>0$ tales que para todo N suficientemente grande, en **cualquier** orden del intervalo de enteros $[0,N]$ hay en total al menos $cN^2$ configuraciones de los dos tipos siguientes.

* Una progresión aritmética ordenada de cuatro términos, con valor absoluto del paso al menos $\eta N$.
* Un par $x<y$ con $x\ge\eta N$, $y>(701/200)x$ e y anterior a x en el orden dado.

Puede usarse $\eta=1/50000$. Más generalmente se puede sustituir $701/200$ por cualquier número fijo menor que $298/85$, ajustando c y $\eta$.

En particular, en una enumeración de los enteros que evitara las progresiones ordenadas de cuatro términos, la restricción a cada semirrecta contendría por sí sola al menos $cN^2$ inversiones de este tipo para todo N grande. Se puede elegir cualquier origen y cualquiera de los dos sentidos. Las coordenadas se miden desde ese origen con el sentido elegido. Lo mismo vale en cada sucesión aritmética infinita, usando sus índices como coordenadas. Por ello ni siquiera en una única semirrecta puede regir una cota
$$
 y\le\lambda x+C \quad\text{si y aparece antes que x}
$$
con $\lambda<298/85$ y C fijo. Basta aplicar el resultado con una constante estrictamente intermedia y usar $x\ge\eta N$.

## Lema finito

**En todo orden de los enteros de 0 a 300 que no contiene una progresión de cuatro términos en el orden dado hay al menos un par $i<j$ con $2j>7i$ y j anterior a i.**

Es una prueba asistida por ordenador mediante resolución binaria. Se adjuntan tanto el certificado como un comprobador que no llama a un solucionador. Damos la especificación completa para poder repetir o sustituir la verificación.

Para $0\le i<j\le300$ usar la proposición $P(i,j)$ que dice que i precede a j. Si $2j>7i$, su valor es verdadero por la negación de la conclusión del lema. Para el resto, el identificador de la proposición es $301i+j$. Un literal negativo indica negación. Al generar las cláusulas se suprime una cláusula que ya contiene verdadero y se eliminan los literales falsos.

1. Para cada a de 0 a 300 y cada paso entero positivo h con $a+3h\le300$, tomar las tres proposiciones U,V,W correspondientes a las comparaciones consecutivas de la progresión creciente. Añadir primero $\neg U\lor\neg V\lor\neg W$ y luego $U\lor V\lor W$. Éstas excluyen los dos sentidos de lectura de la progresión.
2. Para cada terna $i<j<k$, tomar $A=P(i,j)$, $B=P(j,k)$ y $C=P(i,k)$. Añadir $A\lor B\lor\neg C$ y $\neg A\lor\neg B\lor C$. Prohíben los dos ciclos dirigidos. Toda ordenación lineal satisface estas dos cláusulas.

Dentro de cada familia se usa orden lexicográfico de los parámetros. El [comprobador](../../experiments/195/check_chains.py) crea estas cláusulas ya simplificadas. Si C es variable, entonces A y B también lo son. Si C es verdadero, sólo la primera cláusula puede sobrevivir y sólo si A y B son variables.

El texto del certificado empieza por una lista ascendente de índices de cláusulas originales, numeradas desde cero tras la simplificación. Únicamente las cláusulas seleccionadas se guardan en una tabla nueva numerada desde uno. Cada línea posterior contiene índices de entradas ya justificadas de la tabla. Se empieza por la primera de esa línea y se resuelve con cada una de las demás de izquierda a derecha. En cada paso se exige **exactamente un** literal cuyo opuesto esté en la otra cláusula. El resultado es la unión de las dos cláusulas quitando el literal y su opuesto. La disyunción resultante es consecuencia de ambas, cualquiera que sea el valor de la proposición eliminada. Se añade el resultado de cada línea a la tabla. La última entrada debe ser la cláusula vacía.

El certificado usa 302697 cláusulas originales y 26900 cadenas que justifican 3000611 pasos de resolución. El programa llega a la cláusula vacía. En consecuencia ningún orden del intervalo puede satisfacer todas las exigencias, lo que demuestra el lema.

## Paso a intervalos arbitrarios

Escoger un entero h entre $N/500$ y $N/400$, y para cada h un entero r entre $h/100$ y $h/50$. Hay $\gg N^2$ elecciones para N grande. Aplicar el lema a la copia
$$
 r,\ r+h,\ \ldots,\ r+300h
$$
contenida en $[0,N]$, con el orden inducido. Si se obtiene una progresión, su paso tiene magnitud al menos h. Si se obtiene un par de índices $i<j$, poner $x=r+ih$, $y=r+jh$. Entonces $i\le85$ y
$$
 y-\tfrac72 x\ \ge\ h/2-\tfrac52 r\ \ge\ 0.45h,
 \qquad h/100\le x\le85.02h .
$$
Puesto que $0.45>0.005\cdot85.02$, se obtiene $y>3.505x$. Para la variante más general, sustituir el rango de r por $[\delta h,2\delta h]$ con $\delta>0$ fijo suficientemente pequeño. La cota de la razón es al menos $7/2+(1/2-5\delta)/(85+2\delta)$, que tiende a $298/85$ cuando $\delta$ tiende a cero.

Una misma configuración se puede contar a lo sumo 300 veces. La magnitud del paso o la diferencia de la pareja es h por un entero entre 1 y 300. Para cada uno de esos enteros se recupera h y, por reducción de cualquier punto módulo h, se recupera r. Esto prueba la cota cuadrática anunciada.

## Reproducción y alcance

Desde la raíz, con Python 3.10 o posterior, sus módulos estándar y las aserciones habilitadas, ejecutar

~~~sh
python3 -E -s -B experiments/195/check_chains.py
~~~

Los [fragmentos del certificado](../../experiments/195/chain350/) se concatenan por nombre. Se decodifican en Base64 y se descomprimen como XZ. El texto en claro tiene 20013063 bytes y huella SHA-256
~~~text
4a36b124ef57834bef27afb3d259fd78abb8e866076621d9dce0ea9eabcc0c88
~~~
La [bitácora de búsqueda](../../experiments/195/SEARCH.md) describe cómo se obtuvo el certificado con Z3 y C++17. El verificador sólo emplea la lista de cláusulas y los pasos de resolución. No necesita confiar en los cálculos del programa de búsqueda.

El [teorema C de Roma-Shem](https://github.com/Roma-Shem/erdos-195-partial-results/blob/main/notes/t2_analysis.md) excluye el cociente 2 en los naturales y su §8 indica que la búsqueda de 5/2 quedó sin decidir en ese informe. [López y colaboradores, L2](https://github.com/Alex-lop/erdos-195-197-paper) dan 9/2 en los enteros controlando a la vez los pares de igual signo de ambos lados. [Montero Canete](https://github.com/mocca95/erdos-195-inversions/blob/main/paper.tex) obtiene en el intervalo **con ambos signos** un resultado cuadrático con razón mayor que $131/26$, permitiendo inversiones que crucen el origen. Adoptamos la idea de amplificar una obstrucción finita mediante copias afines. El presente lema trabaja en una sola semirrecta y fuerza las inversiones allí, aunque se deje completamente libre la otra. Las inversiones son compatibles con una enumeración en la que las magnitudes de los predecesores carezcan de tal cota. No afirmamos que tengan que aparecer progresiones de cuatro términos en ese caso.
