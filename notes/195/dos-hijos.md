# Profundidad óptima de los conflictos al conservar los dos hijos

29 de diciembre de 2026 UTC. Refuerzo de [traslaciones](traslaciones.md) y [profundidad](profundidad.md) para el modelo de [pares expuestos](masa.md) de Erdős [195](https://erdosproblemaday.com/problem/195). [Revisión independiente por IA](../review-195-16.md). La optimalidad se refiere al número de bits hasta una constante aditiva en este criterio de conjuntos sin ordenar.

## Enunciado

Usar $Q=2^{14}$ y los parámetros de [traslaciones](traslaciones.md). Sea S finito de enteros. Para $v\ge0$ el índice es v y para $v<0$ es $-1-v$. Se pide en cada uno de los dos lados y cada clase de índices módulo Q un mínimo de $100t$ índices de S en $[0,K)$ y otros $100t$ en $[4K,\infty)$, con $t\ge1$ y $K\ge Q$ enteros. Sea $R=\max_{v\in S}(1+|v|)$. Todos los logaritmos son en base dos.

Fijar un orden binario T en las etiquetas enteras y un entero $d\ge14$. Denotar por $E_d$ el número de parejas $a<b$ en S, con $a<_T b$ y $a\not\equiv b\pmod{2^d}$, para las cuales
$$
         3a-2b<2a-b<0\le 2b-a<3b-2a
$$
y estos cuatro destinos están fuera de S. Entonces
$$
                 E_d<t^2\quad\Longrightarrow\quad
                 \log(R/K)\ge 2+\frac{2^d}{96}.                   \tag{1}
$$
En particular, para detectar al menos $t^2$ parejas bastan $\log\log(R/K)+O(1)$ bits, es decir, $O(\log(R/K))$ hojas. Si S cubre $[-m,m-1]$, se puede tomar $t=\lfloor m/(500Q)\rfloor$ cuando sea positivo y $K=100Qt$.

## Los dos hijos disponibles

Suponer $E_d<t^2$ y usar el conjunto $S_0$ de [traslaciones](traslaciones.md), una vez retirados los vértices de grado al menos t en el grafo de estas parejas. Se usa el paso de anchura variable de aquella nota, **antes** de su argumento de profundidad disponible.

Recordemos sus datos. En uno de los lados consideramos un nodo V de módulo $2^j$. Las preferencias en el lado no negativo son las de T y en el negativo son las opuestas, transportadas en cada caso a los índices del lado. Sean $N=2^n$ y $j+n\le d$. V tiene N hojas locales si se separan los residuos módulo $2^{j+n}$ que contiene. Supongamos que en cada hoja hay en $S_0$ al menos $50t$ índices del lado elegido en $[0,L]$ y uno al menos $4L$. En V los índices del lado opuesto en $S_0$ están acotados por $M\ge0$, con $L\ge\max(M,2)$. Se admiten parámetros L reales, ya que en las reflexiones sólo se usan desigualdades. Denotar por $Y_i$ los máximos de las hojas del lado elegido, enumeradas por su orden en ese lado. Se cumple
$$
                   Y_i-L\ge 2(Y_{i+1}-L).                         \tag{2}
$$
En efecto, en el nodo de separación se usa el máximo y del hijo posterior, y para alcanzar el residuo r de la hoja i se reflejan los índices bajos de $2y-r\bmod 2^{j+n}$. Se pierden menos de $9t$, y el otro destino $3y-2x$ está en el hijo posterior por encima de su máximo. La [regla de reflexión](masa.md) aplica porque los dos índices se separan en los primeros d bits.

Para $n\ge10$ y $j+n<d$, escribir A para el hijo anterior de V y B para el posterior en el lado elegido.

* En **B** se mantiene la hipótesis con j aumentado en uno, $n_B=n-1$ y $L_B=L$. Son las últimas $N/2$ hojas sin modificarlas. Por (2), el máximo de B es $Z=Y_{N/2+1}$.
* En **A** usar el paso (2) de [traslaciones](traslaciones.md) con $s=n_A-n+2$, donde
$$
                         n_A=\min(2n-8,d-j-1).
$$
Se tiene $2\le s\le n-6$. Se obtienen $2^{n_A}$ hojas locales en A, con j aumentado en uno. La prueba reserva precisamente Z como último máximo para la reflexión final. Si $y_*$ es el último máximo disponible antes de Z en la lista, los índices bajos resultantes están a lo sumo en $2y_*$ y los altos son al menos $2Z-2y_*$. Como $Z\ge6y_*$, se puede usar
$$
                              L_A=Z/3 .                           \tag{3}
$$
En efecto $2y_*\le Z/3$ y $2Z-2y_*\ge5Z/3>4L_A$. También $L_A\ge4L/3\ge\max(M,2)$. Se mantiene M en los dos hijos.

Los dos pasos se aplican al mismo conjunto $S_0$. Las reflexiones prueban la presencia de índices, sin eliminarlos. No hay que repartir el presupuesto de pérdidas entre las aplicaciones en A y B. El punto de (3) es que cualquier cota inferior para el máximo de B se transmite al parámetro de partida de A.

## Inducción determinista

Para $n\ge9$ poner
$$
                 g(n)=1-(2/3)^{n-9}.
$$
Probaremos, por inducción en $d-j$, que en todo nodo como el anterior
$$
                    \log(Y_1/L)\ge 2+2^{d-j-1}g(n).               \tag{4}
$$
Para $n=9$ basta $Y_1\ge4L$. Si $n+j=d$, se puede usar en (4) el valor uno en vez de $g(n)$. En efecto (2) da $Y_1/L\ge1+3\cdot2^{N-1}$, cuyo logaritmo supera $2+N/2$ para $N\ge512$.

En los demás casos se aplican los dos pasos anteriores. El máximo de A es $Y_1$ y el de B es Z. En A podemos usar $g(2n-8)$ en la cota inductiva, incluso si $n_A<2n-8$, pues entonces se trata del caso terminal. Así
$$
 \begin{aligned}
 \log(Y_1/L)
  &=\log(Y_1/L_A)+\log(Z/L)-\log3\\
  &\ge 4-\log3+2^{d-j-2}\big(g(2n-8)+g(n-1)\big).
 \end{aligned}
$$
Aquí $4-\log3>2$ y para $n\ge10$
$$
                    g(2n-8)+g(n-1)\ge 2g(n)
$$
porque $3/2+(2/3)^{n-8}\le2$. Esto prueba (4).

El argumento de localización y cierre al final de [traslaciones](traslaciones.md) da por contraposición un nodo de módulo 16 con 1024 hojas que satisface las hipótesis con $L\ge K$. En detalle, si no lo hubiera, en todo nodo con al menos 4096 hojas módulo Q los índices del hijo posterior de cada lado estarían acotados por el máximo opuesto más $4K$. Dos reflexiones sucesivas producirían en caso contrario el nieto con los máximos y las semillas requeridos. Aplicando la cota en ambas mitades y sus primeros hijos en cada orden, se evitarían las zonas excepcionales de $Q/8$ hojas por lado en el emparejamiento final. Los descartes sumarían a lo sumo $3Q/8$ de las $Q/2$ hojas candidatas y menos de $9t$ de las al menos $98t$ etiquetas altas de la hoja escogida. Esto produciría una arista de profundidad uno entre dos vértices escogidos para no ser vecinos, imposible.

En ese nodo inicial $n=10,\ j=4$ y $g(n)=1/3$. Con $R\ge Y_1$ y $L\ge K$, (4) da (1). ∎

La [revisión 16](../review-195-16.md) incluye también un ajuste opcional de la función g que permite reemplazar 96 por 42. La comprobación de parámetros está en [depth.py](../../experiments/195/depth.py).

## La otra dirección

Para d arbitrario grande usar el último ejemplo de [profundidad](profundidad.md), con $H=2^d$ hojas por T. Dar a las etiquetas de la hoja i todos los índices de su residuo hasta $5K\,4^{H-i}$ en el lado no negativo y hasta $5K\,4^{i-1}$ en el negativo. Tomar $K=100Qt$. Se cubren todos los índices de 0 a $5K-1$ en ambos lados, por lo que se cumplen las hipótesis. La prueba de aquel ejemplo da $E_d=0$ y aquí $R\le 5K\,4^{H-1}+2$. Por tanto $\log\log(R/K)\le d+O(1)$, mientras que d bits no bastan siquiera para una pareja. Esto justifica el orden de magnitud con error aditivo acotado. La configuración no pretende ser un prefijo ordenado de una enumeración evitante.
