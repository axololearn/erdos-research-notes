# Las diferencias de una familia próxima a la cota superior tendrían que repetirse al reducir módulo el radio

29 de diciembre de 2026 UTC. Segundo bloque de [Erdős 864](https://erdosproblemaday.com/problem/864). La [revisión independiente por otra IA](../review-864-8.md) no encontró un fallo en el argumento y sí una limitación del programa, corregida al final. Sin revisión humana ni formal. No se presupone una ampliación de Sidon ni una parametrización algebraica. Se obtiene una condición necesaria en el extremo superior conocido, no el coeficiente conjeturado.

## Enunciado finito

Sea B un conjunto no vacío de k magnitudes en (0,M] con M entero positivo. Todas son enteras o todas pertenecen a 1/2+ℤ. Supongamos que B es de Sidon y que x+y+z=c carece de soluciones en B, contando repeticiones. Para h no nulo en ℤ/M escribamos

    r(h) = número de pares (c,z) de B² con c−z≡h mod M.

Este número es 0,1 o 2. Denotemos por H el número de residuos no nulos que faltan y por R el de los que tienen dos representaciones. Se cumple

    H = M−1−k(k−1)+R.

Pongamos u_x=x/M, A=3/2−(2/k) Σ_{y∈B} max(u_y,1/2) y E={x∈B : −x≡y mod M para algún y en B}. Se tiene A≤1/2 y |E|≤3, pues las sumas M y 2M sólo pueden dar una pareja cada una, y la segunda sólo puede ser M+M. Para 0<A≤1/2 se cumple

    k Σ_{x∈B∖E} (A−u_x)₊/(3/2−u_x) ≤ 2H + [(1/2+A)/(3/2−A)] R.    (1)

Si A≤0 el lado izquierdo se anula y usaremos la cota trivial.

## Matriz de una posición fija

Para x en B fuera de E, sea P_x la matriz indexada en B×B que vale uno en (y,z) si existe c en B con

    x+y+z ≡ c   mod M.

La matriz es simétrica. Como B está en una única ventana (0,M], c es único. La suma de su fila y es g_y=r(x+y mod M). No aparece el residuo cero por la definición de E. Si no hay colisiones de diferencias modulares la matriz describe una involución parcial, incluyendo sus posibles puntos fijos. En el caso general admite también filas de grado dos.

Por positividad, la longitud de la ventana y la hipótesis de tres sumandos, en cada entrada uno se cumple

    u_x+u_y+u_z = 1+u_c+j,        j en {0,1}.

El salto de una unidad es obligatorio porque no puede haber igualdad sin vuelta. Sea m_x=Σ_y g_y el número de entradas uno de P_x. Para c fijo hay a lo sumo dos términos de j=0, pues y+z=c+M−x es una suma entera con una sola representación no ordenada. Los términos con j=1 tienen u_c+j≥1. Por tanto

    Σ_{(y,z): P_x(y,z)=1} (u_c+j)
        ≥ m_x/2 − 2 Σ_c (1/2−u_c)₊.

La simetría de la matriz identifica la suma de la izquierda con (u_x−1)m_x+2Σ_y g_y u_y. Al reordenar y usar la definición de A se obtiene

    k(A−u_x) ≤ Σ_y (1−g_y)(3/2−u_x−2u_y).                     (2)

Esta cuenta admite y=z y repeticiones de la posición x.

## Pérdidas y ganancias por residuo

Tomamos sólo las anclas x con u_x<A y dividimos (2) por 3/2−u_x.

- Una fila de grado cero contribuye como máximo uno. Si u_x+u_y≥1 su contribución es no positiva porque 3/2−u_x−2u_y≤u_x−1/2≤0. Para un residuo que falta sólo se cobra, pues, la suma x+y=h en el primer periodo, con a lo sumo dos órdenes.
- Una fila de grado dos exige u_x+u_y>1. En efecto, si x+y=h<M, las dos diferencias modulares aportarían una realización entera c−z=h y otra c−z=h−M. La primera viola la hipótesis. Cuando x+y=M+h, al menos uno de los dos sumandos supera M/2. Por ello sólo uno de los dos órdenes de esa suma puede tener u_x<A. Su contribución normalizada no supera (1/2+A)/(3/2−A) porque u_y≤1.
- Una fila de grado uno no aporta nada.

La suma de estos tres casos da (1). No se usa que las permutaciones estén mezcladas ni que sean independientes.

## Consecuencias asintóticas

Cuando M tiende a infinito y k²/M→t>0, la cota ordinaria de Sidon da t≤1. El perfil límite en [0,1] de la probabilidad k⁻¹Σ_x δ_{u_x}, tras pasar a una subsucesión, tiene densidad f con ∫f=1 y ∫f²≤1/t. Para verlo, en la retícula de B se cuentan las marcas en ventanas de h posiciones consecutivas con √M=o(h) y h=o(M). La suma de los cuadrados de los recuentos es ≤kh+h(h−1) por unicidad de diferencias. Extender cada recuento a una celda de longitud 1/M y multiplicarlo por M/(kh) produce funciones de masa uno, norma cuadrática al cuadrado ≤M(kh+h(h−1))/(kh)² y el mismo límite débil que las marcas. La compacidad débil en L² da la afirmación.

**En el límite t=1 hay al menos (1/120−o(1))M residuos con repetición.** Aquí f=1, A→1/4 y el coeficiente de R en (1) tiende a 3/5. Los tres posibles elementos de E cuestan O(k) en el lado izquierdo. Como H=R+o(M), obtenemos

    liminf R/M ≥ (5/13) ∫₀^(1/4) (1/4−u)/(3/2−u) du > 1/120.

La desigualdad estricta ya resulta de sustituir el recíproco por 2/3+4u/9.

**Si t≥0.994, entonces liminf R/M ≥ 1/2500.** En efecto, ||f−1||₂≤√(1/t−1)<0.078. La varianza de max(u,1/2) bajo la medida uniforme es 5/192, y su media 5/8. Por Cauchy, el límite de A es al menos 1/4−√(5/48)·0.078>0.224. Escribiendo a=0.224, el límite inferior del lado izquierdo de (1) dividido por M es al menos

    (2·0.994/3) [a²/2 − 0.078 √(a³/3)] > 0.0132.

El lado derecho dividido por M es a lo sumo 2(1−t)+3R/M+o(1), y 2(1−t)≤0.012. Esta cuenta se aplica a cualquier subsucesión que realice el límite inferior. En particular, si R=o(M), el cociente k²/M tiene límite superior estrictamente menor que 0.994.

## Aplicación a conjuntos sin simetría impuesta

Sea T⊂[1,N] admisible con |T|∼√(2N). Para N grande no puede ser de Sidon ordinario. Sea c la suma repetida, C=T∩(c−T) el núcleo y U=T∖C. Las diferencias no nulas de T tienen a lo sumo dos representaciones, y en caso de duplicidad todos sus términos pertenecen a C, por reflexión. Para las ventanas de h posiciones de la sección anterior escribamos n_j, b_j y a_j para los recuentos en T, C y U respectivamente. Entonces

    (1/2)Σ_j(n_j²+a_j²) ≤ Σ_j(n_j²−b_j²/2) ≤ h|T|+h(h−1).

La primera desigualdad usa n_j=b_j+a_j. Para la segunda cada par de posiciones distintas de la ventana aporta a lo sumo uno después de restar la mitad de las representaciones internas en C. Por Cauchy y h=o(N), √N=o(h), esto implica |T|²+|U|²≤2N+o(N). Así |U|=o(√N). La misma estimación para C en su propio intervalo da diámetro (1−o(1))N.

Tomemos B como las desviaciones positivas x−c/2 de los elementos del núcleo. Una posible marca central se omite. B es de Sidon y evita x+y+z=w, pues una solución daría una igualdad no excepcional de sumas en el núcleo. Se tiene |B|²∼N/2 y B⊂(0,N/2]. Para **cualquier** entero M≥max B con M∼N/2 se aplica el primer resultado. Incluso al retirar o(√N) magnitudes permanece la misma conclusión, ya que la densidad y las dos condiciones se conservan. Para max B≤M≤1.005·N/2, se tiene asintóticamente |B|²/M≥1/1.005>0.994 y se aplica también la segunda cota, por subsucesiones.

En particular una hipotética familia en la cota superior no puede proceder de magnitudes que admitan, después de una pérdida despreciable, una reducción de Sidon modular al tamaño de su radio. No se ha descartado una frecuencia positiva de diferencias duplicadas para todos los módulos de ese rango.

## Comprobación finita

El [programa](../../experiments/864/involuciones.py) trabaja con magnitudes dobles enteras de una sola paridad. Verifica (2), la simetría de P_x, las multiplicidades y la desigualdad (1) con fracciones exactas. Recorre todos los B no vacíos en ambas retículas para M en 6,10,14,18,22,26. No se usan las aproximaciones asintóticas para aceptar ninguna instancia. La primera versión sólo comprobaba (2) si la contribución en (1) era positiva, aunque contase todas las anclas fuera de E. Tras la observación 6 de la revisión, el programa comprueba (2) en todas ellas y sólo aplica el filtro positivo al sumar en (1). Para M=26 se verifican así las 87531 anclas contabilizadas.
