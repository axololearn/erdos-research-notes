# Testigos de Helly que reducen la intersección restante

Resultado parcial para [Erdős 644](https://erdosproblemaday.com/problem/644), 29 de diciembre de 2026 UTC. Mantenemos la condición original de siete filas. Este argumento mejora la [prueba por entropía](entropia.md) al utilizar el número de Helly también durante la elección de las filas. Se responde así en particular a la pregunta secundaria sobre sublinealidad para h igual a tres en la [reducción de Plasma](https://erdosproblems.ai/wiki/research/erdos_644/helly_and_chromatic_reduction). La familia completa muestra por qué el problema sin restricción de Helly sigue siendo distinto.

**Teorema.** Sea H una familia de conjuntos no vacíos de tamaño a lo sumo k. Supongamos que cada siete miembros distintos tienen una transversal de a lo sumo dos puntos y que toda subfamilia de intersección vacía contiene una de intersección vacía de tamaño a lo sumo h. Entonces, para cada entero $h\ge2$ fijo, el menor tamaño de transversal satisface
$$
 T=\tau(H)=O_h\left(k\left(\frac{\log\log k}{\log k}\right)^{1/(h-1)}\right).
$$
Aun si $h=o(\log\log k)$ se tiene $T=o(k)$. Todos los logaritmos son naturales.

## 1. Una cota que sólo depende de la densidad y del número de Helly

Sea $\mathcal A$ una familia no vacía sobre m puntos, de número de Helly a lo sumo h, cuyas filas tienen al menos $\alpha m$ puntos, con $0<\alpha\le1$. Poner $\sigma=\tau(\mathcal A)/m$. Aquí no se supone condición local sobre siete miembros. Probaremos que
$$
 1+\log m \ \le\ 2+2\log(1/\sigma)+2Nh\log(6Nh^2),\qquad
 N=\lceil32h\alpha^{1-h}\rceil. \tag{1}
$$

Tomamos la media uniforme $\mathbb E$ sobre los m puntos. En cada subfamilia no vacía $\mathcal B$ se consideran las filas normalizadas $z_A=(\alpha m/|A|)\mathbf1_A$, el minimizador f de $\Psi(f)=\mathbb E[f\log(f/\alpha)]$ en su envolvente convexa y el momento $F=\mathbb E f^h$. Usamos $0\log 0=0$. Para $0\le g\le1$ con $\mathbb E fg\ge F/4$ definir
$$
 \mathcal D(g)=\{A\in\mathcal B:\mathbb E z_Ag<(1-1/h)\mathbb E fg\}.
$$
La [estimación de incremento, sección 2.1](entropia.md#21-incremento-tras-una-restricción), sólo usa que se pasa a una $\mathcal D(g)$ no vacía. Cada paso reduce $\exp(-(h-1)\Psi(f)/\alpha)$ en al menos $\alpha^{h-1}/(32h)$. Esta cantidad inicial no supera uno. Así se pueden hacer a lo sumo N pasos, con independencia del umbral de transversal para permitirlos.

Empezar con $\mathcal B=\mathcal A$. Poner
$$
 b=\tau(\mathcal B),\qquad \mu=b/m,\qquad x=1+\log(1/\mu).
$$
Si para alguna g admisible
$$
 \tau(\mathcal D(g))>\frac{b}{4(3hx)^{h-1}}, \tag{2}
$$
restringir a esa subfamilia y recalcular todo. En otro caso detenerse.

## 2. El paso de selección

Supongamos que al detenernos $b\ge2$. Escribir
$$
 L=\left\lceil h\log(2/\mu)\right\rceil,\qquad L+1\le3hx.
$$
Se van a escoger $L+1$ filas dentro de $\mathcal B$. Ante cada elección, si ya hemos escogido $A_1,\ldots,A_i$ con $0\le i\le L$, formar las pruebas
$$
 g_J=f^{h-1-|J|}\prod_{j\in J}z_{A_j},
 \qquad J\subseteq\{1,\ldots,i\},\quad |J|\le h-1,
$$
donde la potencia cero es uno. Prohibir las subfamilias $\mathcal D(g_J)$ para los J con $\mathbb E fg_J\ge F/4$. Hay a lo sumo $(L+1)^{h-1}$ pruebas, codificando un subconjunto por su lista ordenada con ceros de relleno. Por la negación de (2) la unión de las subfamilias prohibidas se corta con a lo sumo $b/4$ puntos. Las filas permitidas requieren al menos $3b/4>1$ puntos.

Sea $I_i$ la intersección de las i filas ya elegidas, empezando con los m puntos. Para $i<L$, entre las filas permitidas existe un testigo de intersección vacía formado por a lo sumo h filas. Cada punto de $I_i$ falta en alguna de ellas. Por tanto una de las permitidas omite al menos $|I_i|/h$ de esos puntos. Tomarla por $A_{i+1}$. Así
$$
 |I_L|\le m(1-1/h)^L\le me^{-L/h}\le b/2.
$$
Para la última elección, $i=L$, hay una fila permitida que evita $I_L$, pues de otro modo éste sería transversal de las permitidas. En particular las $L+1$ filas tienen intersección vacía.

Por otro lado, para cada selección S de $s\le h$ índices de las filas ya elegidas se tiene
$$
 \mathbb E\left[f^{h-s}\prod_{j\in S}z_{A_j}\right]\ge (1-1/h)^s F>0.
$$
Se procede por inducción desde el producto vacío. Al quitar el índice mayor de S, el lado izquierdo con los $s-1$ índices restantes J es precisamente $\mathbb E fg_J$. Es al menos $F/4$ porque $(1-1/h)^{h-1}\ge e^{-1}$. La prueba correspondiente se usó al elegir esa fila y asegura el factor $1-1/h$ que falta. Luego cualesquiera a lo sumo h filas escogidas se intersectan, contradicción incluso si hay repeticiones. Así, al detenernos $b=1$.

## 3. Cálculo de la pérdida

Al pasar de x a su nuevo valor por (2), la pérdida aditiva es a lo sumo
$$
 \log4+(h-1)\log(3hx)\le h\log(6hx).
$$
Los valores de x no decrecen. Si $y=1+\log m$ es el valor final y $a=1+\log(1/\sigma)$ el inicial, se sigue
$$
 y\le a+Nh\log(6hy).
$$
Usando $\log u\le u/2$ para todo $u>0$ con $u=y/(Nh)$ se obtiene
$$
 y\le 2a+2Nh\log(6Nh^2). \tag{3}
$$
Esto es (1), incluyendo el caso en que no se realizó ningún reemplazo.

## 4. Regreso a siete filas

La [extracción de trazas, sección 1](entropia.md#1-encontrar-trazas-grandes-sin-aumentar-el-número-de-helly), con la mejora de las constantes a cinco, da para H finita y $T>6$ una familia $\mathcal A$ de número de Helly a lo sumo h sobre $T/5\le m\le k$ puntos, con $\alpha=T/(5k)$ y $\sigma\ge T/(5k)$. Por (3),
$$
 1+\log(T/5)
 \le 2+2\log(5k/T)+2Nh\log(6Nh^2),
 \qquad N=\left\lceil32h(5k/T)^{h-1}\right\rceil. \tag{4}
$$
Para h fijo, si $T\ge\sqrt k$, poner $z=(5k/T)^{h-1}\ge1$. Entonces $\log k=O_h(z\log(2z))$. Si $z\ge\log k$ ya basta. En caso contrario $\log(2z)\le\log(2\log k)$ y se obtiene también $z\gg_h\log k/\log\log k$. Para $T<\sqrt k$ la conclusión es inmediata. Si $T\ge\epsilon k$ para algún $\epsilon>0$ fijo y $h=o(\log\log k)$, el lado derecho de (4) es $(\log k)^{o(1)}$, incompatible con el izquierdo.

El paso a familias infinitas de rango finito usa el testigo finito para la ausencia de transversal de tamaño dado descrito al final de la [prueba por entropía](entropia.md#3-conclusión). Las dos hipótesis se conservan al tomar subfamilias.

