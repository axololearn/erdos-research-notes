# Un momento con derivada radial en el orden tres

29 de diciembre de 2026 UTC. Segundo cambio, continuación de [ángulo](angulo.md). Se reemplaza la comparación de dos ángulos por una derivada ponderada y un promedio logarítmico en el radio. [Antecedente de Hong](https://hexagonmath.org/pdf/2612.07887v1) para la normalización de Abel y la cota $K>60.01$.

## 1. Proposición y normalización

Para una base asintótica de orden tres $A\subseteq\mathbb Z_{\ge0}$ con r representaciones ordenadas permitiendo repeticiones se tiene
$$
            K=\limsup_{N\to\infty} N^{-1}\sum_{n\le N}r(n)^2
              >60+\tfrac12.                                         \tag{1}
$$
No se afirma que K sea infinito. Suponer por contradicción $K\le 60+1/2$. Poner $0<s\le1$ y trabajar con la medida angular de probabilidad sobre el círculo. Escribir
$$
 \alpha=\tfrac13,\qquad c=\tfrac{21}{50},\qquad
 x_j=(s/6)^{1/6}e^{-sj/2}\quad(j\in A),\qquad
 X=\sum_j x_j e^{ij\theta},\quad Z=\sum_j (c-sj)x_j e^{ij\theta},\quad W=|X|^2 .
$$
Todas las series convergen absolutamente. Por sumación de Abel como en [ángulo §2](angulo.md), cuando $s\downarrow0$,
$$
 M_3(s):=\int W^3=\frac s6\sum_n r(n)^2e^{-sn}\ \le\ 10+\delta+o(1),
       \qquad\delta=\tfrac1{12}.
$$
Usamos $M_j(s)=\int W^j$ y $a=M_1(s)=\sum x_j^2$. El momento sexto de Z también está acotado uniformemente. En efecto $|(c-sj)x_j(s)|\le Cx_j(s/2)$ y se dominan término a término los valores absolutos de los coeficientes del cubo, antes de aplicar Parseval. Los momentos conjuntos de orden total menor que seis en un arco de longitud $o(1)$ son pues $o(1)$ por Hölder.

Se tiene $a^3=(s/6)\sum r(n)e^{-sn}$ y $a=O(1)$. Los enteros con $r(n)<6$ son los finitísimos ausentes o tienen al menos una representación con repetición. Su masa con pesos $se^{-sn}$ es $o(1)$ pues la contribución de las repeticiones se acota por $3s(\sum_{j\in A}e^{-sj})^2=O(s^{1/3})$. Se conserva esta estimación con un factor polinómico fijo en $sn$, usando s medio. En particular $a\ge1-o(1)$.

## 2. El arco central y el tamaño de a

Sea $I=\{|\theta|\le\sqrt s\}$ y $J=I^c$. Para un polinomio lineal real g, admitiendo constantes, sea
$$
 P_g=\sqrt s\sum_{n\ge0}g(sn)e^{-sn/2}e^{in\theta}.
$$
Su norma dos al cuadrado tiende a $L_g=\int_0^\infty g(y)^2e^{-y}\,dy$ por sumas de Riemann. En J dicha integral es $o(1)$. Esto se deduce de las series geométrica y derivada, que dan $|P_g|\ll_g \sqrt s(|\theta|^{-1}+s|\theta|^{-2})$ para $\sqrt s\le|\theta|\le\pi$.

Para $g=1$, el producto interior de $X^3$ con $P_g$ es $\sqrt6\,a^3$. Para $g(y)=c-y/3$, el coeficiente de $X^2 Z$ en n es el de $X^3$ multiplicado por $g(sn)$, al promediar las tres posiciones. El producto interior de $X^2 Z$ con $P_g$ es por tanto
$$
         \frac{s}{\sqrt6}\sum_n r(n)g(sn)^2 e^{-sn}
              \ge\sqrt6\, L_g-o(1),
$$
por la observación final de §1. Ambos productos interiores cambian en $o(1)$ si se limitan a I. Definiendo $\lambda_j=(c-\alpha)^2+\alpha/j$ se tiene $L_{c-y/3}=\lambda_3$. Por Cauchy,
$$
 \int_I W^3\ge6a^6-o(1),\qquad
 \int_I W^2|Z|^2\ge6\lambda_3-o(1).                                \tag{2}
$$

Por los pares diagonales $M_2(s)\ge 2a^2-\sum x_j^4=2a^2-o(1)$. Fuera de I se preservan $M_1,M_2$ salvo $o(1)$. Aplicando Cauchy en J resulta $\int_J W^3\ge4a^3-o(1)$. Entonces $6a^6+4a^3\le 10+\delta+o(1)$ y la recta tangente en $a^3=1$ da
$$
           1-o(1)\le a^3\le 1+\eta+o(1),\qquad \eta=\delta/16=1/192.   \tag{3}
$$

## 3. Promedio sobre los radios

Para T grande denotar por corchetes el promedio $[f]=T^{-1}\int_{e^{-T}}^1 f(s)\,ds/s$. Los errores $o(1)$ al tender s a cero, acotados localmente en intervalos cerrados de $(0,1]$, pasan a $o(1)$ al crecer T.

Usaremos la siguiente observación. Para $\gamma>0$ y cantidades no negativas $a_\omega$ asociadas a índices enteros $n_\omega\ge0$, suponer $\sum_{n_\omega\le H}a_\omega\ll (1+H)^\gamma$. Para polinomios $P_\omega$ de grados y coeficientes uniformemente acotados se tiene
$$
 \left[s^\gamma\sum_\omega a_\omega e^{-sn_\omega}P_\omega(sn_\omega)\right]
 =
 \frac1T\sum_{1\le n_\omega\le e^T}\frac{a_\omega}{n_\omega^\gamma}
       \int_0^\infty y^{\gamma-1}e^{-y}P_\omega(y)\,dy+O(1/T).       \tag{4}
$$
En efecto para $n_\omega>0$ cambiar variable $y=sn_\omega$. La parte con $n_\omega=0$ cuesta $O(1/T)$. Para $1\le n_\omega\le e^T$ la prolongación hacia cero cuesta antes de dividir por T a lo sumo $C e^{-\gamma T}\sum_{n_\omega\le e^T}a_\omega$ y la prolongación desde $n_\omega$ hasta infinito tiene coste acotado por decaimiento exponencial. Para $n_\omega>e^T$ se suman los intervalos $2^\ell e^T<n_\omega\le2^{\ell+1}e^T$, cada uno con coste $O(\exp(-2^\ell/2))$.

Sea $r_j(n)$ el número de representaciones de orden j. Para $j=2,3$,
$$
 \int W^{j-1}|Z|^2
     =(s/6)^{j/3}\sum_n r_j(n)^2 e^{-sn}(c-sn/j)^2
$$
por simetría de las posiciones. Sin el último factor se obtiene $M_j$. Las hipótesis de (4) con $\gamma=j/3$ se cumplen porque $M_j$ está acotado y se puede tomar $s=1/H$ para $H\ge1$. La media de $(c-y/j)^2$ con densidad proporcional a $y^{j/3-1} e^{-y}$ vale $\lambda_j$, integrando por partes. Por tanto
$$
             \left[\int W^{j-1}|Z|^2\right]
                       =\lambda_j[M_j]+o(1),\qquad j=2,3.          \tag{5}
$$

## 4. El coste de $XZ^2$

Afirmamos que
$$
                    \left[\int W|Z|^4\right]\le .631+o(1).         \tag{6}
$$
Para demostrarlo, separar las parejas de ternas de suma común según tengan o no el mismo multiconjunto. Antes de emparejar se puede promediar el factor de la derivada sobre las tres posibles posiciones del factor X. En una terna $(u,v,w)$ de suma $n>0$, el multiplicador después de promediar es
$$
 B_\beta(sn),\qquad B_\beta(y)= c^2-\frac{2c}3y+\beta y^2,\qquad
 \beta=\frac{uv+uw+vw}{3n^2}\in[0,1/9].
$$
Para $n=0$ se toma $\beta=0$.

### Diagonal

Poner $b=\sum_j(c-sj)^2 x_j^2$ y $h=\sum_j(c-sj)x_j^2$. La contribución de parejas con el mismo multiconjunto es a lo sumo
$$
                         2ab^2+4bh^2.                              \tag{7}
$$
En efecto, tras simetrizar, el producto para dos permutaciones de una misma terna lleva el multiplicador no negativo $B_\beta(sn)^2$. Contar las seis permutaciones aun con repeticiones da una cota superior. En esa suma ampliada se puede deshacer el promedio por simetría. Dos permutaciones conservan la posición de X y las otras cuatro la cambian. Se obtiene (7).

Para acotar b,h tomar tres variables independientes Y de ley $\Pr(Y=sj)=x_j^2/a$ y llamar T' a su suma. Por definición,
$$
      \mathbb E P(T')=\frac{s}{6a^3}\sum_n r(n)e^{-sn} P(sn).
$$
Escribimos $r(n)/6=1+e_n$ con $e_n$ de signo cualquiera. La parte negativa tiene masa $o(1)$ aun con pesos polinómicos fijos, y $s\sum (e_n)_+e^{-sn}\le\eta+o(1)$ por (3). Por tanto
$$
 \frac1{1+\eta}-o(1)\le \mathbb E T'\le1+2\eta+o(1),\qquad
 \mathbb E(T')^2\le2+4\eta+o(1).
$$
En las cotas superiores se usaron a radios $s/2,s/3$ respectivamente $2\sup_{y\ge0}ye^{-y/2}=4/\mathrm e<2$ y $3\sup_{y\ge0} y^2 e^{-2y/3}=27/\mathrm e^2<4$. En particular
$$
 \frac{|h|}{a}=\left|c-\tfrac13\mathbb E T'\right|\le .089+o(1),
 \qquad
 \frac ba=c^2-\frac{2c}3\mathbb E T'+\frac{\mathbb E(T')^2}3-\frac29(\mathbb E T')^2
        \le .352+o(1).
$$
De (3) y (7) la diagonal cuesta a lo sumo $(1+\eta)(2\cdot.352^2+4\cdot.352\cdot.089^2)+o(1)<.261+o(1)$.

### Parejas restantes

Sin multiplicadores, las parejas con el mismo multiconjunto cuestan $6a^3-o(1)\ge6-o(1)$, pues el peso de las ternas con repetición es a lo sumo $3a\sum x_j^4=o(1)$ en la cuenta de ternas individuales. El resto tiene coste medio a lo sumo $4+\delta+o(1)$ por la cota de $M_3$. En (4) para ese resto tomar cada pareja como índice, $a_\omega=1/6$, $\gamma=1$ y $P_\omega=B_\beta B_{\beta'}$. Se aplica la cota de crecimiento por la hipótesis sobre r. Por Cauchy y convexidad respecto a $\beta$,
$$
 \int_0^\infty e^{-y}B_\beta(y) B_{\beta'}(y)\,dy
 \le \max_{\xi=0,1/9}\left(c^4-\tfrac43 c^3+\tfrac89 c^2
                      +4(c^2-2c)\xi+24\xi^2\right)
 =\frac{15271187}{168750000}<.0905 .
$$
Aplicar (4) de nuevo con polinomio constante uno muestra que este resto con multiplicadores cuesta a lo sumo $.0905(4+\delta)+o(1)<.370+o(1)$. Se obtiene (6).

## 5. Contradicción

Sobre J y con promedio en s, tomar
$$
                   P=X(W-2),\qquad Q=X(|Z|^2-2\lambda_2).
$$
Para P, por (2) y $M_2\ge2a^2-o(1)$,
$$
 \left[\int_J |P|^2\right]\le10+\delta-[6a^6+8a^2-4a]+o(1)\le \delta+o(1).
$$
Para Q se puede incluir todo el círculo. Por (5), (6) y $M_2\ge2a-o(1)$,
$$
 \left[\int_J |Q|^2\right]\le .631 -4\lambda_2^2([M_2]-[a])+o(1)
 \le .631-4\lambda_2^2+o(1)<.510+o(1).
$$
El producto interior es real. Por (2), (5) y que los momentos inferiores no pierden masa en I,
$$
 \left[\int_J P\overline Q\right]\le
 \lambda_3(4+\delta)-2\lambda_2[M_2]-2\lambda_2([M_2]-2[a])+o(1)
 \le -\frac29+\lambda_3\delta+o(1)<-.212+o(1).
$$
Aquí $\lambda_2=3919/22500$ y $\lambda_3=2669/22500$. Cauchy en la medida producto restringida a J exigiría $.212^2\le.510/12$, que es falso. Esto prueba (1).

## 6. Descontar el arco central

Las dos revisiones independientes, [radial](../review-1192-radial.md) y [derivada](../review-1192-derivada.md), sugirieron restar en la norma de Q el coste inevitable en I. Se obtiene
$$
                           K>60.61.
$$
Suponer lo contrario y tomar $\delta=61/600$, $\eta=\delta/16$ en §§1–5 conservando c y sustituyendo las cotas decimales por las fracciones antes de redondear. Por (2), $\int_JW^3\ge4-o(1)$ y Cauchy,
$$
 \int_I W|Z|^4\ge\frac{(\int_I W^2|Z|^2)^2}{\int_I W^3}
        \ge\frac{36\lambda_3^2}{6+\delta}-o(1).
$$
Todos los demás términos de $|Q|^2$ tienen integral $o(1)$ en I. Como $c>(1+2\eta)/3$, se puede usar $|h|/a\le h_0+o(1)$ y $b/a\le b_0+o(1)$ con
$$
 h_0=c-\frac1{3(1+\eta)},\qquad
 b_0=c^2-\frac{2c}{3(1+\eta)}+\frac{2+4\eta}3-\frac2{9(1+\eta)^2}.
$$
Así $[\int_J |Q|^2]\le D+o(1)$ con
$$
 D=(1+\eta)(2b_0^2+4b_0h_0^2)
       +\frac{15271187}{168750000}(4+\delta)-4\lambda_2^2-\frac{36\lambda_3^2}{6+\delta}.
$$
Se tiene $D<.431$, $2/9-\delta\lambda_3>.21$ y
$$
                  (2/9-\delta\lambda_3)^2>\delta D+.00044,
$$
de nuevo contradictorio con Cauchy. Véase [la comprobación numérica en Lean](lean.md).
