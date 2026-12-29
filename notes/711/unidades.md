# Aprovechar los pasos primos desde la raíz del árbol

**Corrección de prioridad.** El [trabajo previo de Montero Canete](frontera.md) ya anuncia una cota más fuerte. La comparación inicial con Chen y Korsky no establece novedad.

29 de diciembre de 2026 UTC. Refuerzo de [árbol de dígitos](arbol-digitos.md). Se conserva su notación $r,x,b_j,\theta_j,B(x),P(n)$ y su optimización del producto ideal. El nuevo factor es no acotado aunque mucho menor que la ganancia de cada nivel fijo de aquel resultado.

## Resultado

Para todo entero n suficientemente grande, con constantes absolutas,
$$
                    F(n)\ge P(n)\gg
                          \frac{n\,2^{B(x)/2}}{\sqrt{\log n}}.           \tag{1}
$$
Se ha retirado la pérdida de $\sqrt{\log x}$ de la estimación anterior. Se usan todos los niveles que superan el precio de la construcción. Para este ahorro no basta el argumento previo de una cantidad fija de niveles.

## 1. Regla de la primera cifra

Usar cualquier módulo impar $Q\le n/8$. Cada primo q de la banda $(n/2,n]$ es coprimo con Q. Por tanto al acotar la imagen de $f(u)+tu$ módulo Q sólo se necesitan las entradas u invertibles. En cada componente de módulo $p^j$ basta imponer $u_0\ne0$ en la primera cifra.

Conservar las traslaciones aleatorias independientes de la [sección 1 de árbol](arbol-digitos.md#1-proceso-aleatorio-y-extremos-de-la-ventana), y **añadir** en cada raíz un término $L_p u_0$ a la función, con $L_p$ uniforme en $\{0,\ldots,p-1\}$, independiente entre primos y de todas las traslaciones. Este término se incluye entero en el cálculo de acarreos. Para un índice t y un residuo de salida fijos, en la primera cifra cada candidato $u_0\ne0$ satisface la ecuación con probabilidad $1/p$. Dos candidatos distintos la satisfacen a la vez con probabilidad $1/p^2$, pues fijan de manera única la traslación de raíz y $L_p$ módulo p. Tres candidatos son imposibles porque la ecuación es cuadrática de término principal mónico.

Dado el resultado de la primera cifra, cada hijo admitido tiene probabilidad $s=d_{j-1}(p)$ de alcanzar la salida prescrita, por la ley de los niveles siguientes de árbol. Las prolongaciones en hijos distintos son condicionalmente independientes. Por inclusión y exclusión hasta el segundo orden, ahora exacta, la nueva probabilidad de ocupación es
$$
         e_j(p)=\frac{p-1}p s-\frac{(p-1)(p-2)}{2p^2}s^2
               =\left(1-\frac1p\right)s
                                 \left(1-\frac{p-2}{2p}s\right).
$$
Al dividir por $d_j(p)=s(1-(p-1)s/(2p))$ resulta
$$
         1-1/p\ \le\ \frac{e_j(p)}{d_j(p)}
             \ \le\ (1-1/p)(1+s/p).
$$
En efecto la corrección en el segundo factor es $s/(2p-(p-1)s)\le s/p$. Por [árbol, (3)](arbol-digitos.md#coste-por-primo),
$$
                  1-p^{-2}\le\frac{e_j(p)}{b_j}\le1+s/p .              \tag{2}
$$

## 2. Producto óptimo de ocupaciones esperadas en las unidades

Sea $\delta_*(Q)=\prod_{p^j\parallel Q}e_j(p)$. Afirmamos
$$
             \max_{Q\le n/8,\ Q\ \mathrm{impar}}1/\delta_*(Q)
                            \asymp 2^{B(x)} .                             \tag{3}
$$
Para la cota superior, el producto de los factores inferiores de (2) está acotado inferiormente por una constante positiva. El argumento de precios de [árbol, §2](arbol-digitos.md#2-optimización-del-producto) da $\sum_{p^j\parallel Q}\log_2(1/b_j)\le B(x)+O(1)$, pues se conservan todos los excedentes positivos sin el descuento de la primera copia.

Para la cota inferior, usar exactamente el módulo construido allí con todos los niveles. Su producto ideal de inversas es $2^{B(x)+O(1)}$. Si p se conserva con exponente j, se tiene $\log p>\theta_{j+1}\log x$, ya que sólo se retiran primos grandes que no fueron repetidos. Además
$$
 b_j\ge\frac1{j+1},\qquad
 \theta_{j+1}=-\log_2(1-b_j/2)\ge\frac1{2(j+1)\log2},\qquad
 \frac1j\le4(\log 2)\frac{\log p}{\log x}.
$$
La primera desigualdad usa $1/b_{j+1}-1/b_j=1/(2-b_j)\le1$. Por la recurrencia de $d_i(p)$, los incrementos de $1/d_i(p)$ son al menos $(p-1)/(2p)\ge1/3$, de modo que $s=d_{j-1}(p)\le 3/j$. Se sigue que
$$
              \sum_{p^j\parallel Q} \frac{s}{p}
                      \ll \frac{1}{\log x}\sum_{p\le x}\frac{\log p}{p}
                      =O(1)
$$
por suma parcial y el teorema de los números primos. Multiplicando (2) se obtiene (3).

La esperanza del número de residuos ocupados módulo Q por las entradas invertibles es $Q\delta_*(Q)$ para cada índice t. Ahora se aplica el argumento de la ventana completa de árbol con $K=\lfloor 1/(4\sqrt{\delta_*(Q)\log n})\rfloor$. Siguen valiendo $K/\log n\to\infty$ y $K=n^{o(1)}$ por $B(x)\sim\log n/\log\log n$. Los representantes de las filas primas pertenecen al dominio considerado y la misma comparación con Hall da (1). La optimalidad de (3) es sólo para este producto de probabilidades, sin excluir otras leyes de aleatorización o familias de pasos.
