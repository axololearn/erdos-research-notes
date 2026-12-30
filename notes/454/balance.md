# Qué se demuestra y qué queda en el 454

30 de diciembre de 2026 UTC. El [problema 454](frontera.md) pide un límite superior infinito para el **mínimo** de las segundas diferencias simétricas de los primos. No he probado ese enunciado.

## Candidata de respuesta a McNew

En [planos §§1–4](planos.md) se obtiene densidad cero para los centros estrictamente convexos en cualquier sucesión entera de variación casi lineal en el sentido de §3. En [alturas](alturas.md) se trata la igualdad, importante en los buenos primos de Selfridge. La concentración de etiquetas por conjuntos de Bohr resultó del trabajo conjunto durante la revisión de planos. En [tasa](tasa.md) se obtiene para la [pregunta 5.1 de McNew](https://www.nathanmcnew.com/Convex.pdf#page=14), con sus M y G,
$$
                      M(x)+G(x)\ll\pi(x)/(\log\log x)^c
$$
para un c absoluto positivo. Dos lecturas distintas, [contracción y costes](../review-454-exterior.md) y [transferencia y etiquetas](../review-454-roth.md), pasaron. [Convexas](../review-454-convexas.md) proviene del mismo revisor que la primera. Falta evaluación externa. [Frontera §2](frontera.md) trata los antecedentes y una objeción al primer paso de un anuncio anterior. No afirmamos prioridad ni la convergencia de la suma de recíprocos de los primos buenos.

La [versión bilateral](bilateral.md) da los dos signos en casi todos los centros, incluso en ventanas de longitud tendiendo a infinito arbitrariamente despacio. Al tomar $Z=\log\log N$ se recupera el enunciado sobre M y G sin usar Roth. Esta segunda ruta requiere planos §§1–2, alturas §§1–3, la contabilidad de tasa y la [criba para longitudes variables](paquetes.md). Pasaron las lecturas de [cuentas de pesos](../review-454-paquetes.md) y [oscilación](../review-454-oscilacion.md).

## El obstáculo para el mínimo

[Modelo](modelo.md), [edición](edicion.md) y su [variante bajo RH](selberg.md) presentan sucesiones cribadas con mínimo de límite superior dos, aun manteniendo los primos exactos en sus índices originales salvo un conjunto de densidad cero en la segunda y tercera construcción. [Pendientes](pendientes.md) da una condición suficiente de dispersión de interceptos. Estas piezas se revisaron en [zonas](../review-454-zonas.md) y [filtros](../review-454-filtros.md).

## Comprobaciones locales

El [alcance de Lean](lean.md) abarca 21 lemas finitos. Las pruebas asintóticas y los enunciados de densidad están en papel. Desde la carpeta lean con el entorno del proyecto activo se repitió la comprobación conjunta con estas órdenes.
```sh
export LEAN_NUM_THREADS=1
lake build Erdos.P454Marks Erdos.P454Flat Erdos.P454Sieve Erdos.P454Profiles
{
  printf 'import Erdos.P454Marks\nimport Erdos.P454Flat\nimport Erdos.P454Sieve\nimport Erdos.P454Profiles\n'
  awk '/^namespace / {n=$2} /^theorem / {print "#print axioms " n "." $2}' Erdos/P454*.lean
} | lake env lean --stdin
```

Sólo se obtuvieron subconjuntos de propext, Classical.choice y Quot.sound.

## Contraste con Cramér

En [Cramér](cramer.md) el límite superior del mínimo simétrico normalizado por el cuadrado del logaritmo del índice es $2/3$ casi seguramente. [Carrera](carrera.md) da el criterio exacto para cualquier sucesión y en el modelo la ley de máximos tras centrar y normalizar. En [rueda](rueda.md) se conserva el exponente de primer orden al cribar previamente una clase de cada uno de a lo sumo $\lfloor\log j\rfloor$ primos en la banda $[2^j,2^{j+1})$.

[Resistencia](resistencia.md) da un límite exacto en el modelo al cambiar $N^{\beta+o(1)}$ términos hasta N, para $0\le\beta\le2/3$. Incluye en §7 una construcción determinista, aprovechable en otras sucesiones sin hipótesis sobre la distribución puntual de las brechas. La escala $2/3$ reaparece de modo distinto en la variante bajo RH de la edición de los primos, sin dar una cota inferior para las modificaciones de los primos verdaderos.

Se contrastaron [leyes y cuentas de intervalos](../review-454-azar.md) y [saltos, coste de cambios y criba previa](../review-454-saltos.md). No hay una inferencia automática desde esos resultados al 454. No se ha probado que en los primos verdaderos alguno de los muchos huecos grandes deje sobrevivir el contador hasta el otro extremo.

En [rueda §4](rueda.md) se obtiene además **sin RH** una pareja de sucesiones que se diferencian sólo en $N^{2/3+o(1)}$ posiciones como máximo hasta N, evitan todo primo fijo como divisor a partir de cierto índice y cumplen las asintóticas de Hardy–Littlewood para cada lista fija de desplazamientos. Una da mínimo simétrico de límite superior dos y la otra infinito. Se construyen con los perfiles de Selberg §§2–3 sustituyendo su estimación condicional por la concentración de la muestra de la rueda. Se elige el prefijo vacío para mantener la imparidad. No se asegura uniformidad sobre tuplas crecientes.
