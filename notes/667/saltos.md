# Una cota con logaritmo doble para los saltos del 667

30 diciembre 2026 UTC. [Antecedentes y notación](frontera.md). Con $S(p)$ igual al número de saltos estrictos preguntados por Erdős, se obtiene
$$
                       S(p)=\Omega\left(\frac{p}{\sqrt{\log\log p}}\right).
$$
Es asintótica, con una constante que no se optimiza. No decide si todos los pasos son estrictos. Se usa de [Moyano](https://erdosproblemaday.com/submission/3j6qsp) el planteamiento por pendientes y recuento de filas, y de la recursión anterior el crecimiento por niveles. El cambio en [retorno](retorno.md) es conservar el nivel anterior durante otro paso, que así puede intercalar vértices en dos escalas. Esto permite el segundo dígito en [dígitos](digitos.md), con descenso hasta el tamaño requerido en un número de pasos del orden del logaritmo doble.

## 1. De los perfiles a la cota inferior

Tomar el conjunto medible E dado por dígitos §1, de medida fija positiva, y k el menor índice con $p x_k\le1$. Es $O(1+\log\log p)$. Trabajar para p suficientemente grande. Poner $D=4k+8$, $H=\lfloor\sqrt D\rfloor$, y tomar $0\le h<H$ entero y $\beta\in E$. Escribir $t=h+1+\beta$.

Para todo $\epsilon>0$, en todo grafo F con $n\ge X^{t+\epsilon}$ e independencia a lo sumo X, para X suficientemente grande, se pueden extraer h vértices de una clique con vecindad común de tamaño al menos $X^{1+\beta}$. En cada paso elegir en la vecindad previa un vértice de grado interno al menos el tamaño de esa vecindad dividido por X menos uno (Turán). Se pierde así a lo sumo un factor $2X$ por paso. El número de pasos es fijo en función de p y el factor $2^h$ lo absorbe $X^\epsilon$.

Aplicando retorno a $p-h$ vértices en esa vecindad, se obtienen en total p vértices que generan al menos
$$
 (1+\beta)(p-h)-D+h(p-h)+\binom h2
       = tp-\frac{h(h+3)}2-\beta h-D
       > tp-4D.
$$
Por tanto si $r_0=\lfloor tp-4D\rfloor$, en los grafos con a lo sumo $r_0$ aristas por p vértices la independencia supera $n^{1/(t+\epsilon)}$ para n suficientemente grande, tomando $X=n^{1/(t+\epsilon)}$. Se sigue que $\gamma(p,r_0)\ge1/t$ por el límite inferior y haciendo tender $\epsilon$ a cero.

## 2. Recuento

Poner $r_1=\lfloor tp\rfloor$. Por la [cota del lema local](https://erdosproblemaday.com/submission/4rvag6) se tiene
$$
              \gamma(p,r_1)\le (p-2)/r_1 <1/t.
$$
Bastaría la cota aleatoria $(p-1)/(r_1+1)$. Ambos índices están en el rango $p-2\le r_0<r_1\le\binom p2-1$ para todo p suficientemente grande, pues $\beta\in[x_0,2x_0]$ con $x_0>0$ fijo y $H=O(\sqrt{1+\log\log p})$. Luego existe un salto estricto en alguna pareja consecutiva $s,s+1$ para $r_0\le s<r_1$.

Para cada s así usado, las pendientes t correspondientes están en el intervalo $[(s+1)/p,(s+4D+1)/p)$ de longitud $4D/p$. Entre todas las elecciones posibles de h y de $\beta$ se debe cubrir una medida de pendientes igual a $H|E|$, por disjunción de los trasladados de E. Por tanto $S(p)\ge H|E|p/(4D)$, como se quería. No se intercambian los límites en p y n.
