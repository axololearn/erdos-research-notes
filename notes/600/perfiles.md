# Qué puede demostrar la comparación de curvas de máximos

29 de diciembre de 2026 UTC. Se estudia el alcance de las [ventanas de razón fija](intervalos.md) y [la frontera](frontera.md) para Erdős 600. Los ejemplos de esta nota son funciones numéricas. **No se construyen grafos que las realicen.** Por tanto no son contraejemplos a las preguntas de Erdős.

## Un modelo con máximos ficticios

Hay funciones enteras $E_2(n),E_3(n)$ definidas desde un orden fijo $n_0$ que cumplen simultáneamente las siguientes propiedades. Escribir $p_i(n)=2E_i(n)/n^2$.

1. Son múltiplos de tres, $E_2\le E_3\le(23/12)E_2$, $p_i(n)\to0$ y $E_i(n)=n^{2-o(1)}$. Son crecientes, con $E_i(n)/n$ no decreciente, y cumplen el muestreo $E_i(b)/E_i(a)\le\binom b3/\binom a3$ para $b\ge a$. También $p_i(mn)\ge p_i(m)p_2(n)$ como en el producto por un grafo de testigo único.
2. Para $m\le n\le2m$, $p_3(n)\ge p_2(m)$, incluso $p_3(n)\ge p_2(m)+c_\eta p_2(m)^3$ para $1+\eta\le n/m\le2$. Para $n\ge2m$, $p_3(n)\ge(2m/n)p_2(m)$.
3. Hay igualdad $E_3(n)=E_2(n)$ en un conjunto de densidad logarítmica uno, es decir, la suma de los recíprocos de las excepciones hasta N es $o(\log N)$. Sin embargo $\limsup E_3(n)/E_2(n)>1$.
4. En (1) de [intervalos](intervalos.md) para M fijo y cada h permitido, el coeficiente $\kappa_h$ se alcanza en límite al dividir la suma por $\log\log N$. En (1) de [frontera](frontera.md) se alcanza el coeficiente uno para $\psi=0$ y cualquier $\phi$ estrictamente positiva decreciente y sumable contra $1/n$, al dividir por $\log(1/p_2(N))$.

En particular una prueba que use sólo las propiedades 1 y 2 no puede mejorar esos coeficientes ni deducir los límites pedidos. Ni siquiera bastaría para asegurar una proporción logarítmica positiva de órdenes con diferencia no nula.

## Las dos curvas

Sea $L=\log 2$, $t=\log n$ y, para t grande,
$$
                   a(t)=\tfrac12\log t+\log\log t,\qquad
                   B(t)=-1/\log t.
$$
De la lista de enteros k grandes borrar los que cumplen $K<k<\lceil1.1K\rceil$ para alguno de los $K=2^{2^j}$ con j entero grande. Conservar ambos extremos de cada salto. Llamar $t_i$ a los cuadrados de los enteros restantes en orden creciente y poner $\Delta_i=a(t_i)-a(t_{i-1})$. Entonces $0<\Delta_i<1/8$ eventualmente. En un paso ordinario de $k-1$ a k se tiene $\Delta_i=O(1/k)$ y en los pasos especiales de K a $\lceil1.1K\rceil$ se tiene $\Delta_i\to\log(1.1)>0$. Además
$$
        \sum_{t_i\le T}\Delta_i^2=O(1+\log\log T)=o(\log T)
$$
por la convergencia de la suma ordinaria y la escasez de los pasos especiales.

Construir una función A que sube linealmente de $a(t_{i-1})$ a $a(t_i)$ en el intervalo $[t_i,t_i+w_i]$, con $w_i=\Delta_i/(1-4\Delta_i)$. Después permanece constante hasta $t_{i+1}$. Los intervalos están separados por distancias que tienden a infinito. Se tiene $A(t)=a(t)+O(1)$ y $0\le A'\le1$ casi por doquier. Escribir
$$
 P_2(t)=\exp(B(t)-A(t)),\qquad P_3(t)=\exp(B(t)-A(t-L)),
 \qquad E_i(n)=3\left\lfloor n^2P_i(\log n)/6\right\rfloor.
$$
Ambas densidades antes de redondear son comparables a $1/(\sqrt t\log t)$. En particular
$$
               \log p_i(n)=\log P_i(t)+O(e^{-3t/2}).
