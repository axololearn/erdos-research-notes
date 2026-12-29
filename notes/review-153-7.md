# Lectura adversarial y segunda verificación aritmética de 30.584

29 de diciembre de 2026 UTC. Revisión de IA, sin formalización, lectura humana ni certificación de prioridad. Revisé [el manuscrito](153/cota.md) y los cuatro archivos de [la carpeta independiente](../experiments/153/independent/). Huellas SHA-256 iniciales abreviadas, para distinguir de versiones posteriores.

| Archivo | Huella |
|---|---|
| cota.md | 5f89560a68a4 |
| check_30584.py | bb2920177370 |
| partition.py | ff615815ba9a |
| test_values.txt | bc175c6a4de4 |
| search.cpp | d7f23d98e07d |

**Dictamen.** No encontré un fallo de la cota inferior comunicada. Hay tres coincidencias entre radios de escalones y una mejora numérica adicional que no requiere rehacer la búsqueda. La cota sigue siendo constante y no demuestra divergencia.

## Objeciones y comprobaciones

1. **Diagonales y autocorrelaciones.** El conteo de representaciones de un entero como suma ordenada es $2\mathbf1_B-\mathbf1_{2\cdot A}$ porque las diagonales tienen multiplicidad uno y no coinciden con otra suma. En diferencias es $\mathbf1_E+n\mathbf1_{\{0\}}$. Para j positivo, en la correlación de la segunda función el producto de los dos términos puntuales es cero y cada término cruzado es a lo sumo n. En la primera, las correcciones también cuestan $O(n)$ porque hay n diagonales. Intercambiar dos de los cuatro índices iguala las correlaciones. No se puede usar el argumento con j cero.
2. **Ciclos locales.** Al avanzar un hueco g en B, el pasado en su último paso es el anterior desplazado $g-1$ posiciones. La interacción del primer punto es cero. Los estados son impares al acabar cada hueco. Las aristas verificadas llevan exactamente los pesos de exceso solicitados para cada una de las doce familias. El orden de relajación para obtener un potencial es irrelevante porque se revalidan todas las aristas. Independientemente, en memoria reconstruí los estados como sextetos de bits con el primero más reciente e hice el cierre de Floyd–Warshall, con mínimo de la diagonal cero en las ocho familias de E y las de B para k de 4 a 10 y huecos de 1 a 24. Esto respalda el cálculo finito. Para k hasta 7, $g\ge9$ fija el estado final y anula el cobro, y el incremento $10g+5-a$ es positivo. Para k mayores, $5(g-k)(g-k-1)$ es no negativo en los enteros y crece con k para $g\le6$, donde la comprobación del caso 7 es suficiente.
3. **Cambio de coeficientes.** Para n finito se leen los símbolos de E sobre todos los sitios de $[-D,D]$, incluido el cero vacío. Las cobranzas que cruzan una frontera no se pierden porque el estado se arrastra sin reiniciarse. Los potenciales telescopan en cada intervalo consecutivo. En B cada hueco se asigna según su extremo izquierdo y cada cobro real se incluye una sola vez con el extremo derecho. La partición y el índice máximo son fijos antes de tomar el límite. Incluso una pérdida de frontera muy grande pero constante es $o(t)$ en la normalización.
4. **Paso al límite.** Una sucesión con límite inferior finito tiene una subsucesión con media de cuadrados acotada. Por Cauchy, $2D=O(t)$ y el máximo hueco es $O(\sqrt t)$. La unicidad de diferencias positivas separa D de cero en unidades de $n^2$. Se puede tomar por ejemplo $h=\lfloor n^{3/2}\rfloor$ en el alisado. La identidad de cuadrados del conteo de $A+[0,h-1]$ está acotada como en la prueba porque cada diferencia no nula de las marcas identifica a lo sumo una pareja ordenada. La compacidad débil en $L^2$ da una densidad de masa uno con norma cuadrada a lo sumo L. Las medidas de sumas y diferencias tienen las diagonales de peso $O(1/n)$ y los dos límites no tienen átomos. Por ello valen las particiones fijas con coeficientes enormes sin uniformidad adicional en su número de escalones. La malla de los huecos tras dividir por D tiende a cero.
5. **Signos y factores.** Duplicar la desigualdad de B da $10\sum g^2\ge2\sum ag-2\sum b+2T_0(B)+O(1)$. El último término de interacción se sustituye por $T_0(E)/2+O(n)$. Al dividir por t, los términos de a y d llevan $2D/t\to4L$ y $-D/(2t)\to-L$, respectivamente. El de c lleva $n^2/(2t)\to1$. La desigualdad con el operador T usa la positividad punto a punto, no la positividad espectral. El núcleo es simétrico por la paridad de c. Basta aplicar Schur a p sin suponer simetría de p. Sólo se refleja el argumento de la integral cuando la entrada es v, f o Pf, todas simétricas.
6. **Radios y masa.** El término constante en el centro es $10C+208-130=383.84$. En las fronteras de los pares a,b los pesos del escalón son dos veces la diferencia de b. Para c se pasa del radio de diferencias r al radio de sumas $1-r$, con peso igual al incremento de c hacia el centro de las diferencias. Hay 888 sumandos, pero 885 radios distintos porque $1-0.8803=0.1197$, $1-0.8136=0.1864$ y $1-0.5618=0.4382$. No se exige que los sumandos tengan radios distintos. Conviene escribir «888 escalones contando multiplicidades» para evitar confundir el número de saltos de la función con el número de términos de la representación. Sumando incrementos de a y d desde los niveles base, directamente sobre las longitudes de soporte, obtuve $D_0M=5290024888916228480$ y último índice $1004696$.
7. **Escala y extremos de la malla.** En el programa F representa $D_0$ por la primitiva de v, J representa $D_0^2$ por la integral de dos veces esa primitiva. El U del programa es $100D_0^2$ por el $U_I$ del texto y O es $100D_0$ por $O_I$. La comprobación de medias divide por $2h\cdot100D_0v_i$ con h entero. El primer recorrido suma las primitivas en $r-x$ hasta que queda cero. Si r es una frontera puede añadirse una celda de contribución nula. El segundo empieza en la celda que contiene $D_0-r$ o en su extremo izquierdo si coincide, con primitiva inicial cero. Si $r\le D_0/2$ ese segundo recorrido es vacío. Los extremos no positivos devuelven cero y los argumentos positivos son estrictamente menores que $D_0$. Un corte interior se integra por el trapecio exacto dentro de la celda de v. No se supone que f sea lineal sobre toda la celda de v.
8. **Entre nodos de la malla.** La diferencia entre la integral parcial de f y la de su media en la celda de anchura h es $t(h-t)/h$ por la diferencia de medias de los dos tramos, en valor absoluto. El control por $hO_I/4$ es válido cuando el denominador acumulado anterior no es cero. En la primera celda se usa $tO_I$ frente a $tU_I/(2h)$. La simetría de f y Pf y la igualdad de integrales totales dan errores opuestos en los puntos reflejados. La primitiva de Pf es no decreciente y el denominador es mayor en la segunda mitad. Esto prueba (2) en todo punto, no sólo en las fronteras. Los coeficientes de la fórmula para T son positivos, así que la desigualdad entre primitivas pasa a la acción del operador. La segunda aplicación usa $T(Pf)\le529.001 Tv$ por positividad del núcleo.
9. **Búsqueda y certificado.** Ejecuté el verificador exacto con `python3 -E -s -B` y pasó. Compilé `search.cpp` con C++17 y optimización O3 en una carpeta temporal. Al introducir la salida de `partition.py` y los argumentos `300 30.584 45`, los 126082 bytes coincidieron exactamente con el testigo suministrado, SHA-256 `bc175c6a4de421cdd4cc29f0408d42bd2bb3bb6c8a3cb237738905165eba3ff8`. Los redondeos de la búsqueda son prescindibles. Los productos y potencias que podrían exceder los 64 bits se evalúan con enteros de Python en la parte certificada.

