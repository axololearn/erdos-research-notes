# Revisión independiente 28 de Erdős 711

29 de diciembre de 2026 UTC. Examiné [la energía mixta](711/mixta.md) en la versión con denominador $1+4\gamma$ en la tasa. Sin objeción invalidante bajo la convención de una ventana común para todas las **posiciones**. Revisión de IA sin formalización. Propongo dos mejoras de la tasa al final.

## La ventana y el recuento

Conviene precisar que todas las posiciones de las progresiones se encuentran en la ventana de diámetro a lo sumo $nL$. Si sólo se entendiera que los inicios están en ella, el diámetro que da la frase de modo inmediato sería menor que $2nL$. La desigualdad finita que se usa en la prueba lleva $nL$, igual que en la [nota de colas](711/colas.md). Transmití esta precisión al autor. En la aplicación asintótica $n=L^{3+\eta+o(1)}$ cualquiera de ambos diámetros es menor que $n^2/4$ para L grande y las constantes no influyen en la potencia.

Cada terna admite al menos $D-J$ primos buenos. Es indiferente que alguno divida a a, ya que se recupera x mediante la igualdad entera. Para y,z se usa un emparejamiento biyectivo de sus residuos porque b y c son unidades. Por Cauchy, fijado p la cuenta está acotada por las ocupaciones cuadráticas de **U**, sin restringir y,z a A. En el total sobre p la diagonal cuesta $M|U|$, y cada par distinto aparece como mucho una vez porque dos primos de los elegidos tendrían producto mayor que el diámetro. Esto verifica la constante 2. Para la energía basta $-x+y+z=w$ con w fijo y los demás coeficientes de módulo uno. Ampliar la elección de z desde A hasta U es admisible. En la exclusión de razones la cantidad de ternas por par de coeficientes pasa a $M^2L^{-1+o(1)}$. Con el módulo de [energía](711/energia.md) se obtienen los dos factores de Cauchy $M L^{\beta+2\gamma-1+o(1)}$ y $M L^{\beta+o(1)}$. El límite estricto para la suma de exponentes es $1/2$.

## Grupos e índices

La probabilidad de divisibilidad de cada diferencia no nula es $L^{\beta+o(1)}/n$ como cota superior. Basta usar la cota del número de divisores para un entero de módulo a lo sumo $nL$ y la estimación de primos en una banda de razón dos. Las dos sumas de (3) se controlan a la vez por Markov con factor logarítmico. El signo de b no se identifica con su opuesto. Al comparar dos progresiones, $R>2L$ da como máximo un desfase entero y $R<n/2$ asegura que p sea unidad. Si p y q coinciden no hay segunda incidencia. Si son distintos y los residuos de los pasos coinciden, $h=(q-p)/R$ es entero y no nulo. Los tramos simultáneos de longitud m son intervalos de índices pegados a uno de los dos extremos en la primera progresión. Los cortos sólo cuestan $2MK_0$ **primeras** incidencias, sin exigir un límite así para las parejas.

En cada grupo, dos vectores iguales determinan el mismo par ordenado de pasos, el mismo desfase y el mismo tramo al tomar los primeros K términos. La condición de bueno sólo se pide en el primer paso. Se pierde a lo sumo un índice por $b=0$ y el resto de pérdidas está controlado por el umbral de bondad. Para cada d hay $K-sd\ge4K/5$ comienzos iniciales y cada índice perdido elimina a lo sumo $s+1$ de ellos. El número de opciones en una clase de residuos por vector se acota por $1+K/d$ pues p es coprimo con d.

Revisé el uso de [Katz y Tao](https://arxiv.org/pdf/math/0102135) en la formulación de [pendientes racionales](https://arxiv.org/pdf/2511.15135#page=3). La transformación entera de [listas](711/listas.md) lleva un conjunto finito de pendientes racionales distintas de la salida a índices $0,\ldots,s$. El mapa $(v,w)\mapsto v+Cw$ se puede hacer inyectivo en las salidas porque sólo se deben excluir finitos enteros C. Las proyecciones de entrada siguen siendo imágenes de conjuntos de a lo sumo el tamaño de la clase usada. De aquí sale (4).

Para cada b exacto y dos valores de x distintos, el número de d que los identifican es $L^{o(1)}$ por divisores de una diferencia no nula. La banda de d tiene longitud comparable a K. Con $D=L^{1-2\rho}$ el término de segundo momento antes de Cauchy en b es
$$
 V+L^{o(1)}\sum_b V_b^2/K
 \le M L^{1+\eta+\beta+3\rho+o(1)}.
$$
La pérdida de Cauchy es $L^{\beta+\rho}$ si se usa la ventana entera. La interpolación da $\beta+\gamma(1+\eta+\beta+4\rho)=1-\rho$. El umbral para $\eta=0$ es $(1-\gamma)/(1+\gamma)=2/\alpha-1$, y $2/\alpha_0-1=0.1939365664\ldots$. Se puede acercar con $\alpha>\alpha_0$ manteniendo el margen estricto. La suma de bandas cuesta sólo $L^{o(1)}$.

## Mejoras opcionales al contar las primeras incidencias

Se conserva el mismo umbral en $\beta$ y se puede tomar
$$
 \rho=\frac{1-\gamma(1+\eta)-(1+\gamma)\beta}{1+2\gamma}.
$$
Este valor es positivo y menor que $1/4$ en el rango de la nota. Tomar $D=L^{1-\rho}$. Declarar p malo por separado en cada grupo K si pierde más de $K/(100(s+1))$ posiciones. Hay $O_s(MD/K)$ malos en ese grupo. Las primeras incidencias de cada uno ocupan a lo sumo las primeras o últimas $2K$ posiciones, por tanto cuestan $O_s(MD)$ en total por grupo. No se pretende acotar así el número de parejas ordenadas de incidencias cuando p es malo. Se gana un factor $L^\rho$ en $\sum_b V_b^2$.

Además $|h|\le n/R\le L^\beta$. En cada grupo K, partir la recta entera de los b en intervalos de longitud $\lceil K L^\beta\rceil$ y asignar cada progresión al intervalo de su menor valor de b. Cabe entera en dicho intervalo y el siguiente. Usar como clases para las proyecciones cada uno de estos intervalos ampliados junto con los dos residuos. Cada punto de W se cuenta a lo sumo dos veces. En la desigualdad de Cauchy para b hay a lo sumo $O_s(L^\beta)$ valores de b por clase ampliada. El posterior sumatorio sobre los residuos c y valores exactos de b, al cuadrado, cuesta a lo sumo dos veces el anterior sin intervalos porque cada b exacto está en sólo dos intervalos ampliados. Así se gana el segundo factor $L^\rho$. En conjunto el segundo momento queda acotado por $M L^{1+\eta+2\beta+2\rho+o(1)}$ y la interpolación da exactamente el nuevo $1-\rho$.
