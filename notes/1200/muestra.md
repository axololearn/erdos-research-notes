# Predecir clases de una cobertura sin ver los primos pequeños

30 de diciembre UTC. [Fuentes y problema](frontera.md). Se dan una sola vez las clases de los primos observados. No se permite consultar un símbolo posteriormente para comprobar si la predicción acierta. La construcción tiene coste de búsqueda grande y no afirma tiempo polinómico.

## 1. Resultado

Sean K positivo fijo y $y=N^\theta$ con $0<\theta<1/2$. También se permite $1/2\le\theta<1$ si se está en el rango de supervivencia de [uniforme](uniforme.md) o de [retardo](retardo.md). Tomar un entero impar $r\ge1$ con
$$
                           K^r/r!\le e^{-K}/2 .
$$
Poner $L=\log N$. Existen $c,c_0,\rho_0>0$ dependiendo sólo de los parámetros fijos con la propiedad siguiente.

Una asignación fija elige una clase por cada primo que emplea hasta N y el símbolo de omisión en los demás. Suponer coste total $\le K$ y que cubre al menos $(1-c_0)N$ posiciones de $[1,N]$. Se revela cada símbolo para $p>y$ con probabilidad $\rho$, independientemente, donde
$$
                      L^{-1/(3r)}\le\rho\le\rho_0 .
$$
No se revela nada para $p\le y$. Hay una sola regla aleatoria, independiente de la asignación, que produce para cada primo no observado mayor que y una lista $A_p$ con
$$
 |A_p|\le (1+p^2/N)L^5,\qquad
 \sum_{\substack{p>y\ \mathrm{empleado,\ no\ observado}\\ b_p\in A_p}}
                    \frac1p\ge c\rho^{r-1}.                        \tag{1}
$$
La cota de tamaño es determinista. Para cada asignación la cota de aciertos se cumple salvo probabilidad $O(N^{-10})$, con probabilidad sobre la muestra y las monedas internas de la regla. Se puede exigir $p\le N/L^6$ en la suma por Mertens y el teorema de los primos, pues lo que se pierde es $O((\log L)/L)$.

La conclusión también vale para los símbolos grandes que **admiten** alguna terminación por los pequeños con esas propiedades. Basta elegir una para la prueba. Para una fracción de muestra fija arbitrariamente pequeña se predice una masa recíproca constante. Para $\rho$ tendiendo a cero como en el enunciado la garantía es menor pero continúa excediendo el coste de adivinar al azar con esas tallas lejos del extremo.

## 2. Un instante con diferencia detectable

Para la prueba solamente, tomar T el conjunto libre tras usar los primos pequeños de la asignación. Su densidad z cumple $z\ge z_0>0$ uniformemente por [uniforme](uniforme.md) o [retardo](retardo.md). Sea M la multiplicidad en los primos empleados mayores que y y m su coste. Escribir
$$
 F(t)=\frac1N\sum_{x\in T}(1-t)^{M(x)} .
$$
Aquí F es un polinomio específico de la asignación. Se tiene $F(1)\le c_0$ y $F(t)\ge z-(K+1)t$ para $0\le t\le1$ por el primer momento y los redondeos. Fijar $\rho_0<1/2$ tan pequeño que $F(t)\ge z_0/2$ para $t\le\rho_0$.

Tomar $s=1-\rho/(4r)$, $t_j=1-s^{r+j}$ con $0\le j\le r$. Todos los $t_j$ están entre $\rho/8$ y $\rho/2$. Para
$$
             P(u)=\prod_{i=1}^r\frac{u-s^i}{1-s^i}
                   =\sum_{j=0}^r a_j u^j
$$
se tiene $P(1)=1$, $P(s^k)=0$ para $1\le k\le r$ y
$$
       -\binom{k-1}r\le P(s^k)\le0 \quad(k>r).
$$
Se usa r impar y $s^i(1-s^{k-i})/(1-s^i)\le(k-i)/i$, comparando medias de las progresiones geométricas. También $\sum|a_j|\ll_r\rho^{-r}$.

De aquí
$$
 \sum_j a_j F(t_j)=\frac1N\sum_{x\in T}s^{rM(x)} P(s^{M(x)})\le c_0 .
$$
Mientras, tomando W de Poisson de media m, se tiene
$$
 \sum_j a_j e^{-mt_j}=\mathbb E[s^{rW}P(s^W)]
         \ge e^{-m}-\mathbb E\binom Wr\ge e^{-K}/2.
$$
El último momento es $m^r/r!$. Con $C=F(t_0)e^{mt_0}\ge z_0/2$ y $c_0=z_0 e^{-K}/8$, se deduce que en algún $t_j$ se cumple $|F(t_j)-C e^{-mt_j}|\gg\rho^r$. Por el teorema del valor medio para $e^{mt}F(t)$, hay $t\in[\rho/8,\rho/2]$ con
$$
                         |F'(t)+m F(t)|\gg\rho^{r-1}.               \tag{2}
