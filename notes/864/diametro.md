# La obstrucción de Singer con el diámetro efectivo y signos libres

29 de diciembre de 2026 UTC. Corolario propuesto de la [mezcla de una posición fija para Singer](singer.md). El argumento de esta nota fue objeto de una [lectura adversarial por otra IA](../review-864-6.md) además de la primera revisión del lema. No hay verificación humana ni formal.

## Enunciado

Sea D un conjunto de Singer de orden q en ℤ/v con v=q²+q+1, permitiendo isomorfismos y traslaciones como en la nota previa. Sea T un conjunto finito de enteros cuyas sumas no ordenadas son únicas salvo posiblemente en un entero c. Para x en T, sea r(x)=|x−c/2| su magnitud. Supongamos que

1. todas las magnitudes pertenecen a una ventana de longitud v,
2. con κ=0 si c es par y κ=1/2 si c es impar, cada r(x)−κ pertenece a D módulo v.

Si el diámetro N de T tiende a infinito y N/√v→∞, entonces

    |T| ≤ (2/√3 + o(1)) √N.

Se permiten supresiones distintas en los dos signos y un centro semientero. La segunda hipótesis exige un mismo conjunto D para **todas las magnitudes**, no conjuntos de Singer independientes para cada lado.

## Un recuento en la ventana efectiva

Se puede omitir el eventual punto central con coste uno. Si T está de un solo lado, es de Sidon y se aplica la cota clásica. Sean αv y tv las mayores magnitudes de los dos lados, con α≥t≥0. Entonces N=(α+t)v. Pongamos s=max(0,α−1). Por la primera hipótesis todas las magnitudes divididas por v son ≥s y en particular t≥s.

Primero supongamos que α se mantiene acotado y α+t se mantiene alejado de cero. Se puede pasar a subsucesiones de convergencia de los parámetros. En la franja de magnitudes [sv,tv], añadimos como candidatos todos los valores positivos r de la retícula κ+ℤ que satisfacen r−κ en D módulo v, tanto si están en T como si no. Son (t−s+o(1))q por la equidistribución de D. Cada uno ofrece dos signos posibles.

Afirmamos que si t−3s tiene límite positivo se deben suprimir al menos

    (2(t−3s)/5−o(1))q

signos en esa franja. Para las magnitudes candidatas usemos la ecuación r₁+r₂+r₃=r₄. En el grupo modular, para los enteros rⱼ−κ, tiene desplazamiento −2κ, que es entero. Tomemos las tres coordenadas (rⱼ/v−s)/(t−3s) de entrada y (t−r₄/v)/(t−3s) de salida. Suman uno exactamente cuando se cumple la igualdad real. En el soporte del peso de la [nota anterior](singer.md), las entradas están en la parte inferior de la franja, por debajo de s+0.65(t−3s), y la salida en la parte superior, por encima de t−0.25(t−3s). Esas dos zonas son disjuntas. La franja tiene longitud a lo sumo uno en unidades de v. Si llega a cruzar un corte de residuos, se usan los representantes en la propia franja. Cuando t−s=1 sólo los dos extremos pueden repetir un residuo, con coste O(1) en la cuenta de candidatos y sin peso en las incidencias consideradas. El soporte queda a distancia positiva de sus extremos y determina un levantamiento único. Como antes, la ecuación angular fija la cuarta coordenada y el peso selecciona únicamente igualdades exactas.

La mezcla por posición fija del lema de Singer da ahora masa ((t−3s)³+o(1))q² e incidencia por candidato de a lo sumo [5(t−3s)²/(1−ρ)+o(1)]q fuera de O(1) excepciones. Al menos dos signos por relación deben faltar, por el mismo argumento de tres contribuciones positivas y una negativa. Se obtiene la afirmación haciendo ρ tender a cero. Si t−3s tiene límite no positivo basta la cota trivial por todos los candidatos.

El lado largo aporta en la cola (tv,αv] a lo sumo (α−t+o(1))q puntos. Por tanto

    |T|/q ≤ F(α,t)+o(1),     F(α,t)=α+t−2s−(2/5)max(0,t−3s).

## Comparación con el umbral

Para α fijo, F es afín en t a cada lado del corte 3s. Como 2√((α+t)/3) es cóncava en t, basta comprobar los extremos de esos segmentos en [s,α].

- Si α≤1 entonces s=0. En t=0 se exige α≤2√(α/3), y en t=α se exige 8α/5≤2√(2α/3). Ambas son ciertas en ese rango.
- Si 1≤α≤3/2, en t=s la cota es 1≤2√((2α−1)/3). En t=3s se exige (2α−1)²≤4(4α−3)/3, equivalente a 4(α−5/6)(α−3/2)≤0. En t=α se exige (4(α+1)/5)²≤8α/3, equivalente a (α−2/3)(α−3/2)≤0.
- Si α≥3/2 el corte queda fuera o en el extremo. En t=s se comprueba la misma cota y en t=α basta 2≤2√(2α/3).

Esto prueba el enunciado en las escalas comparables con v. Si α→∞, hay a lo sumo dos representantes de cada residuo en la ventana cerrada de longitud v, luego |T|≤4(q+1)=o(√N). 

## Ventanas sublineales

Supongamos N=o(v) y N/√v→∞. Para esta parte basta la propiedad de diferencias del conjunto de Singer. Sean X los puntos de D que aparecen entre las magnitudes elegidas una vez retirada la parte fraccionaria y Y=D∖X. Los puntos de X se encuentran en un arco de longitud a lo sumo N+1. Por la equidistribución, |Y|∼q. Tomemos H=⌊√(N√v)⌋, con H/√v→∞ y H/N→0. Para Z=X o Y sea r_Z el recuento modular de representaciones en Z+{0,…,H−1}. Por Cauchy,

    Σ r_Y² ≥ H²|Y|²/v = (1−o(1))H²,
    Σ r_X² ≥ H²|X|²/(N+H+1).

Al sumar las dos energías, cada par ordenado de desplazamientos distintos aporta a lo sumo uno, pues una diferencia no nula en D no se puede repetir ni dentro de una parte ni entre ambas. Las diagonales aportan H|D|=o(H²). Queda

    Σ r_X² + Σ r_Y² ≤ H(H−1)+H|D|=(1+o(1))H².

Por tanto |X|=o(√N) y |T|≤2|X|+1=o(√N). La argumentación por subsucesiones cubre las escalas intermedias. Para N=O(√v) esta última prueba ya no permite que H|D| sea despreciable sin sobrepasar N. No se afirma aquí la extensión a esa escala.
