# Una reducción a puntos de la red en coronas desplazadas

30 de diciembre de 2026 UTC. [Problema 749](frontera.md) · [Criterio de traslaciones](traslados.md).

Para $0\le u\le1$, definir
$$
 T_u(m,n)=(m+u)^2+(n+u)^2,\qquad
 C(u)=\sup_{z\in\mathbb R}\#\{m,n\ge1:T_u(m,n)\in[z,z+1]\}.
$$
Los pares son de enteros y **ordenados**. La anchura uno se mide en radio al cuadrado. La cuestión auxiliar pide un solo centro sobre la diagonal para el que $C(u)<\infty$.

**Teorema.** Si existe un u con $C(u)<\infty$, la respuesta al [749](https://erdosproblemaday.com/problem/749) es afirmativa para todo $\epsilon>0$. Basta, equivalentemente, que exista una sucesión estrictamente creciente de enteros positivos de la forma
$$
              a_n=A n^2+B n+O(1),\qquad A>0,                    \tag{1}
$$
con multiplicidad uniformemente acotada en las sumas. No se exige una hipótesis adicional de equidistribución. Todo u con $C(u)<2^{k-1}$, para k par y $k\ge4$, tiene una constante $c=c(u,k)>0$ tal que
$$
              |u-a/q|\ge c q^{2-k}\qquad(a\in\mathbb Z,\ q\ge1).   \tag{2}
$$
Aquí q es entero. La existencia de tal centro con multiplicidad acotada queda abierta en esta nota. La reducción no dice que toda solución del 749 tenga necesariamente la forma (1).

## 1. Pasar de una cuenta a la otra

Si vale (1), trasladar los índices en un entero para que la parte lineal después de dividir por A sea $2u$ con $0\le u<1$ y completar cuadrados. Una corona del enunciado con ambos índices suficientemente grandes da pares de la sucesión con suma en un intervalo de longitud acotada. Para cada índice inicial fijado hay a lo sumo un compañero en la corona, pues el espaciado de $(n+u)^2$ es mayor que uno. Así $C(u)<\infty$. En la otra dirección, tomar
$$
              b_n=n^2+\lfloor 2un\rfloor .
$$
La igualdad $b_m+b_n=s$ implica $s+2u^2\le T_u(m,n)<s+2u^2+2$. La cota de multiplicidad es por tanto $2 C(u)$. Esta sucesión es estrictamente creciente.

## 2. Aproximaciones racionales y enteros de Gauss

Fijar k par, $k\ge4$. Para todo q suficientemente grande respecto de k y todo entero $0\le a\le q$, exhibiremos $2^{k-1}$ pares distintos con $T_{a/q}$ **igual**, e índices positivos $O_k(q^k)$. Para cada elección de signos con $\prod_{j=0}^{k-1}\epsilon_j=1$, tomar el producto gaussiano
$$
              Z_\epsilon=V\prod_{j=0}^{k-1}(2^jq+i\epsilon_j).
$$
Se elige V una sola vez para que ambas coordenadas sean enteros de $[q,2q)$ y $V\equiv i^{-k}a(1+i)\pmod q$. Entonces $Z_\epsilon\equiv a(1+i)\pmod q$ y su norma cuadrada es independiente de los signos. Su argumento varía en $O(1/q)$ alrededor del de V, que está separado de los ejes. Las dos coordenadas son por tanto positivas y de orden $q^{k+1}$ para k fijo. Dan el par
$$
           (m,n)=((\Re Z_\epsilon-a)/q,(\Im Z_\epsilon-a)/q).
$$
Los argumentos para signos distintos difieren en
$$
        q^{-1}\sum_j(\epsilon_j-\epsilon'_j)2^{-j}+O_k(q^{-3}).
$$
El primer signo distinto pesa más que el total de los pesos posteriores en la suma finita. Hay sólo un número fijo de elecciones, de modo que los argumentos son distintos para todo q suficientemente grande. Esto prueba la construcción.

Al sustituir $a/q$ por u, la diferencia entre los valores de T en dos de los pares pasa de cero a
$$
             2(u-a/q)(m+n-m'-n').
$$
Como k es par, $i^{-k}=\pm1$ y V tiene coordenadas iguales. Escribir $\arg Z_\epsilon=\pi/4+\varphi_\epsilon$. Entonces
$$
 m+n=\frac{\sqrt 2 |Z_\epsilon|\cos\varphi_\epsilon-2a}{q},
 \qquad |\varphi_\epsilon|\le 2/q .
$$
Usando $|1-\cos x|\le x^2/2$ y el módulo común $O_k(q^{k+1})$, se obtiene $|m+n-m'-n'|=O_k(q^{k-2})$. Esta observación de la primera lectura ahorra dos potencias de q.

Para $|u-a/q|\le c_k q^{2-k}$ con $c_k>0$ suficientemente pequeño las diferencias tienen módulo a lo sumo uno. Así $C(u)\ge2^{k-1}$. En particular ningún u racional tiene C finito, pues se pueden tomar denominadores múltiplos del reducido. Si $C(u)<2^{k-1}$, se obtiene (2) ajustando la constante por los denominadores pequeños. Los a fuera del intervalo ya dan un error de al menos $1/q$.

Esto descarta en (1) cualquier $B/(2A)$ racional o de Liouville, con libertad total para el error acotado. De hecho si hay aproximaciones de exponente $k-2$ a lo largo de denominadores crecientes con $q^{k-2}|u-a/q|\to0$, las coronas con $2^{k-1}$ puntos pueden tener anchura tendente a cero.

## 3. Ahorro en los coeficientes

Suponer (2) con k fijo. Poner $e(t)=\exp(2\pi i t)$ y escribir $\|t\|$ para la distancia a un entero. Para $N\to\infty$, $L=\log N$ y cualquier $\rho>0$ fijo vale
$$
 \sup_{I,t}\left|\sum_{n\in I} e(tb_n)\right|\ll_{u,k,\rho}N/L,
 \quad I\subset[1,N]\ \text{intervalo entero},\qquad
                N^{-2+\rho}\le|t|\le1/2.                          \tag{3}
$$
Se detalla la estimación para que la presencia de la parte entera no imponga otra condición a u.

**Fase cuadrática sin redondeo.** Para cualquier D entero positivo fijo, uniformemente para enteros $|h|\le L^D$, se tiene
$$
 \left|\sum_{n\in I} e(t n^2+2u(t+h)n)\right|\ll_{D,u,k,\rho}N/L^D. \tag{4}
$$
En esta prueba la letra C en un exponente $L^C$ puede crecer una cantidad acotada en cada paso y depende sólo de D y k. Si el módulo de la suma es mayor que $N/L^D$, expandiendo su cuadrado por diferencias y sumando progresiones geométricas se tiene
$$
 N^2/L^{2D}<N+2\sum_{d=1}^{\lfloor N\rfloor}
                   \min(N,1/(2\|2td\|)).
$$
El mínimo es N si la norma es cero. Así hay al menos $N/L^{2D+1}$ valores de d con $\|2td\|\le L^{2D+1}/N$ para N grande. Dos de ellos distan un entero $b\le 2L^{2D+1}$. Poner $Q=2b$, $Qt=a+\sigma$ con a entero y $|\sigma|\le 2L^{2D+1}/N$. Para todos los d anteriores,
$$
                  \|\sigma d\|\le b L^{2D+1}/N=:E.
$$
Si $\sigma\ne0$, hay a lo sumo $(2N|\sigma|+3)(1+2E/|\sigma|)$ enteros d así, por recuento de los enteros más próximos y luego de sus preimágenes. El primer factor es a lo sumo $L^C$, luego $|\sigma|\le L^C/N^2$. Esto vale también para $\sigma=0$.

Por tanto $Q\le L^C$, $|t-a/Q|\le L^C/N^2$ y $|a|\le L^C$. Por el intervalo de t se tiene $0<|a|<Q$ para N grande, así que $a+hQ\ne0$. En cada clase de n módulo Q, sustituir t por $a/Q$. La parte cuadrática se hace constante módulo uno y la razón de la progresión restante tiene fase $2u(a+hQ)$, de norma al menos $c|2(a+hQ)|^{1-k}$ por (2). Cada suma parcial en esa clase se acota por $O_u(L^C)$, admitiendo la dependencia de k. Para restituir t basta multiplicar por $e((t-a/Q)(n^2+2un))$, de variación total $O(L^C)$, y aplicar sumación por partes. Tras sumar las Q clases el resultado es $O_u(L^C)$, contradicción. Esto da (4).

**Redondeo.** Sea $f_t(x)=e(-t\{x\})$, con parte fraccionaria en $[0,1)$. Entonces $e(tb_n)=e(t n^2+2utn)f_t(2un)$. Poner $r=L^{-k}$. En cada bloque de $\lceil L\rceil$ índices consecutivos hay a lo sumo uno con $\|2un\|\le r$ para N grande. En efecto, dos de ellos darían $\|2u d\|\le 2r$ para $1\le d\le\lceil L\rceil$, imposible por (2). Por ello sólo hay $O(N/L)$ índices de excepción.

Convolucionar $f_t$ en la circunferencia con el núcleo de Fejér
$$
             J^{-1}\left|\sum_{j=0}^{J-1}e(jx)\right|^2,\qquad
                        J=\lceil L^{k+2}\rceil.
$$
El núcleo tiene integral uno y masa $O(1/(Jr))$ fuera de $\|x\|\le r$, por la cota $1/(4J\|x\|^2)$. A distancia mayor que r del salto el error es $O(r+1/(Jr))$, por la derivada acotada en ese tramo, y en toda la circunferencia es a lo sumo dos. El coste total es $O(N/L)$. El resultado de la convolución es un polinomio trigonométrico de grado menor que J con coeficientes de módulo a lo sumo uno. Aplicar (4) con $D=k+4$ para sumar todos sus términos. Esto prueba (3).

## 4. Conclusión

Si C es finito, fijar k con $C(u)<2^{k-1}$ y tomar $A_0=\{b_n:n\ge1\}$. Su recuento hasta X es $\sqrt X+O(1)$, y en $[X,2X)$ los huecos son de orden $\sqrt X$. Se satisfacen por tanto las condiciones de ventanas y vecinos del [criterio](traslados.md), por ejemplo con $\theta=1/20$ y $\delta=1/4$. Para $b_n\in[X/4,5X/4]$ los n forman un intervalo en $[1,N]$ con $N=\lceil 2\sqrt X\rceil$. Las frecuencias del criterio reducidas a $[-1/2,1/2]$ tienen módulo al menos $X^{-1+\theta/2}$, que supera $N^{-2+\theta/2}$ para X grande. Así (3) da la condición restante con $\beta=1$. La conclusión del criterio da el teorema.

## Referencias y alcance

Se buscaron *shifted annuli*, *lattice points*, *inhomogeneous spectrum*, *pair correlation*, *B2[g]*, *perturbed squares* y las versiones recientes del 749. [Marklof](https://arxiv.org/abs/math/0210197) analiza correlaciones de pares de valores de formas desplazadas bajo hipótesis diofánticas. Su teorema 1.8 usa independencia lineal sobre los racionales de las componentes junto a uno. Para desplazamientos iguales su [teorema A.5](https://arxiv.org/pdf/math/0210197#page=46) sí da correlación de pares de Poisson para centros diofánticos, reduciendo por la simetría y sobre la red completa. Una ley de segundo momento por sí sola no acota el máximo local. No se usa una hipótesis de Poisson. Los argumentos de norma de Gauss, diferenciación de sumas cuadráticas y núcleo de Fejér son herramientas clásicas. El punto de esta reducción es que, en (1), el propio tope da el control de los racionales que permite aplicar las traslaciones. No se afirma prioridad a partir de las búsquedas.

Para aplicar (2) en §3 se ha usado la forma más débil $|u-a/q|\ge c q^{-k}$. Con k igual a cuatro la cota $C(u)<8$ obligaría a que u fuera mal aproximable.

## 5. Una obstrucción uniforme comprobada en Lean

Para **todo** $0\le u\le1$ hay doce pares ordenados de enteros positivos, distintos, con coordenadas a lo sumo 1095 y valores de $T_u$ contenidos en un intervalo cerrado de longitud uno. En particular $C(u)\ge12$, incluso para u mal aproximable. El límite de coordenadas es un dato de los testigos que se comprueba en Python. La conclusión sobre C por sí sola está demostrada en Lean.

La [tabla](../../experiments/749/doce.dat) contiene 232 filas. Cada una comienza con el extremo derecho de un intervalo y continúa con seis pares que se usarán en los dos órdenes. El extremo izquierdo es el derecho precedente, empezando en cero. Para $u=a/b$ se evalúa
$$
        b(T_u(m,n)-2u^2)=b(m^2+n^2)+2a(m+n).
$$
En cada extremo, la diferencia entre el máximo y el mínimo de estas cantidades no supera b. La diferencia de T en dos puntos es afín en u, luego todas las diferencias son a lo sumo uno en el intervalo entero, aunque cambie el punto donde se alcanza el mínimo. Las filas llegan hasta uno.

[Generador de la tabla](../../experiments/749/doce.cpp) y [comprobador independiente](../../experiments/749/doce.py). Desde la raíz, en un directorio local work ya creado, se puede ejecutar

~~~sh
clang++ -O3 -std=c++17 experiments/749/doce.cpp -o work/doce
work/doce > work/doce.dat
cmp experiments/749/doce.dat work/doce.dat
python3 experiments/749/doce.py
python3 experiments/749/doce.py --lean
~~~

El buscador ordena las formas afines en el extremo actual. Entre los grupos válidos de seis consecutivas extiende el intervalo hasta la mayor frontera que encuentra comparando todas las parejas. Sólo se necesita una cobertura válida. La última orden regenera los bloques de Lean y el árbol de uniones.

En [P749Circle](../../lean/Erdos/P749Circle.lean), corona expresa una cota en todos los conjuntos finitos de pares, cap lo mismo para los totales redondeados. Se demuestra la equivalencia de existencia de cotas, con factor dos hacia las sumas y tres al regresar a las coronas. shift y transfer formalizan el cambio de centro para un conjunto dado de pares de radio común. [P749Cover](../../lean/Erdos/P749Cover.lean) verifica por reducción del núcleo las 232 filas y demuestra en lower que cualquier cota de corona es al menos doce en todo el intervalo. No necesita confiar en los programas de búsqueda ni de transcripción.

Los productos gaussianos se ilustran con [ejemplos exactos](../../experiments/749/coronas.py) y su [salida](../../experiments/749/coronas.txt). La construcción asintótica, la parte de Fourier y la implicación para 749 son demostraciones en papel. No se deduce que C sea infinito en todo centro.

## 6. Intento de anular más términos

Para conseguir acumulaciones arbitrarias aun si u sólo admite las aproximaciones de Dirichlet, ensayamos $4r+4$ factores, anulando los r primeros momentos impares de las pendientes con signo. Así el error angular al cuadrado es $O(q^{-4r-2})$. La [primera lectura de los argumentos](../review-749-argumentos.md) demuestra al final una barrera de diez productos distintos por paridad si se fijan los factores lineales de esa forma. [Revisión del determinante](../review-749-momentos.md) y [verificación independiente de la reducción y el certificado](../review-749-coronas.md). La obstrucción no controla parámetros que cambien con el aproximante.
