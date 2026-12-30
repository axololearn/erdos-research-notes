# Revisión de las frecuencias de 312

30 de diciembre de 2026 UTC. Contrasté [frecuencias §§1–4](312/frecuencias.md) contra [Cinna Davis y OpenAI Codex, A simultaneous residue estimate from curves](https://itsdavis.com/solved-conjectures/results/erdos-312-unit-fractions/curve-sieve/) §§1–6. No encuentro objeción en los pasos modificados. Tomo los lemas geométricos de Davis y los resultados externos que cita como entradas.

* La eliminación al detenerse se hace sobre filas comunes, no sobre todos los primos. El rango inicial sobrevive porque cualquier selección posterior deja más de $5D$ filas. La altura del hiperplano se obtiene en las coordenadas originales. En (2) el rango es a lo sumo $\lceil10Et\rceil$ incluso si no hay suficientes filas para el menor, y $E\ge1/5$ absorbe el redondeo. Las constantes del rango y del corte se fijan antes de la del umbral de L.
* La proyección puede cambiar según el grupo pues el rango no aumenta por restricción de polinomios y los hiperplanos se levantan a hiperplanos propios al usar una proyección de rango a. La caja inicial de combinaciones tiene suficiente holgura para evitar simultáneamente las colisiones y la dependencia.
* La iteración de Macaulay de Davis sólo necesita la desigualdad inicial estricta. Aquí basta $d^2>96 E$. Si las componentes altas llenasen el espacio afín se tendría $h_Z(d)\gg ad^2$ con constante absoluta a partir de (4) de Davis, incompatible con $16Ed$ al aumentar $C_1$. En los lugares base intermedios $j^8/8!$ supera $128E$ y $b^4/24$ supera $16Eb$ al tomar $C_2$ grande. Las $a-j+j-3+2=a-1$ ecuaciones reducen las dimensiones primero a j, luego a tres y por último a uno fuera de P. Las dos últimas pueden dejar dimensiones altas contenidas en P, inocuas al añadir un corte general. $8a+jb\le d$ eventualmente y queda grado $4d$ disponible para interpolar con la última ecuación. En el argumento de normalización se obtiene $\delta+\sum g_i\le(4d+1)m$ comparando la recta inferior con el polinomio de Hilbert. Los puntos no reales no crean una contribución real salvo en una intersección singular.
* Se puede sustituir la suma sobre entradas del wronskiano por la suma por filas de los divisores polares comunes. Cada sumando de la expansión usa a lo sumo ese divisor y el mismo divisor vale para su suma. La estimación de diferencias divididas retiene el factorial que Davis relaja. Con $r\ge100u$ la cota logarítmica del determinante es $\le r\log r+9ru-\binom r2\log(100/(4e))<0$. La multiplicidad se cobra sólo sobre puntos al usar el conteo real, y la suma geométrica en w evita la pérdida de otro u.

## Refuerzo propuesto a $u^4$ en vez de $u^5$

En el recuento real hay que retrasar la subdivisión por ceros de wronskianos hasta después de las subdivisiones diádicas. Además basta cortar al principio por los ceros de aquellas derivadas de orden r que no se anulan idénticamente, junto a las fronteras, polos y ceros de la diferencial del parámetro. Cuesta $O(r^2(m_i+g_i))$ arcos. En cada arco el parámetro t sigue siendo inyectivo y la derivada de orden $s=r-1$ de cada función es monótona.

Para un punto t a distancia al menos y de ambos extremos, la derivada s sobre $[t-y/2,t+y/2]$ tiene módulo a lo sumo $D^9(8s/y)^s$ por diferencias y monotonía como en Davis. Sea P el polinomio de Taylor de orden $s-1$ en t. Sobre $|z|\le1$, Taylor con resto y $s!\ge(s/e)^s$ dan
$$
          |P(t+zy/2)|\le D^9(1+(4e)^s)\qquad(z\text{ real}).
$$
Cada coeficiente cuesta $D^9 C^r$ con C absoluto. En efecto, desarrollar el polinomio en Chebyshev por ortogonalidad de cosenos cuesta a lo sumo dos veces el supremo por coeficiente y la suma de módulos de los coeficientes de $T_j$ es $\le3^j$ por recurrencia. Así para todo $0\le j\le s$,
$$
             |f^{(j)}(t)|/j!\le D^9 C_3^r y^{-j},
$$
aumentando la constante para j igual a s. El argumento se aplica en todo tramo diádico de distancia mínima y. Cortar cada tramo en un número absoluto de intervalos de longitud $\le y/C_4$, con $C_4$ fijo tan grande que
$r!D^{9r} C_3^{r^2} C_4^{-r(r-1)/2}<1$.

Ahora cortar en los ceros de los wronskianos iniciales. El número de intervalos total aumenta en $O(r^3(m_i+g_i))$, sin multiplicarlo por el número de escalas, y las cotas de derivadas siguen siendo válidas con la distancia original. Contar los cortes aparte. En cada subintervalo final valen la propiedad de Chebyshev por los wronskianos y la cota estricta anterior para el determinante de Newton, luego hay menos de r puntos. Las zonas de distancia menor que uno se tratan antes directamente. Sumando resulta $O((m_i+g_i)u^4)$ puntos y la condición inferior de (1) se puede relajar a $C_0D^{3/2}u^4$.
