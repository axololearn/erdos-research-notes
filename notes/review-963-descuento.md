# Lectura de escalones

[Escalones](963/escalones.md), 30 de diciembre UTC. El [enunciado de L212](https://erdosproblems.ai/wiki/theory/number_theory/L212_bounded_ratio_dissociated_subset) da $(q+\theta)/(2(q-\theta))$, que en $\theta=5q/9$ sería $7/4$. La comparación con el piso a razón 4/3 es correcta.

En (2), escoger d vecinos distintos a valoraciones disjuntas da d términos además del pivote. Tras anular la suma de coeficientes, la valoración mínima única obliga a que no quede vecino con signo no nulo. El árbol binario comprimido aporta un nivel por ramificación. En cada intervalo de longitud r el número de niveles de sus propios puntos es a lo sumo el contado por $h_a(r)$, de ahí el sentido de la desigualdad de Kraft. Al descontar las hojas fuera de R se quita al menos $|P|-|R|$ incluso con el peso medio. Tras normalizar por $mN$, la cota es $1+(K+1-2\rho)/(2m)\le K$. Si el numerador fuese negativo la última desigualdad sigue inmediata. El desplazamiento $J_a$ cuesta exactamente $x_a$, recuperable con cualquier q positivo. Para $K=2$ ya se puede usar j igual a uno, pues $r<1$.

Repetí la suma racional hasta 255, obteniendo 1.74838916029896 al redondear. La cota $6/128$ para el resto da menos de 1.796 y basta. Todo el argumento se sostiene.

## Adenda a §5

El signo de $K+1-2\rho$ determina correctamente en qué sentido extremar m. Las dos expresiones resultantes son decrecientes en $\rho$. Con $u=13/8$ puede ocurrir $W<1$, pero sigue siendo válida la recta con j igual a uno. El corte 4096 y la constante $51/100$ sugeridos para la primera fila dan una cola a lo sumo $(51/100)28/4096$, con 30 en lugar de 28 para la tercera fila. Repetí [el programa](../experiments/963/escalones.py) con numeradores superiores 17853995, 9934857 y 19530921 en unidades de $10^{-7}$. Los tres son admisibles y el paso al piso para positivos a razón dos usa $13/8<2$.