$$
Se puede tomar t en una malla fija de paso a lo sumo $N^{-3}$ en ese intervalo con $O(N^3)$ puntos, pues $|F''|\le N^2$, $|F'|\le N$ y los errores de orden $1/N$ son despreciables. De momento t puede depender de la asignación, nunca de la muestra.

## 3. Listas por una submuestra

Realizar la muestra mediante etiquetas independientes uniformes en $[0,1]$, considerando observados los primos con etiqueta $\le\rho$. Dada la muestra basta sortear etiquetas independientes uniformes en $[0,\rho]$ para los observados. Denotar por $J_t$ la submuestra de etiquetas $\le t$ y por U el subconjunto de T que tampoco se cubre en esa submuestra. En esta sección t es el punto de (2). Sea $m_t$ el coste de los primos empleados mayores que y **fuera** de $J_t$. Con probabilidad $1-O(N^{-12})$ se cumplen simultáneamente
$$
 \begin{aligned}
     |U|/N&=F(t)+O(1/L),\\
     m_t&=(1-t)m+O(1/L),\\
     \frac1N\sum_{x\in U} M(x)&=-(1-t) F'(t)+O(1/L).
 \end{aligned}                                                     \tag{3}
$$
Son igualdades exactas en esperanza sin errores. Para la tercera suma primero restringir a $M\le 200L/\rho$, pues la probabilidad de que U contenga algún punto de mayor multiplicidad es $\le N\exp(-25L)$, y hasta en esperanza el coste del recorte es a lo sumo N veces esa cantidad. En las tres magnitudes así acotadas, cambiar una etiqueta modifica el resultado a lo sumo $400L/(p\rho)$. Por la desigualdad de diferencias acotadas y $\sum_{p>y}1/p^2\ll1/(y L)$, se paga $O(\exp(-c_1 y\rho^2/L^3))$ para errores de $1/L$.

Calcular $d(p,a)$ de [listas §2](listas.md) con U en vez de T. En la suma siguiente se consideran los primos empleados mayores que y fuera de la submuestra. Como M en U sólo tiene contribuciones de éstos,
$$
    \left|\sum_p d(p,b_p)/p\right|=
    \left|\frac1N\sum_{x\in U} M(x)-m_t |U|/N\right|\gg\rho^{r-1}
$$
por (2) y (3). Formar una lista con todos los $|d(p,a)|>1/L$ salvo que exceda el tamaño permitido en (1), caso en que se toma vacía. La misma gran criba de listas §2 da coste $O(L^{-2})$ en los primos con exceso. En efecto por franja $(Q,2Q]$ se dispone de $1+4Q^2/N$ y cada exceso consume al menos $L^3(1+Q^2/N)/(2Q)$. También $|d(p,a)|\le2$, de modo que el coste W de los aciertos de lista fuera de $J_t$ es
$$
                           W\ge c_2\rho^{r-1}                       \tag{4}
$$
para cierta $c_2>0$, pues se pierde como mucho $O(L^{-2}+K/L)$ en la suma anterior.

## 4. Elegir las listas sin conocer T ni t

Ensayar todos los puntos t de la malla y todos los conjuntos T que se pueden obtener a partir de los símbolos hasta y, incluyendo omisiones. Para cada ensayo construir sus listas a partir de $J_t$ y de T como en §3. Escribir W para el coste de los aciertos fuera de $J_t$ en ese ensayo y R para el coste de los aciertos observados fuera de $J_t$. Sólo R es necesario para la regla.

Para cada ensayo fijo, condicionalmente a $J_t$, se conoce matemáticamente W al estar fija la asignación original. R es la suma de los pesos de W tras muestrear cada uno con probabilidad $\beta_t=(\rho-t)/(1-t)\in[\rho/2,\rho]$ independientemente. Así, con error de probabilidad
$$
                     2\exp(-c_3 y L\rho^{2r}),
$$
se cumple $|R/\beta_t-W|\le c_2\rho^{r-1}/8$, por diferencias acotadas y la misma suma de cuadrados de los pesos. El número de ensayos es a lo sumo $O(N^3)\prod_{p\le y}(p+1)=\exp(O(y))$. Como $L\rho^{2r}\ge L^{1/3}$, esas desigualdades se cumplen simultáneamente salvo probabilidad $O(N^{-12})$, sin depender de la separación entre t consecutivos.

Elegir un ensayo que maximice $R/\beta_t$. Por (4) el valor máximo es al menos $(7/8)c_2\rho^{r-1}$. En el ensayo elegido el coste de aciertos que sigue oculto es
$$
              W-R\ge (1-\rho) R/\beta_t-c_2\rho^{r-1}/8
                        \ge (5/16)c_2\rho^{r-1}.
$$
Esto demuestra (1). Aunque la lista se obtiene sin clases pequeñas, se permite enumerar todas sus asignaciones en el procedimiento de decisión. La posibilidad de predecir clases no excluye por sí sola una terminación excepcional.
