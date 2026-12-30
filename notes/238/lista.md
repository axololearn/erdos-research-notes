# Un conjunto finito de discrepancias en las parejas

30 de diciembre UTC. Usamos las notaciones sin condicionar de [duplicar §6](duplicar.md) y sus [fuentes](frontera.md). Se precisa qué irregularidad tendrían que presentar las correlaciones si falla el 238. La existencia de una lista finita se deduce por compacidad. Aquí se acota su orden máximo y el tamaño del error tolerado, sin introducir una hipótesis de uniformidad en las tuplas.

## 1. Resultado

Para H fijo hay una constante $C_H>0$ con la siguiente propiedad. Tomar $t\ge2$, K par no negativo hasta $t/\log(2+t)$ y $J=\lceil e^{C_H t}\rceil$. Para cada X suficientemente grande en función de esos parámetros ocurre al menos una de dos cosas.

1. Existe una ventana de longitud $m=\lfloor t\log^2 X\rfloor$ con extremo inicial entero en $[X,2X)$, más de $m/(2\log X)$ primos y a lo sumo K parejas a distancia de 1 a H.
2. Para algún entero $K<j\le J$ se cumple
$$
 (-1)^j\left[
   \mathbb E\left((R-1/2)\binom Qj\right)
       -2^{-j-1}\mathbb E\binom{Q'}j\right]
        <-4^{-j} e^{-C_H t}.                                            \tag{1}
$$

En particular, se puede dejar crecer el número de órdenes de correlación que no se comparan. Si falla el 238 para H con coeficiente A y se toma t grande y K par del orden de $t/\log(2+t)$, la primera opción daría una cadena de más de $A\log x$ al tomar $X=\lfloor x/3\rfloor$. Por tanto **en cada escala de fallo** suficientemente grande aparece alguna discrepancia (1). No se ha probado que esas discrepancias sean imposibles.

## 2. Las leyes límite

Si la disyuntiva falla para una sucesión de X con H,t,K fijos, pasar a las leyes límite de [duplicar §6](duplicar.md) para $\alpha=1/2$. Escribir $c_n$ para la medida con signo de esa sección, $d_j=(-1)^j\sum_n\binom nj c_n$ y $\delta=e^{-C_Ht}$. Así $d_0=0$ y $d_j\ge-\delta4^{-j}$ si $K<j\le J$.

Hay constantes $a>0$, $B>0$ dependientes sólo de H tales que
$$
 \sum_{n\ge0}|c_n|e^{a\sqrt{n/t}}\le B,\qquad
                     \sum_{n\le K}c_n\le-e^{-Bt}.                      \tag{2}
$$
En (3) de duplicar se puede tomar $C=O_H(t)$ y el segundo momento límite de R es $O(1)$, como se ve en la prueba manteniendo el factor t por posición libre. Por tanto las dos leyes de parejas tienen cola $O_H(e^{-a_0\sqrt{n/t}})$ para algún $a_0>0$ como en §4, usando j de tamaño $\sqrt{n/t}$. Se deduce el primer aserto para a suficientemente pequeño por suma por partes y Cauchy para la ley sesgada. Se usa que la ley binomial mezclada está dominada por el tamaño aleatorio. El segundo aserto usa la ausencia de la primera alternativa, que fuerza $R\le1/2$ si $Q\le K$. La probabilidad en cero de la ley binomial mezclada es al menos $2^{-\lim\mathbb E Q'}\ge e^{-O_H(t)}$ por Jensen.

## 3. La franja en la raíz

Poner $F(z)=\sum c_n L_n(z)$ con los polinomios de Laguerre de duplicar. Para algún $b>0$ que sólo depende de H, la función $F(w^2)$ es analítica en $|\Im w|<b/\sqrt t$ y
$$
                 |F(w^2)|\ll_H t\exp((\Re w)^2/2).
$$
En efecto para extraer el coeficiente de orden $n\ge1$ sobre $|v|=\rho$, la imagen de la circunferencia por $-v/(1-v)$ tiene centro $-\rho^2/(1-\rho^2)$ y radio $\rho/(1-\rho^2)$. Por ello
$$
 \Re\frac{-w^2v}{1-v}
 \le\frac{\rho}{1+\rho}(\Re w)^2+\frac{\rho}{1-\rho}(\Im w)^2 .
$$
Con $\rho=1-b/\sqrt{tn}$ y $0<b<\min(1/4,a/6)$ el segundo término más $-n\log\rho$ cuesta como máximo $3b\sqrt{n/t}$. El factor $(1-\rho)^{-1}=\sqrt{tn}/b$ se absorbe por (2) dejando el factor t.

Formar
$$
 \Psi(w)=[v^K]\frac{F((1+v)w^2)}{1+v}.
$$
Como $d_0=0$, su serie cerca de cero es $\sum_{j>K}\binom{j-1}K d_j w^{2j}/j!$. Está definida analíticamente para $|\Im w|<b/(2\sqrt t)$. En esa franja
$$
                   |\Psi(w)|\le\exp(B_1 t+3(\Re w)^2/4)                \tag{3}
$$
con $B_1$ dependiente sólo de H. En efecto tomar $|v|=b/(4\sqrt t(1+|w|))$. El incremento absoluto de w al multiplicarlo por $\sqrt{1+v}$ es $\le b/(4\sqrt t)$. Cauchy cuesta a lo sumo $(4\sqrt t(1+|w|)/b)^K$. En el logaritmo se usa $K\log(2+t)\le t$ y
$K\log(1+|w|/\sqrt t)\le\sqrt t|w|\le O(t)+(\Re w)^2/8$, dejando el otro octavo para el cambio en la raíz.

En particular
$$
                \int_0^\infty e^{-x}\Psi(\sqrt x)\,dx=\sum_{n\le K}c_n . \tag{4}
$$
Para sumas finitas se integra cada $L_n((1+v)x)$, dando $(-v)^n$. El coeficiente de grado K en $(-v)^n/(1+v)$ es uno si $n\le K$ por la paridad de K y cero en otro caso. Se pasa al límite pues (3) también vale para las sumas parciales en n, sin requerir $d_0=0$ para esa cota.

## 4. Aproximación por coeficientes positivos

Sea $T=B_2t$ con $B_2$ tan grande en función de H que la cola desde T de (4) tenga valor absoluto a lo sumo $e^{-Bt}/4$ por (3). Formar
$$
             G(w)=\Psi(w)+\delta e^{w^2/2}.
$$
Sus coeficientes de Taylor hasta orden $2J$ son no negativos pues $\binom{j-1}K\le2^j$ para $j>K$. La serie de
$$
           G\left(\frac{b}{2\sqrt t}\operatorname{arctanh}u\right)
$$
conserva esos signos hasta dicho orden. Esta función es analítica en el disco unidad porque allí $|\Im\operatorname{arctanh}u|<\pi/4$. Para $0\le w\le\sqrt T$ basta tomar $0\le u\le u_0=\tanh(2\sqrt{tT}/b)$. Sobre el círculo de radio $r=\tanh(4\sqrt{tT}/b)$ el argumento de G tiene módulo a lo sumo $2\sqrt T$ por la serie positiva del arcotangente hiperbólico. La cota (3) da un máximo $\le e^{B_3 t}$ con $B_3$ dependiente sólo de H.

Ahora $1-u_0/r\ge e^{-B_4 t}$ con $B_4$ dependiente sólo de H por la fórmula de la tangente hiperbólica. El error de truncar en grado $2J$ es a lo sumo
$$
 e^{B_3 t}\frac{(u_0/r)^{2J+1}}{1-u_0/r}
 \le \exp\left((B_3+B_4)t-2J e^{-B_4 t}\right)
 \le e^{-Bt}/4
$$
si $C_H$ es suficientemente grande en función de las constantes previas. Como el truncamiento es no negativo en los argumentos reales usados, en la parte principal de (4) la integral es al menos $-e^{-Bt}/4-2\delta$. Aumentando $C_H$ para que $2\delta<e^{-Bt}/4$, resulta la contradicción con (2). Esto prueba la disyuntiva.