## Recálculo independiente de las celdas

Usé los datos del vector sin importar el verificador ni la partición. Construí los radios por la recurrencia indicada, agrupando radios repetidos y sumando las variaciones de masa sobre los intervalos afectados. Para la primitiva doble en coordenadas enteras calculé $J(z)=2zF(z)-2\int_0^z t v(t)\,dt$ mediante prefijos de las masas y los momentos primeros de v. En cada nodo u calculé directamente los acumulados, con $D=D_0$ y F,J nulas en entradas negativas,
$$
 T(u)=2u\cdot38384 F(D)+100\sum_r w_r(J(r)-J(r-u)+J(r+u-D)),
$$
$$
 Z(u)=100\sum_r w_r(F(r)-F(r-u)+F(r+u-D)).
$$
Restar acumulados consecutivos recupera los dos vectores U y O. Usando razones exactas, la máxima media de f dividida por v está en la celda 9509 numerada desde cero y vale
$$
 \frac{36691393294064369719032276386916956565107}{69359828159457864064150000000000000000}
 =529.00063722348\ldots .
$$
La pérdida máxima está en la celda cero y vale
$$
 \frac{78066703654541453762347375}{59897998232645170756572349582117}
 =0.00000130332742\ldots .
$$
Estos dos máximos satisfacen estrictamente los umbrales de la prueba. El margen frente a M usando su producto en la forma $\rho(1+\varepsilon)$ supera 0.0011622.

## Mejora opcional sin cambiar los archivos de cálculo

Conservar la función $f=Tv$ para el operador de 30.584 y aplicar Schur a $T'=T+0.0005\,\mathbf1\otimes\mathbf1$, el operador de 30.58405. El texto ya demuestra $f\ge383.84\int v$ y $\int f=\int Pf\le529.001\int v$. Por tanto
$$
 T'f\le\left(529.001(1+1/700000)+0.0005\cdot529.001/383.84\right)f<M f.
$$
La desigualdad final requiere sólo multiplicar racionales. Para esta mejora la función test debe seguir siendo la del operador original. No se afirma que el mismo vector v pase los mismos umbrales de celda al cambiar la constante desde el principio. La mejora propuesta requiere su propia lectura antes de atribuirle una revisión independiente.
