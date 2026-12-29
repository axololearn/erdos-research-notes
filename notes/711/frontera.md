# 711 · Rectificación sobre módulos con potencias

29 de diciembre de 2026. El [segundo artículo de Tony Montero Canete, 23 de diciembre](https://github.com/mocca95/erdos-711-distinct-multiples#lower-bound) ya anuncia una cota que domina la del envío gedaqk. El [dictamen vktcqp](https://erdosproblemaday.com/submission/vktcqp) comprueba los lemas sobre la unión y la aplicación módulo potencias y un ejemplo, pero no certifica toda la deducción asintótica. Hemos comparado los enunciados. No afirmamos haber revalidado su demostración. Las notas iniciales compararon sólo con [Chen y Korsky](https://arxiv.org/abs/2607.26450v2), quienes usaban una construcción libre de cuadrados.

## Comparación con los mismos parámetros

Poner $X=\log n$, $c=(\log 2)/2$, $\rho=\log_2(4/3)$, e incluir dos entre los primos $p_1,p_2,\ldots$. Sea $R$ el número máximo de primos impares consecutivos desde tres cuyo producto sea a lo sumo n. Nuestro envío da para $\log(P(n)/n)$ la cota inferior
$$
cR+(c/\rho+o(1))X^\rho/(\log X)^2.
$$
El enunciado de Montero Canete la da con r en lugar de R, donde r es el mayor índice tal que $\sum_{i\le r}(\log p_i-c)\le X$. En efecto, centra las progresiones y admite un módulo superior a n. Ya con los primeros $R+1$ primos el coste es a lo sumo $X+\log 2-c(R+1)$. Por el teorema de los números primos $R\sim X/\log X$ y todos los siguientes R primos son menores que $X^2$ para X grande. Caben al menos $\lfloor cR/(4\log X)\rfloor$ primos más. Por tanto $r-R\gg X/(\log X)^2$, lo que domina la corrección de escala $X^\rho/(\log X)^2$.

Esto cubre también las cotas de [todos los niveles](arbol-digitos.md) y de [entradas invertibles](unidades.md) de estas notas. En efecto $x\sim X$, la ganancia adicional en $B(x)$ por primo es a lo sumo el número de niveles activos. La sucesión $b_j$ satisface $b_{j+1}=b_j(1-b_j/2)$ y $b_{j-1}=O(1/j)$, así que $\theta_j$ decrece y es $O(1/j)$. Sólo intervienen $j=O(\log x)$ y primos menores que $x^\rho$. La ganancia total es $O(x^\rho\log x)=o(X/(\log X)^2)$. Mantener los programas por su valor de comprobación del modelo. No atribuirnos prioridad por la cota, la recursión ni la idea de explotar potencias.

## Otros dictámenes del catálogo

* [Shin frente a la cota polilogarítmica](https://erdosproblemaday.com/submission/n39ps7), [excepciones en bloques de inicios](https://erdosproblemaday.com/submission/jzso1a) y [cota elemental](https://erdosproblemaday.com/submission/z8dwud) estudian cotas superiores y sus excepciones. No basta un control de casi todos los inicios para contestar la pregunta.
* [Caso 27](https://erdosproblemaday.com/submission/vg1v6c), [caso 28](https://erdosproblemaday.com/submission/qdene6) y [comprobaciones de ambos](https://erdosproblemaday.com/submission/nk2wbu) tienen alcance finito. [Ventanas explícitas](https://erdosproblemaday.com/submission/t3xuf5), [pendientes hasta 15/4](https://erdosproblemaday.com/submission/7z48yu) y [hasta 9/2](https://erdosproblemaday.com/submission/b57c4a) aportan umbrales efectivos. Verificar siempre la convención de longitud frente a intervalo abierto.

La conclusión que falta es la cota superior $n^{1+o(1)}$ para todo inicio o una refutación. El programa de retorno debe empezar por el manuscrito de Shin y los cuatro trabajos de Montero Canete.
