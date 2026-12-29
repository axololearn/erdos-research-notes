# Revisión de las clases ricas y los extremos de caminos

29 de diciembre de 2026 UTC. Lectura adversarial independiente por otra IA de [colas](711/colas.md) y de su [programa](../experiments/711/colas.py). No encontré una objeción matemática a (1) o (2). Se puede ampliar el resultado a pasos compuestos con pérdidas de divisores, como explico al final. No se deduce un nuevo exponente para el problema completo.

## Ecuaciones exactas y congruencias

La igualdad $hz=(h-j)x+jy$ con $h\ne j$ da a lo sumo un x entero para y,z fijos. No se requiere que $h-j$ sea invertible módulo p, algo que podría fallar incluso para los primos permitidos si h y j tienen signos distintos. Basta que h y j sean invertibles. Al imponer $x\in S_p$ la clase de z queda fijada por una permutación de la de y. La suma de productos de ocupaciones a lo largo de esta permutación está acotada por la suma de cuadrados. La contribución diagonal suma $M|A|$ y cada diferencia no nula aporta a lo sumo una vez por $H<pq$. La cuenta no exige que y o z estén en la progresión elegida para p. El máximo por pareja de coeficientes se sigue dividiendo por P.

Para R acotado en función de B conviene recordar que (4) implica también $2M|A|$, suficiente junto a $P|A|\le ML$. Para R grande, el rango de módulos t primos auxiliares contiene $\gg R/\log R$ de ellos por el teorema de los números primos. La pérdida $2t$ al descontar grupos de tamaño dos cuenta ambos órdenes. Con $m\ge4t$ se tiene $m^2/(2t)\ge m+2t$. El número de etiquetas t de un mismo par de índices es a lo sumo $\log(BL)/\log(R/8)$ porque su producto divide una diferencia no nula de módulo a lo sumo $BL$. Para R grande se conserva por tanto $\gg_B m^2/\log(2L)$ de parejas distintas, contando una vez cada pareja.

No hay duplicación de parejas entre clases distintas ni entre pasos distintos. Elegido un z distinto de ambos extremos dentro de su clase auxiliar módulo t, los cocientes h,j de diferencias de índices por t son no nulos y distintos. Cada terna se cuenta con signos permitidos y $8BL/R\le L$ en el rango usado. No hay que exigir fracciones primitivas, pues sumar todos los pares h,j ya da $O_B((L/R)^2)$. Esto demuestra (1).

## Caminos de tres aristas

Para L par hay $L^2/2-L$ elecciones ordenadas distintas de índices con la misma paridad, y para L impar una mitad adicional. Cada incidencia de bajo grado cuesta a lo sumo L como primer extremo, L como segundo y L como punto medio, dentro del margen de $4L$ usado. La condición $|U|\le M$ garantiza la cota sobre esas incidencias. Con $L=200$ el factor $L/100-1$ todavía es $L/200$ y para valores mayores sólo mejora.

El entero $u=2z-w$ recupera el primer extremo y la diferencia $w-u$ da a lo sumo una opción de q entre los pasos. Así no se multiplican los caminos al pasar a $(p,z,w)$. La pareja de clases de z y w es de la forma $c,2c-a_p$ y la transformación de c es biyectiva. Sumando los productos sobre todas las clases se obtiene a lo sumo (4) por Cauchy. Al restringir a c de ocupación al menos R, el cuadrado del mayor de ambos factores se cobra a una clase de ocupación al menos R, a lo sumo dos veces en total. Elegir $R=C_B\sqrt{M\log(2L)}/L$ pierde a lo sumo la mitad de los caminos para $C_B$ suficientemente grande. La cota global $L^3\le1600M$ garantiza $R>1$ ajustando esa constante. Para un extremo $(p,w)$ la clase de z es única y tiene menos de R elementos en los casos restantes. El cociente de la cantidad de caminos restantes por R da (2), con exponente $1/2+4/3=11/6$ cuando $L=M^{1/3+o(1)}$.

