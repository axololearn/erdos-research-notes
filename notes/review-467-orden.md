# Lectura de la estimación de potencia

30 de diciembre UTC. Leí [potencia](467/potencia.md) §§3–5 usando las leyes para f y F de [colas](467/colas.md). La mayoración numérica de §2 con las tres sustituciones conservadoras es menor que .964. No detecté un error invalidante.

En §3 la periodicidad se puede usar para M con D variable porque los conjuntos de primos están contenidos en los primos hasta $e^{D_0}$ y $D\ge\log 2>1/2$ para conjuntos no vacíos. El resto $1/Y$ absorbe el inverso de la función exponencial en s. Si $sD$ está acotado, $D^{-\alpha}\Phi(s)$ tiene tamaño proporcional a $\sqrt D/(sD)^{1+a}$ y absorbe la estimación trivial. El paso a los primos menores divide todos los productos restantes por el mismo $W_p$, aun sin que coincida con V. Al volver, el coeficiente de M es correcto porque $V^{1+2\alpha}=\Phi(s)$. El margen en la otra rama proviene de $1.03\sqrt2<b$.

En §4 vale $Y_p+1\ge (Y+1)/p$ incluso cuando la clase está lo más lejos posible en un intervalo incompleto. La pérdida por las progresiones es como máximo $O(\sqrt D e^D/(D Y))$. En el extremo cercano a uno el factor $r^{-a}$ absorbe $D^a e^{-rD}$. Para r grande la desigualdad uniforme se debe de nuevo a la cota inferior $\log 2$ en D. La composición de cotas usa primero parámetros menores o iguales que $D_0$, después el minorante correspondiente con esa misma M, de manera que el producto de .98 y 1.01 garantiza absorción antes de aumentar $D_0$.

En §5 el corte $1/D$ en la integral positiva cuesta $O(D^{-1/2})$ y el resto cuesta $O(D^{-\alpha}D^a)$. El supuesto de cobertura da la misma estimación para la parte negativa usando la identidad de $f(1)$. Para la nueva progresión, como $v\le W_p\le W_*$,
$$
  D-\log p\ge D(1-W_p^{-2})\ge D(1-v^{-2}),\qquad
  u=(W_*/v)^2(v^2-1)\in[v^2-1,2].
$$
En ese rango $F(u)=b/\sqrt u$. El factor exacto de renormalización es $W_*/W_p$, que sólo puede bajar al pasar del límite $(W_*/v)F(u)$ a la contribución efectiva. El producto de los primos exteriores a la cola es $V_P W_*$, por lo que no aparece una normalización inversa oculta. Si una posición sin impacto exterior tiene d impactos de la cola, aporta $d-1$ a la diferencia de los recuentos. Para d al menos dos todas las incidencias retiradas son $d\le 2(d-1)$. Esto justifica ambas conclusiones de (6), sin independencia condicionada de las clases.
