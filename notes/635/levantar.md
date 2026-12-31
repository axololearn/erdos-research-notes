# Un múltiplo interior no puede conectar dos potencias de dos distintas

30 de diciembre UTC. En el [grafo de las primeras elecciones](alternos.md) se pueden tomar a la vez **todos** los centros con $D\ge8P$ y **todas** las etiquetas Q de la segunda opción, si lo que se quiere es impedir que un múltiplo enlace centros de dos partes diádicas. Esto no da por sí solo la inyección del teorema para estas clases ampliadas.

**Lema.** Sea $N\ge 2^{100}$, $P=\sqrt N$. Sean $x=Dv,\ x'=Eu$ dos centros distintos de $[1,N]$ con $D,E\ge8P$. Sean $\epsilon,\eta$ dos signos. Si las marcas $z=(D+\epsilon)v$, $z'=(E+\eta)u$ son múltiplos de una misma etiqueta Q, la menor potencia de un primo impar p mayor que P, y $|z-z'|=2Q$, entonces $D=E$, $\epsilon=\eta$ y $Q=D+\epsilon$.

Poner $g=\gcd(Q,D+\epsilon),h=\gcd(Q,E+\eta)$ y $G=\max(g,h)$. El número $m=Q/G$ divide a las dos partes impares, ya que $Q/g$ divide v y $Q/h$ divide u. Supongamos $D\le E$. Entonces $\min(D,E)=D$ divide $|x-x'|/m$ y
$$
                D\le |x-x'|/m\le 2G+(u+v)/m\le 2G+P/4 .
$$
Luego $G>P$, lo que fuerza $G=Q$ por minimalidad.

Ambos mcd superan ocho, ya que $g\ge Q/v>D/P$ y $h>E/P$. Si $D=E$ los dos signos han de coincidir y $D+\epsilon$ divide $2Q$. Como ese coeficiente es impar y $G=Q$ se obtiene la igualdad afirmada.

Si $D<E$ escribir $D=2^a,E=2^b$, y $j=\gcd(a,b)$. Se tiene $b/2<a<b$, por lo que $j\le b/3$. Como g y h son potencias del mismo primo p, la menor divide al mcd de ambos coeficientes. Por Bézout para los exponentes ese mcd es a lo sumo $2^j+1\le N^{1/3}+1$.

En cambio
$$
       \nu_p(E+\eta)-\nu_p(D+\epsilon)=\nu_p(b)-\nu_p(a).
$$
En efecto p divide ambos coeficientes y es impar, de modo que las dos valoraciones de la izquierda son las de $2^{2b}-1,2^{2a}-1$. Al elevar las bases al exponente necesario para alcanzar $2\operatorname{mcm}(a,b)$ se obtiene la igualdad por levantamiento de exponentes. Aquí se usa sólo que para $U\equiv1\bmod p$ se tiene $\nu_p(U^n-1)=\nu_p(U-1)+\nu_p(n)$, por la suma geométrica para exponentes primos a p y el binomio para el paso de exponente p. Al truncar las dos valoraciones a la de Q la diferencia absoluta no aumenta. Se obtiene
$$
             G/\min(g,h)\le b\le\log_2 N .
$$
Esto daría $Q\le(N^{1/3}+1)\log_2 N<\sqrt N$, pues $2s<2^{s/6}$ para $s\ge100$. Queda probado el lema.

En particular, sigue sin haber ciclos y los caminos tienen a lo sumo dos centros. La separación de las etiquetas que sólo se tocan con una elección no se ha demostrado aquí. En el caso partido $Q\nmid D+\epsilon$ la cota $Q\le Pv$ puede superar D. Por ello no se puede repetir la exclusión de dos centros de [§3](alternos.md) ni la recuperación de [§5](alternos.md) a partir de este lema.

**Verificación y continuidad.** [P635Alternating](../../lean/Erdos/P635Alternating.lean) comprueba la separación después de dividir por m, la cota del mcd de exponentes entre b/2 y b, y una desigualdad para los exponentes truncados. El levantamiento de exponentes y la conclusión conjunta están en papel.

