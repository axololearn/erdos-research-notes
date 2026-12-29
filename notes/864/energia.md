# Energía de las sumas triples al restar la densidad uniforme

29 de diciembre de 2026 UTC. Condición necesaria en el extremo superior conocido de [Erdős 864](https://erdosproblemaday.com/problem/864). Se cuentan tramos de diferencias y sumas de magnitudes, sin reducir módulo el radio. La prueba es de sexto grado, a diferencia del [modelo de momentos hasta grado cuatro](momentos.md). Con [lectura adversarial de otra IA](../review-864-24.md), sin revisión humana ni formal. Véase también la [ganancia por soporte](soporte.md).

## Enunciado

Sea M entero tendiendo a infinito, $J=(0,M]\cap(a+\mathbf Z)$ con $a=0$ o $1/2$. Supongamos que $B\subseteq J$ es de Sidon con diagonales, que $(B+B+B)\cap B=\varnothing$ y que $k=|B|\sim\sqrt M$. Convolucionar según la suma en $\tfrac12\mathbf Z$, usando medida de conteo, y poner
$$
 f=\mathbf1_B-\frac{k}{M}\mathbf1_J.
$$
Entonces
$$
 \liminf\frac{\|f*f*f\|_2^2}{k^3}\ge
 \frac{11}6+\frac{243}{10720}>1.855.                             \tag{1}
$$
Esto afecta también a conjuntos generales de diámetro N y tamaño $\sim\sqrt{2N}$. En tal caso, por la [cuenta ponderada](fronteras.md), las marcas fuera del núcleo son $o(\sqrt N)$, y las magnitudes positivas del núcleo, tomadas una vez por pareja, satisfacen las hipótesis con $M=\lceil N/2\rceil$. El posible centro se omite.

Restar la densidad dentro de f es importante. El sexto momento sin centrar contiene una contribución de orden $k^4$ de la distribución a escala del intervalo. El argumento no da una cota superior que contradiga (1).

## Comparación de tres convoluciones

Para una función g escribir $\check g(x)=g(-x)$. Considerar
$$
 A=f*f*f,\qquad D=f*f*\check f,\qquad R=\check D=f*\check f*\check f.
$$
Sus tres normas cuadráticas coinciden porque, al multiplicar cada una por su reflejo en la convolución y evaluar en cero, aparecen tres factores f y tres $\check f$. Además
$$
 \langle A,D\rangle=\langle D,R\rangle,                              \tag{2}
$$
pues se recogen cuatro factores f y dos $\check f$. Las identidades son exactas y no usan la hipótesis de Sidon.

Denotar por P la restricción a $B\cup(-B)$, extendiendo por cero, y $Q=1-P$ el operador complementario. Para $g,h$ en la lista anterior poner $p_{gh}=k^{-3}\langle Pg,Ph\rangle$ y $E=k^{-3}\|A\|_2^2$. Resulta por (2), Cauchy y la simetría de P,
$$
 |p_{AD}-p_{DR}|
 \le \sqrt{(E-p_{AA})(E-p_{DD})}+(E-p_{DD}).                    \tag{3}
$$
Así no basta que la norma total alcance la de la restricción de D. Si las dos correlaciones restringidas difieren, debe quedar una masa adicional en QD.

## Cálculo sobre las magnitudes

Las posiciones $b/M$ de B con masa $1/k$ convergen débilmente a la uniforme en $[0,1]$. Una prueba es contar ventanas de H posiciones consecutivas de la retícula con $k\ll H=o(M)$ y $k/H\to0$. Si $n_j$ son sus ocupaciones, el carácter de Sidon da $\sum n_j^2\le kH+H(H-1)$ por diferencias no nulas únicas. La suma de las ocupaciones es $kH$ en $M+H-1$ ventanas posibles. Al restar la media queda suma de cuadrados $o(H^2)$, luego por Cauchy la ley suavizada $n_j/(kH)$ se aproxima en suma absoluta a la uniforme. El desplazamiento al suavizar es $o(M)$.

Para cada $b\in B$, con $x=b/M$, se tiene uniformemente
$$
 \begin{array}{c|cc}
 & b & -b\\\hline
 A/k&-x^2/2 & 0\\
 D/k&3/2-x+x^2 & -(1-x)^2/2\\
 R/k&-(1-x)^2/2 & 3/2-x+x^2
 \end{array}
 \qquad\text{hasta }o(1).                                          \tag{4}
$$

Para comprobarlo, en los productos sin restar la media, A se anula en ambas columnas por ausencia de sumas triples y positividad. D se anula en $-b$ por la misma ausencia. En b, D da $2k-1$, pues $s+t=b+u$ obliga a que $\{s,t\}=\{b,u\}$ como pares de sumandos.

Todo término de la expansión que contenga al menos una copia de $k\mathbf1_J/M$ o de su reflejo tiene la misma aproximación, antes de contar el signo de la expansión y para una misma configuración de reflexiones. Fijar como última variable una de esas copias. Las otras dos, divididas por k, son probabilidades que tienden a las uniformes de los intervalos correspondientes. El término vale $k^3/M$ por la probabilidad de que la posición objetivo menos la suma de estas dos variables esté en el intervalo de la última variable. No hay filtro adicional de paridad, ya que al restar dos puntos de la retícula a $\pm b$ se sigue en la misma retícula, incluso con los cambios de signo. La distribución de la suma normalizada converge débilmente a una ley continua, así que sus funciones de distribución convergen uniformemente, como se ve aproximando la recta por una partición con masas pequeñas. El error en la probabilidad de cualquier intervalo es $o(1)$ también al incluir o excluir los bordes.

Por tanto, tras dividir por k, cada término con media aporta en módulo la densidad de convolución de tres intervalos unitarios con los signos pertinentes, salvo $o(1)$, pues $k^2/M\to1$. Sus coeficientes suman $-3+3-1=-1$. Para tres signos positivos la densidad en x es $x^2/2$ y en $-x$ es cero. Para dos positivos y uno negativo es la integral de la densidad triangular de la suma de dos uniformes en $[x,x+1]$ y $[-x,1-x]$ respectivamente. Se obtiene $1/2+x-x^2$ y $(1-x)^2/2$. Esto da (4).

## Ganancia

Escribir $d(x)=3/2-x+x^2$. Integrar los productos de las dos columnas en (4) da
$$
 p_{AA}\to\frac1{20},\qquad
 p_{DD}\to\int_0^1\left(d(x)^2+\frac{(1-x)^4}4\right)dx=\frac{11}6,
$$
$$
 p_{AD}\to-\frac12\int_0^1 x^2d(x)\,dx=-\frac9{40},\qquad
 p_{DR}\to-\int_0^1(1-x)^2d(x)\,dx=-\frac9{20}.
$$
Si el límite inferior de E es finito, restarle $11/6$ y llamar u al resultado, necesariamente no negativo. En (3) a lo largo de una subsucesión que alcanza ese límite resulta
$$
 \frac9{40}\le\sqrt{u(107/60+u)}+u.
$$
Si $u\ge9/40$ ya basta. En otro caso aislar la raíz y elevar al cuadrado da $u\ge(9/40)^2/(107/60+18/40)=243/10720$. Se obtiene (1).

El [control exacto](../../experiments/864/energia.py) comprueba (2), (3), los conteos sin centrar en ambas columnas y las integrales racionales. Contrasta familias finitas de ambas retículas. La interpretación de (4) y (1) exige pasar al límite.
