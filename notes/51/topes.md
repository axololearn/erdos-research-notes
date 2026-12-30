# Verificación de los topes en las valoraciones

30 diciembre de 2026 UTC. [Criterios y término secundario](presupuesto.md) y [una banda](banda.md). Se leyeron por separado [las incidencias y la criba](../review-51-presupuesto.md) y [el segundo término](../review-51-segundo.md). Se hizo explícito el extremo para z igual a dos. Son controles internos con IA.

## Lean

En [P51Caps](../../lean/Erdos/P51Caps.lean), costs obtiene a partir de [la fórmula de las valoraciones](../../lean/Erdos/P51Box.lean) el coste que pueden tener los predecesores de todas las bases. incidence deduce que el número de bases distintas afectadas por un primo r no supera la valoración de r en el totiente. few acota el número tocado por al menos un r de una lista si cada uno toca a lo sumo B de las bases. Basta aplicar este último a la lista de primos que no generan las muchas incidencias requeridas en [una banda](banda.md).

El lema fact expresa el factorial como producto finito. lower prueba la cota de la suma de valoraciones por medio de la aplicación inyectiva que asigna a p la posición $p-2$ del producto factorial. Así las bases que no gastan r se dejan fuera de la cuenta aunque superen K. Finalmente witness deduce la desigualdad $v_r(\varphi(\prod_{p\in P}p))\le K$ bajo la hipótesis de que cada p con $r\mid p-1$ es a lo sumo K. Para el testigo del teorema 1 se toma $K=F(r)$.

El módulo no formaliza las estimaciones de criba ni los productos infinitos, la elección analítica de las bandas y sus sumas, la optimización o el paso al límite en K.

## Experimento

El [programa](../../experiments/51/caps.py) calcula $B_F(X)$ exactamente para $X=37,71,113$ por programación dinámica sobre las capacidades consumidas. Si al elegir todos los primos una coordenada no puede desbordar, no hace falta registrarla. En los demás casos, para un mismo vector basta retener el mayor cociente, ya que las decisiones futuras sólo consultan ese vector y multiplican por factores positivos. Se trabaja con fracciones y se comparan todos los casos de 37 con enumeración exhaustiva.

La [salida](../../experiments/51/caps.txt) recoge X, el tope K o la función variable $F(r)=(r-1)/2$, el número de estados finales, el valor óptimo y sus bases. Entre los ensayos se comprueban también las incidencias por intervalos y la admisibilidad de una versión finita del testigo factorial. Son máximos sobre todas las preimágenes admitidas. No se calcula el mínimo en cada fibra ni se extrapolan esos máximos al supremo en X.
