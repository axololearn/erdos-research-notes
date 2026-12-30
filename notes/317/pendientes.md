# Duración de una dirección del retículo de Yuan

30 de diciembre de 2026 UTC. Véanse [antecedentes y notación](igualdad-fuentes.md). Ponemos $P_n=\prod_{n/2<p\le n}p$ y $L_n=\mathrm{mcm}(1,\ldots,n)$. En el retículo
$$
 \Lambda_n=\{(u,v)\in\mathbb Z^2: v\equiv (L_n/p)u\pmod p\quad(p\mid P_n,\ p\text{ primo})\}
$$
sea $\mu_n$ la norma máxima mínima de un vector no nulo. Elegimos uno $(u_n,v_n)$ por corte n. Para todo $c>10/7$ y todo X suficientemente grande hay **dos cortes consecutivos** en $[X,cX]$ con
$$
 \mu_i\ge\frac{\sqrt{P_i}}{2i^{3/2}}
$$
en ambos cortes, y **al menos uno** de ellos, j, con
$$
 \mu_j\ge\frac{\sqrt{P_j}}{2j^{3/4}}.
$$
Así el intervalo del teorema 3.3 de Yuan puede acortarse manteniendo su umbral en un corte. No deducimos de aquí que se alcance ningún valor concreto por una suma con signos.

## 1. Direcciones

Por palomar, $\mu_i\le\lfloor\sqrt{P_i}\rfloor$, comparando parejas no negativas con ambas coordenadas hasta ese límite por sus residuos de $v-(L_i/p)u$. Para i grande, $P_i>1$ y $L_i/p$ es unidad módulo p en esta banda. Ninguna coordenada de un vector mínimo se anula, pues entonces la otra sería múltiplo de $P_i$. Definir
$$
 R_i=\frac{v_i}{L_i u_i}.
$$

Más precisamente, para $R=a/b$ no nula reducida, $b>0$, la menor altura de un vector en dirección R a tiempo i es
$$
 \frac{\max(b,|a|L_i)}{\gcd(b,L_i)}
 \prod_{\substack{p\mid P_i\\p\notin G_R}}p,\qquad
 G_R=\{p\text{ primo}:p\parallel b,\ a\equiv b/p\pmod p\}.
$$
En efecto, partir del vector primitivo $(b,aL_i)/\gcd(b,L_i)$. Con $p\mid P_i$ hay valoración uno en $L_i$. Si la de b es distinta de uno, exactamente una coordenada del vector es múltiplo de p. Si es uno, se cancela la parte de ese mcd ajena a p y se obtiene la congruencia indicada. Cada primo en que se falla debe incorporarse al multiplicador, y su producto basta.

## 2. Dos extremos

Si $m<n<2m$ y $R_m=R_n$, se tiene
$$
 \left(\prod_{m<p\le n}p\right)^2\mid u_m^2 v_n.\tag{1}
$$
En efecto, $u_m v_n=(L_n/L_m)v_m u_n$. Cada primo del producto divide el cociente de mínimos comunes múltiplos. Si no divide a $u_m$, divide a $v_n$ y por la congruencia de $\Lambda_n$ también a $u_n$. Volviendo a la identidad se ve que $p^2\mid v_n$. Para los demás primos ya se dispone de $p^2\mid u_m^2$.

Por el teorema del número primo,
$$
 n-m+o(n)\le\log\mu_m+\tfrac12\log\mu_n\le\tfrac14m+\tfrac18n+o(n).
$$
De aquí $n/m\le10/7+o(1)$. En particular para $10/7<c<2$, $m=\lceil X\rceil$ y $n=\lfloor cX\rfloor$, las direcciones son distintas para X grande. Si $c\ge2$ basta disminuirlo.

## 3. El cambio de dirección

Existe $m<i\le n$ con $R_{i-1}\ne R_i$. Escribimos $a=L_i/L_{i-1}$. El entero
$$
 a v_{i-1} u_i-v_i u_{i-1}
$$
no es cero y lo divide el producto de los primos de la banda común, que denotamos por D. Así $(a+1)\mu_{i-1}\mu_i\ge D$.

Para i primo, $D=P_{i-1}$, $P_i=iD$ y $a=i$. Para $i=2p$ con p primo impar, $D=P_i$, $P_{i-1}=pD$ y $a=1$. En los restantes casos $D=P_i=P_{i-1}$ y $a\le\sqrt i$ para i grande. Por tanto
$$
 1\ge\frac{\mu_{i-1}\mu_i}{\sqrt{P_{i-1}P_i}}
 \ge \frac1{(i+1)\sqrt i}\ge\frac1{2(i-1)^{3/2}}.
$$
Cada razón por separado está acotada por uno, y una de ellas es al menos la raíz cuadrada de la última cota. Esto prueba lo anunciado.

## 4. En un corte con igualdad

Supongamos $j\ge4$ y $B(j)=L_j M(j)=1$. Para el signo $\epsilon_p$ de la fracción $1/p$ en una representación mínima, al reducir módulo $p\mid P_j$ resulta $1\equiv \epsilon_p L_j/p\pmod p$. Por tanto $\epsilon_p=\pm1$ y $L_j/p\equiv\epsilon_p\pmod p$. Sea $P_+$ el producto para signo positivo y $P_-$ el análogo negativo.

Entonces $P_j\mid v_j^2-u_j^2$ y $|v_j^2-u_j^2|\le\mu_j^2<P_j$ pues $P_j$ es libre de cuadrados. De aquí $v_j=\pm u_j$. En la diagonal positiva el primer vector tiene tamaño $P_-$ y en la negativa, $P_+$. Resulta
$$
 R_j=\pm1/L_j,\qquad \mu_j=\min(P_+,P_-).
