# Siete cargas linealmente independientes

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). En un grafo finito sin triángulos maximizar la pérdida mínima $\beta$ sobre las masas de suma uno. Entre máximos escoger uno con $\sum w_i^2$ máxima y quedarse con el soporte. Sea $B_i$ el vector de cargas de i, con una coordenada por corte óptimo como en [rango](rango.md). Cada coordenada suma las masas vecinas del mismo lado.

**Si $\beta>1/25$, la matriz de columnas $B_i$ tiene rango al menos siete.** Se usa el [censo hasta 18](censo.md) con sus fuentes externas de densidad alta y de tres colores. El argumento combina dos obstrucciones generales con un nuevo censo finito. No se establece cota superior para el rango. Se trata de los cortes óptimos para las masas elegidas, no de todos los cortes del grafo ni de las masas de partida.

## 1. Qué debe preservar una representación

Por la primera variación una forma lineal toma valor $2\beta>0$ en todas las columnas. Por la segunda variación, si U y V son disjuntos y no hay aristas entre ellos, no existe una relación
$$
                  \sum_{i\in U} a_i B_i = \sum_{j\in V} a_j B_j        \tag{1}
$$
con coeficientes no negativos y alguno positivo. Si un lado es vacío basta la forma lineal. Si no lo es, una relación daría sumas iguales de coeficientes y una intersección de las envolventes convexas, excluida en [rango §2](rango.md). En particular las columnas de cualquier independiente son linealmente independientes.

Esta condición sigue siendo válida al añadir aristas, y al pasar a un inducido. Completar la plantilla sin crear triángulos y elegir un representante de cada clase de vecindades abiertas iguales. Se obtiene una plantilla maximal sin triángulos y sin gemelos, H. Dos no vecinos siguen teniendo un vecino común porque se conserva un representante de su clase. El grafo del soporte se envía por homomorfismo a H, y por tanto H no puede admitir una prueba del objetivo para todas las masas. Para los argumentos de rango se conservan las columnas de los representantes, **sin** recalcular cortes óptimos sobre H.

Supongamos rango a lo sumo r. Entonces $\alpha(H)\le r$. Identificamos el espacio de columnas con un subespacio de $\mathbb R^r$. Las dos pruebas de los apartados siguientes valen para cualquier H con (1) y cualquier $r\ge2$.

## 2. Paridad de los movimientos

Colocar r fichas en un independiente S. Se permite mover una ficha de i a un nuevo vértice j que deje otro independiente de tamaño r. El paso tiene que ser por una arista, pues de lo contrario habría un independiente mayor. La coordenada de $B_j$ en la dirección de $B_i$ al usar S como base tiene que ser estrictamente positiva. Si fuese no positiva, al trasladar los términos de signo negativo al lado de $B_j$ se obtendría una relación prohibida, ya que i queda en ese lado o desaparece y j no tiene aristas al resto de S.

El signo del determinante de la base en el orden de las fichas se conserva por tanto en cada paso. Todo paseo que devuelva el conjunto inicial de posiciones induce una permutación par. Para comprobarlo sin etiquetas basta ordenar siempre las posiciones por su número y propagar un signo que se invierte cuando el número de las demás posiciones estrictamente entre i y j es impar.

## 3. Una obstrucción de bordes

Sea Y la colección de conjuntos de vértices que tienen un **no vecino común fuera del conjunto**, con todas sus caras. Es el complejo de vecindades del complementario de H. Usamos cadenas de caras con coeficientes módulo dos, con borde dado por suprimir un vértice en todas las formas posibles.

Para cada independiente S de tamaño r, todas sus caras propias pertenecen a Y. Afirmamos que
$$
                  \partial S\text{ no es un borde en }Y.               \tag{2}
$$
Es una condición sobre una clase explícita de homología. El complejo de cajas y su relación con las vecindades son clásicos. Incluimos la prueba para precisar la clase que se comprueba.

Construir X con dos copias de cada vértice. Una cara es un conjunto positivo U y otro negativo V, disjuntos y sin aristas entre sí en H. Por (1), el mapa lineal sobre cada cara que envía las copias a $B_i,-B_i$ evita el origen. El ciclo Z que contiene las $2^r$ caras obtenidas escogiendo un signo para cada elemento de S es la frontera de un politopo cruzado. Su imagen es la frontera de la envolvente convexa de los $\pm B_i$ para i en S, que rodea el origen porque son una base. En consecuencia Z no puede ser borde en X. En términos de homología, la proyección radial de su imagen da un homeomorfismo a la esfera unidad de dimensión $r-1$, donde la clase fundamental módulo dos es no nula.

