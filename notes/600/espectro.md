# Ganancia al pasar a otro orden con un triángulo más permitido

29 de diciembre de 2026 UTC. Sea $F_r(n)$ el mayor número de aristas de un grafo simple sobre n vértices con entre uno y $r-1$ triángulos por arista. Escribir $y_r(n)=2F_r(n)/n^2$, con denominador que incluye la diagonal. Se estudia el primer salto de [Erdős 600](https://erdosproblemaday.com/problem/600).

**Teorema.** Para cada $0<\eta<1/2$ hay $c_\eta>0$ tal que, si $1+\eta\le n/m\le 2-\eta$ y m es suficientemente grande, se cumple
$$
 y_3(n)\ge y_2(m)+ c_\eta\frac{y_2(m)^3}{\log(e/y_2(m))}.                 \tag{1}
$$

La duplicación uniforme de vértices en el [envío de Juanfran Alcántara](https://erdosproblemaday.com/submission/grz42y) da el término principal. El objetivo aquí es una mejora estricta a escala dependiente sólo de la densidad. Usamos el cuadrado entrada a entrada de una matriz semidefinida positiva, recurso también presente en el trabajo de [Räty, Sudakov y Tomon sobre discrepancia positiva](https://arxiv.org/abs/2311.02070). Las cuentas necesarias se prueban abajo.

## 1. Pesos con suma prescrita

Sea G un grafo de orden m con matriz A, densidad $p=2e(G)/m^2>0$ y exactamente un triángulo por arista. Suponer $mp^2\ge 1000$. Sea $a=n/m$ en el intervalo fijado. Buscamos $w_i\in[1,2]$ de media a tales que
$$
         m^{-2}w^tAw\ge a^2p+c_\eta p^3/\log(e/p).                         \tag{2}
$$
Sea $D=m^{-1}\sum_i|d_i/m-p|$, donde $d_i$ es el grado. Si $D\ge 10^{-8}p^2$, tomar $f_i=\operatorname{sgn}(d_i/m-p)$ menos la media de esos signos. Se tiene $|f_i|\le2$ y $m^{-2}f^tA\mathbf1=D$. Con $w=a\mathbf1+u f$, $u=\eta D/(8p)\le\eta/4$, la ganancia es al menos $2auD-4pu^2\ge uD$, como se requería.

En lo sucesivo $D<10^{-8}p^2$. Separar los vértices de grado mayor que $1.1mp$ y denotar por H el grafo inducido en los M restantes. Los separados son a lo sumo $10mD/p$ y suman grados a lo sumo $11m^2D$. Para $b=M/m$, sea $q=2e(H)/M^2$, y $s_i=d_H(i)/M$. Entonces
$$
 b\ge 1-10D/p,\qquad |q-p|\le50D,\qquad
 D'=M^{-1}\sum_{i\in H}|s_i-q|\le100D.
$$
En efecto, $p-22D\le b^2q\le p$ y la media sobre H de $|s_i-p|$ es a lo sumo $12D/b^2+p(1-b)/b$, contando las aristas hacia los separados. En particular
$$
 D'\le 2\cdot 10^{-6}q^2,\quad \max s_i\le1.11q,\quad Mq^2\ge 900.
$$

Denotar por B la matriz de H, $T=B/(Mq)$, $P=\mathbf1\mathbf1^t/M$ y $K=T-P$. Usar producto escalar $\langle x,y\rangle=x^ty/M$, norma correspondiente y $\bar x=\langle x,\mathbf1\rangle$. Bastará hallar $|h_i|\le1$ en H con $\bar h=0$ y
$$
              \langle h,Kh\rangle\ge c q^2/\log(e/q).                       \tag{3}
$$
En efecto, extender h por ceros al resto de G y elegir el signo de $w=a\mathbf1\pm\eta h$ que deje no negativo el término lineal. El cuadrático aporta $b^2\eta^2q\langle h,Kh\rangle$ y prueba (2).

## 2. Estimaciones para la matriz centrada

La incidencia C entre vértices y triángulos de G cumple $CC^t=A+\operatorname{diag}(d_i/2)$. Restringir a los vértices de H, conservando todas las columnas, da $T\succeq -0.56 I$. Esta desigualdad usa los grados originales, sin suponer que toda arista de H conserve su testigo. Además
$$
 \langle\mathbf1,K\mathbf1\rangle=0,\qquad
 \|K\mathbf1\|^2=M^{-1}\sum_i (s_i/q-1)^2\le D'/q\le2\cdot10^{-6}q.
$$
Se obtiene $K\succeq-0.57I$ al escribir $x=z+\bar x\mathbf1$ con $\bar z=0$. El término mixto tiene valor absoluto a lo sumo $\|K\mathbf1\|(\|z\|^2+\bar x^2)$. Por expansión y ciclicidad de la traza,
$$
 \operatorname{tr} K^3=\operatorname{tr}T^3-1-3\|K\mathbf1\|^2\ge -1.001.
$$
Poner $Q=K^2$. El cálculo por filas da $M Q_{ii}=s_i/q^2-2s_i/q+1\le3/q$. Por otra parte, en una arista de H
$$
 M Q_{ij}\le \frac1{Mq^2}-\frac{s_i+s_j}{q}+1,
$$
ya que hay a lo sumo un testigo. Bajo la medida uniforme sobre aristas orientadas la media de $s_i/q$ es $M^{-1}\sum_i(s_i/q)^2\ge1$. Así la media de $(M Q_{ij})^2$ bajo esa medida es al menos $(1-1/(Mq^2))^2\ge0.99$.

## 3. Dos elecciones de covarianza

Buscamos una matriz R semidefinida positiva con diagonal a lo sumo 1 y, para cualquier vector aleatorio X de covarianza R y esperanza cero,
$$
        \mathbb E\langle X,KX\rangle\ge0.03 q^2,\qquad
        \mathbb E\bar X^2\le q^2.                                           \tag{4}
$$
La primera esperanza vale $\operatorname{tr}(KR)/M$ y la segunda $\operatorname{tr}(PR)/M$.

Si la suma de cubos de los autovalores positivos de K es al menos $0.1$, tomar $R=(Mq/3)K_+^2$, donde $K_+$ es la parte positiva espectral. La diagonal está controlada por la de Q y la primera esperanza es al menos $q/30$. La segunda es $q\|K_+\mathbf1\|^2/3\le q\|K\mathbf1\|^2/3$.

En el otro caso cada autovalor positivo es menor que $1/2$ y la suma de los cubos absolutos de los negativos es a lo sumo $1.101$. Se deduce
$$
 \operatorname{tr} K^4\le0.5\cdot0.1+0.57\cdot1.101<0.68.
$$
Tomar $R_{ij}=q^2(M Q_{ij})^2/9$. Se trata de una matriz de Gram por producto tensorial de los vectores de Gram de $MqQ/3$. Su diagonal es a lo sumo 1. La segunda esperanza de (4) vale $q^2\operatorname{tr} K^4/9$. La primera vale
$$
 \frac{q^2}{9}\left(\mathbb E_{ij\text{ arista orientada}} (M Q_{ij})^2 -
                       \operatorname{tr} K^4\right)
 \ge \frac{q^2}{9}(0.99-0.68).
$$

## 4. Redondeo de la covarianza y del orden

Elegir X gaussiano centrado de covarianza R, por ejemplo mediante una factorización de Gram. Sea $Y=X-\bar X\mathbf1$. Por (4),
$$
 \mathbb E\langle Y,KY\rangle
 \ge0.03q^2-2q\frac{D'}{q}\ge0.029q^2.
$$
En efecto, para cada i la esperanza de $|\bar X X_i|$ es a lo sumo q y la media de $|(K\mathbf1)_i|$ vale $D'/q$. Cada $Y_i$ tiene varianza a lo sumo cuatro. Recortar Y al intervalo $[-L,L]$ con $L=20\sqrt{\log(e/q)}$, llamando Z al vector obtenido. El segundo momento de $Y_i-Z_i$ es a lo sumo
$$
     \sqrt{48}\sqrt{2\exp(-L^2/8)}\le10\exp(-L^2/16).
$$
Aquí se usaron el cuarto momento y la cola gaussianos. Para $W=Z-\bar Z\mathbf1$ se cumple $\mathbb E\|W-Y\|^2\le10\exp(-L^2/16)$ por proyección. Como $\|K\|_{\rm op}\le 1.11+1<3$ por las sumas de filas y $\mathbb E\|W\|^2,\mathbb E\|Y\|^2\le4$, el cambio de la esperanza cuadrática tiene valor absoluto a lo sumo $12\sqrt{10}\exp(-L^2/32)<0.001 q^2$. Por tanto una realización de $h=W/(2L)$ satisface (3).

El redondeo siguiente fue sugerido durante la revisión independiente. Si quedan dos pesos fraccionarios en posiciones no adyacentes i y j, variar $(w_i,w_j)$ a $(w_i+t,w_j-t)$ hasta un extremo admisible que no disminuya $w^tAw$. La expresión es afín en t y se hace integral al menos una posición. Terminar cuando los k pesos fraccionarios formen una clique, donde $k\le3$ porque las aristas de un $K_4$ tendrían dos testigos. Si $k>0$, la suma l de las partes fraccionarias es entera con $1\le l<k$. Entre esas k posiciones, subir a dos las l con mayor suma de pesos vecinos exteriores y bajar a uno las demás. La contribución exterior no baja, pues se maximiza una expresión lineal con suma prescrita. La pérdida interior en aristas orientadas es exactamente
$$
                l-\sum_i (w_i-1)^2\le l-l^2/k\le2/3,
$$
donde la suma recorre los k pesos antes del ajuste. Se usó que la suma interior de productos ordenados entre posiciones distintas es el cuadrado de la suma de pesos menos la suma de cuadrados.

Dar a cada vértice tantas posiciones como indica su peso entero y unir dos posiciones si sus originales son adyacentes. El orden es n y cada arista tiene uno o dos testigos, según la multiplicidad del testigo original. El número de aristas orientadas es al menos el lado derecho de (2) multiplicado por $m^2$, menos $2/3$.

Para un óptimo de $F_2(m)$ la hipótesis $mp^2\ge1000$ se cumple para todo m suficientemente grande. En efecto, sobre $3^k\le m<3^{k+1}$ usar las palabras ternarias de longitud k, adyacentes si difieren en cada posición, y completar por aislados. Cada arista tiene un único testigo y el grado sobre las palabras es $2^k$, de donde $p\gg m^{\log_3 2-1}$. De aquí $m^2p^3/\log(e/p)\to\infty$, así que se absorbe el coste $2/3$ al reducir la constante. Dividir entre $n^2\le4m^2$ en la ganancia termina (1).
