# Fibras exponenciales en intervalos, permitiendo acarreos

Borrador del 29 de diciembre de 2026 UTC sobre el [problema 864](https://erdosproblemaday.com/problem/864). Amplía la [nota sobre grupos](fibras.md) bajo una condición más estricta sobre ℓ. Una [revisión por otra IA](../review-864-2.md) no encontró un fallo del enunciado (I) y pidió precisar la referencia para curvas. La ampliación bibliográfica posterior no tiene revisión humana ni formal.

## Resultado y alcance

Sean p un primo que tiende a infinito, ℓ un divisor de p−1 con ℓ=o(p^(1/12)), Q el subgrupo de Fₚ* de índice ℓ, h=(p−1)/ℓ y K un grupo abeliano de orden n=o(h). Suponemos que G=K × Q × Fₚ es cíclico de orden M=nhp y fijamos un isomorfismo φ de G a ℤ/M. La segunda coordenada se escribe multiplicativamente. Tomamos índices A⊂K con A∩(−A) vacío y para cada i de A una sola rama

    Pᵢ(u)=(i,u,αᵢu+βᵢ),      u∈Q,   αᵢ≠0.

Las pendientes y ordenadas pueden variar con p y repetirse. En un intervalo centrado de longitud λM, con λ acotado superiormente y alejado de cero, sean Cᵢ todos los enteros que reducen módulo M a la imagen por φ de la rama i. Elegimos subconjuntos arbitrarios Bᵢ de Cᵢ. Si B es su unión y T=B∪(−B) tiene sumas enteras no ordenadas únicas salvo en cero, entonces

    |T| ≤ (2/√3 + o(1)) √(λM).                               (I)

Se admiten colisiones módulo M. La longitud λM puede ser inferior o superior a un periodo. No se pretende que todo conjunto admisible admita esta presentación. Tampoco se necesita que B tenga sólo números positivos.

## Notación

Trabajamos en I=[−λ/2,λ/2] después de dividir por M. Se escribe θᵢ(u) para el ángulo φ(Pᵢ(u))/M en ℝ/ℤ. Por ortogonalidad de caracteres y la estimación de Gauss, cada rama se equidistribuye en el círculo, uniformemente en i. En efecto, para todo entero fijo m≠0 y p>|m|,

    exp(2πim θᵢ(u)) = constante · χ(u) exp(2πi c m αᵢ u /p),

con χ un carácter de Q y c≠0 en Fₚ, por la inyectividad de φ sobre el factor Fₚ. Extendemos χ a Fₚ* y usamos la media de los ℓ caracteres triviales en Q como indicador de Q. El valor absoluto de la suma es ≤√p. Por aproximación trigonométrica para intervalos, o por el criterio de Weyl, resulta |Cᵢ|=(λ+o(1))h y lo mismo para todo subintervalo fijo de I con su propia longitud. La uniformidad en los extremos se obtiene por una malla finita de paso arbitrario y por monotonía.

Sean r=|A|, xᵢ=|Bᵢ|/(λh), dᵢ=1−xᵢ, S=Σxᵢ, D=r−S y e=min dᵢ. Los errores o(1) son uniformes en los índices. Se puede quitar de cada Bᵢ cualquier excedente sobre ⌊λh⌋ a coste o(nh) total y suponer dᵢ≥0. Esta simplificación sólo se usa cuando n=O(ℓ), caso en que el coste es o(√M). El caso r=0 es inmediato.

## Mezcla de dos posiciones con peso arbitrario

Consideremos una relación de índices i+j+k=εm, con ε=1 ó −1, e incluso índices repetidos. Los parámetros de la colisión modular satisfacen

    u v w = t^ε,   αᵢ u + αⱼ v + αₖ w − εαₘ t = R,         (II)

con R=εβₘ−βᵢ−βⱼ−βₖ. Todas las coordenadas están en Q. Sean a,b dos posiciones cualesquiera y c una de las otras dos elegida como se indicará. Para cualesquiera pesos F,H de módulo ≤1 sobre las dos primeras y cualquier entero fijo j₀ se tiene

    Σ_(II) F(a)H(b) exp(2πi j₀ θ(c))
        = 1_{j₀=0} (Σ_Q F)(Σ_Q H)/ℓ + O(p^(7/4)).           (III)

El ángulo es el de la rama de c. Si se necesita la otra posición como c basta usar la relación angular lineal, que permite sustituir el ángulo de la cuarta por una combinación de los otros tres, y absorber los factores de a,b en los pesos. La constante es uniforme para p>|j₀|.

### Herramienta para las sumas completas

Usamos la cota de Weil para una suma sobre una curva lisa de género acotado, de un carácter multiplicativo de una función racional g por un carácter aditivo de una función racional f. Si el número de ceros y polos de g y los grados de los polos de f están acotados, la cota es O(√p) en los dos casos que necesitamos.

- Hay un polo simple de la fase aditiva, que por ello no es de la forma z^p−z más una constante sobre el cierre algebraico.
- La fase aditiva es cero y g no es una potencia del orden del carácter multiplicativo sobre el cuerpo de funciones geométrico.

La constante es independiente del orden del carácter multiplicativo. Sobre el abierto que quita ceros, polos y puntos omitidos, el producto de los haces de Kummer y Artin–Schreier tiene rango uno y peso cero. El primero es moderadamente ramificado. Un polo simple de la fase aditiva produce ramificación salvaje que el primero no cancela. En el otro caso, la condición de potencia garantiza que el haz no es geométricamente trivial. Se anulan los grupos de cohomología de soporte compacto en grados cero y dos para este abierto afín conexo. La fórmula de Grothendieck–Ogg–Shafarevich acota la dimensión en grado uno por 2g₀−2 más el número de puntos quitados y la suma de conductores de Swan, para género g₀. Esta suma está acotada por el grado del divisor de polos de f. La fórmula de trazas y la cota de pesos de Deligne dan la estimación. Sólo se requieren funciones y curvas de grado acotado. 

### Referencias y forma precisa de la estimación

La primera versión enlazaba las [notas de Michel, teorema 4.2](https://swc-math.github.io/aws/2016/2016MichelNotes.pdf#page=10). Allí se escribe la fórmula para la recta proyectiva. Para evitar extender esa referencia más allá de su enunciado, usamos la siguiente deducción en curvas de cualquier género.

1. Sean Y una curva proyectiva lisa geométricamente conexa sobre Fₚ, U un abierto afín no vacío de Y y t el número de puntos geométricos omitidos. En [Fouvry, Kowalski y Michel, Counting sheaves using spherical codes, lema 3.3 y observación 3.4](https://arxiv.org/pdf/1210.0851#page=8), la dimensión en grado uno con soporte compacto de la correlación de dos haces lisos geométricamente irreducibles de rango uno es a lo sumo 2C+t, donde C es el mayor de sus conductores analíticos. El resultado admite puntos omitidos en los que los haces no se ramifican. Puede tomarse como curva base afín X el propio U.
2. Tomamos como segundo haz el constante y como primero el producto de Kummer de g y Artin–Schreier de f antes descrito. El conductor es a lo sumo género(Y)+1+t+grado del divisor polar de f. El factor de Kummer es de orden primo a p. En un parámetro local, la ramificación de Artin–Schreier sólo depende de la parte polar módulo h^p−h y su conductor de Swan está acotado por el orden del polo. Es el cálculo local de [la sección 4, ejemplo 1](https://arxiv.org/pdf/1210.0851#page=12), aplicable en cualquier punto geométrico liso porque el cuerpo local completado sobre el cierre algebraico es el de series de Laurent en un parámetro.
3. En la [demostración del lema 3.5, página 9](https://arxiv.org/pdf/1210.0851#page=9) la fórmula de trazas y la cota de pesos dan directamente, cuando los dos haces no son geométricamente isomorfos, valor absoluto de la suma ≤(2C+t)√p. Se usa la demostración hasta la cota por la dimensión del grupo de cohomología, sin sustituir t por C al final. Esa última sustitución requiere la condición adicional de primitividad del enunciado de 3.5. Así la cota usada aquí contempla todos los puntos retirados, aun los no ramificados.
4. [Mak y Zaharescu, ecuación (3.1) en la prueba del lema 3.1](https://arxiv.org/pdf/1309.1726#page=7), también remiten al trabajo de Perel’muter para sumas completas. No usamos el factor numérico de esa ecuación ni el lema sobre sumas incompletas. La fase lineal en las coordenadas ambientes no impide aplicar la estimación completa cuando su restricción a la curva tiene un polo simple.

### Reducción a correlaciones

En los dos casos siguientes, dados a,b∈Q, basta imponer c∈Q porque la cuarta coordenada se obtiene por productos y cocientes. Expandimos este indicador y el carácter angular como antes. Basta tratar núcleos

    L(a,b)=Σ_c χ(c) exp(2πi z c/p),

donde se suman ahora las raíces válidas en Fₚ* y χ es un carácter de Fₚ*. Si j₀≠0 entonces z≠0. Si j₀=0 sólo uno de los ℓ caracteres de la expansión es trivial. A su núcleo se le resta 1 para contabilizar el término principal. Se llama L₀ al núcleo después de esa corrección cuando haga falta.

Probaremos que, salvo O(p) pares (a,a′) de Fₚ* × Fₚ*,

    Σ_{b∈Fₚ*} L₀(a,b) conjugado(L₀(a′,b)) = O(√p).         (IV)

Primero se anulan las O(1) filas degeneradas indicadas abajo. Su coste total en (III) es O(p), y también podemos descartar O(1) entradas acotadas en cada fila. Con |L₀|≤3, Cauchy en b, extendiendo la suma de cuadrados a todos los b∈Fₚ*, da

    |Σ_{a,b∈Q} F(a)H(b)L₀(a,b)|²
        ≤ p Σ_{a,a′∈Q} |Σ_{b∈Fₚ*} L₀(a,b) conjugado(L₀(a′,b))|
        = O(p^(7/2)).

La media de los ℓ caracteres conserva esta cota después de extraer la raíz.

### Caso fraccionario lineal

Si ε=1 y a,b son dos de las tres posiciones del primer miembro de la ecuación de producto, elegimos c como la restante de esas tres. Para coeficientes no nulos A₀,B₀,C₀,D₀ se obtiene

    c = (R−A₀a−B₀b)/(C₀ + D₀ab) = Lₐ(b).

Salvo O(1) filas es una transformación fraccionaria lineal con cero y polo simples. Las filas degeneradas contribuyen O(p), pues puede haber a lo sumo un b con todas las c y una c por cada otro b. El núcleo con carácter trivial y z=0, una vez restado 1, se anula salvo O(1) entradas por fila.

Para a≠a′ los polos son distintos, y fuera de O(p) pares los dos ceros y los dos polos son disjuntos, ya que tanto el cero como el polo dependen inyectivamente de a. Si z≠0, la fase z(Lₐ−Lₐ′) tiene polo simple. Si z=0 y χ no es trivial, la función Lₐ/Lₐ′ tiene un cero simple. La estimación completa en la recta proyectiva prueba (IV).

### Caso cuadrático

Cuando ε=1 fijamos a de las tres primeras posiciones y b=t. Cuando ε=−1 tomamos a,b cualesquiera. En ambos casos las dos posiciones restantes cumplen

    C₀ c + D₀ d = L = R−A₀a−B₀b,     c d = b^ε/a,

con coeficientes no nulos. El discriminante es

    Δₐ(b) = L² − 4C₀D₀ b^ε/a.

Salvo O(1) valores de a, los ceros finitos no nulos del discriminante son simples y en número dos si ε=1 o tres si ε=−1. En el primer caso excluimos R−A₀a=0 y la anulación del discriminante de la cuadrática en b, que exige B₀(R−A₀a)+C₀D₀/a=0. En el otro, la cúbica bL²−4C₀D₀/a sólo puede tener raíz doble en b=(R−A₀a)/(3B₀), condición de grado a lo sumo cuatro tras quitar denominadores, con coeficiente líder no nulo.

Además, salvo O(p) pares de filas, los dos conjuntos de ceros finitos no nulos son disjuntos. Fijado b≠0, la condición Δₐ′(b)=0 da una cúbica no nula en a′. Así Δₐ y Δₐ′ son independientes módulo cuadrados en el cuerpo de funciones geométrico de b. Para el núcleo corregido con z=0 y χ trivial basta aplicar Weil al carácter cuadrático de ΔₐΔₐ′ porque el número de raíces menos uno es el carácter cuadrático de Δₐ.

Para los demás núcleos pasamos a la normalización de la curva con cuerpo de funciones

    Fₚ(b)(√Δₐ, √Δₐ′).

Es geométricamente irreducible por la independencia anterior. Es de grado cuatro sobre la recta y género acotado, por Riemann–Hurwitz y el número acotado de puntos de ramificación, todos moderados. Fuera de esos puntos, cero e infinito, los puntos racionales parametrizan exactamente los pares de raíces c,c′ sumados en (IV). Hay que estimar el carácter de c/c′ con fase aditiva z(c−c′).

En b=∞ las dos cubiertas se descomponen geométricamente sin ramificación, pues Δₐ tiene término principal B₀² b². En cada una, una raíz tiene un polo simple y la otra es una unidad si ε=1 o tiene un cero de orden dos si ε=−1, por la relación de producto. Podemos elegir un punto con c grande y c′ pequeña. Entonces c−c′ tiene un polo simple. El cociente c/c′ tiene polo de orden uno o tres respectivamente. No aparecen grados grandes en las funciones, ya que c,c′ satisfacen las cuadráticas anteriores con coeficientes de grado acotado.

Sólo queda excluir que c/c′ sea un cubo geométrico en el caso ε=−1 y χ de orden tres. La norma al cuerpo de la primera cubierta es una constante por b c², ya que el producto de las dos raíces c′ es D₀/(C₀a′b). Esto es también una constante por c/d. La primera cubierta tiene modelo

    C₀c + D₀d + B₀/(a c d) = R−A₀a,

una cúbica lisa para los a no excluidos. Como en la [prueba modular](fibras.md), el divisor de c/d es tres veces la diferencia de dos puntos distintos de la cúbica y la diferencia no es principal en género uno. Si c/c′ fuera cubo, su norma sería cubo, contradicción. Esto termina (IV) y (III).

## Traslado de la mezcla a igualdades enteras

Las posiciones en (II) tienen signos σ=(1,1,1,−ε) en la suma angular. Particionemos las cuatro posiciones en dos parejas. Fijemos 0<δ<min(1/4,λ/4). Entre las soluciones de (II) retenemos las elecciones de representantes enteros divididos por M en I que cumplen

    Σ σⱼ yⱼ = 0,       |Σ_{primera pareja} σⱼ yⱼ| < δ.      (V)

La segunda pareja cumple la misma desigualdad. Para contar estas soluciones, sean a,b dos posiciones de parejas distintas, c la compañera de a y d la de b. Pesemos las dos posiciones a,b por indicadores arbitrarios de subconjuntos de sus candidatos, de tamaños U,V respectivamente. Si yₐ e y_b distan más de δ de los extremos, basta exigir que el ángulo de c esté a menos de δ en el círculo de −σₐσ_c yₐ. Queda determinado un único representante y_c, y la igualdad exacta determina un representante y_d en I porque y_b es interior. Para yₐ o y_b en las franjas del borde la condición circular sigue siendo necesaria y produce a lo sumo una opción.

Aproximamos el indicador del arco de longitud 2δ por polinomios trigonométricos superiores e inferiores con integrales tan próximas a 2δ como queramos. En cada término de frecuencia j₀, el factor dependiente de yₐ se absorbe en su peso. Si un residuo admite varios representantes, se suman sus pesos, acotados por una constante dependiente de la cota para λ. Se aplica (III). El error por frecuencia, O(p^(7/4)), es o(h²/ℓ) por ℓ=o(p^(1/12)). Por equidistribución de cada rama, en el borde se pierden como máximo (2δ+o(1))h candidatos por posición. Por tanto el número pesado de soluciones de (V) es

    (2δ/ℓ) [ UV + O(δh²) + o_δ(h²) ].

Primero se deja crecer p con δ fijo y después se hace tender δ a cero. En particular el total es asintótico en este doble límite a 2δ λ²h²/ℓ. Escogiendo una solución uniforme de (V), cada pareja cruzada de posiciones tiene probabilidad conjunta de omisión dᵢdⱼ+o(1), y cada posición tiene probabilidad de omisión dᵢ+o(1). La afirmación quiere decir que los errores pueden hacerse arbitrariamente pequeños uniformemente en las ramas y recortes eligiendo primero δ y luego p.

## Cobertura ponderada y cota principal

Toda solución de (V) debe contener alguna posición omitida. De lo contrario habría dos pares distintos de suma entera igual y no nula por A∩(−A)=∅, como en la prueba modular. Si X e Y son los números de omisiones en cada pareja, se cumple

    XY ≤ (4/3)(X+Y−1),

por inspección de X,Y en {0,1,2} con X+Y≥1. Tomando esperanzas y promediando las tres particiones, cada pareja de posiciones es cruzada dos veces. Con s la suma de los cuatro déficits, obtenemos

    Σ_{i<j} dᵢdⱼ ≤ 2(s−1) + o(1),

donde i,j enumeran posiciones incluso si sus ramas coinciden. Si e≥1/3, S≤2r/3≤n/3 de inmediato. Si 0≤e<1/3, el lado izquierdo es ≥3es−6e² por expansión alrededor de e. Así

    s ≥ (2−6e²)/(2−3e) − o(1) ≥ 1+e−o(1),

pues e−3e²≥0. Tomando un ancla a de déficit e, contamos los m≥3r−n solapamientos b+2a=±c como en la nota modular. Se cumple m≤r y cada índice interviene como b,c en total a lo sumo tres veces. Los 3r−2m huecos de incidencia pesan al menos e cada uno. Por tanto

    3D ≥ m(1−e) + (3r−2m)e − o(n) ≥ 3r−n−o(n),

lo que da S≤n/3+o(n).

Por otro lado, si coinciden dos valores αᵢu=αⱼv, la diferencia de los representantes enteros de esas ramas pertenece a una clase fija módulo M, por lo que hay O(1) valores posibles. Cada diferencia no nula en B se representa una sola vez porque B es de Sidon. También dentro de una sola rama dos representantes distintos de un mismo residuo difieren en un múltiplo no nulo de M. Sumando sobre los pares de ramas, la suma de las multiplicidades de los valores αᵢu es λhS y la suma de sus cuadrados es a lo sumo λhS+O(r²). En particular

    λhS ≤ p−1 + O(r²),      (λhS)² ≤ (p−1)(λhS+O(r²)).

En la primera cota usamos que la multiplicidad total menos el soporte está acotada por el número de coincidencias ordenadas. Para n=O(ℓ) se obtiene S≤ℓ/λ+o(n). Combinando con S≤n/3+o(n), resulta λS²≤nℓ/3+o(nℓ), que equivale a (I) por h=(p−1)/ℓ. Para n/ℓ→∞ se usa directamente la segunda cota y n=o(h), como en la última sección de la nota modular, sin recortar ramas. En efecto λS²/(nℓ)≤S/n+o(1), y S=O(n) obliga primero S=O(√(nℓ)) y luego S/n→0. Esto cubre todas las subsucesiones.
