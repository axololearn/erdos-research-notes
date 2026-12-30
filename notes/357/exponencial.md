# Marcas exponenciales para casi todas las escalas

30 de diciembre de 2026 UTC. [Pregunta de Erdős y Harzheim](frontera.md). Las [sumas cortas de Cinna Davis](https://itsdavis.com/solved-conjectures/results/erdos-357-distinct-consecutive-sums/short-lengths/) proporcionan un ejemplo de densidad positiva que satisface la condición hasta longitudes que crecen con N. Sus escalas se eligen mediante aproximación simultánea de los logaritmos de primos. Se usa aquí la fórmula exponencial de esa prueba en sentido inverso, junto con un recuento de ocupación. Las [ventanas de primos](https://itsdavis.com/solved-conjectures/results/erdos-357-distinct-consecutive-sums/prime-windows/) de Davis señalan el perfil exponencial como excepción al criterio sobre las pendientes.

## Resultado

Fijar $C\ge 1$ y $0<\eta<1/2$. Sea T grande, escribamos
$$
 H=\left\lfloor\frac{\sqrt{\log T}}{(\log\log T)^2}\right\rfloor,\qquad
 K=\lfloor\log H\rfloor,\qquad R=\frac{\log\log T}{\log\log\log T}.
$$
Salvo un conjunto de parámetros $t\in[T,2T]$ de medida a lo sumo
$$
               T\exp\big(-(\log T)^\eta\big),                 \tag{1}
$$
vale lo siguiente. También hay a lo sumo (1) enteros excepcionales. Para $S\subset [0,Ct]\cap\mathbb Z$ supongamos dadas marcas enteras crecientes $X_i$, $i\in S$, con
$$
                |X_i-b-At^2 e^{i/t}|\le E
                 \quad(i\in S),\qquad 0<A\le C,\quad E\ge0
$$
y b real arbitrario. Basta que sean distintas entre sí las diferencias $X_j-X_i$ para $i,j\in S$ con $1\le j-i\le2HK$. Entonces
$$
                 |S|\ll_{C,\eta} t\sqrt{(E+1)/R}.             \tag{2}
$$
La excepción se elige antes de S, de los coeficientes y de los errores. En particular con $E=o(R)$ ni siquiera se puede mantener una proporción positiva de índices. El enunciado incluye marcas desplazadas por una constante arbitraria y no exige convexidad. No decide qué ocurre en las escalas excepcionales ni cuando las marcas no siguen este modelo.

## Primos con fases cercanas

Poner $Q=\lceil H\log H\rceil$. Para cualquier $0<\beta<1$ existe $c_\beta>0$ tal que, fuera de un conjunto de medida $\le T\exp(-H^\beta)$, hay
$$
                 r=\left\lfloor c_\beta\frac{\log H}{\log\log H}\right\rfloor
$$
primos distintos p entre H y $2H$ y enteros $n_p$ con
$$
              t\log p=n_p+\xi+\epsilon_p,\qquad
              0\le\xi<1,\qquad |\epsilon_p|\le 2/Q.           \tag{3}
$$

Primero distribuir m puntos independientes uniformes en el círculo, donde m es el número de esos primos, $m\asymp H/\log H$ por el teorema de los números primos. La probabilidad de que ninguna de Q cajas iguales reciba r puntos es
$$
 \ll \sqrt m\,\exp\left(-Q e^{-\lambda}\lambda^r/r!\right),
               \qquad \lambda=m/Q.
$$
En efecto, las ocupaciones tienen la ley de Q variables independientes de Poisson de media $\lambda$ condicionada a que sumen m, como resulta de multiplicar las probabilidades. El condicionamiento cuesta a lo sumo $O(\sqrt m)$ por Stirling. Sin él, basta excluir el valor r en cada caja. Ahora $\lambda\asymp(\log H)^{-2}$ y
$$
     Q e^{-\lambda}\lambda^r/r!\ge H^{1-3c_\beta-o(1)}.
$$
Elegir $3c_\beta<1-\beta$.

Para comparar con los puntos $t\log p\bmod 1$, tomar t uniforme en $[T,2T]$ y sumar a cada coordenada, de manera independiente de t y de las demás, una variable circular de densidad proporcional a
$$
     \left|D^{-1}\sum_{d=0}^{D-1}e^{2\pi i d x}\right|^{2l},
              \qquad D=16Q,\qquad l=\lceil 2\log H\rceil .
$$
Es un polinomio trigonométrico de grado $M=l(D-1)$. Fuera de $\|x\|_{\mathbb R/\mathbb Z}\le 1/Q$ la base es a lo sumo $Q/(2D)$ por la suma geométrica. La integral antes de normalizar es $\gg1/(Dl)$, restringiendo a $|x|\le1/(20Dl)$ y usando que las partes reales de los sumandos son al menos $\cos(\pi/(10l))$. Por la cota de la unión, con probabilidad al menos $1/2$ todos los errores circulares son a lo sumo $1/Q$.

La densidad conjunta de los puntos perturbados difiere de uno uniformemente en a lo sumo
$$
             (2M+1)^m(2H)^{mM}/T = T^{-1+o(1)} .
$$
En efecto los coeficientes de cada densidad tienen módulo a lo sumo uno. Para cada vector entero no nulo $|k_p|\le M$, el coeficiente de la ley sin perturbar se acota al integrar en t por
$1/(T|\sum k_p\log p|)$. La suma es el logaritmo del cociente de dos enteros distintos a lo sumo $(2H)^{mM}$ por factorización única, luego su módulo es al menos $(2H)^{-mM}$ por el teorema del valor medio. Finalmente $mM\log(2H)\ll H^2(\log H)^2=o(\log T)$. Se suman los coeficientes del polinomio de densidad, una suma finita.

Si falla (3) y los errores circulares son a lo sumo $1/Q$, no habrá r puntos perturbados en una caja, pues su centro serviría para (3). La probabilidad de fallo es a lo sumo dos veces la de falta de ocupación tras perturbar. Las cotas anteriores demuestran la afirmación. Para enteros t permitimos $3/Q$ en (3). Si falla la condición ampliada en un entero, falla la original en los puntos reales a distancia a lo sumo $1/(Q\log(2H))$ de él. Los intervalos son disjuntos y al recortarlos en los extremos retienen por lo menos la mitad de su longitud. Elegir $2\eta<\beta<1$ absorbe este factor de pérdida y da (1) en ambos casos.

## Comparación de las diferencias

Usar un conjunto de r primos de (3) con la tolerancia $3/Q$. Para cada p contar las parejas de índices en S con separación $h=sp$, $1\le s\le K$. Hay al menos
$$
                    c_C |S|^2 K/t-|S|/2                        \tag{4}
$$
parejas. En cada clase módulo p se divide la progresión completa de índices en trozos de K posiciones, salvo el último, antes de intersectar con S. Hay a lo sumo $(Ct+1)/K+p\ll_C t/K$ trozos. Se suman los binomios de las ocupaciones y se usa Cauchy.

Fijar s y, para cada pareja $(i,i+sp)$ de cualquiera de estos primos, anotar la etiqueta
$$
                   z=i+\lfloor sp/2\rfloor+n_p.
$$
Los $n_p$ se hallan en un intervalo de longitud $t\log 2+O(1)$, así que hay $O_C(t)$ etiquetas. Para la diferencia exponencial sin errores vale la identidad
$$
  At^2 e^{i/t}(e^{sp/t}-1)=
       Ats\exp\left(\frac{z+\{s/2\}+\xi+\epsilon_p}{t}\right)
       U\left(\frac{sp}{2t}\right),
       \qquad U(u)=\frac{\sinh u}{u}.
$$
Aquí $\{s/2\}$ es la parte fraccionaria, pues los primos son impares. Al quitar $\epsilon_p$ y reemplazar U por uno, el error es
$$
      \ll_C tHK\left(\frac{1}{tQ}+\frac{(HK)^2}{t^2}\right)\ll_C 1
$$
por $U(u)=1+O(u^2)$ cerca del origen. Por tanto para s y z fijos las diferencias enteras caen en un intervalo de longitud $4E+O_C(1)$. Las parejas son distintas, ya que la separación recupera p para s fijo. Por hipótesis hay a lo sumo $O_C(E+1)$ de ellas.

Sumando en z y s y usando (4) se obtiene
$$
             r(c_C |S|^2 K/t-|S|/2)\ll_C Kt(E+1).
$$
Si el segundo término entre paréntesis alcanza la mitad del primero se tiene $|S|\ll_C t/K$. En caso contrario se tiene $|S|\ll_C t\sqrt{(E+1)/r}$. Ambas cotas dan (2), pues $r\asymp_\eta R$ y $K\gg\sqrt R$.

## Alcance de la verificación

En [P357Exp](../../lean/Erdos/P357Exp.lean), sparse da la cota finita
$$
 |P| |S|^2 K\le (N+2HK)(|P||S|+2 W K|Z|)
$$
para $S\subseteq[0,N]$, $0<p\le2H$ en P y diferencias distintas para separaciones entre uno y $2HK$. Se supone que toda pareja a distancia $sp$ tiene etiqueta en Z y que para cada s y etiqueta sólo se admiten W valores posibles de la diferencia. Se puede tomar $N=\lfloor Ct\rfloor$, $W=O_C(E+1)$ y $|Z|=O_C(t)$ por la comparación exponencial anterior. El universo Z de etiquetas puede trasladarse si se necesita, aunque los $n_p$ aquí son positivos para T grande. Lean verifica el troceo, Cauchy, el doble recuento y la inyectividad. La estimación de medida, la ubicación de las diferencias en un intervalo corto y los límites se prueban en papel.

[Control de la estimación de medida](../review-357-fases.md) y [lectura del argumento de índices dispersos](../review-357-exponencial.md). El parámetro t corresponde al K de Davis, media unidad mayor que su parámetro de aproximación. Davis elige una escala favorable para cada N grande. Aquí se descartan las demás salvo un conjunto de medida pequeña. Esto es compatible con que cada una de las ventanas que necesita Davis contenga algún parámetro excepcional.

## Ejemplo reproducible

Para $n=12271$ considerar $X_i=\lfloor n^2(1+1/n)^i\rfloor$ en los índices pares de $[0,n]$. El [programa de fases](../../experiments/357/fases.py) comprueba con racionales que para $p=11,13,17$, los números $\log(17/p)/\log(1+1/n)$ difieren de $5342,3292,0$, respectivamente, en menos de $1/100$. Para encerrar cada logaritmo suma los primeros 16 términos de $2\operatorname{arctanh}(x)$ y mayoriza el resto geométricamente. Para las marcas usa intervalos de extremos enteros divididos por $2^{96}$ y comprueba que ambos extremos se redondean hacia abajo al mismo valor.

Los huecos de las marcas retenidas son positivos y estrictamente crecientes. Para $s=2$ y etiqueta trasladada 21 se obtiene
$$
 X_{5374}-X_{5352}=X_{3326}-X_{3300}=X_{38}-X_4=417911.
$$
De las 3451 etiquetas impares ensayadas hubo 1432 igualdades triples. Es un ejemplo finito. La estimación de medida no depende del experimento. Para rachas enteras admitiendo perturbaciones polinómicas adicionales véase [la ampliación](perturbacion.md).
