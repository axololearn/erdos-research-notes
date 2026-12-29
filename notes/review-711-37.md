# Lectura adversarial de la sorpresa del multiplicador y de la etiqueta

29 de diciembre de 2026 UTC. Revisión de [coste-etiqueta](711/coste-etiqueta.md), utilizando el teorema de [desfase](711/desfase.md#1-tablas-de-pendientes-distintas). No encuentro un defecto invalidante. Al final propongo un refuerzo.

1. **Dominio de las posiciones.** El teorema empleado usa ordenadas enteras y el nuevo enunciado sólo especifica pendientes, orígenes de etiquetas y multiplicadores enteros. Si las posiciones ya son enteras por convención, conviene decirlo. También vale con inicios reales. Numerar sus partes fraccionarias distintas mediante enteros entre cero y $M-1$, y recodificar $x$ por $M\lfloor x\rfloor$ más la etiqueta de su parte fraccionaria. Es inyectivo, de diámetro aún polinómico y transforma las pendientes p en Mp. Las sorpresas condicionales quedan invariantes.

2. **Selección del valor observado.** Si la cota inferior del fallo es fija, algún q la conserva por la ley de probabilidad total. Condicionar a q deja incidencias uniformes en $M_q L$ parejas. La sorpresa de q no puede ser grande en una incidencia que viola (1). El extractor de subsucesiones sólo necesita $0\le\theta_L<(C_m-\epsilon)/5$. Si el extremo superior no es positivo no hay fallo. La condición estricta al filtrar las etiquetas captura todos los fallos inclusive si el umbral posterior tiende a uno.

3. **Tablas.** La transformación de B a tiempo crece en una unidad incluso si q es negativo. Para q fijo, una pareja de posición y etiqueta determina residuo y bloque de manera única, con independencia del tamaño de q y del origen. Tras el traslado, todas las marcas tienen ordenadas en la ventana y pendientes distintas. Cada trayectoria con una fracción fija de aciertos conserva al menos la mitad en su mejor bloque. Para el promedio sólo cuentan tablas con filas. Los exponentes de J y V están acotados por los totales y el número mínimo de marcas de cada trayectoria.

4. **Constantes.** Recalculé $c=0.4030317167626848\ldots$, $C_3/5=0.4387873132949261\ldots$, $C_3/(8+c)=0.2610886927985864\ldots$. La segunda función domina desde $a=(4-c)/(1+2c)=1.9916068375\ldots$. Puede evaluarse en $m-\theta$ aunque la tabla elegida tenga a menor por monotonía del máximo. El coste de $\theta$ es $8+c-(3+c)=5$. En (3) basta elegir $\epsilon+(13+c)\xi$ menor que el margen estricto. La última conclusión sobre el número de multiplicadores requiere frecuencia de aciertos acotada inferiormente a lo largo de la sucesión considerada.

## Refuerzo con sorpresa conjunta

Poner $f(a)=\max\{0,(a-1)/3,((3+c)a-4)/(8+c)\}$. La misma prueba permite concluir que, para cada $\epsilon>0$ fijo, con probabilidad $1-o(1)$,
$$
    \frac{I(Q,B\mid X)}{\log L}\ge
          1-f\left(m-\frac{I(Q)}{\log L}\right)-\epsilon.                \tag{A}
$$
Aquí la sorpresa conjunta es $I(Q\mid X)+I(B\mid X,Q)$. Ambas sorpresas normalizadas que aparecen en (A) están en $[0,m+1+o(1)]$ por el número de incidencias. Si hubiera una proporción positiva de fallos, dividir sus dos rangos en intervalos de longitud $\delta<\epsilon/3$. Retener una celda con proporción positiva fija y fijar por subsucesión sus límites. Sean $\theta$ el extremo inferior para el multiplicador y $\lambda$ el superior para la sorpresa conjunta. Como f es creciente y de Lipschitz uno, $\lambda<1-f(m-\theta)$.

Para cada x guardar las parejas $(q,b)$ de probabilidad condicional al menos $L^{-\lambda}$ y con sorpresa del multiplicador en el intervalo elegido. Hay a lo sumo $L^\lambda$ parejas por x. Repetir la construcción de tablas, ahora separando **también por q**. Las casillas disjuntas son triples $(x,q,b)$, de modo que $\sum V\le M L^\lambda$, mientras $\sum J\gg M$ y en cada tabla $J\le M_q\le M L^{-\theta}$. Así se obtiene una tabla con $a\le m-\theta$ y $d\ge1-\lambda>f(m-\theta)\ge0$, en contradicción con el teorema de desfase, incluida su cláusula $a>1$.

En la rama $m-I(Q)/\log L\ge(4-c)/(1+2c)$, (A) equivale, ajustando el margen, a la cota
$$
 (8+c)I(B\mid X,Q)+(8+c)I(Q\mid X)-(3+c)I(Q)\ge(C_m-\epsilon)\log L.
$$
Recupera el resultado escrito porque $I(Q\mid X)\le I(Q)+\delta\log L$ salvo probabilidad a lo sumo $L^{-\delta}$ por suma de probabilidades condicionales, y para $I(Q)/\log L>0.44$ la cota del manuscrito es automática. La versión conjunta puede aprovechar el coste menor de predecir Q dada la posición.