$$
Los dos valores sin redondear coinciden salvo en $[t_i,t_i+w_i+L]$. Allí $P_3/P_2\le e^{1/8}<23/12$ y en el tramo $[t_i+w_i,t_i+L]$ vale $e^{\Delta_i}$. La longitud de este último tramo supera una constante positiva, de manera que contiene logaritmos de enteros para i grande. El número de intervalos hasta T es $O(\sqrt T)$ y su longitud está acotada. Esto verifica la propiedad 3 y la primera parte de 1.

## Comparaciones entre órdenes

El logaritmo de los valores sin redondear $n^2P_i(\log n)/2$ tiene derivada en t entre $1+B'(t)$ y $2+B'(t)<5/2$, salvo puntos de quiebre, con $B'(t)=1/(t\log^2t)$. Entre enteros consecutivos el margen sobre la pendiente uno es al menos de orden $1/(nt\log^2 t)$ en el incremento, mayor que el error de redondeo. La pendiente menor que tres da el muestreo pues $\binom b3/\binom a3\ge(b/a)^3$. La composición multiplicativa se sigue de que las dos densidades son comparables a $1/(\sqrt t\log t)$ y
$$
 \frac{\sqrt{s}\log s\,\sqrt t\log t}{\sqrt{s+t}\log(s+t)}
                  \gg \sqrt{\min(s,t)}\log\min(s,t)
$$
para $s,t$ suficientemente grandes.

Para $s=\log m\le t=\log n$,
$$
     \log P_3(t)-\log P_2(s)= B(t)-B(s)+A(s)-A(t-L).
$$
Si $t-s\le L$, el último incremento de A es no negativo. El de B es al menos $c(t-s)/(s\log^2 s)$ con c absoluto positivo. Para $n>m$ esto domina el error del redondeo, ya que $t-s\ge\log(1+1/m)$, y para $n/m\ge1+\eta$ es al menos $c'_\eta p_2(m)^2$. Si $n=m$ basta la monotonía del redondeo. Si $t-s\ge L$, la pendiente de A da $A(s)-A(t-L)\ge-(t-s-L)$ y el incremento de B vuelve a superar el error. Esto prueba 2.

## Medida de las ventanas

Poner $U(t)=A(t)-A(t-L)$. El perfil es cero salvo en los intervalos indicados, donde consta de una rampa de subida, un tramo plano de altura $\Delta_i$ y una rampa de bajada. Definir $U_h(t)=\min_{|x-t|\le h}U(x)$ para $0\le h<L/2$. Los perfiles son uniformemente Lipschitz. En los centros enteros n grandes, el mínimo con los logaritmos de enteros de $[e^{-h}n,e^h n]$ difiere del mínimo continuo en $O_h(1/n)$ por la separación de esa malla. Para $h=0$ coinciden. El error adicional de redondear las densidades también es sumable contra $1/n$. Comparando en cada intervalo $[\log n,\log(n+1)]$, la suma del mínimo discreto ponderado por $1/n$ hasta N coincide con la integral de $U_h$ hasta $\log N$ salvo $O_h(1)$.

La contribución de la subida i y su descenso a la integral de $U_h$ queda entre $\Delta_i(L-w_i-2h)_+$ y $\Delta_i(L+w_i-2h)$, por los intervalos de centros cuya ventana cabe en el tramo plano o en el soporte completo. Así es $(L-2h)\Delta_i+O(\Delta_i^2)$. Como $\sum_{t_i\le T}\Delta_i=a(T)+O(1)$ y el último intervalo incompleto cuesta $O(1)$, la suma es
$$
              (L-2h)\tfrac12\log\log N+o(\log\log N).
$$

Si $\phi>0$ y $\psi=0$, un centro de [frontera](frontera.md) necesita que todo $[x,2x]\cap\mathbb Z$ quede en el soporte de la ganancia. Para x grande los dos extremos deben estar en un mismo intervalo en variable logarítmica. Los intervalos distintos están separados por más de L. De ahí $\log x\in[t_i,t_i+w_i]$. La suma de sus recíprocos hasta N es a lo sumo
$$
 \sum_{t_i\le\log N}w_i+O(1)=
 \sum_{t_i\le\log N}\big(\Delta_i+O(\Delta_i^2)\big)+O(1)
       =\log(1/p_2(N))+o(\log(1/p_2(N))).
$$
Se usó la comparación de la suma armónica con la integral y la convergencia de $\sum_i e^{-t_i}$. La desigualdad contraria salvo $O_\phi(1)$ se aplica porque la prueba de frontera sólo usa las propiedades 1 y 2 después de su desigualdad (3). Esto termina la comprobación de 4.
