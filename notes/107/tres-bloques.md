# Dos testigos exteriores y los componentes de parejas

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Se usa una refutación SAT verificada fuera de Lean.

En un conjunto sin tres alineados ni siete en posición convexa, suponer que la envolvente es un hexágono y que los interiores pertenecen simultáneamente a dos orejas adyacentes. Como en [lado](lado.md), una pareja interior es X si su recta evita el lado común del hexágono, e Y en otro caso. Trabajamos en el orden de [oreja §1](oreja.md), con $P=p_1,\ldots,p_5$ y luego los interiores, seguidos por z. Los extremos del lado común son $p_5,z$.

**Teorema.** Si dos interiores u y v delimitan en ese orden una familia J de interiores, con u antes de todos los de J y v después, y las parejas desde u y v hacia J son todas X, entonces $|J|\le18$. La cota se alcanza.

**Consecuencia.** Si hay 27 interiores, el grafo de parejas Y tiene a lo sumo dos componentes. Si son dos, una es completa. En la otra hay necesariamente alguna pareja X. El caso general queda abierto.

## 1. Reflejar y comparar cadenas

Usar los signos de [lado §2](lado.md). Escribir E para los interiores más z. Una X creciente seguida por cualquier otro punto de E produce giro negativo. Una Y seguida por X o por z produce giro positivo. Una cadena de aristas X crecientes seguida por z forma un arco. Su número de puntos interiores es a lo sumo cuatro por [el criterio de rangos](prolongaciones.md).

Intercambiar $p_5$ y z mediante reflexión de la figura y volver a aplicar el cambio proyectivo de oreja §1, ahora para la otra oreja. Las X e Y como conjuntos de parejas se preservan, pues la separación de los extremos no cambia. En el nuevo orden las X se invierten y las Y conservan su dirección. En efecto, si $i<j$, el signo antiguo $[z,i,j]$ es negativo en X y positivo en Y. Tras la reflexión cambia de signo, y el nuevo penúltimo vértice es el antiguo z. El signo de ese vértice con una pareja creciente siempre es negativo. En las ternas de cadenas Y el orden se mantiene y el giro se invierte.

Para una arista Y creciente, tomar los máximos u y v de aristas de una copa y de un arco que empiezan por ella y emplean sólo aristas Y. Si O y W son los máximos usuales en E, entonces
$$
                        u=O-1,\qquad v=W.
$$
El arco iniciado por Y no puede entrar en X ni terminar en z. La copa de aristas Y puede prolongarse hasta z y una copa usual que empieza por Y sólo puede usar como última arista una X o una arista a z si abandona Y. Al intercambiar los extremos del lado, las dos cantidades u y v se intercambian.

Por [oreja §3](oreja.md) la celda $(u,v)$ está en el triángulo $u+v\le4$ de enteros positivos. En cada punto i se toma el ideal $D_i$ generado por sus parejas Y salientes. Su anchura es el máximo u y su altura el máximo v, con cero si no hay ninguna. Las ternas de alturas son las catorce listas no crecientes acotadas por $(3,2,1)$. Las Y tienen extremos con ideales distintos, porque la celda de una Y ij pertenece a $D_i$ pero no a $D_j$. Bajo la reflexión los ideales se transponen.

Si desde i comienza una cadena X de l puntos, entonces la anchura no excede $5-l$. En efecto una copa Y desde i de u aristas prolongada a z y el arco de esa cadena a z tienen los mismos extremos, con $u+1+l$ aristas en total. Sus interiores están en lados opuestos de la cuerda y dan posición convexa, luego $u+1+l\le6$. Para la anchura cero no hace falta usar la copa. Por reflexión, si termina en i una cadena X de l puntos, la altura no excede $5-l$.

## 2. El centro

Retener sólo los seis vértices, u, v y 19 puntos intermedios si los hay. Las ternas con el vértice de la oreja conservan sus signos y todas las condiciones de oreja siguen vigentes. El orden de los interiores es el mismo. La pareja uv es X por transitividad.

