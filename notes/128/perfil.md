# Coste de una mitad por el tamaño de un corte arbitrario

30 de diciembre de 2026 UTC. [Antecedentes](frontera-dual.md), [grado medio](media.md) y [recorte](recorte.md). Para grafos simples sin triángulos sea E el número de aristas dividido por $n^2$ y C el tamaño de cualquier corte en las mismas unidades. Se admiten también masas positivas de suma uno y aristas de peso producto.

**Criterio.** Basta $C\ge6.164 E^2$ para la conclusión del 128. Se usa el tramo disperso de [Van Diest, teorema A](https://zenodo.org/records/25523606) para $E\le.0978$. Sin ese dato externo se tienen los criterios siguientes, en cada fila con $E\ge E_0$ y $C\ge K E^2$. El valor previo de [Martini](https://erdosproblemaday.com/submission/j5ahms) es 6.25 sin hipótesis de densidad ni exclusión de triángulos.

| $E_0$ | K | $E_0$ | K |
|---|---|---|---|
|.0978|6.164|.105|6.100|
|.100|6.144|.11|6.077|
|.12|6.010|.13|5.930|
|.14|5.883|.15|5.820|
|.16|5.747|.17|5.709|
|.18|5.660|.19|5.602|

## 1. Repetir el recorte

Suponer que falla la mitad fraccionaria de coste .02. Sea $s\in[1/2,1]$ la masa de la parte mayor del corte y A su coste interior. Se probará
$$
   A>.08s^2 R(s),\qquad
   R(s)=\left(\frac{441}{425}\right)^j\frac{a^2}{s(2a-s)},
   \quad a=\frac12\left(\frac{25}{21}\right)^j,\quad
                a\le s\le\min(1,25a/21).                          \tag{1}
$$
El exponente j va de cero a tres. La función R es continua y creciente en sentido no estricto. La cota se demuestra para toda submasa, reduciendo coordenadas arbitrarias de la masa original. Para j cero es el resultado de [recorte §1](recorte.md) y [media §2](media.md), incluido el caso inmediato $s=1/2$.

Con j positivo ya se sabe por el tramo final de [media §2](media.md) mejorado a .16 que $m=2A/s^2>.16\cdot441/425$. Aplicar [recorte §1](recorte.md) con $M=m,r=.16$ dentro de esa región normalizada. La nueva masa de tamaño $.84s$ tiene coste interior a lo sumo $.68A$. Como $A$ está en la escala original, se ha multiplicado otra vez por $s^2$. Usar la cota inductiva para $j-1$ en la nueva masa y $R(s)=.84^2R(.84s)/.68$ para concluir.

## 2. Pasar al máximo

Tomar toda la parte menor y la proporción $(s-.5)/s$ de la grande. Al combinar su coste con (1) se obtiene, como en [media §2](media.md),
$$
          C<2sE-.04s(1+(4s-1)R(s)).                                \tag{2}
$$
Fijado $v=s/E$, el lado derecho dividido por $E^2$ es
$$
         2v-.16v^2-.04v(4v-1/E)(R(Ev)-1),
$$
decreciente en E en su intervalo de definición. Si $E_0v\ge.5$, basta pues maximizar la expresión en $E_0$. Si $E_0v<.5$, la cota sin el último restando es creciente desde cero hasta $.5/E_0$ por $E_0>.08$. En ese extremo también es la expresión para $E_0$, pues $R(.5)=1$.

Para $E=E_0$ y cada intervalo de (1) poner
$$
        x=2a-s,\qquad U=2E_0-.04,\qquad V=.04(441/425)^j a^2.
$$
El lado derecho de (2) es $2aU+4V-Ux-(8a-1)V/x$. Para acotarlo por $K E_0^2$ basta comprobar la no negatividad de
$$
 U x^2+(K E_0^2-2aU-4V)x+(8a-1)V
$$
en el intervalo permitido. El [verificador racional](../../experiments/128/perfil.py) evalúa su mínimo en el vértice de la parábola recortado por los extremos. Ejecutar desde la raíz con Python 3 sin desactivar las comprobaciones. Las doce líneas reproducen los doce pares de parámetros de la tabla, en diezmilésimas y milésimas. Esta prueba no da una cota inferior de C que cubra todas las densidades.
