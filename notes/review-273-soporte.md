# Revisión del argumento sobre el soporte primo, problema 273

30 diciembre 2026. Cotejé las etapas de soporte con escalera y celdas, y leí distinct.cpp. Repetí bases.py y los tres barridos con compilación C++20, optimización O3, UndefinedBehaviorSanitizer y parada ante error. Ningún fallo. El resultado fue

~~~text
6 5 0 1689 2674 18877136 0
6 5 1 996 1351 8709358 0
6 4 2 907 1327 9189636 0
~~~

## Base y paso a las series

Se puede completar la base 144 para acotar los primos exteriores aun cuando falten las potencias específicas de dos y tres en el período original. La normalización consume dos congruencias de paridad compatible para 4,6 y después una condición módulo cuatro y otra módulo tres sobre el múltiplo de doce. Así se cubren los casos del programa. Repetí los máximos $28,27,16,18,9$ y $40,20,24,12,6$. Con 31 en el primer caso la diferencia doble en 2 es $31-27-16+12=0$. Las demás frecuencias son no negativas, incluso en 6 y 16. El peso total en la retícula par es $C(2)$, no se normaliza a uno.

Fijar primero las potencias finitas del período aumentado. Eliminar las coordenadas adicionales ya procesadas en orden inverso, como en celdas §2. Queda una suma sobre clases en las dos coordenadas iniciales y se aplica escalera (3) dividiendo las masas por el período inicial. La clase trivial en dos se maneja poniendo las dos paridades por separado o empezando en exponente cero, donde el peso acumulado es cero al ser pares todos los módulos. Al truncar f agrupando los rangos terminales se recuperan por telescopado los C en la tabla finita. El mismo principio agrupa las colas geométricas de los primos exteriores ya procesados. Se puede liberar la truncación por esa identidad y ampliar la lista a todos los $dq^a+1$ primos porque f es no negativa. El total del mayorante lineal sin umbrales es a lo sumo $M/(q-1)$ antes de multiplicar por $\gamma_q$, por Tonelli y la geométrica de cada primo. No aparece multiplicación por el número de bloques finitos ni se toma una ley condicional simultánea en infinitas coordenadas.

## Programa

El saldo inicial descuenta todos los pares de soporte 2,3, salvo los divisores de 144 o m con m+1 compuesto ya comprobado, restando al coste sus recíprocos redondeados hacia abajo. En cada ampliación, ordinary y saving se multiplican por $\gamma_q/s$ para una potencia positiva s de q. La frecuencia exacta exige el factor adicional $(q-1)/q$ y la de exponente cero $1-\gamma_q/q$. Coincide con extend. La resta de dos unidades en la diferencia mixta de cap compensa los dos redondeos con signo negativo, y la unidad en saving compensa el redondeo del término sustraído. La división entera hacia cero, si el numerador pasó a ser levemente negativo por el ajuste, conserva una cota inferior admisible de cero.

La transformación usa una pasada por cada primo en orden ascendente de d, de modo que las posiciones de d/p ya acumulan todas las potencias admisibles. Para dos se empieza en cuatro. La variable z da una cota inferior y es por tanto lícita al descontar el mínimo con el umbral. El sesgo sólo escoge una pareja de parámetros admisible. En done el coste de todos los futuros módulos se puede pagar de una vez con las coordenadas futuras uniformes, sin reajustar las anteriores. El producto con k primos que no bajan de q se mayora iterando el mismo factor $1+1/(q-1)$ con redondeo superior. La condición estricta y el assert final cubren también los primos mayores que B.

Para los parámetros ejecutados, $M\le 1.5(1+3/4)^6<44$, el coste intermedio cabe holgadamente en int64 tras escalar por R. La transformada z también, por ejemplo por $2\sqrt B$ divisores de un v y una geométrica de razón a lo sumo un quinto. Cada potencia s sólo se vuelve a multiplicar por q si $sd\le B$, y por ello el producto de la comprobación siguiente es a lo sumo $B^2$. Los términos de tipo H en extend quedan por debajo de $3R^2 B$, los de compare en $O(10^4 R^2)$, holgadamente bajo $2^{127}$. Los tres resultados fueron reproducidos sin incidencia. No veo objeción a la necesidad de siete factores primos **mayores que tres** bajo las reglas de la nota.

Para la deducción adicional $\omega(Q)\ge9$ pregunté por el caso $3\nmid Q$. La prueba comunicada por el autor da en realidad nueve factores mayores que tres en ese caso. Al ponderar los d pares con el carácter módulo tres la suma sobre potencias estrictamente positivas de dos es $-1/3$, y la condición $d\equiv1\bmod3$ es necesaria para $d+1$ primo admisible. Usando los primeros ocho primos desde cinco para mayorar el producto sin carácter y minorar el otro con todos los signos negativos, obtuve una suma recíproca a lo sumo $0.969225143$ por exceso. El recubrimiento sería imposible.

