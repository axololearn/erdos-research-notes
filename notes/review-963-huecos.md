# Revisión de la cuenta de huecos

30 de diciembre UTC. [Diámetro](963/diametro.md) §§1–2. Sin objeción a (1)–(3), con minimalidad de la dimensión del fallo al tratar E.

Los índices del patrón caben incluso para s igual a u menos uno. Las diez sumas distintas son 1 a 9 y 11. En cada bloque de $2^l$ las l últimas cifras distinguen las posiciones y la primera cifra leída en que dos discrepan da la valoración de su diferencia al leer desde las unidades. Por eso las ramas del árbol binario en la ruta de s son exactamente los niveles disponibles. En un bloque no vacío la suma de pesos tras contraer todos los vértices unarios es uno, incluso para un singleton. Esto implica (2), y descartar H índices por huecos en las cinco filas y a lo sumo otros H por nivel perdido es legítimo.

Si un nivel aparece por primera vez en r, faltó en los bloques de $j+1$ a $r-1$. La cota de distancia es el mayor múltiplo de $2^j$ menor que $2^r$, y suma exactamente el término de base y los costes de esos bloques. Eligiendo el más cercano se conserva esa cota. La suma de los factores de R es $u-2$ si $u\ge2$, así que el reemplazo por u es válido. Con $A=u-2H$ la suma mínima de umbrales vale $A(A+1+2H+2)=A(u+3)$, estrictamente mayor que $uH$ incluso en el límite por $A\ge H$ y $A>0$.

Las distancias de los cinco términos en unidades de $2u$ suman once. La desigualdad estricta deja fuera toda suma de coeficientes par no nula. Con suma cero, restar b permite eliminar cada acompañante por orden de valoración. Para los extremos x,y la segunda opción de combinación siempre tiene módulo superior a la primera, así que la menor también es acotada por la suma de T y el redondeo en (3) es correcto.

## Variante a H a lo sumo 17u/50

Para u menor que cuatro se tiene H cero. En el resto denotar B el número de s de V con nivel perdido en la raíz, y m de ellos los que pierden el nivel superior. Siempre $B\le H$. Si $B\le .31u$, quedan al menos $.35u$ buenos, y la suma mínima de umbrales supera $.35u^2$ por $u-H-B+2H+3>u$. Si $B-m\ge .04u$, cada uno de esos $B-m$ tiene $D_{L-1}$ positivo, $L=\log_2 u$. El coste R de buenos no supera $uH-.02u^2$, frente al umbral estrictamente mayor que $.32u^2$.

En el caso restante $m>.27u$. Los descartes incluyen m parejas disjuntas de posiciones separadas $u/2$, el pivote malo y el hueco correspondiente. Si D es el total de descartes, se tiene $D\le .68u$. La suma de sus índices supera el mínimo $D(D-1)/2$ al menos en $m(u/2-D+m)>.024u^2$. En efecto, las m posiciones superiores de las parejas suman al menos $mu/2+m(m-1)/2$ y las otras al menos $(D-m)(D-m-1)/2$. La suma de umbrales de los buenos gana el doble de esta mejora, suficiente.

## §3 y tables.cpp

La sustitución de u por v reduce en dos los acompañantes y añade dos puntos fijos. La igualdad de sumas de dos parejas produciría una de ternas añadiendo el mismo punto ajeno a ambas, por lo que basta comprobar las 35 ternas. El desplazamiento del pivote aporta $2p$ en G. Si la extracción falla en una fila disponible y buena, debe ser $R_p(s)/v\ge (a-2s+1)/v-1-g_p(L)\ge 61+2H/v-g_p(L)$, lo que basta. Los lugares ausentes nunca exigen contribución.

Repetí las tres tablas con clang++ -std=c++20 -O3 -fsanitize=undefined y obtuve 44, 75, 108. La generación recorre los índices distintos en orden y limita el último por el tamaño restante. Las máscaras de siete índices y los desplazamientos de Gosper caben holgadamente en 64 bits para n igual a 32. El caso h cero se detiene antes de dividir. La poda usa sumandos no negativos y se visita la primera opción no eliminada sólo si su coste es menor que t. Los tres cocientes son 44/15, 75/20 y 108/27, superiores o iguales a los extremos usados. El último es igualdad sólo para cuatro. Con H positivo la suma de R se acota con desigualdad estricta incluso para v uno. No hallé fallo.

Adición menor posible. El mismo verificador da 109 para t igual a 69 y b y c iguales a 8 y 18. Se puede prolongar el intervalo hasta $H/v\le109/27$ pues se activa al llegar a cuatro.

## §4 y Lean

El módulo P963Charges se corresponde con §3. h es el número de ausencias en cada columna, b el total de indicadores de fallo de esa columna y r la suma de R. Debit asume la desigualdad de la tabla multiplicada por v evitando divisiones. La conclusión estricta usa el gasto estricto cuando H es positivo, y los otros cortes se exigen condicionalmente en los umbrales correctos. No certifica la búsqueda de septetos.

En §4 la reducción por primitividad y distancias orientadas funciona. Multiplicar el margen de $16v+H/2-pv-s$ por cuatro deja el umbral suficiente $59+2H/v$ tras restar el paso posible de s y el gasto basal. El margen es positivo siempre que se use una opción para extraer. Repetí el programa modificado con peso cuatro y UBSan, resultados 12,16,20.

No hace falta distinguir los máximos comunes divisores de E y de T. Como señaló el autor, la maximalidad de T implica generación por combinaciones ternarias.
