# Lectura de escalas para 749 y 158

Control del 30 de diciembre de 2026 UTC sobre [escalas](749/escalas.md). Sin objeción en las dos sumas. La cota elemental $M_N^2\le g(2N+1)$ usa representaciones ordenadas, así que la sucesión de máximos permite $M_N^2/N\to\lambda$ con $0<\lambda\le2g$. De densidad inferior al menos $1-\epsilon$ se deduce $\lambda\ge2(1-\epsilon)$ y al bajar la constante también disminuye el sumando positivo de la segunda suma y aumenta la cota derecha.

Por la recursión de los pesos se tiene $w_j/j=2(w_j-w_{j+1})$, y la fórmula de suma inicial da en cada fila un total a lo sumo $4w_i$ incluyendo la diagonal. Al aplicar esto a las diferencias de B el factor que recupera la primera suma de (4) es $4/M^2$. Multiplicado por $4N$ y por $(g-1)M^2/2$ da $8(g-1)N$. Para la segunda, la identidad $\sum D_d=M(M-1)/2$ resta ese término de $\sum D_d^2$ y da exactamente $(g-2+1/M)M^2/2$. El recorte de a lo sumo $N/m$ posiciones se traduce en $2N/(mM^2)$ al normalizar dentro del cuadrado. Con m fijo, cualquier exceso de $o(N)$ diferencias aporta $o(\sqrt N)O(M)=o(M^2)$ en el límite elegido. No se necesita uniformidad en m al truncar primero a un segmento finito. La unión de los soportes es indispensable. Los intervalos de la prueba de (2) son disjuntos incluso con cocientes exactamente dos.

## Cotejo de antecedentes de 158

De los ocho dictámenes locales de 158, seis tratan diámetros finitos. El [dictamen 9q22xj](https://erdosproblemaday.com/submission/9q22xj) trata la cota del límite inferior. El [envío zp4hsg](https://erdosproblemaday.com/submission/zp4hsg) controla por abajo la suma de multiplicidades de diferencias cortas en un conjunto con límite inferior positivo, y extrae una restricción al número de diferencias pesadas. La nota del 749 sólo necesita límite superior positivo y suma sobre soportes pequeños arbitrarios, incluso alejados del origen.

El antecedente más afín que leí es [Davis, Rectangles at different scales, teoremas 1 y 2](https://itsdavis.com/solved-conjectures/results/erdos-158-two-representations/boxes/). Suma sobre tamaños de horizonte comparables logarítmicamente y exige cadenas por divisibilidad en las coordenadas. Para dos dígitos usa una información mutua que puede seguir grande aunque el primero se restrinja a pocas clases, pues no se controla el soporte o la entropía del cociente. En escalas se varía la partición a un mismo horizonte, sin condición sobre dicho cociente ni sobre las cadenas, y el tope ordenado es arbitrario. No veo una deducción directa de las conclusiones del 749 de estos resultados. El reordenamiento, el segundo momento y Hardy sí son herramientas clásicas. Este contraste no certifica prioridad bibliográfica.

## Otra normalización

En (3) también se puede usar $f_d=(D_d-M(M-1)/(2N))_+$ ordenada. Su norma cuadrada no supera $(g-1)M^2/2-(M(M-1))^2/(4N)$ por la identidad de varianza. Los mismos pasos dan
$$
 \sum_m (1/K_m-1/m)_+^2\le 8(g-1)/\lambda -4.
$$

## Correspondencia Lean

Por lectura de los módulos, P749Hardy.covers da las dos fórmulas finitas de (4) con $b=0,1$, $n=N$, $R=2N$ y $m=i+1$. Usar para T los desplazamientos no nulos en ambas orientaciones y para U los desplazamientos interiores también con ambos signos. Se duplica el número de diferencias posibles. La suma de parejas ya se cuenta ordenada por bounded. Tras dividir por $M^2$ quedan precisamente las expresiones de (4), incluido $1/M$ en la segunda. P749.simultaneous da todas las truncaciones de la primera desigualdad modular de (1) con cualquier $0<L<\lambda$, al tomar en Thick segmentos B arbitrariamente grandes de la subsucesión y elegir los q que minimizan los tamaños. El supremo en L y en n, la segunda suma infinita y la formulación de arcos siguen en papel en estos dos enunciados. No repetí compilación.
