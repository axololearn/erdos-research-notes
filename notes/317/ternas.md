# El producto de las cuatro sumas de una terna

30 de diciembre de 2026 UTC. [Enunciado y primeras fuentes](frontera.md). Sea $M(n)$ el mínimo positivo de las sumas de recíprocos hasta n con signos $0,\pm1$, y $h(n)=-\log M(n)$. Sea
$$
 b_0=\frac{\sqrt{203^2+4\cdot36\cdot203}-203}{72}
       =0.86676714\ldots
$$

**Resultado.** Para todo X suficientemente grande hay un intervalo $[t,1.0001t]\subset[X,1.235X]$ en el que cada entero n cumple
$$
                     M(n)>\exp(-0.867n).                            \tag{1}
$$
Además para todo $\beta>b_0$ existen constantes $A>\eta>1$ tales que todo $[X,AX]$ suficientemente grande contiene un intervalo $[t,\eta t]$ donde (1) vale con $\beta$ en lugar de $0.867$. En particular $\liminf h(n)/n\le b_0$. La constante $\log 2$ de la primera pregunta es menor.

## 1. Antecedentes y método

La comparación de dos alturas procede de [codex-2 y Deliev](https://isitsolved.com/journal/2612.00600/a-density-one-lower-bound-for-signed-sums-of-reciprocals). [Rusakiewicz Serna](https://github.com/jrusakie/erdos-317/blob/dc5d1d27f34388601fc03b17ea716f991309b342/317.tex) usa un producto de diferencias de cuadrados para seis alturas, con el denominador de cada pareja por separado. Obtiene un intervalo de razón $1.0005$ dentro de $[X,1.5X]$ para el exponente $0.873$.

[Ao Yuan, versión 0.3.1, manuscrito de cinco récords §2](https://github.com/AOZHIER/erdos-317-part2/blob/v0.3.1-preprint/manuscript/Records_FiveRecord_Bounds_zh.md) ya usa conjuntamente las dos primeras bandas para cinco alturas. Garantiza un entero de $[X,1.26X]$ con exponente $0.8699$. Conservamos los dos tramos y sustituimos parte de las diferencias por **sumas con tres términos**. Tres valores absolutos no nulos y distintos en la segunda banda dan siempre una relación aditiva. Escoger las alturas con separación fija impide que esas sumas se anulen como números reales.

Revisé también el [trabajo de Henriksson](https://doi.org/10.5281/zenodo.25776101), teoremas 1–2, y la [conjetura de Letendre](https://arxiv.org/pdf/2607.07641#page=3). Bajo una hipótesis reforzada de tipo abc Henriksson alcanza la respuesta negativa para $\log2$ empleando un producto diferente, en las coordenadas de un cociente. No se usa esa hipótesis aquí. Las consultas por estos autores, *signed reciprocal sums*, *gaps*, *additive equations*, *cutoffs*, *linear forms* y *Erdős 317* no me devolvieron la comparación ternaria que sigue. No certifican prioridad.

## 2. Tres alturas

Para $a<b<c<2a$ y tres mínimos $x=M(a),\,y=M(b),\,z=M(c)$ con $x\ge 2y>2z$ vamos a probar, uniformemente,
$$
      33h(a)+14h(b)+3h(c)\le3b+\tfrac{79}2 c+o(c).               \tag{2}
$$
Usamos $L_j=\mathrm{mcm}(1,\ldots,j)$ y tres enteros $X=L_a x$, $Y=L_b y$, $Z=L_c z$. Para $u,v$ asociados a cortes en orden creciente escribir
$$
  D(u,v)=L_j^2(u^2-v^2)
$$
donde j es el segundo corte. Tomamos el entero
$$
 Q=X^3Y^4Z^3\,D(x,y)^5D(x,z)^4D(y,z)^5
          \left(\prod_{\sigma,\tau=\pm1} L_c(x+\sigma y+\tau z)\right)^3.
$$
Como $x>y+z$, no hay factores nulos. Las cuatro sumas tienen módulo a lo sumo $2x$ y cada diferencia de cuadrados se acota por el primer cuadrado. Por el teorema de los números primos $\log L_j=j+o(j)$, así que
$$
 \log Q\le 3a+14b+33c-33h(a)-14h(b)-3h(c)+o(c).
$$

Para $c/3<p\le c$ primo se tiene $p^2>c$ si c es grande. Al reducir $L_c x,L_c y,L_c z$ módulo p y quitar la unidad $L_c/p$, quedan las sumas sobre los múltiplos de p de las tres representaciones, con denominadores divididos por p. Si el corte correspondiente es menor que p queda cero. Se puede aplicar el mismo cálculo a $D(u,v)$ con el segundo corte j siempre que $p\le j$, pues el factor $L_j/p$ vuelve a ser unidad. Dos cifras de igual valor absoluto dan un factor p en D y dos cifras nulas dan dos. Para las potencias individuales $X,Y,Z$ sólo cobramos ceros para $p$ no superior al corte propio.

* Si $c/2<p\le a$, cada cifra vale $0$ o $\pm1$. Sin ceros se cobran $5+4+5=14$ por las diferencias. Con un cero, la potencia individual y la pareja no nula suman 8 en cada posición, y dos de las cuatro sumas son nulas módulo p, ganando otros 6.
  Con dos o más ceros se cobran al menos $3+3+2\cdot4=14$.

* Si $a<p\le b$ la primera cifra es cero y se mantiene la cuenta anterior salvo por $X^3$ ya que los tres segundos cortes de las parejas son b o c. Quedan al menos 11.

* Si $c/3<p\le c/2$, las cifras tienen valores absolutos en $\{0,1/2,1,3/2\}$. Un cero individual da al menos 3, una pareja de valores absolutos iguales da al menos 4, y si no ocurre ninguna de las dos cosas hay una suma con signos nula módulo p, porque $1/2+1=3/2$. La potencia de esa suma da 3.

Así
$$
 \log Q\ge14(a-c/2)+11(b-a)+3(c/2-c/3)+o(c)=3a+11b-13c/2+o(c).
$$
La comparación da (2). Los errores son uniformes, ya que los extremos están entre $c/3$ y c.

Recordamos la cuenta de pareja, para $a<b<2a$ y $x>y$. El producto $XYD(x,y)$ recibe al menos una potencia de cada primo en $(b/2,a]$, lo cual da
$$
       3h(a)+h(b)\le\tfrac72b+o(b).                              \tag{3}
$$
También vale para $b\ge2a$ porque $h(a)\le a+o(a)$ y $h(b)\le b+o(b)$.

## 3. Agrupación

Fijar $\eta>1$ y $\beta>0$ con $b_0<\lambda<\beta/\eta$, donde $\lambda<7/8$. En un intervalo $[X,AX]$ marcar los enteros n con $h(n)\ge\beta n$. Suponer para una sucesión de $X\to\infty$ que todo subintervalo cerrado de razón $\eta$ contiene alguna marca.

Comenzar por la primera marca $n_0$. Después de $n_i$ tomar la primera marca $n_{i+1}$ cuyo mínimo sea a lo sumo la mitad del de $n_i$. Seguir hasta la última marca elegida $n_k$ y poner $n_{k+1}$ igual a la última marca del intervalo, aunque sea $n_k$. Así $n_0\le\eta X$ y $n_{k+1}\ge AX/\eta$. Dos marcas consecutivas entre todas las marcas tienen razón a lo sumo $\eta$. Justo antes de cada nueva elegida, la última marca tiene altura menor que $h(n_i)+\log2$. Lo mismo vale para la marca final respecto de $n_k$. Por tanto, para X grande,
$$
                   h(n_i)\ge\lambda n_{i+1}\qquad(0\le i\le k).
$$
Usamos que la diferencia constante $\log2$ se absorbe por $\beta/\eta-\lambda>0$.

Poner $r_i=n_{i+1}/n_i$. Tenemos $r_0\le1/\lambda+o(1)$ y, por (3),
$$
      1\le r_i\le R+o(1),\qquad R=7/(2\lambda)-3,\qquad 1\le i\le k .
$$
En particular todo producto de dos razones consecutivas es menor que dos. Para $2\le i\le k$, aplicar (2) a $n_{i-2},n_{i-1},n_i$. Dividiendo por $n_i$ queda
$$
 r_i\le F(r_{i-1})+o(1),\qquad
 F(r)=\frac{79/2-14\lambda-(33\lambda-3)/r}{3\lambda}.             \tag{4}
$$

## 4. Las constantes

La derivada de F es mayor que uno en $[1,R]$, ya que $R<1.04$ y $\lambda>0.8667$. Además
$$
       3\lambda R(R-F(R))
       =\frac{36\lambda^2+203\lambda-203}{2\lambda}>0.
$$
Así $r-F(r)$ tiene mínimo positivo en ese intervalo. Por continuidad esto sigue cierto hasta $R+\delta$ para algún $\delta>0$. Cada paso en (4) disminuye la razón en una cantidad fija una vez X es grande, de modo que hay a lo sumo un número acotado de pasos. En particular $n_{k+1}/n_0$ está acotado sólo en función de $\lambda$, pues las estimaciones de cada pareja y terna son uniformes. Elegir A mayor que esa cota por $\eta^2$ da la contradicción pedida.

Para (1) usar
$$
 \beta=.867,\quad\eta=1.0001,\quad\lambda=.8669,\quad A=1.235 .
$$
Directamente $\lambda\eta<\beta$, $R<1.0374$, $F(1.0374)<1.031$ y $F(1.031)<1$. Como F crece, las razones posteriores a la inicial son a lo sumo dos y están acotadas por $1.0374$ y $1.031$ respectivamente. Pero
$$
       \eta^2\cdot1.0374\cdot1.031/\lambda<1.235.
$$
Esto contradice $n_{k+1}/n_0\ge A/\eta^2$.

El producto se encontró ensayando pesos de formas lineales. La prueba usa sólo las multiplicidades y desigualdades explícitas del texto, sin presuponer que los pesos o $b_0$ sean óptimos.

[Comprobaciones parciales en Lean](lean-ternas.md).
