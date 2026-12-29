# Cuánto se pierde por las marcas sin pareja cerca de la igualdad ponderada

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 864](https://erdosproblemaday.com/problem/864), sin hipótesis modulares ni de simetría. Se basa en la [capacidad de diferencias](fronteras.md) y en un [criterio de reflexión](reflejos.md). Con [lectura adversarial de otra IA](../review-864-23.md), sin revisión humana ni formalización.

## Enunciado

Sean $\beta$ y $\sigma$ los límites superiores del máximo cardinal dividido por $\sqrt N$ en intervalos de diámetro N para el problema general y para conjuntos simétricos respecto al centro de la suma excepcional, respectivamente. El cambio de diámetro a número de enteros no afecta al límite. Poner $\kappa=1-1/\sqrt2$. Entonces
$$
 \beta\le 1+\kappa\sigma-\frac{1-\sigma/\sqrt2}{1000001}.       \tag{1}
$$
Esta mejora de la cuenta $1+\kappa\sigma$ es estricta si $\sigma<\sqrt2$. Con el único dato $\sigma\le\sqrt2$ deja la cota conocida $\beta\le\sqrt2$. Incluso si se probara $\sigma=2/\sqrt3$, (1) seguiría siendo insuficiente para probar la conjetura general.

Más precisamente, tomar una sucesión de conjuntos admisibles, con $N\to\infty$. Centrar en la mitad de la suma excepcional, poner $C=T\cap(-T)$ y $U=T\setminus C$. Si no hay suma repetida podemos tomar C vacío. Pasar a una subsucesión con límites
$$
 b=\lim |C|/\sqrt N,\qquad y=\lim |U|/\sqrt N,
 \qquad \delta=1-y-b/\sqrt2\ge0.
$$
Entonces
$$
 \sigma-b\ \ge\ \frac29 y-9\left(21000\delta+\sqrt{2\delta y}\right).       \tag{2}
$$
La relevancia de (2) está en el régimen $\delta\ll y$. En particular cubre el caso de igualdad $\delta=0$ aun cuando el núcleo tenga dos franjas exteriores separadas por una zona sin pareja. Ninguna de estas desigualdades requiere que los máximos saturen la cuenta ponderada.

## Datos de los límites

Podemos suponer $b>0$, pues en otro caso $y\le1$ y (2) es inmediata. Extraer un límite de los intervalos normalizados por N, medidos desde el centro, y de las medidas de C y U con masa $1/\sqrt N$ por punto. Por [la cuenta con ventanas](fronteras.md), en el intervalo $I=[-l,r]$, $l+r=1$, hay densidades $c,u\ge0$ respectivamente y c es simétrica al extenderse por cero. Poner
$$
 v=c/\sqrt2,\qquad w=u+v,\qquad a=\sqrt2-1.
$$
Entonces $\int_I w=1-\delta$, $\|w\|_2^2\le1$, $\int_I(w-1)^2\le 2\delta$. Además para $t\ge0$ e $I_t=I\cap(I-t)$,
$$
 \int_{I_t} \{w(x)w(x+t)+a[u(x)v(x+t)+v(x)u(x+t)]\}\,dx\le1.    \tag{3}
$$
Es la cota para la correlación de $u+c$ menos la mitad de la correlación de c. Al tener densidades los límites, los intervalos cuyos extremos convergen admiten paso al límite en los recuentos. En particular, conservando todo el núcleo y reflejando sucesivamente la franja exterior de cada lado como en (2) de [reflejos](reflejos.md),
$$
 \int_{[-l,-l/3]\cup[r/3,r]} u
 \le \sigma(\sqrt l+\sqrt r)/\sqrt2-b\le \sigma-b.          \tag{4}
$$
Usaremos $2/\sqrt3\le\sigma\le\sqrt2$ por la construcción de los tercios y la cuenta ponderada, y $b\le\sigma$ por restricción al núcleo.

## Estabilidad de las dos fronteras

Sea $\alpha=u/w$ allí donde $w>0$ y cero en los otros puntos. Probaremos que hay $A\subseteq I$ cuyo indicador tiene a lo sumo dos cambios interiores salvo nulos y
$$
 \int_I |\alpha-\mathbf1_A|\le 20000\delta.                     \tag{5}
$$
En igualdad $\delta=0$ es el [resultado de fronteras](fronteras.md). Si $\delta\ge1/20000$ basta el conjunto vacío. En otro caso fijar $m=1000\delta$, que es menor que $1/2$ y positivo.

Para $0\le t\le m$ denotar por $L(t)$ la integral en $I_t$ de
$$
 P_t(x)=\alpha(x)(1-\alpha(x+t))+(1-\alpha(x))\alpha(x+t).
$$
Esta cantidad puntual está entre $|\alpha(x+t)-\alpha(x)|$ y uno. Con $e=w-1$ sobre I se tiene
$$
 \int_{I_t} w(x)w(x+t)\,dx\ge 1-t-4\delta-2\sqrt{t\delta}.
$$
En efecto, los dos términos lineales suman $-2\delta$ menos las integrales de e en los dos extremos de longitud t, disjuntos y de contribución absoluta conjunta a lo sumo $2\sqrt{t\delta}$. El producto de los errores cuesta como mucho $2\delta$. Usar además $w(x)w(x+t)\ge1-|e(x)|-|e(x+t)|$, válido también si la derecha no es positiva. El término cruzado en (3) antes de multiplicar por a es la integral de $w(x)w(x+t)P_t(x)$. Por Cauchy y $P_t^2\le P_t$ obtenemos
$$
 L(t)\le a^{-1}(t+4\delta+2\sqrt{t\delta})+2\sqrt{2\delta L(t)}.         \tag{6}
$$
Por ello $L(t)\le 2.75m$ para todo $0\le t\le m$. En efecto, al sustituir $L(t)=2.75m$ y $t=m$ el lado derecho dividido por m es menor que 2.73 y después crece más lentamente que $L(t)/m$. Insertando esa cota en la raíz que contiene L y promediando en t se obtiene
$$
 \frac1m\int_0^m L(t)\,dt
 \le m\left(\frac{1/2+4/1000+4/(3\sqrt{1000})}{a}
                   +2\sqrt{2\cdot2.75/1000}\right)<1.5m.
$$

En $I_m$ tomar $F(x)=m^{-1}\int_x^{x+m}\alpha$. Es absolutamente continua con variación total a lo sumo $L(m)/m\le2.75$. Para un umbral $s\in[0,1]$ uniforme considerar $A_s=\{F>s\}$ en ese intervalo. El número medio de cambios del indicador es a lo sumo 2.75. Para verlo, contar cambios en mallas diádicas sucesivas. Las esperanzas son las sumas de incrementos absolutos de F en las mallas y los recuentos son crecientes al refinar. Para casi cada s el nivel $F=s$ tiene medida nula. Por continuidad todo patrón alternado de desigualdades estrictas se detecta en alguna malla, lo que basta para contar cambios salvo nulos. Así al menos una proporción $1-2.75/3=1/12$ de umbrales da a lo sumo dos cambios.

La esperanza de $\int_{I_m}|\alpha-\mathbf1_{A_s}|$ es la integral de $\alpha(1-F)+(1-\alpha)F$. Es a lo sumo $m^{-1}\int_0^m L(t)\,dt$, por promediar primero en t y usar $I_m\subseteq I_t$. Algún umbral con a lo sumo dos cambios tiene por tanto error a lo sumo $18m$. Extender el último valor del indicador hasta el extremo derecho de I cuesta a lo sumo m y da (5).

## Un intervalo interior permite rescatar una franja

Poner $E=21000\delta+\sqrt{2\delta y}$. Se cumple
$$
 \|u-\mathbf1_A\|_1\le E,\qquad
 \|v-\mathbf1_{I\setminus A}\|_2^2\le 40004\delta.                 \tag{7}
$$
En efecto, con $h=\int_I\alpha$ se tiene $\|u-\alpha\|_1\le\sqrt{2\delta h}$ y $h\le y+\sqrt{2\delta h}$, luego $\sqrt h\le\sqrt y+\sqrt{2\delta}$. Para v se usa $v=(1-\alpha)w$, la desigualdad cuadrática de la suma y (5).

Sea $H=\sigma-b\ge0$. Si $E\ge y/40$ o $H\ge 2y/9$, (2) ya se cumple. En lo que sigue $E<y/40$ y $H<2y/9$. Entonces
$$
 y<\frac{\sqrt2-2/\sqrt3}{\sqrt2-2/9}<0.22,\qquad
 b>2/\sqrt3-2(0.22)/9>1.10.
$$
Como v está soportada en $[-\min(l,r),\min(l,r)]$ y $\|v\|_2\le1$, resulta $\min(l,r)\ge b^2/4>0.30$. Por (4) y (7), ambas franjas exteriores juntas contienen menos de $2y/9+E<0.055$ de longitud de A, y cada una tiene longitud mayor que 0.20. Queda longitud positiva de A en el intervalo interior $[-l/3,r/3]$, pues $|A|\ge y-E$. Hay puntos de su complemento en las dos franjas. Por la cota de dos cambios, A ha de ser un solo intervalo interior salvo nulos. Su complemento $B=I\setminus A$ contiene un tramo de longitud mayor que 0.145 en cada extremo.

Al ser v simétrica, (7) implica
$$
 |B\mathbin\triangle(-B)|\le4\|v-\mathbf1_B\|_2^2\le8E.
$$
Si la diferencia $|l-r|$ de los radios fuese mayor que 0.145, quedaría fuera de $-I$ al menos 0.145 de B, imposible porque $8E<0.044$. Por tanto $I\setminus(-I)$ está contenido en B salvo extremos y, por reflexión, $|I\mathbin\triangle(-I)|\le8E$. Así $|A\mathbin\triangle(-A)|\le16E$ y $A\cap(-A)$ es un intervalo centrado $[-z,z]$ salvo nulos, con $2z\ge y-9E>0$. Se tiene además
$$
 \int_A v\le20000\delta+\sqrt{2\delta(y+E)}\le 2E.              \tag{8}
$$

Conservar el núcleo al radio $\min(l,r)$ y elegir las marcas de U de un solo lado con radio en $(z/9,z/3]$. Las sumas de tres elegidas caen en $(z/3,z]$ del mismo lado. Se pueden reflejar todas retirando las parejas del núcleo con radio en esta segunda franja. Es exactamente (4) de [reflejos](reflejos.md), aplicada con los radios finitos correspondientes y extremos convergentes, truncados al radio menor si hace falta. Promediando los dos signos se obtiene
$$
 b+\int_{z/9<|x|\le z/3}u(x)\,dx
 \le \sigma\sqrt{2\min(l,r)}+\int_{z/3<|x|\le z}c(x)\,dx.
$$
El primer término de la derecha es a lo sumo $\sigma$. La ganancia en u es al menos $4z/9-E\ge 2y/9-3E$ por (7). La pérdida en c es a lo sumo $2\sqrt2 E$ por (8). Esto demuestra (2).

## Consecuencia para el coeficiente general

Si $\delta\ge10^{-6}y$, entonces $\delta+\kappa H\ge10^{-6}y$. En el otro caso $E<(0.021+\sqrt{2\cdot10^{-6}})y<0.0225y$ y (2) da $H>0.019y$, suficiente para la misma conclusión. Como
$$
 1+\kappa\sigma-(b+y)=\delta+\kappa H,\qquad
 1-\sigma/\sqrt2\le y+\delta\le1000001(\delta+\kappa H),
$$
aplicar esto en una subsucesión tendiendo al coeficiente general prueba (1). El argumento usa un régimen muy estrecho de estabilidad y no optimiza las constantes.
