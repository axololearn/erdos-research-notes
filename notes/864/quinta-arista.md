# Quinta arista para el levantamiento de dos hojas

29 de diciembre de 2026 UTC. Desarrollo y comprobación de la propuesta de refuerzo de la [primera lectura del levantamiento](../review-864-11.md), con [lectura independiente posterior de otra IA](../review-864-12.md), sin formalización ni revisión humana. Se usan [la notación e hipótesis de la nota original](doble.md). Con ellas se obtiene
$$
 |T|\le (8/5)(p-1)+O(p^{3/4}).
$$
Seguimos trabajando con unicidad **modular** y sin simetría impuesta a T.

## Paso combinatorio

Además de las cuatro parejas de posiciones de la nota previa, la mezcla uniforme
$$
 \#\{\text{sextuplas restantes con posiciones elegidas en }U,V\}
   = |U||V|+O(p^{7/4})
$$
vale para $(a,c)$ y $(b,e)$. Una vez demostrado esto, añadimos al bosque la arista $ac$ si $X\ge Y$ y $be$ en caso contrario. Cada opción une las dos componentes sin formar ciclo. Se resta por tanto $\max(X^2,Y^2)\ge (X+Y)^2/4$ a la cota de la nota previa. Con $S=X+Y$,
$$
 1\le 3S-5S^2/4+O(p^{-1/4}).
$$
Como $3S-5S^2/4-1=(5/4)(S-2/5)(2-S)$, se sigue $S\ge2/5-O(p^{-1/4})$ y el resultado anunciado. La constante es $8/(5\sqrt2)$ en unidades de $\sqrt{|G|}$.

## El mapa de dos a uno

Basta tratar $(a,c)$ por la simetría de (1) de la nota previa. Fijemos $c\ne0$ y usemos d como parámetro. En la curva de las dos primeras parejas se tiene
$$
 a=\phi_c(d)=\frac{cd(c+d-\sigma)}{cd-\kappa},\qquad
 d^2+(c-\sigma-a)d+\kappa a/c=0.
$$
Omitimos $c=\sigma$ y las soluciones de $c(\sigma-c)=\kappa$. Por cada c se pierden $O(p)$ sextuplas, usando las posiciones c,d. En las filas restantes la fracción tiene grado dos. El discriminante en d es
$$
 \Delta_c(a)=(c-\sigma-a)^2-4\kappa a/c.
$$
Como polinomio en a tiene dos raíces distintas no nulas sobre el cierre algebraico, porque el término independiente es $(c-\sigma)^2$ y su discriminante es $16\kappa(c(c-\sigma)+\kappa)/c^2$. No hay ramificación en infinito por tratarse de un polinomio cuadrático con término dominante cuadrado. Para una raíz fija u, $c'\Delta_{c'}(u)$ es cúbico no idénticamente nulo en $c'$. Por ello, salvo $O(p)$ parejas de filas, los dos conjuntos de raíces no se cortan. Llamaremos a esas parejas disjuntas genéricas.

Para $a\in\mathbb F_p^*$, cada d obtenido es distinto de cero, no es polo de $\phi_c$ y no cumple $c+d=\sigma$, pues todos estos casos se excluyeron o darían $a=0$. Recuperamos $b=\kappa a/(cd)$. El número de sextuplas para a,c antes de quitar la suma excepcional es
$$
 1+\chi(\Delta_c(a))+L_c(a),\qquad
 L_c(a)=\sum_{d\in\mathbb F_p:\ \phi_c(d)=a}\chi(P_c(d)).
$$
Aquí $P_c(d)=(c+d-2\sigma)^2-4\kappa^2/(cd)$ y se usa una vez cada raíz d, incluso si es doble. Quitar una suma excepcional cuesta a lo sumo cuatro sextuplas. La familia $\chi(\Delta_c(a))$ satisface ya la cancelación requerida por Cauchy y la cota cuadrática de Weil en la recta, pues $\Delta_c\Delta_{c'}$ no es cuadrado para parejas genéricas.

## Correlación de las sumas restantes

Para cada pareja genérica trabajamos sobre la curva lisa proyectiva C con cuerpo de funciones
$$
 \mathbb F_p(a)(\sqrt{\Delta_c(a)},\sqrt{\Delta_{c'}(a)}).
$$
Las dos clases cuadráticas son independientes aun sobre el cierre algebraico de las constantes, por las raíces simples disjuntas. Así C es geométricamente conexa y la cubierta de la recta de a tiene grado cuatro. En cada una de las cuatro raíces simples el índice de ramificación geométrica es dos y hay dos puntos encima. No se ramifica en otros puntos. Por Riemann–Hurwitz, $2g-2=-8+8=0$ y el género es uno. Sobre cada a racional no ramificado y finito, los puntos racionales de C corresponden exactamente a las parejas de raíces racionales d y $d'$ de las dos cuadráticas, por la fórmula de las raíces en característica impar.

La correlación $\sum_{a\ne0} L_c(a)L_{c'}(a)$ es, salvo $O(1)$ términos acotados, la suma de $\chi(F)$ en C racional, donde $F=P_c(d)P_{c'}(d')$. Los términos omitidos corresponden a las fibras ramificadas, cero, infinito o polos. Los grados de los divisores polares son absolutos, pues cada d tiene grado dos en C y cada función racional $P_c$ tiene grado tres. El elemento F no es un cuadrado geométrico. En la fibra no ramificada de $a=0$ tomemos $d=0$ y $d'=\sigma-c'$. En ese punto d tiene cero simple, pues la ecuación en d tiene dos raíces distintas allí y $\phi_c$ se anula simplemente en cero. Así el primer factor tiene polo simple. El segundo es regular y vale
$$
 \sigma^2-4\kappa^2/(c'(\sigma-c')).
$$
Es no nulo salvo para a lo sumo dos filas adicionales que descartamos. Si $\sigma=0$ ya es no nulo para cada fila permitida.

Por tanto la normalización de la cubierta $v^2=F$ es geométricamente conexa y de género acotado por Riemann–Hurwitz, ya que sólo puede ramificarse en ceros y polos de multiplicidad impar. Al restar los recuentos racionales de la cubierta y de C se obtiene la suma de carácter salvo $O(1)$ términos. La [cota de Hasse–Weil para curvas](https://wis.kuleuven.be/english/events/archive/acagm2011/course-material-data/a2-slides1.pdf) da $O(\sqrt p)$ para esa diferencia. En las parejas de filas no genéricas basta la cota $O(p)$ porque $|L_c(a)|\le2$.

Por Cauchy, para U,V arbitrarios el cuadrado del módulo de la suma de $L_c(a)$ restringida a $a\in U,c\in V$ se acota, una vez retiradas las filas excepcionales, por
$$
 p\sum_{a\ne0}\left|\sum_{c\in V} L_c(a)\right|^2
 \ll p(p^2+p^2\sqrt p).
$$
Se recupera el error $O(p^{7/4})$. Quedan probadas la quinta arista y la mejora del coeficiente bajo las mismas hipótesis de la nota previa.
