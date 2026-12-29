# Alturas arbitrarias de Singer con selección independiente de signos

29 de diciembre de 2026 UTC. Propuesta para [Erdős 864](https://erdosproblemaday.com/problem/864). La [cota de diámetro efectivo](diametro.md) exigía que todas las magnitudes cupieran en una sola ventana de longitud v. Aquí se permite levantar cada residuo a cualquier altura entera, incluso eligiendo alturas diferentes para los dos signos. La condición de unicidad se impone sólo en los enteros. Se usa el [lema de mezcla de dos posiciones](mezcla-singer.md). Con [lectura adversarial de otra IA](../review-864-25.md), sin revisión humana ni formalización.

## Enunciado

Sea D el conjunto de Singer en $\mathbf Z/v$, $v=q^2+q+1$, con cualquiera de los isomorfismos y traslaciones de la [nota sobre Singer](singer.md). Sea T un conjunto de enteros de diámetro N con sumas no ordenadas únicas salvo en c, incluyendo las parejas diagonales. Si $\kappa=0$ para c par y $\kappa=1/2$ para c impar, suponer que
$$
 |x-c/2|-\kappa\pmod v\ \in D\qquad (x\in T,\ x\ne c/2).
$$
Cuando $q\to\infty$, $N\to\infty$ y $N/\sqrt v\to\infty$ se cumple
$$
 |T|\le (2/\sqrt3+o(1))\sqrt N.                               \tag{1}
$$
Si $|T|/\sqrt N\to2/\sqrt3$, entonces $N/v\to3$, los radios de T medidos desde $c/2$ son ambos $(3/2+o(1))v$, y salvo $o(q)$ marcas el conjunto trasladado $T-c/2$ coincide en diferencia simétrica con
$$
 \{\pm b:\ v/2<b\le3v/2,\quad b-\kappa\in\mathbb Z,\quad
             (b-\kappa)\bmod v\in D\}.                         \tag{2}
$$
El conjunto (2) da la constante por la separación de tamaños y la unicidad modular de las diferencias de D. No se afirma que una familia arbitraria se pueda describir por un mismo D.

## Ocupaciones con ambos signos

Se omite el posible centro a coste uno. Si no hay suma repetida, rige la cota de Sidon ordinaria $(1+o(1))\sqrt N$. En los demás casos los radios a izquierda y derecha desde el centro excepcional, divididos por v, son $l_q,r_q\ge0$, con $l_q+r_q=N/v=\lambda_q$. Cada signo por separado forma un Sidon ordinario. Si $\lambda_q\to0$ se aplica el argumento de ventanas sublineales de [diámetro](diametro.md), pues las magnitudes ya caben en un solo periodo. Si $\lambda_q\to\infty$, para cada signo escribir $n_d$ para el número de magnitudes levantadas del residuo d y $m=\sum n_d$. Las diferencias positivas que son múltiplos de v tienen a lo sumo $\lfloor\lambda_q\rfloor$ valores, sin repetición en ese signo. Por Cauchy,
$$
 m^2\le(q+1)\sum n_d^2\le(q+1)(m+2\lambda_q).
$$
De aquí $m=O(q+\sqrt{q\lambda_q})=o(\sqrt N)$.

Quedan las subsucesiones con $l_q\to l$, $r_q\to r$, $l+r=\lambda\in(0,\infty)$. Denotar por p y m las densidades límite de las magnitudes positivas y las del lado negativo, usando masa $1/q$ por marca y coordenada $b/v$. Existen al pasar a una subsucesión, con $0\le p,m\le1$ y soportes dentro de $[0,r]$ y $[0,l]$ respectivamente. En efecto, los candidatos antes de elegir, con todas las alturas, convergen en cualquier intervalo acotado a la medida de Lebesgue por la equidistribución de D sobre un periodo. Además
$$
 \int p\le1,\qquad \int m\le1,                               \tag{3}
$$
por el recuento de diferencias múltiplos de v, que ahora sólo admite $O(1)$ repeticiones de residuos en cada signo. Si una de las integrales es cero basta aplicar la cota ordinaria de Sidon al otro lado, con margen estricto respecto de (1).

## Condicionar en una marca ocupada

Tomar representantes de las densidades que sean cero fuera de los puntos de Lebesgue interiores de su intervalo. Para $x,y,z,t>0$ con $x+y+z=t$, si $x,y,t$ son puntos de Lebesgue interiores de p y $z$ de m con $m(z)>0$, resulta
$$
 p(x)+p(y)+p(t)\le2.                                         \tag{4}
$$
También se cumple la condición con los dos signos intercambiados.

En efecto, las cuatro marcas de magnitudes exactas $b_x,b_y,b_z,b_t$ cuya suma de las tres primeras es la cuarta no pueden estar presentes con signos $+,+,-,+$ respectivamente. De lo contrario $b_x+b_y=b_t+(-b_z)$ sería una suma repetida de dos pares distintos y no nula en coordenadas centradas. Si $I_j$ es el indicador de presencia con el signo prescrito,
$$
 I_z(I_x+I_y+I_t)\le2I_z.                                    \tag{5}
$$

Justificamos el promedio local de (5), incluso para elecciones de altura que dependen del residuo sin ninguna regularidad. Las magnitudes $b$ candidatas cumplen $b-\kappa\in D\pmod v$, por lo que la ecuación modular de las tres entradas y la salida tiene segundo miembro $-2\kappa$. Tomar una caja de radios $\epsilon$ alrededor de x,y,z en las tres primeras coordenadas normalizadas y radio $4\epsilon$ alrededor de t en la cuarta. Elegir $\epsilon$ suficientemente pequeño para que cada intervalo sea interior en su lado y su longitud sea menor que uno. En estas cajas, al fijar cada una de tres posiciones hay un único levantamiento posible de la restante que satisface la igualdad **entera**. Se exige que caiga en su intervalo. El requisito equivale al corte del hiperplano $X+Y+Z=T'$ con la caja en las variables normalizadas. Usamos la medida $dX\,dY\,dZ$ en ese hiperplano, igual al producto de cualesquiera tres diferenciales en valor absoluto. Su masa en la caja es $(2\epsilon)^3$.

Para promediar un producto de dos indicadores de posiciones distintas en (5), poner en esas posiciones los pesos arbitrarios de presencia de cada residuo levantado a su intervalo, cero si no existe candidato. No hay más de uno por intervalo y residuo. El [lema de mezcla](mezcla-singer.md) implica que la medida de estas soluciones modulares dividida por $q^2$, proyectada a las dos posiciones ponderadas y al ángulo de una tercera, converge al producto de las dos medidas límites ponderadas y la uniforme de ese ángulo. Para comprobarlo se ensayan los caracteres de las tres coordenadas, absorbiendo los dos primeros en los pesos y aplicando (2) de esa nota al tercero. La traslación angular $\kappa/v$ no cambia el límite. Los pesos en los intervalos fijados convergen por la definición de las densidades y porque no hay átomos en los extremos. Si sólo se pondera una posición se toma como segundo peso la disponibilidad completa de candidatos de otro intervalo.

Al restringir la tercera posición a su intervalo y calcular la cuarta mediante la igualdad exacta, todas las fronteras tienen medida límite nula. Si algún intervalo cruza un corte de periodo se puede dividir en el corte. Se obtiene, por tanto, la integral sobre la sección de la caja con el producto de las dos densidades ponderadas. Al dividir por $(2\epsilon)^3$ y hacer $\epsilon\downarrow0$ esta integral normalizada tiende al producto de sus valores en los centros. En efecto, cada coordenada tiene densidad marginal a lo sumo $1/(2\epsilon)$ en un entorno de radio $4\epsilon$ y las intensidades están entre cero y uno. Esto basta en todos los puntos de Lebesgue elegidos y no exige que la cuaterna evite otra familia de excepciones. El límite de (5) queda multiplicado por $m(z)>0$ y da (4).

## Dos niveles complementarios

Supongamos que ambas masas son positivas. Para $s\in[2/3,1]$ poner $u=2-2s$ y
$$
 P_s=\{x:p(x)>s\},\qquad M_s=\{x:m(x)>s\},
$$
también con los índices u y cero. Los conjuntos
$$
 (P_s-P_s)\cap(0,\infty),\qquad P_u+M_0
$$
son disjuntos por (4). En efecto, de $t-x=y+z$ con $x,t\in P_s$, $y\in P_u$, $z\in M_0$, se obtendría $p(x)+p(y)+p(t)>2s+u=2$. Ambos conjuntos caben en $(0,\lambda]$.

Si $P_s$ tiene medida positiva, las diferencias positivas contienen subconjuntos medibles de medida arbitrariamente próxima por abajo a $|P_s|$, fijando un punto de $P_s$ próximo a su ínfimo. La suma $P_u+M_0$ contiene subconjuntos medibles de medida al menos $|P_u|+|M_0|-\varepsilon$ para todo $\varepsilon>0$. Basta trasladar el primer conjunto por un punto próximo al supremo del segundo, y el segundo por un punto próximo al ínfimo del primero. Las dos copias se solapan en longitud arbitrariamente pequeña. Se deduce
$$
 |P_s|+|P_u|+|M_u|\le\lambda.
$$
Si $|P_s|=0$, esta desigualdad se deduce de $|P_u|\le r$ y $|M_u|\le l$. Intercambiar los signos y sumar da
$$
 |P_s|+|M_s|+2(|P_u|+|M_u|)\le2\lambda.
$$
Integrar en s desde $2/3$ hasta 1 da exactamente
$$
 \int p+\int m\le 2\lambda/3.                                \tag{6}
$$
Combinando (3) y (6), $\lim |T|/q\le\min(2,2\lambda/3)\le 2\sqrt{\lambda/3}$, lo que prueba (1).

## Rigidez de las alturas en igualdad

Sólo puede haber igualdad en (1) para $\lambda=3$ y masas de ambos lados iguales a uno. Entonces todos salvo $o(q)$ residuos de D se usan en cada lado. Cuando en los dos signos se usa el mismo residuo a alturas distintas, la suma centrada de las dos marcas es un múltiplo no nulo de v. Sólo hay $O(1)$ valores posibles y cada uno admite una sola pareja. Por tanto salvo $o(q)$ marcas las dos listas de magnitudes son idénticas. En particular $p=m=g$ casi por doquier. Repetir (6) con ambos radios reducidos al menor, pues las densidades son nulas fuera de ese radio, da $l=r=3/2$.

Para casi todo $x\in(0,1/2)$ se tiene $g(x)+g(x+1)=1$, y para casi todo $x\in(1/2,1)$ se tiene $g(x)=1$. En efecto, proyectar la lista de un signo sobre el círculo módulo uno da en el límite la medida uniforme de D, ya que faltan $o(q)$ residuos y sólo hay $O(1)$ repeticiones. En $(0,1/2)$ sea a el ínfimo esencial de las posiciones con $g>0$, tomando $a=1/2$ si la medida es cero. Si $a<1/2$, para cualquier $a<s<1/2$ se puede tomar $x<s$ con $g(x)>0$ en un punto de Lebesgue. Se puede escribir $1+s=x+y+z$ con $y,z\in(1/2,1)$ ambos de valor uno en puntos de Lebesgue, porque hay un intervalo de longitud positiva de elecciones. Si $g(1+s)>0$ en un punto de Lebesgue, usar (4) con la posición condicionada x y las otras tres y,z,$1+s$ da una contradicción. Así $g(s)=1$ para casi todo $a<s<1/2$. Por la identidad de proyección se tendría $g=1$ casi por doquier en $(a,1+a)$. Como $3a<1+a$, hay un abierto de elecciones de tres posiciones en ese intervalo cuya suma queda dentro de él. Se pueden evitar los nulos en las cuatro posiciones, contradiciendo (4). Se sigue $a=1/2$.

Así g coincide casi por doquier con el indicador de $(1/2,3/2)$. En esa ventana hay $(1+o(1))q$ candidatos de cada signo, y se usan $(1+o(1))q$ de ellos por la convergencia de las medidas. Esto prueba la aproximación por (2). Todas las extracciones en el caso de igualdad dan los mismos parámetros finales, de modo que la conclusión vale para la sucesión entera.

## Ensayo de niveles

El [programa](../../experiments/864/alturas.py) verifica (2) directamente por sumas en las dos retículas para diez órdenes de Singer. Contrasta además (6) con (4) en 72819 pares de perfiles escalonados con valores 0, 1/3, 2/3, 1 sobre celdas unitarias y masas positivas de ambos signos. Los tamaños de los dos lados elegidos fueron (2,4), (3,3) y (4,4). Para cada elección se imponen los cortes de suma en los interiores de las celdas, lo suficiente para la conclusión de longitudes. Las condiciones de (4) en ambos sentidos admiten 14556 pares. Ninguno excede (6) y cinco la alcanzan. Para reproducir ambos controles basta ejecutar desde la raíz `python3 -I -B experiments/864/alturas.py`.