Para cada X entre puntos del centro, el primer extremo tiene anchura a lo sumo dos y el segundo altura a lo sumo dos, pues se puede añadir respectivamente v o u a la cadena. No hay una cadena de tres X en el sentido de tres puntos del centro consecutivos por X, pues con ambos testigos serían cinco. Por ello se pueden marcar como izquierdos los primeros extremos y como derechos los segundos. Para los no incidentes a X interior del centro usar la etiqueta izquierda si tienen altura tres y derecha en los demás casos. En particular todo ideal de altura tres obliga a etiqueta izquierda y uno de anchura tres y altura menor obliga a derecha.

Las seis formas de anchura y altura a lo sumo dos pueden aparecer a lo sumo una vez con cada etiqueta, porque una repetición exige X. Las ocho formas restantes sólo una vez. Son veinte tipos y debe aparecer al menos una vez cada uno salvo quizá uno.

[centro.py](../../experiments/107/centro.py) adapta las condiciones necesarias de [oreja §4](oreja.md). En E hay 22 posiciones, con los testigos 0 y 20, la zona central del 1 al 19 y z en 21. Se mantienen las restricciones de filas, niveles, cuatro signos, cadenas e ideales. Se retiran las de cadena X de tamaño máximo dos sobre todo E. En su lugar se imponen los contactos X de los testigos y las reglas anteriores dentro del centro. La variable left es verdadera en la etiqueta izquierda. La intersección de la forma con la etiqueta se codifica por stage para las seis formas que se distinguen así. Las cláusulas de abs impiden que dos de los veinte tipos estén ausentes. Usando siempre los rangos y los ideales efectivos de una configuración hipotética se cumplirían todas las cláusulas.

Desde la raíz, con CaDiCaL 3.0.1, compilar y ejecutar por separado. La salida 20 significa insatisfacibilidad.

```sh
D=work/107c
mkdir -p "$D"
python3 experiments/107/centro.py >"$D/middle.cnf"
work/lean-4.37.0-darwin_aarch64/bin/cadical -q --lrat --no-binary "$D/middle.cnf" "$D/middle.lrat"
clang++ -O3 -std=c++17 experiments/107/filtra.cpp -o "$D/filtra"
clang++ -O3 -std=c++17 experiments/107/rup.cpp -o "$D/rup"
"$D/filtra" "$D/middle.cnf" "$D/middle.lrat" >"$D/middle.flt"
"$D/rup" "$D/middle.cnf" "$D/middle.flt"
```

Fórmula de 7540 variables y 233296 cláusulas. La traza original no pasa el lector estricto por pistas redundantes. Como en oreja §5 se filtran y la salida sí se comprueba de nuevo desde la fórmula, sin necesidad de confiar en el filtro. La cláusula vacía lleva el número 517269. Huellas SHA-256 de mi corrida con límite de 120 segundos

```text
880fdb956f1dc15b6b3cf346039444e92136072b5348e7adc80579dce0bbd2af  middle.cnf
bad03152eef20bd8383035183d5250f5d0498529becf9741a144f505dccad2ba  middle.lrat
9504a84ecb69eaadc861c84529cd36a8cf24df6aa3a88527a88037c2cca9f0df  middle.flt
```

La construcción de [lado §6](lado.md) tiene componentes de tamaños $4,9,9,4$ en orden. Las dos centrales aportan 18 puntos con los testigos requeridos en la primera y la última.

## 3. Componentes

Si un conjunto H de puntos interiores está precedido por una cadena de l puntos unidos consecutivamente por X, y todas las parejas de esa cadena a H son X, entonces
$$
              |H|\le 13\quad(l=2),\qquad |H|\le4\quad(l=3).
$$
En efecto cada i de H tiene longitud máxima de arco desde i en E, en aristas, $A_i\le4-l$ por anteposición de la cadena. Esta longitud es al menos uno, domina la altura de $D_i$ y decrece estrictamente al seguir una X. Así los pares $(A_i,D_i)$ son distintos. Los ideales de altura a lo sumo uno son cuatro y los de altura a lo sumo dos son nueve. La reflexión da el mismo resultado si la cadena sigue a H.

Las componentes de Y son intervalos y entre componentes todas las parejas son X por [lado §5](lado.md). Si hay tres o más componentes, cada extrema tiene a lo sumo trece puntos, pero hace falta afinar. Si todas son completas ya se aplica lado §1. Si una no lo es, contiene dos puntos unidos por X. No puede haber cuatro componentes porque junto con esos dos puntos se obtendría una cadena X de cinco. Por tanto hay tres y sólo una no completa.