$$

Si $m=j$ en §2, la hipótesis de igual dirección da $v_n=\pm(L_n/L_j)u_n$. Cada primo nuevo $j<p\le n$ divide $v_n$, luego divide $u_n$ por la condición del retículo y su cuadrado divide $v_n$. Así $2(n-j)\le n/4+o(n)$ y $n/j\le8/7+o(1)$. Si $n=j$ se tiene $u_m=\pm(L_j/L_m)v_m$, de donde $j-m\le m/4+o(m)$ y $j/m\le5/4+o(1)$.

Por tanto para cada $\eta>0$ y todo j excepcional suficientemente grande, hay sendos cambios de dirección con los umbrales de §3 entre $j/(5/4+\eta)$ y j, y entre j y $(8/7+\eta)j$. Si se restringe $\eta$ para que ambos factores sean menores que dos, basta redondear los índices exteriores hacia el interior y aplicar §2 a cada pareja de extremos con la mejora precedente.

## 5. Signos y tamaños casi mínimos

La distinción entre direcciones y alturas admite un enunciado cuantitativo sin exigir $B=1$. En un corte $j\ge4$ poner $B=B(j)$, y separar $P_j=P_0P_+P_-$ según el signo cero, positivo o negativo de $1/p$ en la suma mínima. Como $B\equiv\epsilon_p L_j/p\pmod p$, los factores son inequívocos y $P_0=\gcd(P_j,B)$. Escribimos $D=BP_0\min(P_+,P_-)$.

* Siempre $\mu_j\le D$, y si $D<\sqrt{P_j/P_0}/B$, se tiene $\mu_j=D$, con $R_j=\pm B/L_j$.
* Si la dirección no tiene esa forma, entonces
$$
 \mu_j\ge\frac{\sqrt{P_j/P_0}}B,\qquad
 \min(P_+,P_-)\ge\frac{\sqrt{P_j}}{B^2P_0^{3/2}}.
$$

En efecto, en la recta $v=B u$ se requiere y basta $P_-P_0\mid u$. En la opuesta se sustituye $P_-$ por $P_+$. Por otra parte $P_j/P_0$ divide $v_j^2-B^2u_j^2$. Su valor absoluto no supera $B^2\mu_j^2$, lo que prueba ambas afirmaciones.

Por tanto, si $\log B=o(j)$, o bien ambos signos tienen masa logarítmica $j/4+o(j)$, o bien se está en una de esas dos rectas. En la segunda alternativa valen los dos cambios próximos de §4. Hacia delante cada primo $j<p\le n$ sigue dividiendo $v_n$ por $v_n=\pm B(L_n/L_j)u_n$, y por tanto $u_n$, manteniendo la ganancia del cuadrado. Hacia atrás $Bu_m=\pm(L_j/L_m)v_m$ sólo añade $\log B=o(j)$ al presupuesto del primer extremo. Estas mismas cuentas se aplican si $B=1$ aunque las masas de los signos estén equilibradas.

## 6. Frecuencia de las direcciones cortas

Sea $0<\lambda<1/4$, y contar todos los índices i con $\log\mu_i\le\lambda i$. Entonces su densidad logarítmica superior es a lo sumo
$$
 \frac{\log A}{\log A+\log C},\qquad
 A=\frac{1+\lambda}{1-\lambda/2},\qquad C=\frac{2-\lambda}{3/2+\lambda}.
$$
La densidad superior ordinaria es a lo sumo $C(A-1)/(AC-1)$.

De hecho por (1), dos índices así con la misma dirección y de razón inferior a dos tienen razón a lo sumo $A+o(1)$. Con direcciones distintas, para $m<n<2m$ el determinante de §3, ahora con $a=L_n/L_m$, da
$$
 m-n/2+o(n)\le n-m+\lambda(m+n).
$$
Por ello en tal caso $n/m\ge C-o(1)$.

Fijar $A'>A$ y $1<C'<C$ con $A'C'<2$, posible pues $AC=2(1+\lambda)/(3/2+\lambda)$. Omitidos finitos índices iniciales, agrupar los contados ordenadamente mientras dos consecutivos estén en razón menor que $C'$. En cada grupo la dirección es constante. Por inducción, desde el comienzo del grupo hasta el último incluido la razón no supera $A'$, pues la primera violación tendría razón menor que $A'C'<2$ y sería imposible. En escala logarítmica cada grupo ocupa longitud a lo sumo $\log A'$ y le sigue un hueco de al menos $\log C'$. Aproximar la suma de recíprocos por la integral cuesta un error total acotado, al crecer geométricamente los comienzos.

Para la densidad ordinaria, recortar al último índice contado hasta X. Si un grupo termina en t, aporta a lo sumo $t(1-1/x)+1$ términos con $1\le x\le A'$ su razón, y todos los grupos previos terminan antes o en $t/(C'x)$. Por inducción el recuento hasta t es a lo sumo $dt$ más el número de grupos, donde $d=C'(A'-1)/(A'C'-1)$. Basta $1-1/x+d/(C'x)\le d$, cierto por monotonía en x e igualdad en $A'$. El número de grupos es $O(\log X)$. Pasar $A',C'$ a los límites prueba las dos estimaciones.

Son conclusiones sobre el retículo. Ni una dirección corta ni una pareja de signos de masas equilibradas decide por sí sola si $B=1$ es realizable.
