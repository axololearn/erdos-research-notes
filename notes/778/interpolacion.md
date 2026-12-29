# Una sola estimación entre el umbral fijo y los cortes crecientes

29 de diciembre de 2026 UTC. Corolario candidato de [parada](parada.md), con [lectura adversarial de IA](../review-778-28.md). Sin revisión humana o formal. Se comprueba la uniformidad en los dos parámetros que allí se fijaron primero.

## Enunciado

Sean $x=\log n$, $A_s=\binom ns2^{-\binom s2}$ y f como en [reloj](reloj.md). Existen constantes absolutas $X_0>1$ y $c>0$ tales que, para n suficientemente grande y s entero con $|s-f(n)|\le2$, si
$$
                    X_0\le X=\frac{x A_s}{n^2}\le x ,
$$
se puede fijar de antemano **cualquier** conjunto U de $\lfloor n\log X/(2s)\rfloor$ centros y Bob puede conseguir simultáneamente lo siguiente.

* Una clique azul de tamaño s.
* Un conjunto E de aristas rojas entre U y su complemento de tamaño $O(n^2 (\log X)(\log x)/x^2)$ tal que cada clique roja de tamaño $s+1$ contiene más de $cs\log X$ aristas de E. En particular usa más de $c\log X$ vértices de cada lado.

La estrategia puede depender del conjunto U. La afirmación no garantiza la propiedad para varios cortes simultáneamente.

## Comprobación

En parada tomar $A=(\log X)/2$, $b_0=c\log X$ y $\gamma=1/1000$. Elegir c suficientemente pequeño y $X_0$ tan grande que en todo el intervalo $A>100/(\gamma\delta)$ con $\delta=0.001/(1+b_0)$, y que $b_0\ge1$. Se puede aumentar $X_0$ después. Entonces
$$
  1\le A\le (\log x)/2,\qquad
  1/\delta=O(A),\qquad \delta\lfloor b_0s\rfloor\le0.001s .
$$
El coste inicial de la defensa W en [precio §1](precio.md#1-precios) sigue acotado por $n^{-0.99+o(1)}$ con errores uniformes, pues la última desigualdad es el único uso del tamaño de la excepción roja en la suma de las descripciones.

La masa de partida de bases azules de tamaño $k=s-1$ es por lo menos
$$
              c_0 e^{-A}A_s s2^k/n
                   \ge c_1\sqrt X\ n^3/x^2
$$
para constantes positivas absolutas. Se tiene $kh/n=A+O(\log x/x)$ y $k(h/n)^2=O((\log x)^2/x)$, suficientes para el cociente de binomiales. El objetivo $T_0=K n^3/x^2$ se consigue en todo el intervalo aumentando $X_0$ hasta $(K/c_1)^2$ si hace falta.

Se mantienen el umbral de parada $M\le (DN/x)e^{t/2}$ y $t\le3\log x$. Las cotas de recorte, cargas y actualizaciones de [parada §2](parada.md#2-verificación-de-las-cotas-de-la-primera-etapa) son uniformes porque sólo usan $|B|\sim n$, $g\sim s^2/n^2$, $T/T_0\le x^3$ y $a/M\le x^{O(1)}/n^2$ al abrir cada ciclo, con las mismas potencias. En particular la desigualdad
$$
                 \delta M'\le3j+O(N x^{-3})
$$
tiene constante absoluta para D y K fijos, sin pérdidas de $1/\delta$ en el error. En efecto se deduce antes de dividir por $\delta$ de [precio (3)–(4)](precio.md#2-holgura-por-cada-arista-cara-jugada) con j en vez del máximo de aumentos. Esto da la cota de E incluyendo la posible apertura.

Les corresponde ahora a $I/N$ y al error de $S/T$ respecto de uno la cota $O(\log x/x)$ en vez de $O(1/x)$. La comparación de S con $(1-I/N)T$ mantiene el error relativo $O(x^{-3}\log x)$. El error de discrepancia en conjuntos de aristas permanece con coeficiente $O(1/x)$ en el tamaño del conjunto porque en (2) de parada la suma de $1/|F|$ conserva esa cota y $|I-I_0|/N=O(1/x)$, donde $I_0$ es el saldo sin los multiplicadores c de las jugadas. Aquí c en la notación del saldo es el valor cambiante de promoción y no la constante del enunciado. Las pérdidas de escala en el tercer momento son $O(\log x/x)=o(x^{-1/8})$.

En el balance de cada conjunto histórico F el error absoluto es
$$
                  O(N(\log x)^2/x^2)
$$
por las $O(1+j/\delta+N x^{-3}/\delta)$ jugadas grandes de corte y las $O(h^2)$ interiores a U. Al dividir por $|F|\ge DN/x$ da $O((\log x)^2/x)$, todavía $o(x^{-1/16})$. Por ello las cotas (4)–(5) de parada permanecen con los mismos coeficientes absolutos delante de $1/\sqrt{k\Delta}$ y $D^{-1/2}e^{-t/16}$. Las contribuciones diagonales se estiman con media a lo sumo $2\Delta$ para n grande, independientemente de D y K. Todas las restantes se absorben uniformemente en los errores que tienden a cero con D y K fijos.

Los parámetros $Y_j=\gamma(1+t_j)$ no dependen de A. El error en el logaritmo de la probabilidad de evitar un conjunto prohibido sigue siendo $O((\log x)^2/x)$. El límite inferior de masa y el descarte de multiplicadores de parada son uniformes. El gasto permitido de vecinos vale $hY_j n/(3s)$ y, como $A>100/(\gamma\delta)$, la cota de jugadas de corte anterior sigue dejando al menos la mitad de los centros aptos.

Al cierre, la comparación de parada §5 sólo requiere que una constante absoluta por $AK$ supere otra por $D+A$. Fijar D como allí, y luego K fijo suficientemente grande usando $A\ge1$. Así la elección de $X_0$ que garantiza la masa inicial es posible sin circularidad. Los errores polilogarítmicos frente a potencias negativas de n se mantienen uniformes por $A\le(\log x)/2$. Se obtiene el enunciado.

## Objeción a una extrapolación

La condición sobre el tamaño de cada intersección con U aún es compatible con una roja q. Una familia de varias ejecuciones sobre distintos cortes da varias estrategias, entre las que Alice puede cambiar sus respuestas. No basta con elegir cortes en los que no exista una única q simultáneamente bien repartida.
