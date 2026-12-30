# Dos aristas independientes y coste de los pentágonos

29 de diciembre de 2026 UTC. Problema 23. [Comparación](frontera.md).

## 1. Dos cortes en torno a una arista

Sea $G$ simple sin triángulos de orden $N>0$, con $d_i=\deg(i)/N$, $p=2|E|/N^2$, $\beta=D_2(G)/N^2$ y $P$ el número de pentágonos sin orientación ni raíz dividido por $N^5$. Las integrales de vértices dan peso $1/N$ a cada uno, aunque se restrinjan a una parte. Sea $b$ una cota del cociente $\beta$ en los subgrafos inducidos propios no vacíos.

Para una arista $e=\{u,v\}$, $A=N(u)$ y $B=N(v)$ son independientes y disjuntos. Su unión tiene masa $M=M_e=d_u+d_v$ y el resto $C=C_e$ masa $c=1-M$. Para cada $i\in C$ tome $x\le y$ las dos cantidades $|N(i)\cap A|/N,|N(i)\cap B|/N$ en orden creciente y $h=|N(i)\cap C|/N$, de modo que $d_i=h+x+y$.

* Colorear $A,B$ de manera opuesta y cada $i$ del color de la clase que aporta $x$ cuesta como mucho $\int_C (h+2x)/2$, cargando todas las aristas internas de $C$.
* Mantener ese color solamente cuando $h+2x\le x+y$. Sobre los demás vértices $U$ de $C$, usar un corte óptimo e intercambiar sus dos lados conjuntamente con probabilidad $1/2$. Las aristas de $C\setminus U$ se cargan enteras y las que van a $U$ por mitad. Ambas cargas quedan pagadas por $\int_{C\setminus U}h/2$. Hacia $A,B$ cada punto de $U$ paga en media $(x+y)/2$. Así se paga a lo sumo $bc^2+\int_C\min(h+2x,x+y)/2$, pues $D_2(G[U])\le b|U|^2$. Si $U$ es vacío la carga interna es cero.

## 2. Comparación local

Ponderemos el segundo corte por $s$ y el primero por $1-s$, con $0\le s\le1$. Si $\alpha=1-s/2$, $K\ge2$ y
$$\alpha^2-1/2+(3/2-2\alpha)/K\le0,$$
la carga local $L$ satisface
$$
M L=\frac M2\left(s\min(x+y,h+2x)+(1-s)(h+2x)\right)
 \le M^2/8+h(d_i-M/2)+Kxy. \tag{1}
$$
En efecto, normalizar las tres variables por $M$, tomando $M=1$. La diferencia izquierda menos derecha es afín en $y$ entre $x$ y $h+x$, y no creciente después. En $y=h+x$ vale
$$-2(h+x-1/4)^2-(K-2)x(h+x).$$
En $y=x$ vale
$$x+\alpha h-1/8-h^2-2hx-Kx^2\le -(1-1/K)h^2+(\alpha-1/K)h-1/8+1/(4K),$$
por completar el cuadrado en $x$. El discriminante de la última expresión es precisamente el del supuesto. Valen $(s,K)=(2/3,3),(3/5,10)$. Si $x=0$ basta $s=2-\sqrt2$ sin el término $Kxy$, por el mismo examen de ambos extremos.

## 3. Cancelación

Multiplicando la cota de los cortes por $M$ y usando (1),
$$
M_e\beta\le M_e\left(sb(1-M_e)^2+M_e(1-M_e)/8\right)
 +N^{-2}\sum_{f\in E(G[C_e])}(M_f-M_e)+K P_e, \tag{2}
$$
donde $P_e=\int_{C_e}xy$. En efecto cada $f=\{i,j\}$ aporta $d_i-M_e/2+d_j-M_e/2$ desde sus dos incidencias en $\int h(d_i-M_e/2)$. Para calcular $P_e$ se fija una vez el orden $u,v$ de la raíz. Cada elección $a\in N(i)\cap A$, $b'\in N(i)\cap B$ da el pentágono $u,a,i,b',v,u$. No se repiten vértices pues $i$ está fuera de $A\cup B$ y tampoco es vecino de $u,v$. Recíprocamente todo pentágono por $e$ aporta exactamente una elección por ausencia de cuerdas. Así $P_e$ cuenta esos pentágonos con peso $N^{-3}$.

Sumar (2) en aristas **sin orientar** con peso $N^{-2}$. La suma interior recorre los pares ordenados $(e,f)$ que inducen dos aristas independientes sin ninguna otra entre sus extremos. La condición es simétrica y cada par se anula con $(f,e)$. En cambio $\sum_e P_e/N^2=5P$, pues hay cinco opciones de raíz. Si se orientan ambas aristas, el término de cancelación se divide por cuatro al volver a aristas sin orientar y el de los pentágonos por dos.

Poner $H=\sum_e M_e/N^2=\int d_i^2\ge p^2$, y suponer $p>0$. Con esperanza $\mathbb E$ sobre aristas de probabilidad $M_e/(N^2H)$ y $m=\mathbb E M_e$, Cauchy da $m\ge 2H/p\ge 2p$. Por expansión exacta para $F(t)=sb(1-t)^2+t(1-t)/8$ se obtiene
$$
\boxed{\beta\le F(m)-(1/8-sb)\operatorname{Var}(M_e)+5KP/H.} \tag{3}
$$

## 4. Consecuencias

**Sin pentágonos.** Para todo grafo sin triángulos ni pentágonos,
$$\beta\le b_*=\frac{1}{16(1+\sqrt{\sqrt2-1})}<1/26.$$
Inducir en el orden, siendo trivial si no hay aristas. En (1) siempre $x=0$ porque $P_e=0$ y cada sumando es no negativo. Tomar $s=2-\sqrt2$, $b=b_*$ por inducción. Entonces $4b(1/8-sb)=1/64$, así $F(t)\le b$ por discriminante nulo. Esta prueba no usa cotas externas.

**Con pentágonos, bajo la cota de Balogh, Clemen y Lidický.** Usar su $b=2/47$ [en los términos de la frontera](frontera.md) y $(s,K)=(2/3,3)$. En la banda $.2486<p<.3197$, $F(t)=4(1-t)^2/141+t(1-t)/8$ decrece para $t\ge 2p$. Por tanto basta
$$P\le T(p)=p^2(1/25-F(2p))/15$$
para concluir $\beta\le1/25$. El umbral crece desde $5733594951403/881250000000000000>.0000065$ hasta más de $.000051$. En particular $P\le13/2000000$ basta para todo $p$, por la misma fuente para las dos colas. No he auditado los certificados de ese resultado externo.

**Contraejemplo mínimo, sin cota externa.** Si el orden es mínimo entre todos los grafos simples sin triángulos con $\beta>1/25$, se puede usar $b=1/25$. Para $s=5/8,K=32/7$ se cumple la condición de (1) y $F(t)\le5/128$. Luego
$$
P> \frac{7H}{160}(1/25-5/128).
$$
Aquí $H\ge p^2$ y $p>4/25$ por corte aleatorio. Esta última deducción exige minimalidad global, ya que una condición sobre la densidad de pentágonos no suele heredarse.

Las cotas para todos los grafos de una clase admiten masas no negativas de vértice con suma uno, usando ampliaciones uniformes dentro de cada clase para pesos racionales y continuidad. Un pentágono de una ampliación proyecta a cinco vértices distintos, pues un paseo cerrado impar de longitud cinco con repetición produciría un triángulo. La afirmación de minimalidad se mantiene en su versión discreta.
