# 64. Control independiente del reloj por piezas

30 de diciembre de 2026 UTC. Intenté refutar [solapados](64/solapados.md) reconstruyendo el cálculo sin consultar el programa del autor. [Segundo verificador](../experiments/64/control-solapados.py), ejecutar con Python 3 y aserciones activadas. No veo objeción invalidante.

## Piezas y giros

Sin C4 ni triángulo, la intersección no vacía de dos pentágonos es geodésicamente convexa dentro de cada uno, porque una distancia uno o dos tiene geodésica única. No hay intersección puntual por cubicidad, ni camino común de tres o más aristas porque el cierre sería único. Una sola arista compartida crea C8. Si dos intersecciones de longitud dos sobre el mismo pentágono comparten una arista y se prolongan por extremos opuestos, las dos caras externas no pueden seguir juntas por ningún extremo y la convexidad geodésica impide otros vértices compartidos. Si coinciden los caminos, uno de sus extremos tendría que emitir tres continuaciones, pues dos que compartiesen continuación ya coincidirían. Para los caminos de intersección separados en aristas el vértice común fuerza una tercera intersección de dos aristas, por su tercera arista incidente. Las tres parejas de extremos distantes se unen por los lados de cierre respectivos, formando el triángulo. La ausencia de cuerdas o aristas internas adicionales sigue del diámetro a lo sumo tres entre puertos. Quedan cinco aristas externas distintas por pieza, aunque sean paralelas tras contraer.

El programa reconstruye los grafos mediante los recorridos 012340 y axbvuawzb. Probé cada par ordenado de puertos recorriendo recursivamente todos los caminos sin repetir vértices y contando vértices, lo que ya incluye la arista de salida. Se recuperan exactamente $S=\{2,5\}$, $L=\{3,4\}$, $M=\{3,4,6,7\}$, $A=\{2,5,6\}$, $B=\{3,5,6\}$ y $C=\{4,5,7\}$. Las elecciones se independizan por disjunción de las piezas. Un regreso a la pieza previa emplea otro puerto y por tanto una arista exterior distinta de la entrada.

## Longitudes grandes por bloques completos

Sustituir A por S restringe a longitudes válidas. Para $U-2I$, cada bloque completo entre marcas contando la marca inicial paga al menos uno si comienza en pentágono, y al menos dos si comienza en theta. El prefijo hasta la primera marca no resta nada. Sólo la última marca y la pieza libre pueden perder dos cada una. Si $q\ge3$ hay $q-1$ bloques completos y queda al menos $q-5\ge-2$. Hay al menos dos marcas en ocho pasos prescritos, incluso si se empieza justo después de una marca. Con sólo dos marcas los $m-3$ pasos ordinarios compensan las tres pérdidas de dos ya para $m=9$. Con alguna L o M, hay dos incrementos de uno, o bien un incremento de uno y otra marca B. Tras la primera suma se cubren al menos tres posiciones consecutivas y todos los demás saltos son a lo sumo tres. El intervalo alcanza $2I-2$, suficiente también cuando I ya es una potencia.

Sin L ni M en la parte prescrita, todas las marcas son B. Si $q\ge3$, los bloques completos aportan al menos $2(q-1)$ y sólo la pieza libre resta hasta dos, quedando al menos dos. Con dos marcas queda al menos $m-5\ge4$. Los incrementos de B dan todos los enteros 2 a $3q$, por traslado sucesivo por 0,2,3. El intervalo que arranca en $I+2$ llega a $U\ge 2(I+2)-2$, suficiente.

## Dos tablas

En vez de reconstruir fases antiguas desde t, recorrí desde el destino los relojes con duración 3 o 4 e índice de fase válido. Si en el destino la fase es cero, el tipo del giro libre fija la duración. Si no, la duración la manda una marca anterior ajena al ciclo. Al cerrar un período se escoge duración en función del giro de la nueva marca. Esta generación incluye todos los casos reales, incluido el destino inicial $V_0$ al que se puede asignar como fase la última de un período virtual. Para comprobar las sumas usé productos de polinomios de longitudes evaluados en $2^{18}$, cuyos dígitos no tienen acarreo por la cota $4^8$. La primera tabla se reproduce por fases, sin palabras de siete u ocho.

```
0  LML BSSS LSSSS MSSSS LMMSLL LMSMLL LSMMLL
1  AC SC MLL SBSS SLSSS SMSSS
2  AC SC SSS SSBS SSLSS SSMSS
3  AC SC SSS SSSLS
```

Para los regresos dobles enumeré ambos órdenes de los ensayos y todas las ternas de puertos distintos en el destino corto, sin exigir que la elección de paso dentro de éste fuera válida en su fase. La relajación es segura y aún así da exactamente las seis filas de §6. En el empate el tercer ciclo tiene palabras AL, AS, LL, SL o SS. Para longitudes desiguales obtuve SLMLL y SSMLL, MLS, LASS, LMSSS, LLSS y LSSS, LLLS, agrupadas como en la nota. El tercer ciclo no usa el tramo de camino entre la pieza actual y el destino próximo, así que no repite piezas. En todos los casos el producto tiene dígito no nulo en una potencia de dos. Por tanto siempre hay una salida a pieza nueva, contradiciendo la finitud. No hace falta conectividad del grafo ni regularidad de la base contraída como grafo simple.

## Adenda de triángulos

Revisé el §7 y amplié el [control](../experiments/64/control-solapados.py) mediante un tercer grafo disjunto con puertos h,i,k, centro o y triángulo HIK. Sin C4, los pentágonos siguen inducidos y dos caminos distintos de dos aristas entre los mismos extremos están prohibidos. Por ello la convexidad geodésica relevante para las intersecciones y el análisis de los tres solapamientos sobreviven. El grafo de intersección tiene grado máximo dos, y en cada punto de grado dos sus dos vecinos son adyacentes. Sólo se agregan componentes K3. Dentro de una theta, un enlace uw de tipo B cerraría el pentágono uvbzw y ya se estaría en la tercera figura. Los enlaces M y C cierran cuadrados, al igual que las tres posibilidades entre puertos en H. No hay lazo al contraer.

Por enumeración independiente las seis parejas ordenadas de H tienen todas las longitudes 3 a 7 incluida salida, así que restringir a M es válido. El nuevo reloj de período tres aporta un bloque completo de exceso al menos dos. La segunda ejecución, agregando el ensayo hik de tres puertos M, conserva ambas tablas y agrega sólo las palabras ML y MS en el empate. ML y MS admiten 8, por $4+4$ y $3+5$. La repetición de pieza sigue siendo necesaria por finitud. No hallé defecto en la ampliación.
