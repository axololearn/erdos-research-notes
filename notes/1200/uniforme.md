# Trasladar las dos funciones de criba a coste fijo cualquiera

30 de diciembre UTC. [Antecedentes](frontera.md). Usar la [notación de reloj](reloj.md) y poner $E=e^\gamma$ y $\delta=2(E-1)$. Esta versión uniforme usa la misma recursión que [umbral](umbral.md), con menor desplazamiento para K muy grande y sin exigir ya que K sea grande.

**Proposición.** Para $0<a\le1$ son cotas inferior y superior en el sentido de reloj §1
$$
       l(a,u)=f(u+\delta a)\quad(u>1),\qquad
       h(a,u)=F(u+\delta a)\quad(u>0).                               \tag{1}
$$
En particular a coste $\le K$ fijo y usando sólo primos hasta $N^{1/u}$ con
$$
            u>\max\{1,\ 2-2(E-1)e^{-K}\}
$$
queda sin cubrir una proporción positiva que sólo depende de K y u, para todo N suficientemente grande y cualesquiera clases elegidas. Esto resulta tomando $a=e^{-K}$ en (1), pues $f(s)>0$ para $s>2$ y $V(P)\gg a$.

La restricción $u>1$ afecta a la cota inferior. Para $u<1$ pueden elegirse n primos distintos cercanos a X y asignar a cada posición su propio primo, a coste tendente a cero.

## 1. Una cota para la función de Buchstab

Para todo $t\ge1$ afirmamos que
$$
                    t(E\omega(t)-1)\ge E-2.                           \tag{2}
$$
Aquí $\omega$ es la de reloj §2. En $1\le t\le2$ es inmediato con igualdad en 2. Entre 2 y 3 el miembro izquierdo vale $E(1+\log(t-1))-t$, cóncavo, y en 3 es positivo por $E(1+\log 2)>3$.

Para $3\le t\le5$ la derivada es $E\omega(t-1)-1\ge E/2-1$. En efecto $\omega\ge1/2$ en $[1,2]$ y se propaga por intervalos unitarios mediante $(t\omega(t))'=\omega(t-1)$. La pérdida hasta 5 es a lo sumo $2-E$. Para $t\ge5$ usar
$$
  t(E\omega(t)-1)=t\{(F(t)+f(t))/2-1\}
      \ge-t(F(t)-f(t))/2=-E\rho(t-1)\ge-E/24>E-2.
$$
Se usó la caída factorial de reloj §1.

Para las comparaciones numéricas bastan $1.776<E<1.9$ y $\log 2>0.69$. Por convexidad de $1/x$, sumando los errores de las integrales frente a los rectángulos derechos y acotando con trapecios, se tiene
$$
  \sum_{j=1}^{10}1/j-\log 10-1/20\le\gamma
      \le \sum_{j=1}^{10}1/j-\log 10.
$$
Aquí $2.302<\log 10<2.303$ se obtiene con $\log 10=3\log 2+\log(5/4)$ y la serie $2\sum_{i\ge0}x^{2i+1}/(2i+1)$ con $x=1/3,1/9$, reteniendo seis términos y mayorando las colas por series geométricas. Así $.575<\gamma<.627$ y sirven seis términos de la serie exponencial con el mismo tipo de resto.

## 2. Arranque y recursión

Usar $l_j,h_j$ de umbral §1. Para $0<u\le2$ y $t=1+u/(2a)$, (2) da
$$
   H_a(u/2)=at\omega(t)
       \ge\frac{u+\delta a}{2E},\qquad
   h_0(a,u)\le\frac{2E}{u+\delta a}\le F(u+\delta a).
$$
La última desigualdad usa que $sF(s)$ es no decreciente.

Definir dos errores no negativos
$$
 d^-_j(a,u)=(f(u+\delta a)-l_j(a,u))_+\quad(u>1),\qquad
 d^+_j(a,u)=(h_j(a,u)-F(u+\delta a))_+\quad(u>0).
$$
El segundo se anula para $0<u\le2$. Para el primero vale
$$
            d^-_{j+1}(a,u)\le \int_1^{1/a}d^+_j(av,uv-1)\,dv             \tag{3}
$$
y para $u>2$ vale también el intercambio de los signos en (3).

En efecto si $s=u+\delta a\le2$ el primer error ya es cero, y si $s>2$ se tiene
$$
  f(s)\le 1-\int_1^{1/a}(F(sv-1)-1)\,dv,\qquad
  F(s)\ge 1+\int_1^{1/a}(1-f(sv-1))\,dv .
$$
Esto se sigue integrando las derivadas de $vf(sv)$ y $vF(sv)$ y usando $f(s/a)\le1\le F(s/a)$. Comparar con reloj (3), observando que $sv-1=(uv-1)+\delta(av)$. Para acotar el segundo error sólo es necesario aplicar la recursión cuando $u>2$, por lo que el argumento $uv-1$ del primero siempre supera uno.

## 3. Agotamiento del error

Inicialmente ambos errores están acotados por $2E$, pues para el superior con $u>2$ basta $F(u)$ y el inferior nunca supera uno. Por inducción en j,
$$
           d^\pm_j(a,u)\le \frac{2E}a \frac{(\log(1/a))^j}{j!}
$$
en sus respectivos dominios. Sustituir en (3) y usar $dv/v$ con el cambio $z=\log(1/(av))$ da el siguiente orden. Resulta (1) al hacer $j\to\infty$ para a fijo en las funciones que ya acotan los límites de los conteos normalizados. No se pide un número de iteraciones creciente con la longitud.