Si la no completa es la central, sus 18 puntos como máximo se suman a cuatro por cada extremo, aplicando la cota de cadena de tres. Si la no completa está en un extremo, tomarla a la izquierda por reflexión. Tiene a lo sumo trece puntos por las otras dos. La derecha tiene a lo sumo cuatro por las dos anteriores. La central es completa de Y y está precedida por dos puntos en X, de modo que todos sus ideales son distintos y de altura a lo sumo dos. Tiene a lo sumo nueve. En ambos casos suman como máximo 26. Finalmente, con sólo dos componentes no completas, cada una admite la cota de trece por la otra. Esto prueba la consecuencia.

## 4. Un solo testigo y cadenas X de a lo sumo dos puntos

**Lema.** Si a una familia J de interiores la precede un testigo con todas las parejas hacia J de tipo X y dentro de J no hay tres puntos que formen una cadena X, entonces $|J|\le22$. Lo mismo si el testigo está detrás, por reflexión.

Retener 23 interiores de J y el testigo. Las X entre esos 23 van de una fuente a un sumidero, sin que se admitan ambos papeles sobre un mismo punto. Etiquetar como L las fuentes y también los aislados, y como R los sumideros no aislados. Para R hay una cadena de tres puntos en X que termina en él usando el testigo. Su ideal tiene por tanto altura a lo sumo dos. Dentro de cada etiqueta todas las parejas son Y, así que no se repiten ideales. Hay disponibles 14 tipos L y 9 tipos R. En igualdad deben estar todos.

[ala.py](../../experiments/107/ala.py) usa el testigo 0, los interiores de 1 a 23 y z en 24. Las variables L y slot codifican la etiqueta y la conjunción de la etiqueta con el ideal. Se exigen las reglas del párrafo anterior y se reutilizan las filas, niveles, cadenas y catorce formas de centro.py. La fórmula es insatisfacible.

Repetir las órdenes del §2 sustituyendo centro.py por ala.py y middle por twow. La fórmula tiene 10232 variables y 387798 cláusulas y el lector llega a la cláusula vacía 600491. Huellas con límite de 90 segundos

```text
6bf792d327e881b09608b29dcf6fca1ba7378a76de069b213fdf874948873cc2  twow.cnf
02f2b55c134a1db80ab43e80f8cca2dcd6eb0827d318ddfdec90ed39e24d2650  twow.lrat
981d04d3c4d2faf8de91c507153f0893c288d4736d4f0aef900bd517137d8aa6  twow.flt
```

**Aplicación.** Con 27 interiores y dos componentes de Y, la componente no completa debe contener una cadena X de **tres puntos** y la completa tiene a lo sumo cuatro puntos.

En efecto, llamar H a la completa y J a la otra, con H primero por reflexión si es preciso. Sea K el número máximo de vértices de un arco contenido en $J\cup\{z\}$, sin exigir que termine en z. Se tiene $3\le K\le4$, por la pareja X de J y por la posibilidad de anteponer cualquier punto de H. Si K es tres, los valores $A_i$ en J son a lo sumo dos, así que $|J|\le13$ como en §3. La pareja X posterior da $|H|\le13$ por reflexión y el total es imposible. Si K es cuatro, cualquier copa interna de H se puede reunir con un arco de K vértices, por [lado §3](lado.md). Luego las copas internas tienen a lo sumo dos puntos y H forma un arco. Al ser H completa de Y, la primera pareja de ese arco tiene $v\le3$ cuando H tiene al menos dos puntos. Por tanto $|H|\le4$. Quedan al menos 23 en J y el lema exige la cadena afirmada. No puede haber cuatro puntos en tal cadena por el testigo inicial.

## 5. Un solo testigo sin restricción sobre las cadenas

**Lema.** Un testigo interior que precede a una familia J de interiores y forma parejas X con todos ellos permite a lo sumo 24 puntos en J. Por reflexión vale la misma cota para un testigo posterior.

En efecto, conservar sólo el testigo 0, los interiores del 1 al 25 y z en la posición 26. Recalcular en esa lista los rangos y los ideales. Como en §3 se distinguen los 25 puntos mediante $(A_i,D_i)$ con $1\le A_i\le3$. La altura del ideal es a lo sumo $A_i$. Hay $4+9+14=27$ posibilidades y a lo sumo dos faltantes. Para $A_i=3$ hay que utilizar alguna forma de anchura tres porque con anchura menor en ese nivel el total sería $4+9+9=22$.

