# Cuándo puede elegirse el núcleo después de iniciada la partida

29 de diciembre de 2026 UTC. Una restricción para transferencias en [Erdős 778(iii)](https://erdosproblemaday.com/problem/778). Se permite designar como apertura azul del núcleo una jugada antigua, incluso si ya se jugó en él una respuesta roja y luego otra azul. Este cambio de orden se inspira en [Malekshahian y Spiro, proposición 10](https://arxiv.org/pdf/2410.18304#page=8). No se prueba ni se descarta aquí una transferencia general de victorias por cinco.

## Modelo y conclusión

Sean $d=4j+1$ con $j\ge1$ y m par al menos $3d+10$. En $K_{m+d}$ Alice abre en rojo y Bob responde en azul. Después de una azul, en cualquier ronda, Bob quiere designar un núcleo de m vértices con las siguientes condiciones.

* La subsecuencia ya jugada dentro del núcleo, en el orden original, alterna de azul a roja, empieza y termina azul y tiene **a lo sumo tres azules**.
* Con los d vértices exteriores se forman parejas y un solitario. Se pide el criterio de [transferencias](transferencias.md) para las aristas exteriores, incluidas las ya jugadas. Es decir, se emparejan las exteriores pendientes salvo una suelta roja si son impares. Para toda orientación de esas parejas de aristas, cada pareja de vértices exteriores debe tener suma de puntuaciones no positiva, el solitario puntuación a lo sumo dos y cualesquiera dos vértices distintos del núcleo deben recibir ajustes exteriores que sumen a lo sumo dos. La puntuación es grado rojo menos grado azul.

**Proposición.** Alice puede impedir este criterio con una sola azul previa en el núcleo. Si se permiten hasta tres, puede exigir que las tres primeras jugadas internas del núcleo sean un triángulo azul, rojo, azul. En particular, una transferencia de este tipo que además necesite iniciar una estrategia estrictamente ganadora en el núcleo exige que sea posible cerrar en azul ese triángulo ante una primera respuesta roja adyacente a la apertura.

## Consecuencia de empezar con un emparejamiento rojo

Mientras las rojas sean disjuntas, los vértices exteriores emparejados deben estar en j componentes aisladas del grafo de aristas ya jugadas. Cada componente tiene cuatro vértices, dos rojas disjuntas y dos azules, cada una de las cuales enlaza los extremos de las dos rojas. El solitario tiene exactamente una incidencia roja hacia el núcleo y ninguna azul.

Para comprobarlo, suprimir de la cuenta del prefijo las jugadas internas del núcleo. Queda una roja exterior más que azules exteriores y hay una suelta roja en las exteriores por completar, pues $md+\binom d2$ es par. Es exactamente la hipótesis numérica de [transferencias, sección del solitario](transferencias.md#el-caso-de-un-solitario). En las desigualdades (1) a (4) de esa prueba sólo se usa la disjunción de las rojas, sin requerir que sus extremos sean frescos respecto de las azules. Por tanto se llega a la igualdad y a los cuartetos de la sección siguiente, antes del argumento cronológico. En cada cuarteto se emplean dos rojas disjuntas dentro de sus cuatro vértices, con lo que no hay más rojas incidentes. La contabilidad de las filas de pares obliga a las dos azules interiores al cuarteto y a ninguna otra incidencia azul en él. Esto prueba que son componentes aisladas.

En cualquier prefijo anterior al corte, la diferencia entre los números de rojas y azules exteriores es a lo sumo dos. En efecto la diferencia global es cero o uno y la del núcleo es menos uno o cero por la alternancia con inicio azul. En particular no puede haber tres rojas exteriores antes de la primera azul exterior.

## Apertura

Jugar rojas disjuntas hasta tener $d+3$. Salvo los casos que se señalan, elegir siempre dos vértices frescos, sin incidencia de ningún color. Alcanzan pues se usan a lo sumo $4(d+2)$ vértices antes de la última de esas rojas. Después ya hay al menos tres rojas en cualquier núcleo, imposible para los cortes admitidos. En la apertura los números denotan vértices distintos elegidos según las jugadas que se van observando. La primera roja es 01 y es exterior, pues la primera interna debe ser azul.

Si la primera azul toca la roja, seguir siempre con rojas frescas. Esa azul tiene un extremo sin incidencia roja al corte y por tanto no puede ser exterior. La roja 01 toca el núcleo y ha de ser la del solitario. La primera azul exterior tendría que unir dos de las rojas posteriores, ambas anteriores a ella por frescura. Se tendrían tres rojas exteriores antes de esa azul, imposible.

Si la primera azul es disjunta, llamarla 23 y responder con la roja 24. Aún no puede haber corte al faltar al menos una roja exterior. Examinar la segunda azul.

* Si toca 01, continuar sólo con rojas frescas. Como 3 queda sin roja, 23 es interna. Así 24 no puede estar en un cuarteto. La segunda azul no puede pertenecer a un cuarteto, pues además de tocar 01 tendría que tocar otra roja de su componente, y ninguna roja posterior la toca. Si es interna entonces 01 es la del solitario. De nuevo la siguiente azul exterior requiere dos rojas adicionales, imposible.
* Si es 34, continuar con rojas frescas. Las dos primeras azules son internas porque 3 nunca recibe una roja. Por tanto 24 también es interna. Esto es precisamente el triángulo afirmado.
* Si conecta algún vértice de $\{2,3,4\}$ con uno nuevo 5, jugar las rojas 56 y 37 con 6 y 7 frescos al jugarlas. Si la segunda azul es disjunta de todos los usados, llamarla 56 y jugar las rojas 35 y 67 con 7 fresco. Después continuar con rojas frescas.

En el último caso, tras la tercera roja no cabe todavía un corte. Las dos primeras azules pertenecen a una misma componente de al menos cinco vértices, luego son internas, y se necesita al menos una roja interna además de las tres exteriores mínimas. Tras la cuarta roja, las rojas segunda, tercera y cuarta están en una misma componente de al menos seis vértices, conexa ya por ellas y las dos primeras azules. Ninguna de esas tres rojas puede pertenecer a un cuarteto. Si una de ellas es la del solitario, las dos primeras azules siguen siendo internas y para la primera azul exterior harían falta dos rojas distintas de la del solitario, elegidas frescas salvo la 01. Ambas deben preceder a esa azul. Si la azul exterior es la tercera y la del solitario resultara ser la cuarta roja, obsérvese que hasta la tercera roja sólo la 01 puede pertenecer a un cuarteto, y ninguna roja apta posterior toca a la tercera azul. Por tanto en cualquier caso habría tres rojas exteriores antes de la primera azul exterior, imposible. Se concluye que las tres rojas debían ser internas, contradicción con el máximo de dos rojas en el núcleo. $\square$

## Ensayos

[cuarta.py](../../experiments/778/cuarta.py) comprueba por minimax la condición necesaria de cuartetos y alternancia con un cuarteto, sin exigir que la secuencia interna corresponda a una estrategia ganadora. Alice sólo juega un emparejamiento. El tablero usa nombres nuevos libres de límite. Para una sola azul del núcleo no se alcanza la condición. Con dos sí se alcanza en ese modelo relajado. En una exploración adicional para tres azules también se alcanzó. La exploración para cuatro se interrumpió por coste y no se usa. [five.py](../../experiments/778/five.py) es el ensayo anterior de asignación de parejas en cinco vértices, con índices exteriores de cero a cuatro. El texto no depende de exhaustividad de esos programas.

    python3 -I -B experiments/778/cuarta.py 1 1
    python3 -I -B experiments/778/cuarta.py 1 2
    python3 -I -B experiments/778/five.py
