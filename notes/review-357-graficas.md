# Lectura adversarial de las gráficas polinómicas

La extracción de una marca por abscisa pierde a lo sumo $\lfloor2CN/M\rfloor+1$ por posición, y la posterior extracción por congruencia impone orden estricto en k por $B\ge cN$. Ni el origen ni un límite superior de B son necesarios. La fórmula de cofactores elimina los términos de grado inferior a d, incluido el término lineal de la representación. Las dos sumas por partes eliminan el primer índice y la primera marca. El exponente de H en (5) es $d+2(e+1)=d^2+2$.

Para h fijado como tupla de d saltos, el número de posibles R es $O(1+NA/M)=O(A)$ incluso cuando el coeficiente principal sea nulo. La suma de $1/|b|$ se toma sobre enteros, por lo que los signos cuestan un factor dos. Dentro de cada escala de amplitudes los intervalos de medias de ventanas separadas por d inicios sí son disjuntos, y sus extremos iniciales se separan al menos en D. Después de las supresiones se cuentan tramos consecutivos originales, evitando crear ventanas nuevas no controladas. Si se anulan todos los determinantes de índices las interpolaciones se pegan por tener d abscisas comunes.

En los tramos afines (6) se aplica antes de borrar bloques largos. El corte por signo deja a lo sumo dos intervalos, de forma que el valor absoluto de la desviación sumado con pesos t está acotado por $4CN$ en cada tramo, aun si B es mucho mayor que N. La suma sobre t y h y las tres potencias de H finales son correctas. No veo objeción al enunciado.

## Refuerzo posible por otro determinante

Mantener H y poner $K=H$. En cada tramo no afín, cortar la gráfica de F por los ceros de su derivada. Hay a lo sumo d trozos. Sea $k=\deg F\ge2$, y tomar en uno de ellos $X'$ distancia entre las abscisas extremas retenidas, Y diferencia de los índices. Se tiene $X'\ll Y\le N$ y por monotonía todo el intervalo continuo entre esos extremos verifica la misma cota Y de oscilación vertical. La interpolación en $k+1$ abscisas reales equiespaciadas da para el coeficiente principal $\alpha$ de F la cota $|\alpha|\ll_d Y/(X')^k$. Los trozos de un solo punto se cuentan por separado.

Poner $n=\lceil\log(2N)\rceil$, $m=k(n+1)$. Para cualesquiera m puntos retenidos, el determinante con columnas $x^i F(x)^j$, $0\le i<k$, $0\le j\le n$, ordenadas por grado, es un entero no nulo, pues vale el Vandermonde por $\alpha^{kn(n+1)/2}$ y los puntos de evaluación tienen ambas coordenadas enteras. Si las abscisas están en longitud D,
$$
 1\le D^{m(m-1)/2}|\alpha|^{kn(n+1)/2},
 \quad D\ge |\alpha|^{-n/(k(n+1)-1)}\gg_d X'/Y^{1/k}.
$$
En la última desigualdad, el exponente difiere de $1/k$ en $O_d(1/n)$ y $1/N\le(X')^k/Y\ll_d N^k$, por lo que la pérdida es acotada. Agrupar puntos consecutivos en lotes de m da $O_d(\sqrt{Y}\log(2N))$ puntos.

Se puede omitir el logaritmo eligiendo n fijo para $k\ge3$. En efecto el exponente sobre $X'$ que queda en la cota del número de puntos es $1-kn/(k(n+1)-1)$, y sumado al exponente de Y da $(k-1+n)/(k(n+1)-1)\le1/2$ para $n\ge2$.

Para $k=2$ se puede sustituir el determinante de lotes por un recuento de raíces modulares. Si hay tres puntos o más, escribir $F(x)=(Ax^2+Bx+C)/D_0$ con $D_0>0$ y $\gcd(A,B,C,D_0)=1$. El primer determinante de tres puntos muestra $D_0\le(X')^3$ por Cramer. Además $1/D_0\le|\alpha|\ll Y/(X')^2$. Para cada potencia exacta $p^e$ de $D_0$, si p divide A entonces el término lineal da a lo sumo una clase módulo $p^e$ por levantamiento de raíz simple, o no hay raíz. Con A unidad y p impar completar cuadrado reduce a $u^2\equiv b\bmod p^e$. Si $b\equiv0$, hay una clase módulo $p^{\lceil e/2\rceil}$. En otro caso se requiere $v_p(b)=2h<e$ y hay a lo sumo dos clases módulo $p^{e-h}$. Así para $p\ge5$ la densidad no supera $p^{-e/2}$ y para tres hay a lo sumo una pérdida absoluta.

Para dos, si A y B son impares las raíces son simples, a lo sumo dos. Con B par y A impar se completa el cuadrado y se admiten hasta cuatro raíces para la parte unitaria porque para dos unidades $u,v$ una de $u-v,u+v$ tiene valoración exactamente uno. Así se pierde otro factor absoluto. Por CRT hay a lo sumo $4\cdot 2^{\omega(D_0)}$ progresiones de densidad total $O(1/\sqrt{D_0})$, de modo que su contribución es
$O(X'/\sqrt{D_0}+D_0^{1/6})=O(\sqrt Y)$. Cauchy y $\sum Y\le N$ dan un total no afín $O(\sqrt{NJ})$.

En los afines mejorar la separación entre dos medias de bloques con longitud t común a t, por la separación entera de los incrementos ordenados. Ahora para h y t fijos resulta $1+2D/t^2$ y la suma global es $O(H^2+D\log(2H))$. Basta elegir $D=\sqrt{NJ/\log(2H)}$, quedando un total $O(\sqrt{NJ\log(2H)})$. Este último factor logarítmico no se elimina en este argumento.

## Lectura de la transcripción de §5

La versión con $n=\lceil\log(2N)\rceil$ coincide con el primer argumento determinantal, incluido el rango de oscilación real, los exponentes del producto de coeficientes y la absorción de las diferencias de exponentes por $O_d(1)$. Los puntos solitarios también cuestan $O_d(J)$ al agrupar las partes. En el caso afín ya se aplica la optimización $D=\sqrt{JN/\log(2H)}$. Si $d=2$ sólo hay tramos afines, lo que justifica el exponente reducido en ese caso. El refinamiento modular del presente dictamen es opcional y (7) se sostiene sin él.
