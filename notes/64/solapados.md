# Cubrir los vértices por pentágonos que pueden solaparse

30 de diciembre de 2026 UTC. [Comparación](frontera-giros.md). Adaptación de la regla de [cuatro pasos](factor-cinco.md). Se utilizan dos tipos de piezas de cinco puertos y el calendario se determina al pasar por cada pieza marcada.

**Teorema.** Todo grafo simple finito cúbico no vacío sin triángulos en el que cada vértice pertenece a algún pentágono tiene un ciclo simple de longitud potencia de dos.

## 1. Las dos piezas

Si no hay ciclos de cuatro ni de ocho aristas, por [Hexagon 2612.01080, teorema 9.3](https://hexagonmath.org/pdf/2612.01080v1#page=20) las componentes de la unión de los pentágonos son inducidas y tienen una de tres formas. La tercera incluye un triángulo y queda descartada. Recordemos directamente el argumento para las otras dos. En cintura cinco la intersección de dos pentágonos distintos, si no es vacía, es un camino de longitud uno o dos. En efecto la distancia entre dos vértices de un pentágono se realiza por el único camino mínimo de longitud a lo sumo dos y la condición cúbica excluye un único vértice común. Si comparten una arista sola, la diferencia simétrica da longitud ocho. De compartir dos, se forma una theta con caminos de longitudes 2, 3, 3 entre dos extremos.

En un pentágono los caminos de intersección de longitud dos con otros pentágonos son disjuntos por aristas. Si dos pares compartieran la misma arista con distintas continuaciones a cada lado, dos de los tres pentágonos tendrían sólo esa arista en común. Si tres pentágonos compartieran un mismo camino de dos aristas, habría tres continuaciones distintas en un extremo, imposible, pues elegida la continuación queda determinado el cierre por ausencia de cuadrados. Dos caminos disjuntos por aristas de longitud dos en el pentágono comparten un extremo. En tal caso los otros dos pentágonos también se cortan en un camino de longitud dos que parte de ese extremo por su tercera arista. Los tres extremos distantes de los caminos de dos aristas forman un triángulo, imposible. Finalmente una cuerda del pentágono o una arista añadida dentro de la theta crearía un triángulo o un cuadrado, pues en la segunda los vértices de grado dos distan a lo sumo tres.

Se contraen estas componentes, que por hipótesis cubren todos los vértices. Queda un multigrafo sin lazos. Cada pieza tiene cinco puertos, sus puntos de grado dos antes de unir las piezas. Por cada puerto sale exactamente una arista. No se presupone que los vecinos de una pieza sean distintos.

## 2. Seis tipos de giro

En el pentágono se usan S para puertos consecutivos y L para puestos a distancia dos. En la theta escribir los tres caminos como $a x b$, $a u v b$ y $a w z b$. M corresponde a x con cualquier otro puerto. Entre los demás, A corresponde a uv o wz, B a uw o vz y C a uz o vw. La lista de cada giro da longitudes disponibles contando también la arista de salida.
$$
\begin{array}{c|c|c|c|c|c}
 S&L&M&A&B&C\\\hline
 2,5&3,4&3,4,6,7&2,5,6&3,5,6&4,5,7
\end{array}                                                     \tag{1}
$$
Se obtiene recorriendo los caminos simples entre los dos puertos. Por ejemplo para B se usan $uaw,uvbzw,uaxbzw$ y para C se usan $uawz,uaxbz,uvbxawz$. Para M entre x y u se usan $xau,xbvu,xawzbvu,xbzwau$. Para A entre u y v se usan $uv,uaxbv,uawzbv$. Un ciclo de m piezas distintas, incluido el de dos aristas paralelas, se levanta a un ciclo simple de cualquier longitud que sea suma de las m listas. En efecto los caminos internos son simples y las piezas disjuntas.

## 3. Dos opciones en cada paso

Construir un camino de piezas distintas $V_0,V_1,\ldots,V_t$ comenzando con cualquier arista exterior. El índice uno se marca. Tras cada índice marcado se marca el tercero siguiente si la pieza marcada es una theta y el cuarto siguiente si es un pentágono. Llamar fase al número de pasos desde la marca más reciente, contando la marca como fase 0. En $V_t$ elegir una de estas dos opciones de salida.

* En un pentágono, los dos puertos L en fase 0 y los dos S en las otras fases.
* En una theta con llegada por x, siempre u y v.
* En una theta con llegada periférica, por simetría u, usar x y w en fase 0, y x y v en las demás.

Por tanto los giros marcados son L, M o B. Los ordinarios son S, M o A. Se prueba que siempre avanza alguna opción. Un regreso a $V_{t-m+1}$ da un ciclo de m piezas con $m-1$ giros regidos por esta regla, incluido el ensayo en t, y un último giro libre en la pieza de destino.

## 4. Todos los regresos de nueve o más piezas

Para las cotas basta usar S en lugar de A. Sea q el número de marcas en los $m-1$ giros regidos por la regla y r el número de esas marcas en thetas. Para $m\ge9$ se tiene
$$
 q\ge2,\qquad 1+3(q-1)\le m-1,\qquad 1+4(q-1)-r\le m-1.
$$
Basta contar separaciones entre marcas consecutivas. Sean I,U las sumas de los mínimos y máximos de las listas usadas. El exceso individual máximo menos dos veces mínimo vale 1 para S y M, 0 para B, $-2$ para L y $-1$ para C. Se sigue
$$
 U-2I\ \ge\ m-3-3q+2r\ \ge\ -2.                              \tag{2}
$$
Para $q=2$ basta $m\ge9$. Para $q\ge3$ usar $m\ge4q-2-r$.

Si hay alguna L o M entre los giros prescritos, sus sumas llenan el intervalo completo. En efecto, al restar los mínimos se obtiene de L un incremento cero o uno y de M la suma de éste con cero o tres. Dos incrementos cero o uno ya dan de cero a dos. Si sólo hay uno, de otra marca B se dispone de cero, dos o tres, que con el primero dan de cero a cuatro. Añadir las listas restantes conserva el intervalo porque sus saltos son como máximo tres. Por (2) hay una potencia de dos, pues para $I\ge2$ la primera potencia al menos I es como máximo $2I-2$.

Si faltan L y M en esos giros, las q marcas son B. Sus incrementos contienen $[2,3q]$ entero por inducción. Al sumar el resto se conserva el intervalo $[I+2,U]$ por solapamiento o adyacencia. Ahora $r=q$ da $U-2I\ge m-3-q\ge2$ y de nuevo basta.

## 5. Regresos de dos a ocho piezas

Escribir una palabra desde $V_t$ retrocediendo hasta la pieza de destino, cuyo giro libre va el último. Las únicas palabras que pueden no dar una potencia son las de la tabla. Se admiten condiciones necesarias que ignoran la llegada anterior a la pieza de destino.

| Fase en t | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|
| 0 | | LML | BSSS | LSSSS, MSSSS | LMMSLL, LMSMLL, LSMMLL |
| 1 | SC, AC | MLL | SBSS | SLSSS, SMSSS | |
| 2 | SC, AC | SSS | SSBS | SSLSS, SSMSS | |
| 3 | SC, AC | SSS | | SSSLS | |

No quedan palabras para siete u ocho. Para reproducir la cuenta, enumerar secuencias de $m-1$ fases leídas hacia atrás. Una fase positiva baja en uno y la cero pasa a dos o tres. En la fase cero escribir una letra de LMB y en las otras de SMA. Si una marca anterior está a distancia tres de la siguiente, su letra es M o B. A distancia cuatro es L. Tras tres fases ordinarias consecutivas hacia atrás la pieza inmediatamente anterior tiene que ser un pentágono, aun si es el destino libre, pues el primer paso fue marcado. Probar en el destino cualquiera de las seis letras compatible con esto. Partir de la suma cero, añadir en cada letra cada una de las alternativas (1) y descartar la palabra si se llega al final a 4, 8, 16 o 32. El [código de comprobación](../../experiments/64/solapados.py) recorre la tabla entera. En particular, el regreso SSSB que entorpecería la regla fija de cuatro pasos desaparece al marcar de nuevo tres pasos después de una theta.

## 6. Si ambas opciones vuelven

Los tipos de los dos ensayos y el tipo entre ambos puertos de ensayo son, respectivamente, en fase cero
$$
                (L,L;S),\quad(M,M;A),\quad(M,B;M)
$$
y en las otras fases
$$
                (S,S;L),\quad(M,M;A),\quad(M,A;M).
$$
Los dos regresos a una misma pieza usarían puertos distintos de ella y distintos del que se usó para avanzar desde ella. No se pueden repetir dos C con un puerto fijo. Si ambos regresos son de igual longitud, la tabla obliga en los demás casos a dos S o dos L en el destino. El giro entre esos puertos es respectivamente L o S. Con el giro entre los dos puertos de ensayo se obtiene una potencia en el ciclo de dos piezas, pues cada pareja de S, L, A, M tiene 4 u 8 entre sus sumas.

Si los regresos tienen longitudes $m<n$, llamar P y R a las dos palabras de la tabla. Entre las posiciones segunda y penúltima de P las letras deben coincidir con R. En la pieza destino del regreso menor, el giro original es la letra de R en posición m y el giro entre su salida original y la conexión de vuelta es la última letra de P. El giro **entre la llegada original y la nueva conexión** se obtiene leyendo los tres puertos distintos en §2. Así se forma un tercer ciclo empleando las dos conexiones y el tramo del camino comprendido entre ambos destinos.

| Fase | P | R | Palabras posibles del tercer ciclo |
|---|---|---|---|
| 0 | LML | LMSMLL | SLMLL, SSMLL |
| 0 | BSSS | MSSSS | MLS |
| 1 | SC | SBSS | LASS |
| 1 | SC | SMSSS | LMSSS |
| 2 | SSS | SSLSS | LLSS, LSSS |
| 3 | SSS | SSSLS | LLLS |

Para hacer la tabla se escribe primero el giro entre ambos ensayos, luego el giro recién descrito y finalmente las letras de R después de la posición m. Por ejemplo en SC y SBSS la salida original forma B con la llegada y C con la nueva conexión, de modo que éstas forman A. Son cotas por inclusión. Todas las palabras de la última columna dan 8 o 16 por (1). Los dos regresos son imposibles.

Se prolongaría así indefinidamente un camino de piezas distintas en un grafo finito. Esto demuestra el teorema. El argumento permite solapamiento de pentágonos pero requiere que cubran todos los vértices. La hipótesis de grado tres se usa tanto en la descomposición como en los regresos.

## 7. Se puede suprimir la hipótesis sobre triángulos

**Teorema ampliado.** En todo grafo simple finito cúbico no vacío donde cada vértice está en un pentágono hay un ciclo simple de longitud potencia de dos.

Explicamos cómo se modifica §1. Suponemos de nuevo que no hay ciclos de cuatro ni de ocho. Cada pentágono es inducido porque una cuerda daría cuatro. Si dos de sus vértices aparecen en otro pentágono y son adyacentes en el grafo, lo son en ambos. Si no son adyacentes, hay en cada uno un camino de longitud dos entre ellos y el camino debe coincidir, pues en otro caso hay cuadrado. Esto da la misma intersección conexa de longitud a lo sumo dos, incluso en presencia de triángulos. Para el límite superior, un camino común de longitud tres determinaría el camino de dos aristas que falta. Siguen valiendo las observaciones del §1 sobre el solapamiento de los caminos compartidos.

La intersección entre pentágonos da ahora componentes de uno, dos o tres pentágonos. En efecto cada pentágono toca como máximo a dos más por la disjunción en aristas de los caminos compartidos y, si toca a dos, éstos se tocan entre sí. La tercera componente posible consta de un centro o y tres caminos $o p_i q_i$ con los $q_i$ formando un triángulo, como en la tercera forma de [Hexagon, §9](https://hexagonmath.org/pdf/2612.01080v1#page=20). Los tres caminos son los solapamientos por parejas. Son disjuntos fuera de o porque cada pareja está en un mismo pentágono y utiliza en él dos arcos disjuntos por aristas de longitud dos. A esta pieza la llamamos H.

Todas las componentes siguen siendo inducidas. En una theta, un enlace adicional entre dos puertos de tipo M o C cerraría un cuadrado con su camino interno de tres aristas y uno de tipo B completaría otro pentágono con su camino de cuatro. A ya es una arista. En H, dos puertos $p_i,p_j$ tienen un camino de tres aristas por $q_i,q_j$, así que no son adyacentes.

En H hay tres puertos, los $p_i$. Para cada pareja hay caminos de longitudes dos a seis, como en el corolario 9.4 del mismo trabajo. Entre $p_1,p_2$ usar o, o bien $q_1,q_2$ con o sin paso intermedio por $q_3$, o bien $o,p_3,q_3,q_2$ con o sin paso por $q_1$ entre los dos últimos. Todos los giros permiten la lista M de (1). Marcar tres pasos después de cada marca en H y ofrecer las dos salidas restantes en todas las fases. En (2), r incluye también las marcas en H.

La tabla de §5 permanece válida porque las letras de H son M y no puede haber tres pasos ordinarios justo después de una marca en H. Al §6 se agrega la opción $(M,M;M)$. En una fase dada todas las palabras que empiezan por M tienen la misma longitud. Por ello la opción nueva sólo podría intervenir en dos regresos a una misma pieza, ya cubiertos por el cálculo de parejas. H tampoco puede ser destino de un regreso fallido porque ninguna palabra termina en M. De aquí la ampliación.
