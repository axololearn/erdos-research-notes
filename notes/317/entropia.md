# Coeficientes de cero a d en la transición modular de Chen

30 de diciembre de 2026 UTC. Adaptamos [Pengcheng Chen, §§2–4](https://hexagonmath.org/pdf/2611.01291v1#page=5) al alfabeto fijo $\{0,\ldots,d\}$ de [local](local.md). Tanto la separación por primos como la estimación de colisiones y la atenuación de Fourier son de Chen. La variación de alfabeto se usa en los conjuntos de valores racionales, manteniendo una de sus familias de denominadores con elecciones binarias.

## 1. Resultado

Para un conjunto finito E de enteros positivos escribir $T_d(E)$ para las sumas de sus recíprocos con coeficientes de cero a d, $s_d(E)=\log|T_d(E)|$. Para E un intervalo inicial de longitud n usamos n como argumento. Definir
$$
 b_d(P)=\min\{n:s_d(n)\ge\log P\},\qquad L=\log P,\qquad \lambda=\log L.
$$
Para todo t fijo positivo
$$
 s_d(\lfloor tn\rfloor)\sim t s_d(n),\qquad s_d(\lfloor t b_d(P)\rfloor)\sim tL.
$$
En particular $b_d(2P)\sim b_d(P)$ y $b_d(P^t)\sim tb_d(P)$.

Fijar $t>1$. Salvo $O_{d,t}(P\exp(-c\lambda^2))$ primos $p\in[P,2P]$, con algún $c>0$, las siguientes dos afirmaciones se cumplen simultáneamente.

* Si $m=\lfloor t b_d(P)\rfloor$, todos salvo $\le p e^{-3\lambda^2}$ residuos módulo p se representan en $T_d(m)$ con suma real $o(1)$.
* Si $m=\lfloor2t b_d(P)\rfloor$, **todos** los residuos se representan así.

En ambas afirmaciones el error en la suma es uniforme. Incluso se pueden restringir los denominadores a un conjunto de suma de recíprocos $O_{d,t}((\log\lambda)^2/\lambda)$ independiente de p en cada caso.

## 2. Recursión

Para n grande tomar $y=4n/\log n$. Por cada primo $r\in(y,n]$ tomar el bloque $V_r$ de sus múltiplos hasta n y poner $k_r=\lfloor n/r\rfloor$. Estos bloques son disjuntos. En una igualdad de sumas, multiplicar por r y reducir módulo r aísla la diferencia sobre el bloque reescalado a $[1,k_r]$. Tras multiplicar por $L_{k_r}$ su valor absoluto es a lo sumo $d H_{k_r} L_{k_r}<r$ por $\log L_k\sim k$. Luego las sumas deben coincidir sobre el bloque racionalmente. Resta la igualdad sobre el complemento de $G_n=\bigcup V_r$. Esto es la rigidez de Chen, lema 2.1.

La imagen total es así un producto directo en el sentido de tener suma única de valores de las componentes. Para la parte que queda fuera de $G_n$ el logaritmo del denominador común es $O(n/\log n)$ sumando los primos hasta y y todas las potencias superiores. Su aportación a $s_d$ es de ese mismo orden por la cota $dH_n$ de altura real. Por tanto
$$
 s_d(n)=\sum_{r>y}^{n}s_d(k_r)+O_d(n/\log n)
       =\frac{n}{\log n}\left(\sum_{1\le j\le\log n}
                  \frac{s_d(j)}{j(j+1)}+O_d(1)\right),             \tag{2}
$$
donde r recorre primos. En efecto el teorema de los números primos con el error clásico $O(x\exp(-c\sqrt{\log x}))$ da en cada intervalo $(n/(j+1),n/j]$ con $j\le\log n$ una cuenta
$$
 \frac{n}{j(j+1)\log n}
  (1+O(\log\log n/\log n)).
$$
Con $s_d(j)\le j\log(d+1)$ el error total dentro del paréntesis de (2) es $o(1)$, y la extensión desde $\log n/4$ hasta $\log n$ y el intervalo incompleto cuestan $O_d(1)$.

La suma de (2) diverge pues $s_d(j)\ge\pi(j)\log 2$ por elección independiente de recíprocos de primos. Al pasar de n a $\lfloor tn\rfloor$ cambia en $o(1)$. Esto da la variación regular. Los saltos están entre cero y $\log(d+1)$, por lo cual $s_d(b_d(P))=L+O_d(1)$ y se sigue la afirmación de §1 sobre $s_d$. Comparando con $t\pm\eta$ y enviando $\eta$ a cero se obtienen las dos equivalencias de la inversa.

Primero por la cota trivial y (2) se obtiene $s_d(n)\ll_d n\log_2 n/\log n$ con logaritmos iterados naturales. Volviendo a insertar esta cota se obtiene $s_d(n)\ll_d n(\log_3 n)^2/\log n$ por suma integral. Por abajo se tiene $s_d(n)\gg n\log_3 n/\log n$ por la divergencia anterior. Así, para $m\asymp b_d(P)$,
$$
 \log m\sim\lambda,\qquad L\lambda/(\log\lambda)^2\ll_d m
                  \ll_d L\lambda/\log\log\lambda.                    \tag{3}
$$
Aquí las constantes también admiten los factores fijos de comparabilidad. La primera equivalencia sigue ya de $s_d(n)=n^{1+o(1)}$. Por suma diádica y $H_{k_r}\ll\log_2 m$, el conjunto $G_m$ tiene suma de recíprocos $O((\log\lambda)^2/\lambda)$.

## 3. Dos cálculos de Chen

Sea U un conjunto de M sumas distintas de $T_d(m)$ para m como en (3). Escribimos $\mu_p$ para la proyección módulo p de la ley uniforme en U y $\widehat\mu_p(k)$ para su esperanza de $\exp(2\pi ikx/p)$. Si $M\ge P^{1+\delta}$ con $\delta>0$ fijo, entonces
$$
 \sum_{P\le p\le 2P}\sum_{k\bmod p}|\widehat\mu_p(k)|^2\ll_{d,\delta} P\lambda.
$$
En efecto la suma interior es p por la probabilidad de colisión módulo p de dos muestras independientes. Por la diagonal el coste total es $O(P^2/M)$, y cada diferencia no nula multiplicada por $L_m$ es un entero con logaritmo de valor absoluto $O_d(m)$, divisible por $O_d(m/L)$ primos del intervalo. Esto da la fórmula, que es el lema 3.1 de Chen en este caso. Por tanto salvo $O_{d,\delta}(P\lambda e^{-\lambda^2})$ primos la energía interior no pasa de $e^{\lambda^2}$.

Usamos su [lema 3.2](https://hexagonmath.org/pdf/2611.01291v1#page=8) sin cambiar el alfabeto de ese lema. Sea
$$
 D=\{ra:100L<r\le200L,\ r\text{ primo},\quad
                    1\le a\le K=\lceil20\log\lambda\rceil\}.
$$
Para la ley $\sigma_p$ de la suma de sus recíprocos con elecciones independientes de coeficientes 0 y 1 equiprobables se cumple, salvo $O(P\exp(-cL\log\lambda/\lambda))$ primos,
$$
                \max_{k\ne0}|\widehat\sigma_p(k)|\le e^{-2\lambda^4}.
$$
El resultado se aplica porque tanto los denominadores como la ley son exactamente los del original. Repasamos el recuento para precisar la pérdida excepcional.

Si para algún $1\le k<p$ la suma de cuadrados de las distancias a enteros de $k(ra)^{-1}/p$ es a lo sumo $\lambda^4$, a lo sumo $L/\lambda^2$ sitios exceden $\rho=\lambda^3/\sqrt L$. El resto de los primos r en que no hay tal sitio conserva masa logarítmica $(100+o(1))L$. Sea $u_{ra}$ definido por $(ra)z_{ra}=k+p u_{ra}$ con $z_{ra}$ representante centrado de $k(ra)^{-1}$ módulo p. Entonces $|u_{ra}+k/p|\le\rho ra$ para esos primos r. Como $u_{ra}-u_r$ es múltiplo de r, de módulo a lo sumo $\rho(K+1)r<r$, vale cero. Así los $u_r$ son congruentes módulo $L_K$ a un residuo común y $\lambda^{10}\le L_K\le\lambda^{40}$. Para cada residuo las posibilidades por r son $O(1+\rho r/L_K)\le\sqrt r\lambda^{-6}$.

Tomar un subconjunto J de esos primos con producto R que exceda por primera vez $4P^2$. Se tiene $R\ll LP^2$ y $|J|\gg L/\lambda$. Los datos $(J,(u_r)_{r\in J})$ determinan $(p,k)$ pues en dos soluciones $R\mid kp'-k'p$ y las fracciones son reducidas. El recuento es a lo sumo $2^{O(L/\lambda)}\lambda^{40}\sqrt R\lambda^{-6|J|}$ usando los límites uniformes anteriores. Esto da la cota de excepciones. Fuera de ellas basta multiplicar las cotas $|\cos\pi v|\le e^{-2\|v\|^2}$ con distancia al entero más próximo.

## 4. Distribución y cobertura

Por (3) todos los primos r de D corresponden a bloques $V_r$ de $G_m$, con $k_r\ge K$. Suprimir **los bloques enteros** de esos r cuesta $O_d((L/\lambda)(m/L))=o(L)$ en $s_d$. Sea E el resto. Si $m=\lfloor t b_d(P)\rfloor$, por (2) y (3) se tiene $s_d(E)=(t+o(1))L$. Usar como U de §3 el conjunto de valores distintos $T_d(E)$. En todo primo fuera de las dos excepciones, Parseval da
$$
 \frac1p\sum_{z\in\mathbb F_p}|p(\mu_p*\sigma_p)(z)-1|^2
 =\sum_{k\ne0}|\widehat\mu_p(k)\widehat\sigma_p(k)|^2
 \le e^{\lambda^2-4\lambda^4}.
$$
Una omisión aporta $1/p$ al primer promedio. El soporte se alcanza con coeficientes admisibles pues D y E son disjuntos y $d\ge1$.

En el segundo caso $m=\lfloor2t b_d(P)\rfloor$, repartir los bloques de E en dos grupos, colocando cada uno en el de menor entropía acumulada. La aditividad de §2 hace que la discrepancia nunca exceda al mayor sumando $O_d(\log m)=o(L)$. Ambos tienen entropía $(t+o(1))L$. Para las dos leyes de sus valores distintos y todos los residuos z, fuera de las excepciones de §3, la inversión da
$$
 |p(\mu_{1,p}*\mu_{2,p}*\sigma_p)(z)-1|
 \le \max_{k\ne0}|\widehat\sigma_p(k)|
      \prod_{i=1}^2\left(\sum_k|\widehat\mu_{i,p}(k)|^2\right)^{1/2}
 \le e^{-2\lambda^4+\lambda^2}<1 .
$$
Usar conjuntamente los tres conjuntos de denominadores admisibles prueba la cobertura. El coste real en ambos casos se acota por d veces la suma de recíprocos de $G_m$ y basta unir las listas de primos excepcionales para terminar.