Si $\partial S=\partial T$ con T cadena de Y, considerar T con signos positivos y denotar por $S^+$ la cara toda positiva. Entonces $S^++T$ es un ciclo en el simplex positivo, luego es borde. Además $Z+S^++T$ es ciclo en la unión de las estrellas cerradas de los vértices negativos. Todas las caras con algún signo negativo están allí y una cara positiva pertenece a esa unión precisamente cuando está en Y. Dicha unión tiene homología reducida nula. En efecto, toda intersección de una o más de esas estrellas es la estrella de la cara negativa correspondiente, pues las restricciones son por parejas. Es un cono. Se concluye por la sucesión de Mayer–Vietoris añadiendo las estrellas una a una, o por el lema del nervio dado que el nervio es un simplex. De aquí que el segundo ciclo también sea borde. Al sumarlos se contradice lo probado para Z, lo que da (2).

## 4. Cómo se certifica un borde

En [borde.cpp](../../experiments/23/borde.cpp), para $r=6$ sólo interesan caras de Y de hasta seis vértices. Se enumeran recursivamente manteniendo la máscara de testigos comunes, inicialmente todos, y quitando cada vecindad cerrada al elegir su vértice.

Emparejar caras por etapas. En la etapa i se emparejan todas las parejas aún libres que difieren sólo en i. Una cara emparejada es inferior o superior según su tamaño en la pareja. No hay ciclos alternando subir por la pareja y bajar por otra incidencia. En un presunto ciclo, tomar el menor índice i que cambia. Se añade en una subida, así que se retira en una bajada. Las dos caras de esa bajada estaban libres al empezar la etapa i, por minimalidad del índice y porque participan en las subidas. Habrían sido emparejadas entre sí. Es imposible.

Proyectar las caras de cinco vértices a coordenadas binarias, una por cada cara de ese tamaño que quedó libre. Una cara libre va al vector de su coordenada, una superior va a cero, y una inferior va a la suma recursiva de las demás caras de cinco de su pareja de seis. La recursión acaba por la aciclicidad. Las dos razones para aceptar que un ciclo es borde son las siguientes.

* La sustitución de una cara inferior por las demás sólo cambia la cadena por el borde de su pareja.
* Un ciclo soportado en caras superiores es cero. De otro modo, en el borde, la cara inferior emparejada de cada superior presente tendría que cancelarse con otra incidencia de otra superior presente. Seguir estas incidencias al revés en un conjunto finito produciría el ciclo alternante imposible.

Así, si la proyección de un ciclo es cero, se sustituyen todas las inferiores y queda un ciclo soportado en superiores, que se anula. También basta que la proyección caiga en el espacio de los bordes proyectados. El programa guarda una base por eliminación binaria, usando sólo bordes de caras de seis que quedaron libres. Usar un subconjunto de los bordes es suficiente para certificar los casos aceptados. Cuando la base cubre todo el espacio proyectado se pueden descartar todas las plantillas que tengan algún independiente de seis. En el cálculo sólo se usa en órdenes al menos 19, donde la existencia de tal independiente se comprueba también en la etapa anterior. Si el espacio no se llena, se prueba el borde de cada independiente de seis.

## 5. Cobertura del censo

[seis.cpp](../../experiments/23/seis.cpp) parte de la arista y genera todos los maximales sin triángulos con $\alpha\le6$ en cada orden hasta 23, salvo isomorfismo. Como en [volumen](../128/volumen.md) se retienen también las plantillas con gemelos para la inducción. Al borrar un vértice de grado mínimo d y completar a maximal sin triángulos, sólo se pueden añadir aristas entre sus antiguos vecinos S, pues todos los demás pares no adyacentes conservan un testigo común. No aumenta el número de independencia. En la plantilla completada S domina todos los vértices exteriores, y $d\le\delta+1$ para su grado mínimo $\delta$. Además $d\le6$ por ser independiente en el original.

