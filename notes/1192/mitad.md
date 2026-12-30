# La mitad asintótica de la brecha en el 1192

30 de diciembre de 2026 UTC. A partir de la comparación con Laguerre de [flujo](flujo.md) se busca eliminar la pérdida en la constante para órdenes grandes. El argumento usa el campo de la serie de Abel en varios ángulos simultáneamente. Es una cota inferior para toda base asintótica. Sigue abierta aquí la existencia de una con momento lineal.

## 1. Teorema y reducción a momentos inferiores

Para $r\ge2$ y una base asintótica A de orden r en los enteros no negativos, escribir
$$
 a=\lceil r/2\rceil,\quad b=\lfloor r/2\rfloor,\quad e=a-b,\quad H=r!,\quad L=a!b!,
 \qquad K=\limsup_{X\to\infty}\frac1X\sum_{n\le X} R_r(n)^2 ,
$$
donde $R_j$ cuenta j-tuplas ordenadas con repeticiones. Uniformemente en A,
$$
                 K\ \ge\ 2H^2-(1/2+o(1))HL \qquad(r\to\infty).       \tag{1}
$$
Equivale a una ganancia de $(1/2-o(1))HL$ sobre $H(2H-L)$. El punto de partida es [Hong, teorema 4](https://hexagonmath.org/pdf/2612.07887v1) y la descomposición de [órdenes §§1–3](ordenes.md). El orden de los límites será importante. Podemos trabajar sobre cualquier sucesión de r tendiendo a infinito, con una base por orden y $K\le2H^2$. Usamos primero el límite en el radio de la serie para cada r fijo.

Tomar
$$
 X(\theta)=(s/H)^{1/(2r)}\sum_{j\in A}e^{-sj/2+ij\theta},
 \quad W=|X|^2,\quad M_k=\mathbb E W^k,
 \quad p(w)=\sum_{\ell=0}^b(-1)^\ell\binom a\ell\binom b\ell\ell!\,w^{b-\ell},
 \quad U^2=W^e p(W)^2 .
$$
La esperanza angular es uniforme. Poner $I=\{|\theta|\le\sqrt s\}$ en el círculo centrado y $J=I^c$. Las estimaciones de [órdenes](ordenes.md) para cada r fijo son
$$
 \mathbb E 1_I U^2\ge H-o_s(1),\quad M_r\le K/H+o_s(1),\quad
 \mathbb E U^2\le M_r-H+L+o_s(1).
$$
Aquí y en lo que sigue $o_s(1)$ indica límite a r fijo cuando $s\downarrow0$.

Necesitamos además, con constante absoluta,
$$
                 M_k/k!=1+O(L/H)+o_s(1)\qquad (0\le k<r).        \tag{2}
$$
En el desarrollo $M_k=\sum_{j=0}^k C_{k,j}u_j+o_s(1)$ se tiene $C_{k,j}/k!=\binom kj/j!$, $u_j\ge0$, $u_0=1$. En $\mathbb E U^2$ el coeficiente de $u_j$ cuenta los emparejamientos de $r-j$ aristas que evitan dos rectángulos opuestos. Para $1\le j<r$, al menos una fracción $2ab/r^2\ge1/3$ de los $C_{r,j}$ queda excluida, pues basta que una arista uniformemente distinguida caiga en uno de los rectángulos. Por ello
$$
 \tfrac13\sum_{1\le j<r}C_{r,j}u_j
       \le M_r-H+L-\mathbb E U^2+o_s(1)\le L+o_s(1).
$$
Esto implica (2). También $A_s=M_1$ satisface $1-o_s(1)\le A_s^r\le1+O(L/H)+o_s(1)$, pues $u_1=(A_s-1)_+$ y la cota anterior da $r u_1\le3L/H+o_s(1)$.

Elegir ahora un s por orden tan pequeño que todos los errores a r fijo usados arriba y en las verificaciones que siguen sean a lo sumo $e^{-r^2}$ en valor absoluto. Esto se puede hacer simultáneamente para todos los índices enteros hasta r. Se puede exigir además que $\mathbb E 1_I\sum_{k<r} W^k/k!\le e^{-r^2}$ por Hölder. En adelante todos los límites sin subíndice son a lo largo de la sucesión escogida. Para (1) bastará probar
$$
                      \liminf \mathbb E 1_J U^2/L\ge 1/2 .         \tag{3}
$$

## 2. Ley local con un peso de orden alto

Escribir $x=L/H\le(r+1)2^{-r}$. Para un número finito de desplazamientos enteros h, fijos al crecer r, sean $X_h=X(\theta+sh), W_h=|X_h|^2$. Introducir la función característica
$$
    \phi(t)=\frac{\sum_{j\in A}e^{-sj+i tsj}}{\sum_{j\in A}e^{-sj}}.
$$
Por cobertura $R_r(n)/H\ge1$ salvo los finitísimos n sin cobertura y los que tienen alguna representación con repetición. Su masa con pesos $s e^{-sn}$ es $o_s(1)$, por [órdenes §1](ordenes.md). La masa total de $R_r(n)/H$ con esos pesos es $A_s^r$, luego
$$
 s\sum_n e^{-sn}|R_r(n)/H-1|=O(x)+o_s(1).
$$
Por tanto $\phi(t)^r=(1-it)^{-1}+O(x)+o_s(1)$ uniformemente en intervalos compactos. En la elección anterior se puede tomar el error de la suma geométrica uniforme para $|t|\le r$. Por continuidad desde cero, tomando la rama de logaritmo en un entorno del arco en el semiplano derecho, se obtiene
$$
           \phi(t)=1-\log(1-it)/r+O_t(r^{-2}).                   \tag{4}
$$

Sea $(G_h)$ un vector gaussiano complejo circular centrado con $\mathbb E G_h\overline{G_l}=A_s\phi(h-l)$. Para $j<r$ todo momento de la forma $\mathbb E\prod_{\nu\le j}W_{h_\nu}$ difiere del análogo gaussiano en $O(j! x)+o_s(1)$, con constante absoluta. En efecto, expandir en dos j-tuplas de igual suma. Las permutaciones de la primera en la segunda, contadas con sus etiquetas, dan exactamente la regla de emparejamientos gaussianos. La sobrecuenta por repeticiones es $o_s(1)$ uniformemente en los desplazamientos, al quitar fases y usar $\max_i (s/H)^{1/r}e^{-si}=o_s(1)$. El peso sin fases de las demás parejas es $M_j-j!A_s^j+o_s(1)=O(j!x)+o_s(1)$ por (2). Sólo se ha usado la estimación de momentos sin desplazamientos. Este razonamiento especifica los errores finitos a incluir en la elección de s.

Supongamos $k/r\to\alpha\in(0,1)$. Bajo la probabilidad con densidad $W_0^k/M_k$, se tiene $W_0/k\to1$ en probabilidad por (2), y conjuntamente
$$
             (W_h-W_0)_h\ \Longrightarrow\ (\Delta_h)_h,          \tag{5}
$$
un vector gaussiano real con
$$
 \mathbb E\Delta_h=-\alpha d(h),\qquad
 {\rm Cov}(\Delta_h,\Delta_l)=\alpha(d(h)+d(l)-d(h-l)),\qquad
 d(h)=\log(1+h^2).
$$
En efecto, cualquier momento de grado fijo p de las diferencias con el peso indicado se compara con el gaussiano con error que tiende a cero. La expansión cuesta a lo sumo $2^p$ términos, la razón $(k+p)!/k!$ es polinómica y $k+p<r$ finalmente. Usar primero el denominador $k!$ en ambas comparaciones y luego normalizar, pues $M_k/k!$ y $A_s^k$ tienden a uno.

En el modelo gaussiano escribir $G_h=\phi(h)G_0+D_h$, con residuos gaussianos independientes **de** $G_0$ y covarianza $A_s(\phi(h-l)-\phi(h)\overline{\phi(l)})$. Con el peso $|G_0|^{2k}$, la ley de $|G_0|^2/A_s$ es gamma de parámetro $k+1$ y se puede absorber la fase común en los residuos. La diferencia de cuadrados es la suma de $(|\phi(h)|^2-1)|G_0|^2$, el término cruzado y $|D_h|^2$. Por (4) el primero converge en momentos a $-\alpha d(h)$, el último a cero y el cruzado a una gaussiana con la covarianza indicada. Aquí se usa que la covarianza de las partes reales de gaussianas circulares es la mitad de la parte real de la covarianza compleja. El método de momentos da (5), porque los vectores gaussianos están determinados por sus momentos.

## 3. Cancelación de fases

Para cualquier familia de fases reales $\vartheta_r$ tales que $\vartheta'_r(w)\to\tau\ne0$ cuando $w/r\to\alpha$, afirmamos
$$
                  \frac{\mathbb E W^k e^{i\vartheta_r(W)}}{k!}
                           \longrightarrow 0 .                   \tag{6}
$$
Basta regularidad diferenciable en un entorno de esa escala. En otros puntos se puede extender la fase de forma medible arbitraria.

Fijar un entero m. Por invariancia angular, el módulo de la media normalizada por $M_k$ se acota por
$$
 \mathbb E \frac1{mM_k}\left|\sum_{h=1}^m W_h^k e^{i\vartheta_r(W_h)}\right|.
$$
Escribiendo dentro la razón de ese módulo de suma a $\sum W_h^k$ y ponderando por la suma de pesos, se obtiene la media, sobre los posibles índices de origen j, de la esperanza de la razón bajo la densidad $W_j^k/M_k$. La razón se toma cero si todos los pesos son nulos. Por (5), para m fijo el límite es
$$
 B_m=\frac1m\sum_{j=1}^m
    \mathbb E\frac{|\sum_{h=1}^m e^{(1+i\tau)\Delta_{h-j}}|}
                   {\sum_{h=1}^m e^{\Delta_{h-j}}}.
$$
Se usó que $k\log(W_h/W_j)$ converge conjuntamente a $\Delta_{h-j}$ por $W_j/k\to1$, y se restó la fase común. La razón está entre cero y uno. Probaremos $B_m\to0$ para todo $0<\alpha<1$.

### 3.1. Campo gaussiano auxiliar

Tomar $\lambda=(m\log m)^{-1}$ con $m\ge3$. Sea Z un campo gaussiano real centrado estacionario en los enteros con covarianza
$$
   C(l)=2\alpha\int_\lambda^\infty e^{-u}\cos(lu)\frac{du}{u},
   \qquad V=C(0)=2\alpha\log m+o(\log m).
$$
Es una covarianza por la representación con cosenos y senos. Se tiene
$$
 2\int_0^\infty e^{-u}(1-\cos(lu))\,du/u=\log(1+l^2)
$$
por diferenciación. Bajo el cambio de probabilidad por $e^{Z_j-V/2}$ las diferencias $Z_h-Z_j$ tienen las medias $C(h-j)-V$ y covarianzas de las diferencias sin cambiar. Para obtener exactamente la ley de $(\Delta_{h-j})_h$ basta añadir diferencias gaussianas independientes de la banda $0<u<\lambda$ con el correspondiente desplazamiento de medias. La matriz añadida es positiva por representar las diferencias de cosenos y senos antes de integrar, y la integral converge en cero. Las medias añadidas y las varianzas son $O((m\lambda)^2)$. Por la cota gaussiana y unión sobre las m posiciones, el máximo absoluto del cambio tiende a cero en probabilidad, uniformemente en j.

La razón de sumas varía en $o(1)$ en esperanza bajo este acoplamiento. En efecto un cambio supremo de tamaño $\eta$ cambia los pesos por factores entre $e^{-\eta}$ y $e^\eta$ y las fases por a lo sumo $|\tau|\eta$. Al promediar las probabilidades cambiadas se cancela el denominador. La razón es invariante al restar una constante común. Por tanto
$$
         B_m=\mathbb E\left|\frac1m\sum_{h=1}^m
                           e^{(1+i\tau)Z_h-V/2}\right|+o(1).      \tag{7}
$$

### 3.2. Truncación y frecuencias altas

Elegir $0<\beta<\gamma<1-\alpha$ y $\epsilon>0$ con $\alpha+\gamma+2\epsilon<1$. Separar Z en dos campos independientes, grueso y fino, multiplicando la densidad de covarianza del fino por $\chi(m^\beta u)$, con $\chi$ suave, entre cero y uno, nula hasta 1 e igual a uno desde 2. El grueso usa el complemento. La varianza fina es $V_f=2\alpha\beta\log m+O(1)$. Para separaciones $l\ge m^\gamma$ su covarianza es $O_A((m^\beta/l)^A)$ para cualquier entero positivo A. Basta integrar por partes A veces. La norma uno de la derivada de orden A de $e^{-u}\chi(m^\beta u)/u$ es $O_A(m^{A\beta})$, separando en $[m^{-\beta},2m^{-\beta}]$ y en la cola.

Escribir $T_h=e^{(1+i\tau)Z_h-V/2}$. Condicionar en el campo grueso. La media del módulo de la esperanza condicional de $T_h$ es $e^{-\tau^2 V_f/2}=o(1)$. Truncar a $T'_h=T_h\,1_{\{Z_h\le V+\epsilon\log m\}}$. El coste medio en módulo es $o(1)$ por el cambio de media de la gaussiana ponderada por $e^{Z_h-V/2}$. Por tanto basta probar que el promedio de las variables truncadas menos sus esperanzas condicionales tiende a cero en norma dos.

Se tiene $|T'_h|\le m^{\alpha+2\epsilon}$ para m grande y $\mathbb E|T'_h|\le1$. En la suma de covarianzas condicionales, los $O(m^{1+\gamma})$ pares cercanos cuestan en media a lo sumo $O(m^{\alpha+2\epsilon})$ cada uno por Cauchy. Para pares lejanos la correlación de las dos gaussianas finas decrece más rápido que cualquier potencia negativa de m. Por la desigualdad de correlación máxima gaussiana, sus funciones centradas tienen covarianza en módulo a lo sumo la correlación en módulo por el producto de las normas dos. Se ve expandiendo en polinomios de Hermite ortonormales, cuyos términos de grado j tienen correlación $\rho^j$ para dos gaussianas estándar de correlación $\rho$. También vale para funciones complejas con conjugación. Se puede usar aquí incluso la cota uniforme de las variables. Tras dividir por $m^2$ todo tiende a cero. Esto prueba (7) con límite cero, y (6).

## 4. Masa oscilante en la zona interior

Ponemos $\psi_r(w)=w^e p(w)^2e^{-w}/L$. En todo compacto $0<c\le w/r\le d<2$ se tiene, uniformemente para $z=w/r$,
$$
       r\psi_r(w)=\frac{1+\cos\vartheta_r(w)}{\pi\sqrt{z(2-z)}}+o(1),
       \qquad
       \vartheta'_r(w)=\sqrt{(2-z)/z}+o(1).                      \tag{8}
$$
Es una forma de las aproximaciones clásicas de Laguerre, véase [DLMF §18.15(iv)](https://dlmf.nist.gov/18.15#iv). Damos la justificación para estos parámetros.

Primero, bajo la densidad $\psi_r(w)$ la variable $w/r$ converge en ley al arcoseno en $[0,2]$, de densidad $1/(\pi\sqrt{z(2-z)})$. En la base ortonormal de Laguerre para el peso $w^e e^{-w}$, por la recurrencia de [flujo §5](flujo.md), la multiplicación por $w/r$ tiene diagonal $(2j+e+1)/r$ y entradas entre j y $j+1$ iguales a $\sqrt{(j+1)(j+1+e)}/r$. El momento de orden l de $w/r$ en la ley indicada es la entrada $(b,b)$ de la potencia l de esa matriz. Para l fijo sólo intervienen índices a distancia a lo sumo l de b y las entradas tienden respectivamente a 1 y $1/2$. El límite es el coeficiente constante de $(1+(t+t^{-1})/2)^l$, el momento de $1+\cos\theta$ para ángulo uniforme. El límite de momentos determina la ley por soporte compacto.

Escribir $u^2=w\psi_r(w)$ tomando el signo de p. Por [flujo §5](flujo.md) tenemos $u''+q u=0$ con $q=(r+1)/(2w)-1/4+(1-e^2)/(4w^2)$. Sobre el intervalo anterior q es uniformemente positiva para todo r grande y $q^{(j)}=O_{c,d}(r^{-j})$ para $j=1,2$. Cambiar a $\xi=\int_{cr}^w\sqrt q$ y $v=q^{1/4}u$. Entonces
$$
 v_{\xi\xi}+v=\left(\frac{q''}{4q^2}-\frac{5(q')^2}{16q^3}\right)v .
$$
La longitud en $\xi$ es $O_{c,d}(r)$ y el factor de la derecha es $O_{c,d}(r^{-2})$. Por variación de constantes,
$$
             v=A_r(\cos(\xi+\omega_r)+O_{c,d}(1/r))
$$
con $A_r^2=v(0)^2+v_\xi(0)^2$. En efecto, la integral de error tiene por cota $O(1/r)\sup|v|$, absorbible para r grande. Por tanto
$$
 r\psi_r(w)=\frac{A_r^2}{\sqrt{z(2-z)}}
                 (1+\cos(2\xi+2\omega_r)+O_{c,d}(1/r)).
$$
La integral del coseno con ese peso en z sobre cualquier subintervalo fijo de longitud positiva es $O_{c,d}(1/r)$ por partes, dado que la derivada de la fase respecto de z es comparable a r y la segunda es $O_{c,d}(r)$. Integrar en un subintervalo y usar la ley límite recién probada da $A_r^2\to1/\pi$. Se obtiene (8). Es suficiente construir la fase para cada compacto por separado.

## 5. Recuperar la mitad

Fijar $0<c'<c<d<d'<1$ y usar (8) en $[c',d']$. En (3) restringir a $W/r\in[c',d']$ y utilizar sólo los términos con $cr\le k\le dr$ en la expansión positiva de $e^W$. Por $U^2/L=e^W\psi_r(W)$ resulta
$$
 \mathbb E 1_J U^2/L\ge
 \frac1r \sum_{cr\le k\le dr}
    \mathbb E\left[1_J 1_{[c',d']}(W/r)
                  \frac{W^k}{k!}\,r\psi_r(W)\right].            \tag{9}
$$
Para cada sucesión de índices de esta suma con $k/r\to\alpha\in[c,d]$, el sumando interior tiende a $1/(\pi\sqrt{\alpha(2-\alpha)})$. En efecto, el coste de quitar $1_J$ tiende a cero por la elección de s y la cota uniforme de (8). Bajo el peso de §2, $W/r$ converge en probabilidad a $\alpha$, por lo que el indicador de intervalo y el factor continuo de (8) pueden sustituirse por sus valores en $\alpha$. La media del coseno tiende a cero por (6), pues $\tau=\sqrt{(2-\alpha)/\alpha}$ es positivo. El cambio entre $M_k$ y $k!$ es asintóticamente despreciable por (2).

Por compacidad, la aproximación de los sumandos por la función en $k/r$ es uniforme en ese intervalo. La suma de Riemann de (9) da una cota inferior por la integral en $[c,d]$. Haciendo $c\downarrow0$ y $d\uparrow1$ se recupera la mitad de la masa del arcoseno en $[0,2]$. Esto prueba (3) y por el primer apartado
$$
                K/H\ge 2H-L+(1/2-o(1))L .
$$

La restricción $\alpha<1$ entra dos veces. Se necesitan momentos de grados algo mayores que k pero menores que r y se usa una franja de temperaturas donde el promedio de fases se cancela en §3. La prueba no permite extender (9) hasta $d=2$. La información sobre la forma del campo y el cálculo gaussiano están demostrados en papel. No es una formalización completa en Lean.
