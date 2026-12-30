# El peso de cada tramo final y una desigualdad estricta de criba

30 de diciembre de 2026 UTC. [Problema y fuentes](frontera.md). Se combinan la comparación de criba de [Cinna Davis, §Half-dimensional estimates](https://itsdavis.com/solved-conjectures/results/erdos-467-two-prime-covers/balanced-partitions/) y el cambio de parámetro de [reloj para el 1200](../1200/reloj.md). El objetivo es prescindir de todo equilibrio en las franjas interiores. En esta nota C designa un solo color, y las clases y el conjunto de primos pueden cambiar con X.

## 1. Resultado

Sea $C\subset\{p\le X\}$ un conjunto de primos. Poner
$$
 T=\log X,\quad V(Y)=\prod_{p\le Y,\ p\in C}(1-1/p),\quad
 t_p=\frac{\log p}{T},\qquad
 A_X(t)=\sum_{\substack{p\in C\\t_p>t}}\frac1p .
$$
Sea E el número de enteros de $[1,X]$ que evitan las clases elegidas para los primos de C, una cualquiera por primo. Para cada $0<t<1$ fijo suponer
$$
          \limsup_X A_X(t)\le\tfrac12\log(1/t).                  \tag{1}
$$
También se pide el control
$$
 \lim_{\eta\downarrow0}\limsup_X
 \sum_{\substack{p\in C\\t_p>1-\eta}}
      \frac{V(X/p)}{pV(X)}=0.                                    \tag{2}
$$

**Teorema.** Si $E=o(XV(X))$, entonces en (1) hay convergencia a la igualdad para todo t. Más precisamente, si para una $t_0\in(0,1)$ fija
$$
    \limsup_X A_X(t_0)\le \tfrac12\log(1/t_0)-\delta,\qquad \delta>0,
$$
tomar $v_1=t_0^{-1/2}e^{-\delta/2}$, $v_2=t_0^{-1/2}e^{-\delta/4}$, $\beta=1-e^{-\delta/2}$. Con F de la criba de dimensión media, se tiene
$$
 \liminf_X\frac{E}{XV(X)}
    \ge \int_{v_1}^{v_2}\big\{F(v^2-1)-F(v^2-1+\beta)\big\}\,dv
    >0 .                                                          \tag{3}
$$

La condición (2) se cumple, por ejemplo, si $V(Y)/V(X)\ll(T/\log(2Y))^\theta$ para $1\le Y\le X$ con algún $\theta<1$, como en [tercio](tercio.md). En especial se siguen excluyendo repartos irregulares con mayorías locales de C. A diferencia de pedir una cota a la masa de cada intervalo individual, (1) permite que C tenga **todos** los primos de $(X^{1/4},\sqrt X]$ y ninguno más. A esos primos se les puede añadir una mitad alternada hasta $X^{1/4}$ y seguir cumpliendo (1), con (2) inmediata por ausencia de primos grandes.

## 2. Escala virtual

Para $s>0$ escribir $F(s)=U(s)/\sqrt{s}$ y $f(s)=L(s)/\sqrt{s}$, con las funciones de [tercio §2](tercio.md). Recordamos
$$
 L=0\ (s\le1),\qquad U=b\ (s\le2),\qquad
 L'(s)=\frac{U(s-1)}{2\sqrt{s(s-1)}}\ (s>1),\qquad
 U'(s)=\frac{L(s-1)}{2\sqrt{s(s-1)}}\ (s>2).
$$
Las funciones f y F, tras dividir por la raíz, son $1+O(e^{-s})$ cuando $s\to\infty$. Usaremos que $f<1<F$, f creciente en sentido amplio y F estrictamente decreciente. En efecto $2s f'=F(s-1)-f(s)$ para $s>1$ y $2s F'=f(s-1)-F(s)$ para $s>2$.
Las desigualdades débiles $f\le1\le F$ ya se siguen de [Davis (4)](https://itsdavis.com/solved-conjectures/results/erdos-467-two-prime-covers/balanced-partitions/) en el caso alternado al promediar clases independientes uniformes. Las ecuaciones dan la monotonía. Una igualdad finita obligaría a la constancia desde ese punto y en la otra función a partir de una unidad antes. Al iterar se contradicen los valores iniciales.

Sean $\lambda_X\to\lambda>0$ y conjuntos de primos $P\subset[2,X]$ tales que, uniformemente para $p\in P$, $p>T$,
$$
       \frac{t_p}{\lambda_X}\le v_p^{-2}+o(1),\qquad
       v_p=\exp\left(\sum_{q\in P,\ q>p}\frac1q\right).
                                                                   \tag{4}
$$
Para P igual al color C y $\lambda_X=1$, esto se sigue de (1) uniformemente en $t_p$ separado de cero por monotonía y continuidad. Para $t_p\to0$ es trivial.

**Comparación.** Tomar cualquier intervalo de Y enteros con $\log Y/(\lambda_X T)\to s>0$ y una clase por primo de P. Entonces el número S de supervivientes verifica
$$
  f(s)-o(1)\le g:=\frac S{Y\prod_{p\in P}(1-1/p)}
                        \le F(s)+o(1).                              \tag{5}
$$
No se usa (2) en esta comparación. Se permite $Y>X$.

## 3. El paso recursivo

Si se quitan de P los primos con $v_p<v$ y $p>T$, para v fijo al menos uno, lo restante cumple (4) con $\lambda_X/v^2$ siempre que el peso eliminado sea $\log v+o(1)$. El motivo es que todas las nuevas coordenadas son las anteriores divididas por $v(1+o(1))$. En particular, en la progresión de la clase de p podemos usar la nueva escala exacta
$$
 \lambda'_X=\lambda_X\exp(-2/p)/v_p^2
$$
para los primos anteriores a p. Si $s>1$ y $1\le v_p\le V$ para V fijo, la longitud de la progresión es $Y/p+O(1)$ y el parámetro en la nueva escala es
$$
 s'_p=\frac{\log(Y/p+O(1))}{T\lambda'_X}
       = v_p^2\left(s-\frac{t_p}{\lambda_X}\right)+o(1)
       \ge sv_p^2-1-o(1).                                        \tag{6}
$$
Los parámetros se mantienen en compactos positivos para cada aplicación con s, V y $\lambda$ fijos.

Denotar por $g_p$ la proporción normalizada que sobrevive en esa progresión frente a los primos anteriores. Con $v$ real en $[1,V]$, poner $G_X(v)=g_p$ si $v_p\le v<v_p e^{1/p}$ para un primo de P mayor que T, y 1 si no hay tal primo. Los intervalos son consecutivos sin solapes y su longitud es $v_p(1+o(1))/p$ uniformemente.

Como en Davis, por el lema fundamental de la criba con nivel $\lfloor\sqrt{Y}\rfloor$, uniformemente en el sentido de límites para parámetros s en compactos positivos se tiene $g=O_s(1)$, y para s grande
$$
                  \limsup |g-1|\ll e^{-s}.
$$
En efecto (4) acota todos los primos por $Y^{1/s+o(1)}$. Se usan los parámetros de dimensión uno, pues los primos que faltan tienen densidad local cero. El error de nivel se absorbe con Mertens y para la primera cota basta la criba superior con parámetro fijo grande tras truncar la lista. Los límites obtenidos dependen sólo de s aun cuando varíe la constante límite $\lambda>0$ entre aplicaciones.

Para $s>1$ y V fijo suficientemente grande, se tiene entonces
$$
       g=1-\int_1^V(G_X(v)-1)\,dv+O(V e^{-sV^2})+o(1).             \tag{7}
$$
Para verlo, retirar la cola de primos $p>T$ con $v_p<V$ y llamar W a la exponencial de su masa recíproca. Se tiene $W\le V+o(1)$. El producto normalizador de los primos restantes es el original multiplicado por $W(1+o(1))$, por sumabilidad de los cuadrados de los recíprocos. Si quedan primos mayores que T, entonces $W=V+o(1)$ y se aplica el lema fundamental con parámetro $sV^2$. Si sólo quedan primos hasta T el parámetro puede tomarse arbitrariamente grande y el error es $o(1)$.

Ahora reintroducir esos primos de menor a mayor. La baja por p, en unidades normalizadas al final, es $(1+o(1))g_p v_p/p$. Los $g_p$ son uniformemente acotados por (6), y un intervalo que acabe después de V pierde longitud $o(1)$. El término inicial W y la extensión por unos dan (7).

## 4. Comparación por contracción

Seguir la demostración de [Davis (7)–(8)](https://itsdavis.com/solved-conjectures/results/erdos-467-two-prime-covers/balanced-partitions/), incorporando la desigualdad de (6). Poner
$$
 h(u)=\exp(-\max(u-2,0)/2),\qquad k(t)=1/(2\sqrt{t(t-1)}).
$$
Sea M el supremo para $s\ge2$ y todas las sucesiones de §2 de
$$
        \limsup \frac{\sqrt s}{h(s)}(g-F(s))_+ .
$$
Es finito por el lema fundamental y la aproximación de F. Para $0<s<2$ se tiene igualmente $\limsup\sqrt s (g-F(s))_+\le M$. En efecto quitar la cola de §3 con $V=\sqrt{2/s}$. Si queda algún primo mayor que T, el parámetro nuevo es dos y se multiplica la cota de g por V. Si no, se obtiene a lo sumo V que es menor que $b/\sqrt s$. No se usó (7) para este paso.

Para $s>1$ se tiene
$$
 f(s)=1-\int_1^\infty(F(sv^2-1)-1)\,dv ,
$$
y para $s\ge2$ se tiene la identidad intercambiando f y F. Basta integrar la derivada de $v f(sv^2)$ y usar el error exponencial en el infinito. La primera identidad se extiende a uno por convergencia dominada, con mayorante integrable $F(v^2-1)-1$.

En (7) se puede acotar $G_X(v)$ superiormente por
$$
     F(sv^2-1)+M\frac{h(sv^2-1)}{\sqrt{sv^2-1}}+o(1).
$$
Esta expresión, sin el error, es decreciente en el argumento $sv^2-1$, lo que permite (6). El error es uniforme en $1\le v\le V$ por extracción de subsucesiones con parámetros convergentes si la cota fallara. Para los tramos de valor uno se cumple directamente. De (7) al tomar límites y después $V\to\infty$, con $t=sv^2$, resulta
$$
 \limsup\sqrt s (f(s)-g)_+\le M B(s),\qquad
 B(s)=\int_s^\infty k(t)h(t-1)\,dt.
$$
La misma cota es trivial en $s=1$. En particular para argumento $u\ge1$ el minorante $f(u)-M B(u)/\sqrt u$ es creciente en sentido amplio, continuo y vale a lo sumo uno.

Aplicando (7) de nuevo para $s\ge2$ con ese minorante en (6) se deduce
$$
 \limsup\sqrt s(g-F(s))_+\le
                   M\int_s^\infty k(t)B(t-1)\,dt
            \le M h(s)\frac{e}{2\sqrt2}.
$$
Para recordar la última comparación, dividir por $h(s)$ y trasladar ambos argumentos de k hacia abajo en $s-2$. Los núcleos sólo pueden aumentar y el peso del argumento interior w después del traslado se acota por $e^{(3-w)/2}$. Invertir el orden deja
$$
 \int_1^\infty k(w)e^{(3-w)/2}
                 \int_2^{w+1}k(t)\,dt\,dw
 \le\frac{e}{4\sqrt2}\int_1^\infty e^{-(w-1)/2}
                           \sqrt{(w-1)/w}\,dw .
$$
Al tomar el supremo se obtiene $M=0$ porque $e<2\sqrt2$, demostrando (5).

## 5. La pérdida estricta

Volver a $P=C$, $\lambda_X=1$, $Y=X$, $s=1$. Para $V>v_2$ fijo grande y $0<\epsilon<v_1-1$, en $[1+\epsilon,V]$ se puede comparar normalmente $G_X(v)$ con $F(v^2-1)+o(1)$ por (5) y (6), pues allí se mantiene la longitud de exponente positivo acotado inferiormente.

Para $v\in[v_1,v_2]$ dentro de un intervalo del primo p debe cumplirse $t_p\le t_0$, pues de lo contrario
$\log v\le A_X(t_0)\le\tfrac12\log(1/t_0)-\delta+o(1)<\log v_1$.
Así $v_p^2(1-t_p)\ge v^2-1+\beta-o(1)$, y la comparación mejora a $F(v^2-1+\beta)+o(1)$. Los tramos donde $G_X=1$ también satisfacen esta comparación.

Para justificar el extremo omitido de (7), separar primero los primos con $t_p>1-\eta$. Su efecto total normalizado es $o_{\eta\downarrow0}(1)$ tras el límite en X, por la criba en los índices de la progresión a altura $X/p$ de [tercio §2](tercio.md) y (2). Se usa $\eta<1/2$ de modo que se trata sólo de primos anteriores a p. Los demás primos con $v_p<1+\epsilon$ tienen progresiones de exponente al menos $\eta+o(1)$, por lo que su contribución total es $O_\eta(\epsilon)+o(1)$. El posible intervalo que cruza $1+\epsilon$ tiene longitud $o(1)$ y está también sujeto a la cota uniforme de (6) para v alejado de uno. Esto permite aplicar el recuento de (7) primero con $\epsilon$ fijo y después dejando tender a cero $\epsilon$ y luego $\eta$. Por la identidad integral de $f(1)=0$, tras dejar crecer V queda (3). La positividad se sigue de la monotonía estricta de F y de $1<v_1<v_2$. Aplicando el resultado por subsucesiones se obtiene la primera afirmación del teorema.
