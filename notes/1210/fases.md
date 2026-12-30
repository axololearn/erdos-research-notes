# 1210 · Compensación entre primos y coste de imponerla por separado

30 diciembre UTC. [Antecedentes](frontera.md). El problema sigue abierto.

## 1. Identidad

Para un primo p sean $P_p=\prod_{q<p}q$ sobre primos, $f_p(u)=\mathbf1_{(u,P_p)=1}$ y $V_p=\prod_{q<p}(1-1/q)$. Para cualquier función periódica f de media V escribir
$$
 H_f(t)=\lim_{X\to\infty}\sum_{1\le d\le X}\frac{f(t-d)-V}d.
$$
Existe por sumas parciales acotadas de la función centrada. Para $0<\theta\le1$ definir
$$
 J_p(u,\theta)=\lim_{m\to\infty}\left(\sum_{k=0}^{m-1}\frac{f_p(u-k)}{k+\theta}
                                      -V_p\sum_{k=1}^m\frac1k\right).
$$
La modificación de pesos es absolutamente sumable. Escribir $J^-_p$ para la misma expresión omitiendo el primer sumando de numerador no nulo. Para n entero y primo $p<n$ poner
$$
 u_p=\lfloor(n-1)/p\rfloor,\qquad\theta_p=n/p-u_p,\qquad
 E_p(n)=J_p^-(u_p,\theta_p)-H_{f_p}(0)+1 .
$$
Sea $g_p(n)$ la primera distancia positiva d tal que $n-d>0$ tiene p de menor factor primo. [Li, proposición 7.1](https://arxiv.org/pdf/2606.17955v2#page=28) da $M(n)\le 1+\sum_{p<n}1/g_p(n)$, pues cada primo sólo se puede usar una vez. Estudiamos esta cota mediante la identidad
$$
 \sum_{p<n}\left(\frac1{g_p(n)}-\frac1p\right)
   = H_f(0)-H_f(n)-\sum_{p<n}\frac{E_p(n)}p,\qquad
              f(t)=\mathbf1_{(t,\prod_{p<n}p)=1}.                    \tag{1}
$$
Al introducir p en el producto, $H_{f_p}(n)$ disminuye, con signo, en $(J_p(u_p,\theta_p)-V_p\log p)/p$. Los d eliminados tienen $d=p(k+\theta_p)$ y $n-d=p(u_p-k)$. El centrado da el logaritmo por el cociente entre los límites en d y k. En cero se interpretan $u_p=-1,\theta_p=1$ y $J_p(-1,1)=H_{f_p}(0)$. Para $n>p$ el primer k admitido aparece a lo sumo en $u_p-1$, porque uno es coprimo con $P_p$. Su término dividido por p es $1/g_p(n)$. Restar y sumar telescópicamente da (1).

Para $n\ge3$, $H_f(0)-H_f(n)=\sum_{m\ge1}f(m)n/[m(m+n)]-1/(n-1)=O(1)$ porque f se anula en cero y entre dos y $n-1$. Para la cota de Li es necesario y suficiente que $\sum_{p<n}E_p(n)/p$ esté acotada por debajo. Para el problema original es suficiente.

## 2. Coste de una estimación uniforme por primo

Sería suficiente, por ejemplo, demostrar para todo u y $\theta$, con algún $\delta>0$ fijo,
$$
 J^-_p(u,\theta)\ge H_{f_p}(0)-1-O\big((\log p)^{-\delta}\big).      \tag{2}
$$
Ya con error uniforme $o(1)$ implicaría que para cada $\alpha>\sqrt e$, todo intervalo de longitud $p^\alpha$ contendría un entero coprimo con $P_p$ para p suficientemente grande.

En efecto, $H_{f_p}(0)=V_p\sum_{q<p}\log q/(q-1)\to c=e^{-\gamma}$ por inclusión-exclusión y Mertens. Tomar $\theta=1$, $u=t-1$ y reponer el primer sumando omitido. Se tendría $H_{f_p}(t)\ge c-1-o(1)$ uniformemente. Si faltaran coprimos en $t-d$ para $1\le d\le p^\alpha$ a lo largo de una subsucesión, con $1<\alpha<3$, tendríamos en cambio
$$
                  \limsup H_{f_p}(t)\le c-2\log\alpha.              \tag{3}
$$
Basta usar $\sqrt e<\alpha<3$, pues los intervalos mayores contienen uno de esas longitudes.

## 3. Constante en (3)

Escribir $A(x)=\sum_{1\le d\le x} f_p(t-d)$ y $G_p(v)=A(p^v)/(p^v V_p)$. Por sumación parcial
$$
 H_{f_p}(t)= V_p \log p\int_0^\infty(G_p(v)-1)\,dv+O(V_p).
$$
Se reemplaza $\lfloor x\rfloor$ por x con coste $O(V_p)$. Hasta $\alpha$ vale $G_p=0$.

Usar la [criba lineal, teorema 2 de Tao y fórmula (4)](https://terrytao.wordpress.com/2015/01/29/254a-supplement-5-the-linear-sieve-and-chens-theorem-optional/). Para cada $v>1$ fijo, $\limsup G_p(v)\le F(v)$ con F la función superior de criba. Basta tomar nivel $p^s$ con $1<s<v$ y después $s\uparrow v$. El resto por cada módulo es de módulo a lo sumo uno por cribar una clase por primo en un intervalo, con densidad $1/q$ y producto de Mertens. Para pasar al límite desde $\alpha$ el lema fundamental con $s=(v+1)/2$ da
$$
 |G_p(v)-1|\ll e^{-s}+(\log p)\,p^{-(v-1)/2}.
$$
Hay mayorante integrable independiente de p. Por tanto
$$
 \limsup H_{f_p}(t)\le c\left(-\alpha+\int_\alpha^\infty(F(v)-1)\,dv\right).
$$
Si f es ahora la función inferior, $(u f(u))'=F(u-1)$, $f(2)=0$ y $f(u)=1+O(e^{-u})$ en el infinito. Así $\int_1^\infty(F-1)=2$. Como $F(v)=2e^\gamma/v$ entre uno y tres, queda (3).

El [ensayo finito](../../experiments/1210/phase.cpp) por Möbius y digamma en los primoriales hasta $17\#$ sugiere que el mínimo de $H_{f_p}$ no corresponde siempre al desplazamiento de una unidad. Para producto 30 se observan $-0.507355$ en $t=-23$ frente a $-0.503256$ en $t=-1$. El ensayo de coma flotante no decide (2). Por su coste interesa mantener la compensación en (1).
