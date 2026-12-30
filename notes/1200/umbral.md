# Desplazar el umbral de la criba lineal

30 de diciembre de 2026 UTC. [Fuentes y alcance](frontera.md). Conservo de [Davis](https://itsdavis.com/solved-conjectures/results/erdos-ruzsa-prime-covers/missing-primes/) la interpretación probabilística del denominador de Selberg y la ruta por las clases de los primos mayores. Aquí se compara cualquier selección de primos con un intervalo terminal de la misma masa recíproca y se propaga una corrección mediante dos integrales recursivas.

**Proposición.** Fijar $0<\eta<2$. Para todo K fijo suficientemente grande en función de $\eta$, poner
$$
        a=\exp(-K),\qquad u=2-(2-\eta)a.
$$
En cualquier intervalo de N enteros consecutivos, cualquiera que sea la elección de una clase por cada primo de una subfamilia de primos hasta $N^{1/u}$ de coste recíproco a lo sumo K, quedan
$$
                 \gg_\eta a^2 N
$$
posiciones sin cubrir, para N suficientemente grande en función de K y $\eta$.

En particular se puede poner cualquier constante menor que $1/2$ en el desplazamiento $1/2+c\exp(-K)$ de Davis si K es suficientemente grande. No se afirma optimalidad. El extremo del [1200](frontera.md) sería $u=1$ sin restricción sobre K fijo.

## 1. Dos desigualdades integrales

Usamos la notación y los tres pasos de [reloj](reloj.md). Partir de $l_0(a,u)=f(u)$ y
$$
 h_0(a,u)=
 \begin{cases}
   \min(F(u),1/H_a(u/2)) & 0<u\le2,\\
   F(u) & u>2 .
 \end{cases}
$$
Para $u>1$ aplicar (3) de reloj a $l_j,h_j$ y tomar la mejor cota entre el nuevo par y el anterior, es decir el máximo para $l_{j+1}$ y el mínimo para $h_{j+1}$. Para $0<u\le1$ no cambiar nada. Todas las funciones son localmente acotadas para $a,u>0$, $a\le1$, y continuas allí salvo quizás en $u=1,2$. Esto se conserva en la inducción por convergencia dominada en cada punto $u>1$, pues los argumentos de discontinuidad sólo se tocan en un número finito de v.

Poner $\tilde f=f$ en $u\ge2$ y $\tilde f(u)=2e^\gamma\log(u-1)/u$ en $1<u<2$. Se sigue teniendo $(u\tilde f)'=F(u-1)$ y $(uF)'=f(u-1)$ para $u>1$. Integrando las derivadas de $v\tilde f(uv)$ y $vF(uv)$ entre 1 y $1/a$, con $\tilde f\le1\le F$ en el extremo superior, se obtiene para $u>1$
$$
\begin{aligned}
 l_{j+1}(a,u)-\tilde f(u)
   &\ge \int_1^{1/a} [F(uv-1)-h_j(av,uv-1)]\,dv,\\
 F(u)-h_{j+1}(a,u)
   &\ge \int_1^{1/a} [l_j(av,uv-1)-f(uv-1)]\,dv .
\end{aligned}                                                        \tag{1}
$$
Los dos integrandos son no negativos.

## 2. Primera variación inferior

Definir $L_0(w)=0$ y
$$
 U_0(w)=\begin{cases}
              4e^\gamma/w^2 & 0<w<2,\\
              0 & w>2 .
        \end{cases}
$$
Mantener estos datos en $0<w<2$, y para $w>2$ definir
$$
 L_{j+1}(w)=\int_1^\infty v U_j(wv-1)\,dv,\qquad
 U_{j+1}(w)=\int_1^\infty v L_j(wv-1)\,dv.                          \tag{2}
$$
Se puede dar valor cero en $w=2$, que sólo interviene sobre un conjunto nulo. Para toda sucesión $a\to0$, $u\to w\ne2$, $w>0$, se tiene
$$
 \liminf\frac{l_j(a,u)-f(u)}a\ge L_j(w),\qquad
 \liminf\frac{F(u)-h_j(a,u)}a\ge U_j(w).                            \tag{3}
$$
Para $0<w<2$ esto se sigue de la cota inicial, pues por (1) de reloj y la convergencia de las funciones de criba más rápida que cualquier exponencial,
$$
  H_a(u/2)^{-1}=\frac{2e^\gamma}{u+2a}+O_w(a^2)
               =F(u)-a\frac{4e^\gamma}{u^2}+O_w(a^2).
$$
En $w>2$ el paso inicial es inmediato. Para la inducción dividir (1) por a y aplicar Fatou a los integrandos no negativos prolongados por cero en $v>1/a$. Por cada v fijo salvo quizás aquel con $wv-1=2$, se aplica (3) con parámetros $av$, $uv-1$, lo que produce el factor v en (2). El mismo paso en la frontera da
$$
 \liminf_{a\to0,\ u\to2}\frac{l_{j+1}(a,u)-\tilde f(u)}a
             \ge\int_1^\infty v U_j(2v-1)\,dv.                     \tag{4}
$$

## 3. Recuperación de la derivada en el límite

Las funciones $L=2f'$ y $U=-2F'$ son no negativas, cumplen los datos de (2) en $0<w<2$ y son un punto fijo en $w>2$. En efecto al derivar las ecuaciones diferenciales de reloj se obtiene casi en todas partes en $w>2$
$$
   (w^2 L(w))'=-w U(w-1),\qquad
   (w^2 U(w))'=-w L(w-1).
$$
Los miembros dentro de las derivadas son localmente absolutamente continuos en $w>2$ y decaen más rápido que cualquier exponencial decreciente. Integrando hasta infinito y cambiando variable se recupera (2), en particular
$$
                      \int_1^\infty v U(2v-1)\,dv=L(2+)=2e^\gamma.
$$

Las iteraciones de (2) crecen en sentido amplio y quedan dominadas por $L,U$. Por convergencia monótona el resto
$$
               R=L-\lim L_j+U-\lim U_j
$$
es no negativo, nulo bajo 2, y cumple
$$
                 u^2 R(u)=\int_{u-1}^{\infty}(w+1)R(w)\,dw
                       \qquad(u>2).
$$
Multiplicar por $e^{u/3}$ e integrar para $u>2$. Por Tonelli resulta
$$
  \int_2^\infty w^2 e^{w/3}R(w)\,dw=
  \int_2^\infty 3(w+1)(e^{(w+1)/3}-e^{2/3})R(w)\,dw .
$$
Ambas son finitas. Pero para todo $w\ge2$
$$
                   \frac{w^2}{3(w+1)}+e^{(2-w)/3}>e^{1/3}.
$$
El lado izquierdo es convexo, vale $13/9$ en 2 y tiene allí derivada $-1/27$. Hasta 3 queda por encima de $38/27$ por la tangente. Desde 3 es creciente pues $e^{-1/3}\le3/4$.
Además $e^{1/3}<7/5$ por la serie, acotando la cola desde el término cuadrático por su primer término multiplicado por $9/8$. Por tanto $R=0$ casi por todas partes y el miembro derecho de (4) tiende a $2e^\gamma$.

## 4. Elección de parámetros

Fijar j con el miembro derecho de (4) mayor que $(2-\eta/4)e^\gamma$. Al tomar $u=2-(2-\eta)a$ se tiene
$$
           \tilde f(u)=-(2-\eta)ae^\gamma+O(a^2).
$$
Por (4), $l_{j+1}(a,u)\ge (\eta/2)e^\gamma a$ para a suficientemente pequeño. Se aplicó el límite $a\to0$ a funciones deterministas, sin variar K con el tamaño del intervalo. Para cada a fijo de ese rango, al tomar $X=N^{1/u}$ y $n=N$ resulta $g\ge(\eta/4)e^\gamma a$ para N suficientemente grande. La uniformidad sobre todas las selecciones se sigue por contradicción tomando una sucesión de excepciones. Finalmente $V(P)\gg a$ con constante absoluta por la convergencia de $\sum_p 1/p^2$. Se concluye la proposición.

Si se permiten r primos distintos de tamaño arbitrario con el mismo límite de coste y se logra una cobertura total, entonces
$$
                             N\ll_{K,\eta}r^{2-(2-\eta)e^{-K}}.
$$
En efecto los primos superiores a $N^{1/u}$ cubren cada uno a lo sumo $1+N^{1-1/u}$ posiciones. Esta consecuencia para la función de Jacobsthal escasa deja abierta la pregunta original, en que se dispone de hasta $\pi(N)$ primos.
