# Balance de la ronda del 1192

29 de diciembre de 2026 UTC, 19:10–20:30. [Comparación bibliográfica](frontera.md). La pregunta de existencia de bases de enteros con segundo momento lineal en todos los órdenes sigue abierta aquí. Las revisiones internas y las cotas en modelos específicos no prueban esa existencia ni su negación.

* [Reparación](reparacion.md) queda como antecedente, pues la cota ordinaria coincide con Hong. La extensión de [restringidas](restringidas.md) combina peticiones arbitrarias solapadas con control de energía.
* En [imagen](imagen.md) el número de blancos ausentes de una aplicación polinómica no sobreyectiva de grado acotado b en dimensión D sobre un cuerpo finito de q elementos es al menos $q^{\lceil D/b\rceil}/(2b)$. La prueba inferior está formalizada. El ejemplo que muestra el orden, los refinamientos y [la obstrucción cuadrática](cuadraticas.md) tienen un alcance distinto. Sigue pendiente el cotejo integral de Cao.
* Para la media cuadrática superior K de las representaciones ordenadas, con $H=r!$ y $L=\lceil r/2\rceil!\lfloor r/2\rfloor!$, se obtiene $K>H(2H-L)+2L^2/15$ en [órdenes](ordenes.md) y [ajuste](ajuste.md). La [derivada radial](radial.md) da $K>60.61$ en orden tres y la [traslación angular](angulo.md) supera 60.226 incluso con omisiones de densidad superior a lo sumo $10^{-7}$. Las pruebas parten de la cota factorial y el marco de Abel de Hong.
* Para la curva de potencias impares, [impares](impares.md) cuenta listas puras y [mixtas](mixtas.md) permite marcos distintos no homotéticos. [Dilataciones §6](dilataciones.md) admite todos los marcos en orden tres y característica superior a 324, con proporción de omisiones comunes de M listas al menos $3^{-M}-O(B^M/\sqrt q)$. Se obtuvieron lecturas [de los grados](../review-1192-dilataciones.md), [de los productos de grupos](../review-1192-escalas.md) y [del cambio de orden del promedio](../review-1192-dilataciones-coord.md). [Pares](pares.md) y [resonancia](resonancia.md) dan factores explícitos en un mismo grupo de homotecia, con una [lectura de las inversiones](../review-1192-escalas.md).

El [registro de Lean](lean.md) distingue la formalización del lema de imagen de las verificaciones parciales de los demás argumentos. Los experimentos son controles de cuentas concretas.

## Segunda ronda del 30 de diciembre UTC

El resultado de alcance más general es [mitad](mitad.md). Para $H=r!$, $L=\lceil r/2\rceil!\lfloor r/2\rfloor!$ la cota inferior para K recupera asintóticamente al menos la mitad de la brecha de tamaño HL entre $H(2H-L)$ y $2H^2$. La pregunta de existencia de una base con K finito sigue sin decidirse. Para leer el argumento en orden consultar

1. La normalización de [radial §§1–3](radial.md) y los [emparejamientos de órdenes §§1–3](ordenes.md), que son las entradas de [mitad §§1–2](mitad.md).
2. El cálculo de los polinomios de [flujo §5](flujo.md). El resto de flujo da una constante efectiva independiente del orden.
3. [Mitad §§3–5](mitad.md) para la cancelación de fases y la integración de la mitad de la masa de Laguerre. La [comparación de fuentes](frontera.md) incluye los antecedentes de la cota, las particiones y los campos gaussianos.

Se recibieron lecturas adversariales del [promedio logarítmico](../review-1192-flujo.md), los [ceros](../review-1192-laguerre.md), el [cambio de probabilidad](../review-1192-gauss.md), las [fases](../review-1192-fases.md) y la [normalización oscilatoria](../review-1192-mitad.md). El alcance exacto de las pruebas de Lean se registra [aparte](lean.md).

También se obtuvieron [una obstrucción por conos de órdenes](conos.md), [un grado por árboles](ciclos.md) y [una desigualdad por intervalos de dígitos](lecturas.md). En el primer caso no se exige que las curvas tengan un marco común de coordenadas admisibles. En el último las observaciones se pueden elegir tras ver el conjunto, una por escala geométrica.

En el último giro se obtuvo [la reducción a planos](planos.md) y luego [a rectas](rectas.md) para $cp$ puntos con muchas proyecciones uniformes. En particular para multiplicidad fija en el modelo de r conjuntos de $\mathbb F_p^r$ una clase tiene energía $\gg_{r,k}p^{2r-1}$. Este orden es óptimo. La multiplicidad variable y la existencia de una base en enteros siguen abiertas. Véanse [el alcance en Lean](lean.md) y [los antecedentes](frontera.md).
