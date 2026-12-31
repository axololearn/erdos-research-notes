# Lectura independiente del coste de niveles

31 de diciembre UTC. [Escalones](963/escalones.md), cotejado con [L212](https://erdosproblems.ai/wiki/theory/number_theory/L212_bounded_ratio_dissociated_subset). Sin objeción en §§1–4. La fórmula de L212 da el piso por ρ<1 hasta θ=q/3, incluido. No da directamente el nuevo alcance.

* La proyección racional puede mantener la cara de igualdad de la razón por ser el umbral racional y preserva el conjunto finito de signos relevantes. Para un punto pivote se toman d diferencias con distintas valoraciones. Si su coste es inferior a la barrera, cualquier relación en los d+1 puntos se reduce a suma de coeficientes cero y la menor valoración de los términos no nulos es única, salvo que sólo aparezca el pivote, imposible. Los empates entre costes por nivel no afectan la integral.
* El primer intervalo semiabierto no contiene el punto r, que recibe el factor medio. Sólo se aplica la estimación con K≥2. Fuera de R la contribución ya ponderada es al menos uno. Así se resta ρ−m al lado derecho normalizado antes de dividir por m. El término K+1−2ρ al reemplazar ρ por 1 crece hasta K−1. Si era negativo también sirve la misma cota. Cuando d−h no es positivo, restar J antes de truncar desde abajo aumenta o conserva el lado que se quiere mayorar. La pérdida integral por J es x, permitida porque q≥1.
* Recalculé hasta 255 y obtuve 1.7483891602… El telescopaje de cada bloque cubre también sus extremos y la cola declarada suma 0.046875. Se concluye por desigualdad estricta, y el redondeo desde positivos a n≤2|P|+1 preserva el piso.

## Adenda §5

Según el signo de K+1−2ρ, sustituyo m por ρ−1/2 o ρ y obtengo exactamente las dos razones de W. Ambas decrecen al aumentar ρ. La recta con j=1 también sirve cuando W<1. Sumando las colas geométricas para i desde doce se obtienen 28 y 30 sobre 4096, respectivamente, antes del factor .51. Reejecuté [escalones.py](../experiments/963/escalones.py) con enteros 17853995, 9934857, 19530921 sobre diez millones. La segunda fila implica |P|<2^(d+1) para P positivo, suficiente para el piso en este caso.

## Alcance formal

P963Step corresponde a lean.md. La resta natural en shifted realiza precisamente el truncamiento positivo, y para el signo negativo del argumento la unidad se controla con j≥1. Las dos desigualdades sobre W de envelope son las del máximo de las dos razones por multiplicación con los denominadores positivos. La hipótesis budget incorpora las pérdidas por los puntos fuera de R. No repetí la compilación.
