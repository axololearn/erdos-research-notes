# Lectura de los prefijos de tres franjas

30 de diciembre UTC. [Cruces](357/cruces.md), [verificador C++](../experiments/357/bands.cpp). Comprobé también el paso a $9/5$ y $11/6$ como sustituciones de la constante del lema de ocho.

El cruce V iniciado por un término de S usa por lo menos dos términos, y si llega ya a $16n$ necesita al menos tres. Entonces al quitar el término más a la izquierda éste vale estrictamente menos que la mitad del resto, con resto menor que $12n$. Esto da $V<18n$ y a la izquierda aún queda término disponible pues el prefijo superaba V. El segundo cruce queda en la ventana de capacidad dos. Los bloques cobrados son distintos por su último índice y por longitud. Cada grupo da coste al menos menos uno por las parejas de B. Aplicando (1) y sumando un coste medio al menos $\theta$ salvo un resto de longitud acotada, sale $3|A|\le(36-\theta)n+O(\sqrt n)$, luego $(36-\theta)/72$ en el límite superior. Son $19/40$ y $205/432$ respectivamente.

Al restar los orígenes los únicos empates entre los coeficientes de k se dan para múltiplos comunes de las longitudes $2:1$ en B,U, $3:2$ en M,U y $4:3$ en B,M. Ignorar otras colisiones no puede eliminar un ejemplo. Para cada par de longitudes fijado se comparan listas crecientes de sumas. Desde ambos máximos se descarta sólo el mayor, que ya no casa con ningún resto de la otra lista. Al llegar ambos extremos a porciones viejas cualquier empate habría sido detectado en un antepasado. No hay que volver a examinar los bloques que ya acababan antes de ampliar el grupo.

En el paso t a $t+1$ se exige coste estrictamente menor que $a(t+1)/b$, que para enteros equivale a coste a lo sumo $\lfloor(a(t+1)-1)/b\rfloor$. La división de enteros positivos coincide con ese suelo. Las podas antes de conocer las máscaras de B o M suponen su crédito máximo, tres u ocho, dando once cuando se desconocen ambas. Se recuerda la máscara exacta de las B que aún son compatibles con U. Los bucles cubren todas las extensiones. El índice de bit más bajo se pide siempre sobre un operando positivo. La recursión sólo escribe por encima de la longitud vigente, así que restaurar la longitud también restaura todos los prefijos necesarios.

El máximo índice de los arrays es 576 aun a profundidad 96 y toda suma parcial es inferior a $576^2$. Los productos del umbral son como máximo 960000. El detector explícito de vuelta a cero del contador sin signo impide aceptar un desbordamiento. Compilé con C++20 y -O3 sin modificar el código. En ambas ejecuciones la primera fila vacía es la última y la salida del proceso es cero.

* 22 9 5 dio por profundidades desde cero
  1, 80, 1224, 7295, 27527, 19213, 30478, 47476, 68368, 82151, 23984, 16297, 13633, 12894, 12915, 3200, 1591, 957, 962, 946, 193, 51, 0.
* 26 11 6 dio
  1, 80, 1224, 7295, 27527, 72654, 46188, 62462, 89816, 115770, 139698, 148010, 37855, 25357, 22181, 23039, 23180, 22698, 5288, 2616, 1574, 1558, 1494, 1442, 293, 82, 0.

No encontré fallo. Es una verificación por lectura y reproducción con el mismo algoritmo.

## Adenda de los 42 grupos y alcance en Lean

Leí la extensión de [cruces](357/cruces.md), la salida [prefix42](../experiments/357/prefix42.txt) y [P357Cross](../lean/Erdos/P357Cross.lean). El umbral 19/10 está dentro del mismo dominio de enteros y profundidades. La primera fila vacía declarada es la de profundidad 42. Por tanto el argumento de prefijos da el coeficiente $(36-19/10)/72=341/720$. No repetí esta tercera ejecución.

La estructura Valid modela los k términos como huecos positivos estrictamente crecientes. La extensión a una función de todo índice es libre después del último hueco y la inyectividad de sumas sólo se pide para bloques no vacíos del prefijo original. Los tres contadores cap cobran [12n,24n), [16n,24n), [16n,18n), con capacidad total 22n. El tercer contador explica el ahorro de dos en la constante. El primer hueco que alcanza 8n cuesta a lo sumo tres, y para otro hueco inferior a 12n a partir de ahí se usa su pareja con el anterior aunque atraviese 9n. Los índices por debajo de la raíz entera cuestan a lo sumo tres cada uno.

El crédito para j grupos es 14j menos su coste. Luego el prefijo de coste al menos 19j/10 da exactamente la hipótesis de forty_two, $10\,credit\le121j$. Análogamente $6\,credit\le73j$ en twenty_six. Las bandas tienen anchos 3, 4 y 6 y peso 1, 2 y 1, de donde el resto cuesta en crédito a lo sumo 17D. Las constantes finales son $10(17·42+3)=7170$ y $6(17·26+3)=2670$. Sin defecto de correspondencia. La verificación Lean parte de la hipótesis de prefijo, por lo que ni el vaciado en cada profundidad ni el algoritmo de búsqueda quedan cubiertos por ella.
