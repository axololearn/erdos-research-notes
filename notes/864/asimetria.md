# Recortes asimétricos y centros semienteros

Extensión del [argumento de acarreos](acarreos.md) del 29 de diciembre de 2026 UTC. Depende en particular de la mezcla (III). La [lectura adversarial independiente por otra IA](../review-864-3.md) propuso explicitar el dominio de T. La condición ya está incluida. Sin revisión humana ni formal.

## Enunciado

Se mantienen p, ℓ, Q, h, K, G, φ, M y Pᵢ de la nota de acarreos, en particular ℓ=o(p^(1/12)) y n=o(h). Sea s entero y escribamos (s₀,s₁,s₂)=φ⁻¹(s mod M). Los índices ocupados A deben cumplir A∩(s₀−A)=∅. Se toma un intervalo J de longitud λM, con λ acotada superiormente y alejada de cero. Sea T⊆J∩ℤ. Para cada x en T exigimos que x o s−x represente módulo M un valor φ(Pᵢ(u)) para i en A. La elección es libre para cada punto y para cada signo, con sólo una restricción global. Ninguna suma entera distinta de s puede repetirse en T, contando pares no ordenados y diagonales.

Entonces |T|≤(2/√3+o(1))√(λM). Esto admite elecciones no simétricas y s impar. Si s/2 queda fuera del intervalo, T es de Sidon y vale la cota más fuerte de Erdős–Turán. En adelante se supone s/2 en J.

## Dos signos en una misma posición

Denotemos y=(x−s/2)/M para cada representante base x, es decir, aquel con x≡φ(Pᵢ(u)) mod M. Ahora los ángulos base son θᵢ(u)−s/(2M). A cada y le corresponden dos posibles puntos de T, con desplazamientos +y y −y respecto del centro después de normalizar. Los dos sistemas de índices de las cuádruplas prohibidas son

    i+j+k = m+s₀,      i+j+k = 2s₀−m.

En el primero exigimos y₁+y₂+y₃−y₄=0 y en el segundo y₁+y₂+y₃+y₄=0. Por reducción modular se tiene uvw=s₁t en el primero y uvwt=s₁² en el segundo. El término R en (II) se modifica sumando s₂ o 2s₂. La constante multiplicativa en el producto no modifica la mezcla (III). En la fracción lineal se incorpora al coeficiente de ab, y en el modelo cuadrático se sustituye el producto cd por κb^ε/a con κ fijo no nulo. Equivalentemente, se reescala uno de los cuatro parámetros por un elemento de Q para recuperar (II) y se modifica su pendiente. Los ángulos reescalados tienen las mismas propiedades de carácter multiplicativo y fase aditiva no constante.

Sea σ=(1,1,1,−1) o (1,1,1,1) respectivamente. Una igualdad precisa Σσⱼyⱼ=0 queda prohibida si se pueden elegir signos disponibles τⱼ de los puntos de T de modo que dos productos σⱼτⱼ sean +1 y dos sean −1. En efecto, forman los dos lados de una igualdad de sumas. Los dos pares no pueden ser idénticos como multiconjuntos, pues su cancelación exigiría dividir los cuatro valores σⱼyⱼ en dos parejas de suma cero. Al menos una pareja tendría dos σ iguales a +1, lo que exigiría dos índices de A que sumaran s₀. El mismo argumento impide que el valor común de las sumas sea s, que también requeriría una división en dos parejas de suma cero.

## Parte común a la izquierda y a la derecha

En las unidades anteriores el intervalo J se escribe [−L,R], tomando por origen s/2. Sean t=min(L,R) y u=max(L,R). Primero analizamos los candidatos y de [−t,t]. A su tamaño total por rama, (2t+o(1))h, aplicamos los pesos siguientes.

- Si se han elegido ambos signos, la omisión pesa cero.
- Si sólo se ha elegido uno, pesa 1/2.
- Si falta la posición por completo, pesa uno.

En una cuádrupla (V), si ninguna posición está ausente y como máximo dos posiciones tienen signo forzado, se completan los signos libres hasta tener dos productos de cada signo. Es imposible por lo anterior. Por tanto o hay una omisión completa, o hay al menos tres signos forzados.

Para X,Y las dos sumas de pesos de omisión por pareja, continúa siendo cierto XY≤(4/3)(X+Y−1). En la malla {0,1/2,1,3/2,2} los únicos casos que fallan son X+Y<1 o X=Y=1/2. El primer caso es imposible, y el segundo requeriría exactamente dos signos forzados sin omisión completa.

La estimación de mezcla funciona para estos pesos por linealidad. Los déficits dᵢ de la nota de acarreos pasan a ser las medias de los pesos de omisión. En todas las sumas se puede usar el tamaño exacto de candidatos como denominador, pues para longitudes acotadas inferiormente difiere del nominal en un factor 1+o(1) uniforme. Así S=Σ(1−dᵢ)≤n/3+o(n) y el número de puntos de T en la zona central es como máximo

    2(2t)h(n/3+o(n)).

## Cola de un solo lado

Usamos los candidatos y con t<|y|≤u. Cada uno tiene un único signo físico posible, el que sitúa el punto en el lado más largo de J. Se cuenta como omisión entera la ausencia de ese punto. En (V), al imponer que la suma firmada de cada pareja tenga valor absoluto menor que δ, las dos contribuciones de cada pareja necesariamente tienen signos opuestos si ambas magnitudes son mayores que δ. Por tanto, cuando las cuatro posiciones están presentes, en cada pareja uno de los productos σⱼτⱼ es positivo y el otro negativo. De nuevo la igualdad entera es imposible.

Para la cuenta se descartan las magnitudes menores o iguales que δ, incluso si t=0. Se excluye además una banda de anchura δ junto a los extremos de cada uno de los dos intervalos al establecer la cota inferior de (V). Esto cambia el número de candidatos de cada rama en O(δh)+o(h). La condición de interior sigue siendo suficiente para que los otros dos representantes existan porque el dominio es simétrico. El paso al límite de la nota de acarreos da S≤n/3+o(n) para este nuevo dominio. Cada candidato contribuye ahora como mucho un solo punto. Por tanto la cola contiene a lo sumo

    2(u−t)h(n/3+o(n))

puntos. Si alguno de los dos dominios tiene longitud tendente a cero su contribución es o(nh) por equidistribución, sin aplicar la mezcla. Basta pasar a subsucesiones en que existan límites de L y R.

## Recuento final

Sumando y usando L+R=λ se obtiene |T|≤2λh(n/3+o(n)). Por otro lado, si se separan los puntos de T según su signo de elección τ, cada mitad por sí sola es de Sidon. Una suma s dentro de la misma mitad violaría A∩(s₀−A)=∅. En cada mitad, dos representantes base con el mismo valor αᵢu dan una diferencia de clase fija módulo M una vez fijadas las dos ramas. Entre O(1) representantes enteros de esa diferencia, cada no nulo aparece en un solo par ordenado de esa mitad. Se deducen las dos cotas sobre multiplicidades de [la nota anterior](acarreos.md), aplicadas a cada mitad por separado. Si n=O(ℓ), dan |T|≤2h(ℓ+o(n)). Al combinar ambas cotas queda

    |T|² ≤ 4λh² nℓ/3 + o(λM) ≤ 4λM/3 + o(λM).

Si n/ℓ→∞, la segunda desigualdad de multiplicidades para cada mitad da directamente |T|=o(√M), pues n=o(h). El razonamiento no impone una simetría real a los puntos retenidos. Sí exige que los candidatos estén contenidos en la familia de ramas indicada.