[un-testigo.py](../../experiments/107/un-testigo.py) reutiliza la parte inicial de centro.py. Las condiciones adicionales se cumplen con las elecciones geométricas efectivas.

* Las variables B eligen el valor de $A_i$ y lo comparan con los rangos de arcos salientes. En las X se exige decrecimiento estricto. Las variables stage representan los 27 tipos, abs su ausencia y sum las sumas prefijas de hasta dos ausencias, como en [tres](tres.md).
* Para afirmar una cadena de al menos dos aristas desde ij se exige un testigo step, una siguiente arista de cuyo extremo inicial parte la cadena de al menos una arista menos y con el giro apropiado. Para una celda del ideal se exige un testigo g de pareja Y que la alcance o supere. Basta imponer las condiciones sobre los testigos activados.
* En cada pareja X ij la altura en j es a lo sumo dos por la cadena $0,i,j$. Si además la anchura en i es tres, j no tiene ninguna X saliente interior, porque una cadena X de tres puntos desde i limitaría su anchura a dos. Si $A_j=2$ en ese caso, la altura en j alcanza dos por un arco cuya primera arista es Y. En una cadena X de tres puntos los valores de A necesariamente son $3,2,1$ y la anchura del primero es a lo sumo dos.
* Si $A_j$ vale dos o tres, o hay alguna X saliente interior o el arco que da esa longitud arranca con una Y y se refleja en la altura de su ideal. La última cláusula expresa la exigencia de anchura tres en el nivel tres.

Repetir las órdenes del §2 con un-testigo.py y k25 en lugar de centro.py y middle, respectivamente, y sin interrumpir la ejecución. Se generan 29748 variables y 581600 cláusulas.

En consecuencia, con 27 interiores y dos componentes de Y, la completa tiene tamaño tres o cuatro y la otra 24 o 23 respectivamente, pues todo punto de la primera sirve de testigo respecto de la segunda. También cuando Y es conexo los extremos del orden deben tener al menos dos vecinos en Y.

**Control del §5.** Con límite de 230 segundos para la generación, el lector de RUP alcanzó la cláusula vacía 2028428. Huellas de los ficheros producidos

```text
d9224d0810ee4cfed06f67591638a5f569c39b4ab8e04f915766520b10a7f780  k25.cnf
4a249dfa87e68be0c531d3d4db0cacc5dc37306617fe8f32d6c3162c28253f86  k25.lrat
```

## 6. Refuerzo a 23 puntos con un testigo

El argumento de §5 sigue valiendo al retener sólo 24 interiores en J. En efecto, aún son más de 22, luego debe haber una etiqueta de anchura tres en el nivel tres. Aumentar a tres las ausencias toleradas en la suma prefija. [un-testigo.py](../../experiments/107/un-testigo.py) acepta 24 como argumento con ese fin. La ejecución sin argumento mantiene la instancia 25 de §5. Comprobé ambas fórmulas byte a byte con las de las búsquedas originales.

Repetí el procedimiento del §2 con `python3 experiments/107/un-testigo.py 24`, nombre k24 y límite de búsqueda 800 segundos. La instancia tiene 26856 variables y 500930 cláusulas. Se verificó la cláusula vacía 4181541 por RUP. Huellas SHA-256

```text
8b697369d5456a861d013a99760c8b86e880c65fa675fafb2fe8db52f5042159  k24.cnf
a43233e1866d5b3e33d2a2efcb2fa05650e4b69cb203acd4af15c99a0e7564b4  k24.lrat
```

**Corolario.** Con 27 interiores y dos componentes de Y, los tamaños son cuatro y 23. En caso de una sola componente, los extremos tienen al menos tres vecinos en Y. El ejemplo de lado §6 permite 22 puntos en J tomando un testigo en la primera componente y las tres siguientes como J.

Con el argumento 23 el generador produjo 24161 variables y 429587 cláusulas. Una ejecución con límite de 705 segundos terminó en UNKNOWN. Por tanto sigue abierta aquí la distinción entre los máximos 22 y 23.