Para invertir el paso se eligen conjuntos S de tamaño hasta el menor de esos dos límites. Mientras quede un vértice sin dominar, se ramifica por la primera elección disponible en su vecindad cerrada. Las opciones anteriores se excluyen sólo dentro de las ramas posteriores. Una vez dominado todo se siguen probando superconjuntos. Al quitar las aristas internas de S y añadir el vértice, se verifican los grados, la existencia de testigos comunes para los pares de S y la ausencia de un independiente de siete. Las no aristas entre S y su exterior deben conservar testigo también. Para cada i en S el programa une S, su vecindad y las vecindades de sus vecinos antiguos en el grafo reconstruido, y exige cobertura de todos los antiguos. Para dos exteriores no adyacentes la cobertura se conserva automáticamente. La identificación de isomorfos usa nauty.

No sale ninguna plantilla de orden 23. Esto excluye también los órdenes mayores, pues se podría tomar un inducido de 23 y completar sin aumentar $\alpha$. Hasta 18 se aplica el censo anterior. En los órdenes restantes se obtuvieron los siguientes recuentos.

|Orden|Maximales|Sin gemelos|Pasan paridad|Espacio proyectado cubierto|Otro borde hallado|Restan|
|---:|---:|---:|---:|---:|---:|---:|
|19|175819|156902|7836|3226|4499|111|
|20|117676|115752|112|96|16|0|
|21|8106|8102|1|1|0|0|
|22|18|18|0|0|0|0|

Las 111 restantes tienen certificado de [censo (1)](censo.md) sin una sola bifurcación. El programa allí descrito admite estas filas al ampliar de 18 a 19 la comprobación del número de vértices. Los límites de 63 aristas, los tipos enteros y el razonamiento no cambian. La mezcla y el resultado de alta densidad llevan al objetivo para todas sus masas. Esto contradice la elección de H y termina la prueba.

## 6. Reproducción y límites

Con la configuración de nauty de [volumen](../128/volumen.md) y C++20, desde la raíz del proyecto, sin desactivar las aserciones y con una orden satisfactoria antes de continuar con la siguiente, ejecutar

```sh
A=work/nauty2_8_9
B=work/23
mkdir -p "$B"
clang++ -std=c++20 -march=native -O3 -I"$A" experiments/23/seis.cpp "$A"/{nautyW1,nautilW1,naugraphW1,schreier,naurng}.o -o "$B/seis"
clang++ -std=c++20 -march=native -O3 experiments/23/paridad.cpp -o "$B/paridad"
clang++ -std=c++20 -march=native -O3 experiments/23/borde.cpp -o "$B/borde"
sed 's/n<=18/n<=19/' experiments/23/ratios.cpp > "$B/extend.cpp"
clang++ -std=c++20 -march=native -O3 "$B/extend.cpp" -o "$B/extend"
"$B/seis" > "$B/seis.dat"
"$B/paridad" < "$B/seis.dat" > "$B/pares.dat"
"$B/borde" < "$B/pares.dat" > "$B/resto.dat"
"$B/extend" < "$B/resto.dat"
```

[paridad.cpp](../../experiments/23/paridad.cpp) enumera todos los independientes de seis en cada plantilla de orden 19 a 22, comprueba que haya al menos uno, y trata cada componente por búsqueda en profundidad. Una contradicción de signos descarta la plantilla. El último programa, adaptación de [ratios.cpp](../../experiments/23/ratios.cpp), dio `read 111 failures 0 maxdepth 0 maxnodes 1`. Las huellas SHA-256 obtenidas en esta configuración fueron

```
2a3dbc676ea951a016c3fcf0884238d69a2a5d887c163a59f74f451b503bc24e  seis.dat
636c1549781eb796a90f4ceb5da85a5a348bd24ee500e7f0a0d298c76e2e9a25  pares.dat
61dbcc4feb5c86bb9f9e56a98fa863c2a2f302cd419c3406e010395fda5a8f6d  resto.dat
```

Un ensayo preliminar de generación descartaba superconjuntos de una máscara si algún grado excedía seis al insertar la máscara actual. Ese descarte era incorrecto, porque pueden borrarse aristas interiores al ampliarla. No se emplea aquí. En el programa definitivo los rechazos de la máscara actual van a children, donde se siguen buscando superconjuntos hasta el límite de tamaño.

Las dos pruebas de obstrucción de rango son necesarias para el **argumento** de esta nota. No afirmamos que una plantilla descartada por ellas satisfaga el objetivo para todos los pesos, ni que toda plantilla de número de independencia seis haya quedado cubierta como grafo ponderado. Las cotas de rango no excluyen un rango superior ni demuestran que el máximo global se alcance en una plantilla pequeña.
