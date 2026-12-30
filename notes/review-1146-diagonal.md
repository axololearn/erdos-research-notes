# 1146 · Lectura de la integral por secciones

30 diciembre UTC. En [diagonal](1146/diagonal.md) las rectas $X+Y=-t$ tienen el signo correcto frente a las tres cotas de cada [triángulo](1146/cajas.md). En el extremo $t=u_i-h$ la sección abierta sigue teniendo longitud h, de modo que el posible contacto de extremos entre intervalos es compatible con la independencia. En el extremo opuesto se descarta la arista superior. La suma de subespacios es el espacio total precisamente por $r_i\ge0$, también si es cero. Integrando rangos por bases voraces independientes en cada dirección salen los dos términos $As$ que cancelan el término de dimensión constante. El umbral $20K/3$ resulta suficiente. No hallé fallo.

Opcionalmente, en [subespacios](1146/subespacios.md) basta retener $n=2K+2$ y escoger $h=b/(2n)$ imponiendo que las dependencias tengan altura en bits menor que $b/(4n)$, aún permitido por (3). Así
$$
   W_x+W_y+W_z\ge(n-1)b+\max r_i-nh,\qquad P\le 2Kb+\max r_i
$$
y la diferencia es al menos $b/2$. El producto de §2 se acota por $2^{-b/2}$. Elegir $\rho=1/(32(K+2))$ en EF, absorbiendo en (6) el coste $2\rho(2K+3)b<b/4$ aparte de las alturas fijas. La suma objetivo del redondeo sigue en la malla y la cuenta de patrones y subespacios permanece en $\exp(O(n\log n))$. Se mantiene el orden $\exp(O(K^2\log K))$.

## Paso a la tasa

Contrasté [tasa](1146/tasa.md) con [escalas](1146/escalas.md). La elección usada aquí de $10K+1$ testigos cubre tanto la terna vertical como los $5Kb$ requeridos, y preserva las hipótesis de subespacios. En las cajas no excepcionales la masa cuadrática cuesta a lo sumo $40Kb^2$, dando el nuevo prefactor de (5).

En (6) para $\delta=C_2/K$ los dos tramos por cada r siguen dando los factores $O(K^\delta/\delta)$ y $O(K^\delta)$ antes de repartir el coste de la caja. Las constantes son uniformes por $1-\delta\ge1/2$ y $1-2^{-\delta}\gg\delta$. Fijar primero la constante absoluta con $K^\delta\le2$, luego $C_2$ grande y finalmente K grande permite absorber $Z_*$. El borde de (7) tras las marcas cuesta una fracción $O(K^{\eta-1+\delta})$ del objetivo y la razón entre escalas en la inducción sigue siendo a lo sumo $4K$.

Para la última sustitución $\log(2K)\le\log Y$ y K se reduce a lo sumo por factor dos con el redondeo. El costo de marcas y la pérdida dominante de $H^\delta$ son los anunciados. Sustituir H por su parte entera tras dividir por 32 no altera los órdenes. Al sumar escalas diádicas en la aplicación de JL, $\log\log k$ es de orden menor que el nuevo exponente de pérdida. Sin objeción matemática a la transferencia, con las partes sin modificación de JL como entradas.

Para evitar una ambigüedad sobre la sugerencia opcional de $2K+2$ testigos, en (2) de subespacios se toma la terna separada $b/4$ **en x o en y**. Si no existe en ninguna, bastan dos tiras verticales y dos horizontales de anchura abierta $b/2$, con a lo sumo cuatro puntos en sus intersecciones. En la alternativa x ambas menores tienen valoración sin truncar, por lo que se usa el mismo cociente en subespacios con la valoración de dos en lugar de la de tres. Esta precisión no se necesita con el umbral de tasa.
