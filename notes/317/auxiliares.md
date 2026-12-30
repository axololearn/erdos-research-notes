# Orden del logaritmo del número de partes

Se puede aumentar el número de partes de [ramas](ramas.md) hasta
$$
                  J=\exp(o(N/\log N))
$$
sin cambiar su conclusión ni las demás hipótesis. Este orden para $\log J$ es óptimo para una obstrucción uniforme en los polinomios lineales, como se explica en §4.

## 1. Muchas opciones de ajuste

Mantener K fijo y elegir luego un parámetro fijo $T>K+1$. Conservar los primos activos $\mathcal P$, las letras por primo, los $s_i$ y la malla de denominador Q de ramas §2. Introducir el conjunto auxiliar de primos
$$
     \mathcal B=\{q:N/(2T)<q\le N/T\},\qquad R_*=\prod_{q\in\mathcal B}q.
$$
Son disjuntos de los anteriores y de los que dividen Q. Para cada i y cada subconjunto de $\mathcal B$ sumar sus recíprocos a $s_i$. Como la suma auxiliar es $o(1)$, todavía hay una traslación adicional $m/Q$ que deja el resultado en $I_i$, representable como en ramas §2. Elegir una por subconjunto e índice. Los valores así obtenidos fijada la palabra son distintos, pues reducir la diferencia multiplicada por $Q R_*$ módulo un primo de la diferencia simétrica de los subconjuntos da una unidad. Se dispone por tanto de un producto de $L^r$ valores con
$$
             L=2^{|\mathcal B|},\qquad \log L\sim
                       \frac{(\log 2)N}{2T\log N}.
$$
Se cumple $L/J\to\infty$. La corrección completa es ahora un entero de módulo a lo sumo $Q R_*$ dividido por $Q R_*$.

## 2. Promediar los determinantes

Proceder como en ramas §§2–3, con $Q R_*$ en lugar de Q, sin exigir consecutividad a los enteros de corrección. Ahora los determinantes de las fibras de la parte elegida verifican
$$
           \log|\Delta|\ll_{r,d} N/T
$$
para N suficientemente grande según T, por el teorema de los números primos. Poner $b=A_K^{-r}$ como en ramas. El argumento de Hoeffding y Markov muestra que el número de primos con alguna letra de probabilidad condicionada a E menor que $b/2$ es $O_{K,r}(1+\log J)=o(N/\log N)$.

Entre los restantes, descartar los p tales que **alguna** letra sólo aparezca en palabras de E con $p\mid\Delta$. Para tal p,
$\Pr(p\mid\Delta\mid E)\ge b/2$,
donde la notación significa la probabilidad de divisibilidad condicionada a E. Por linealidad de la esperanza, su peso total en $\log p$ es por tanto a lo sumo
$$
           \frac{2}{b}\mathbb E[\log|\Delta|\mid E]
                               \ll_{r,d} N/(bT).
$$
Esta cuenta evita perder el tamaño de una lista de palabras que cubra las letras.

## 3. Límite

En todos los demás primos de $\mathcal P$ se aplica ramas §5 usando para cada letra su propia palabra de E con determinante invertible. Se puede usar $Q R_*$ porque está libre de esos primos. Fuera de ellos la pérdida total de ramas (2) es $O_{r,d}(N/T)$ usando una sola fibra.
Resulta
$$
  \frac{\log(D/|c|)}W\le
  -\sum_{k\le K}\frac{1-1/A_k}{k(k+1)}
  +O_{r,d}\left(\frac{1}{bT}\right)+o(1)
$$
para K,T fijos. Elegir primero K y luego T según el error pedido, y finalmente N. Esto prueba el refuerzo, simultáneo como antes para todos los polinomios de grado acotado en cada variable.

## 4. Por qué importa el número de casos

Para dos coordenadas, ambas con corte N, usar el dominio completo y
$R=\prod_{N/2<p\le N}p$. Clasificar las dos sumas por los residuos de $L_N x_i$ en esos primos. Hay a lo sumo $9^{\pi(N)}=\exp(O(N/\log N))$ clases por los tres dígitos disponibles. En cada clase hay un polinomio lineal $P=uX_1+vX_2$ no nulo con
$$
          \max(|u|,|v|)\le\sqrt R,\qquad
                    R\mid L_N P(x)
$$
en toda la clase. En efecto por el principio de las casillas dos parejas de enteros entre cero y $\lfloor\sqrt R\rfloor$ dan el mismo residuo de la combinación módulo R y basta restar. Puede variarse cada suma en la clase independientemente en al menos dos formas usando el denominador 1 sin cambiar los dígitos grandes, por lo que D está definido. Se obtiene en cada parte
$$
       \log(D/|c|)\ge\tfrac12\log R-\log L_N=(-3/4+o(1))N ,
$$
mientras $W=N$ y $\kappa>3/4$. Esto refuta el enunciado de divisor para esta cantidad de partes. No demuestra que P sea no nulo en las sumas extremas.