## Adenda sobre la versión de cinco filas

Leí el cambio para k igual a siete, sin repetir esta segunda tanda de ejecuciones. El programa de base normaliza los cinco primeros residuos como antes, y con 61 sitios restantes o más aun restando los últimos seis queda garantizada la fila 4. En los demás casos enumera independientemente los 36 y 72 restos, conserva las seis cotas de cada fila antes del crédito y usa los índices $0,2,3,4$ correspondientes a $2,6,8,12$ para ganarlo. En las filas 2 y 3 el nuevo valor en dos da respectivamente $39-27-24+12=0$ y $40-36-16+12=0$ en la diferencia mixta. En seis y cuatro tampoco se hace negativa.

Si se procesa cinco en primer lugar con umbral cero, cada una de las cuatro posibles clases 10,30,40,60 cobra como mucho la ocupación real de la clase correspondiente sobre 144 dividida por 720. En (3) constaba para cada una el precio lineal $C(d)/5$, pues sus cuatro sucesores son primos y caen dentro del corte. Si la clase no estuviera en la cobertura, el margen disponible es aún mayor. Así (0) devuelve precisamente el crédito dividido por 720 entre demanda y coste, sin redoblar el ahorro con el descuento del mínimo, que es cero. El código lo añade sólo aquí, tras exigir saldo positivo sin crédito, y el redondeo favorece el lado seguro. La cota de seis actualizaciones no terminales para M sigue dejando margen en los productos acumulados.

En la última parte obtuve $1.007085500$ como cota superior redondeada antes de descontar $1/64$. El término está presente para todo soporte considerado porque $64\equiv1\bmod3$. Esto excluye nueve factores mayores que tres si falta el tres. No identifico fallo en los cambios a las conclusiones de ocho y diez.

## Localización con reserva cúbica

[Notas de cubo](273/cubo.md) y cubic.cpp por lectura, sin repetir la corrida. No encuentro objeción a la extensión.

* El mayorante cúbico sigue siendo válido si la suma de activaciones supera uno. Tras alinear se puede permitir en las variables previas cualquier profundidad, pues sólo se aumenta una función no decreciente de la suma de pesos. La condición de paridad obliga a exponentes de dos entre uno y $\nu_2$ inclusive. No hay término $+1$ en ese factor, sí en los demás. Las geométricas dan $\mathbb E\nu_2^3=13$ y $1+L(3)=33/4$, producto inicial $429/4$. El factor $q^{-a}$ de la etapa actual da $1/(q-1)$ antes de elevar. La sustitución de $1.5 L(p)$ por $11/p$ desde el umbral indicado se verifica multiplicando por $p(p-1)^3$.
* Para la cola infinita, el producto por banda está acotado por $e^{22/j}\le e^{11/12}<8/3$. El denominador $q-1$ es al menos $2^j$ en la banda y el máximo prefijo incluye todas las bandas hasta la propia, de ahí $i+1$ en el exponente. La serie geométrica multiplicada por $1/12$ da $2/3$. Ampliar la lista de primos aumenta cada sumando y sólo añade términos positivos. El cálculo descendente incorpora el término nuevo sin el factor $1+11/p$ y aplica éste a los anteriores. La variable v guarda el resultado por exceso en escala $R^2$ y reserve a su vez mayoriza $2V(T)$ en escala R.
* En done se puede volver a uniformidad para todos los primos intermedios restantes y mantener la regla cúbica para los altos. Los momentos de los intermedios se cobran con g=R y hasta k copias del factor máximo, incluidas en el precio de los altos al comparar la reserva. En las ramas que se extienden se usa el sesgo realmente elegido para la actualización. El saldo frente a la reserva ya se verifica al aceptar cada prefijo, incluso al llegar a k=1. El primer primo superior a T también activa una comparación si la rama no se ha podado. El signo estricto evita certificar una igualdad. No se exige que el conjunto de primos altos esté identificado en el cálculo. Los tamaños de enteros de §4 tienen margen para las entradas indicadas.

## Adenda de P273Cubic

Leí las tres declaraciones de P273Cubic. La identidad de coste usa $(2x-1)^2(x+1)/2=2x^3-3x/2+1/2$ para $x\ge1/3$. El factor ya tiene denominadores eliminados y la monotonía de next presupone el redondeo superior. Ello coincide con los pasos indicados en lean.md. La aplicación supone primos mayores que uno, aunque el enunciado abstracto de next admite uno por la convención de división total en Lean. No volví a compilar.