**Un centro.** Una componente deficitaria con un solo centro es una terna por la imposibilidad de adyacencia entre terminales de las dos clases, que se sigue de $Q>8v$. Si las partes impares de los dos múltiplos terminales son exactamente sus etiquetas se siguen teniendo (2), (3) y (4) de [alternos](alternos.md), pues (3) sólo usa (2) y $8v\le P$. Por los mismos intervalos y la misma comparación de cocientes se tiene $A\le B<4A$, de modo que sólo interesan $A=B$ y $B=2A$. Para $A=B$ se deduce $A-1\mid v$ y entonces $v/(A-1)$ divide ambas etiquetas, luego es uno. Esto obligaría a que $D-1,D+1$ fueran potencias de primos a la vez. En el caso $B=2A$ escribir $g_\pm=\gcd(D\pm1,Q_\pm)$ y $m_\pm=Q_\pm/g_\pm$. Entonces
$$
                   v=m_-m_+ .
$$
En efecto los dos m son coprimos y dividen a v, y $v/(m_-m_+)$ divide a la vez $A-1,2A-1$. Para el análisis de los exponentes, cada $g_\pm$ supera $D^{2/3}/2$ salvo la posibilidad $A=\sqrt D$ en el signo menos. Para justificarlo, poner $d=\log_2 D$ y b el exponente de A o B. Es menor que d porque las etiquetas superan P. Para $\gcd(b,d)<d/2$ usar la cota $2^{d/3}+1$ sobre el mcd de coeficientes. Si $\gcd(b,d)=d/2$, entonces $b=d/2$. En el signo positivo el mcd es uno. En el negativo $Q_-=(\sqrt D+1)v$ y el múltiplo terminal es adyacente a x por diferencia $\sqrt Dv$, imposible.

Para $N$ suficientemente grande, el [resultado abc sobre enteros](../677/criticos.md) permite además suponer que cada $g_\pm$ de ese caso es primo. Si alguna de esas potencias tuviera exponente al menos dos, el radical de $2(D\pm1)$ sería a lo sumo $2(D+1)/\sqrt{g_\pm}\ll D^{2/3}$. Aplicar abc a $D\pm1$ y D con diferencia uno y $\eta=1/4$ da una contradicción. Si alguna etiqueta es partida, entonces $m_\pm\ge g_\pm$ para el signo partido, y $Q_\pm\ge g_\pm^2$. Para concluir se usa que uno de los dos g es al menos $D^{9/10}/4$ por los mcd de exponentes consecutivos en §4 de alternos. Si se parte el mayor, (3) da ambas etiquetas mayores que $D^{9/5}/48$. Se deduce $m_-m_+>D$, imposible. Si sólo se parte el menor, su etiqueta supera $D^{4/3}/4$ y la otra es a lo sumo $D+1$, contra (3). Si ninguna se parte, $v=1$. Esto descarta la terna con ambas partes impares iguales a sus etiquetas a partir del umbral externo, pero no asegura la recuperación de una unidad cuando sí se dispone de otro paso.

**Dos centros.** Un camino con dos centros y ambos extremos terminales tiene un múltiplo de etiqueta $D+\epsilon$ entre los centros. Las dos partes impares difieren en dos al restar las marcas. Un terminal múltiplo de etiqueta Q en el otro signo y con parte impar exactamente Q impone de nuevo $g=\gcd(Q,D-\epsilon)>D^{2/3}/2$. El argumento anterior por el único exponente b, incluida la exclusión por adyacencia del caso cuadrado, no requiere la presencia del otro terminal. Si los dos terminales fueran múltiplos de esa forma, los dos g serían coprimos, como las etiquetas, y ambos dividirían $D-\epsilon$, imposible por su producto. Si hay un centro terminal, el otro está a distancia entre $2D$ y $2D+P/8$ del extremo. Por (2) la etiqueta del múltiplo terminal está entre $D-P/8$ y $2D+P/4$. Por abc el g anterior es primo para D suficientemente grande, y si $Q$ es partida se tiene $Q\ge g^2>D^{4/3}/4$, imposible. Si no se parte, divide $D-\epsilon$ y por (1) de alternos en el caso de divisibilidad sólo podría ser $D-\epsilon$. Pero el signo contrario ya se usó en el interior con igualdad, imposible también.

En consecuencia, en estas clases ampliadas, para N suficientemente grande, cualquier componente deficitaria de primeras elecciones tiene un múltiplo terminal de parte impar **mayor** que su etiqueta. El paso extra existe, pero falta demostrar que se puede utilizar sin consumir una unidad necesaria para otra componente.

[Revisión de los exponentes y los enlaces](../review-635-levantar.md).