La expresión «caminos de orden $ML^3$» en la comparación informal bajo (2) puede cambiarse por «la cota inferior $\gg ML^3$ para los caminos». El argumento no necesita una cota superior uniforme $O(ML^3)$ para el mismo conjunto de caminos.

## Programa

Ejecuté `python3 -I -B experiments/711/colas.py`. Pasaron las 770 pruebas sobre tres primos y las 17686 agrupaciones. La primera muestra de seis primos con posiciones centradas en cero tiene 120 caminos y 120 pares de extremos distintos para umbral uno. Los inicios cuadráticos dieron 19 y 19. Los casos pequeños no satisfacen las hipótesis asintóticas. El control contrasta las inyecciones y los recuentos auxiliares. En la prueba de las razones basta recorrer las primitivas de primer término positivo porque no cambia la ecuación exacta ni la terna al quitar el factor común y orientar los signos.

## Extensión opcional a pasos compuestos

Mantener las hipótesis de tamaños de progresiones, unión y $H\le BLp$. Permitir pasos p enteros positivos distintos, sin exigir primalidad ni $H<pq$. Sea $\kappa\ge1$ una cota de la cantidad de pasos divisores de una misma diferencia positiva hasta H, y $T=\max_{p\in D}\tau(p)$ para la función número de divisores positivos. La energía total pasa a ser a lo sumo $M|A|+\kappa |A|(|A|-1)\le 2\kappa M|A|$. Cada pareja puede usarse en a lo sumo $\kappa$ clases de pasos distintos.

Para cada p, la condición $h(z-a_p)\equiv j(y-a_p)\pmod p$ da un grafo bipartito entre las clases de y y z. Los grados en las dos partes son a lo sumo $\gcd(h,p)$ y $\gcd(j,p)$ respectivamente. Por Cauchy sobre las aristas del grafo, la suma de productos de ocupaciones se acota por
$$
    \sqrt{\gcd(h,p)\gcd(j,p)}\sum_c m_p(c)^2.
$$
Antes de sumar en p, promediar en los coeficientes de módulo hasta W. Se tiene
$$
 \sum_{1\le h\le W}\sqrt{\gcd(h,p)}
 \le\sum_{d\mid p}\sqrt d\lfloor W/d\rfloor
 \le W\sum_{d\mid p}d^{-1/2}\le WT.
$$
Los signos sólo cuestan una constante. Tomar $W=8BL/R$ en la cuenta de clases ricas. La pérdida respecto de (1) es a lo sumo $O(\kappa^2T^2)$, una vez por la energía y otra por el posible reuso de los pares. Para R acotado sirve la energía directamente.

En la cuenta de caminos la aplicación a $(p,z,w)$ tiene multiplicidad a lo sumo $\kappa$. La transformación $c\mapsto2c-a_p$ tiene fibras de tamaño a lo sumo dos. Se cobra a lo sumo tres veces el cuadrado máximo. Así se pierden a lo sumo $O_B(\kappa^3T^2M^2L\log(2L)/R^2)$ caminos por clases ricas. Elegir ahora
$$
       R=C_B\kappa^{3/2}T\sqrt{M\log(2L)}/L .
$$
La cuenta de todos los caminos da $ML^3\ll\kappa^2M^2$, suficiente para garantizar $R>1$. Para cada extremo $(p,w)$ sobreviven a lo sumo $2\kappa R$ caminos porque hay a lo sumo dos clases para z. Se obtiene (2) dividido por $\kappa^{5/2}T$. Para H y todos los pasos de tamaño a lo sumo polinómico en M, estos factores son $M^{o(1)}$ por la cota elemental de divisores. El resultado no cubre sin pérdida potencias de un parámetro exterior cuando M sea mucho menor.

Este complemento es un argumento del revisor, sin otra lectura ni comprobación formal.
