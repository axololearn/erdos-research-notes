# La unión de cinco doceavos de las clases es conexa

29 de diciembre de 2026 UTC. Nueva elección del peso en [conectividad](conectividad.md). [Frontera](frontera.md). Se conserva el método de enlaces de [Bernabeu Navarrete](https://erdosproblemaday.com/submission/5kpz2v), cuya cota general es nueve veinteavos.

**Teorema.** Si $k\ge16$ es par, al unir por intercambio de un punto los bloques de $s\ge5k/12$ sistemas disjuntos $S(k-1,k,2k)$ sobre los mismos puntos, el grafo es conexo.

Se mejora así también la primera cota uniforme de [diecisiete cuarentavos](conectividad.md). Por ejemplo, en $k=52$ el umbral es 22 clases, frente a 24 en la cota original y 23 en la primera mejora. Esa comparación de umbrales no afirma que existan los sistemas. En este ejemplo $k+1$ es primo y se cumple la [condición de divisibilidad por tres](https://erdosproblemaday.com/submission/8n2wrv) porque $\binom{104}{52}$ es divisible por tres y 53 no. El caso especial del antecedente para seis clases en orden 16 sigue siendo más fuerte en ese orden.

## 1. El dominio de los desequilibrios

Suponer un corte no trivial y aplicar [conectividad §§1–2](conectividad.md), sin cambios, hasta las dos desigualdades de enlace. Usar de nuevo
$$
 c=(k+2)/2,\quad a=1/c,\quad d=(k-2s)/(k+2),\quad
 u=c(1-y),\quad m=c(1+y)+1,\quad
 b=c(1-z),\quad r=c(1+z),\quad h=c(y+z).
$$
Se tiene $-d\le y\le1$, $-y\le z$, $|z|\le d\le D=1/6$. Poner $\mu=\overline z$ para la media entre los m vértices mixtos. Como en la deducción de (3) y (4) de aquella nota, que sólo usa $d\le D$,
$$
 \begin{aligned}
 \mu &\ge L(y)+\frac{2a(1-y)}{(1+y+a)(1+y)},\qquad
                 L(y)=\frac{y(1-3y)}{1+y},\\
 0 &\le D-(1-D)y-2(1-y)\mu+3D^2 .
 \end{aligned}                                                       \tag{1}
$$
Al usar $\mu\ge-D$ se obtiene $y\le3D=1/2$. Si $D\le y\le1/2$, sustituir la cota estricta $\mu>L(y)$ en la segunda desigualdad y multiplicar por $12(1+y)$. Resulta
$$
                       0<(1-2y)(3-25y+36y^2).
$$
Pero el cuadrático es negativo en ambos extremos y convexo.

Para $0\le y<D$, igual que en el último párrafo de [conectividad §3](conectividad.md), usar $h^2$ como cota del segundo término en la desigualdad de triángulos mixtos y $z^2\le(D-y)z+Dy$. Queda
$$
       0\le D-y+y^2+3Dy-2(1-D)L(y).
$$
Al multiplicar por $1+y$ se obtiene $1/6-2y+11y^2/2+y^3$. Este cúbico es convexo en el intervalo y negativo en 0.1337 y en $1/6$. Por tanto $y<0.1337$. Cuando $y\ge0$, el término adicional en (1) es al menos a, pues $a\le1/9$ y $2(1-y)>(1+y+a)(1+y)$ en ese rango. En particular $\mu\ge L(y)+a$.

## 2. El nuevo peso

La mayoría para cada núcleo mixto R da, como en [conectividad §4](conectividad.md), con $\tau=(k-2s)/(k-2)$,
$$
                   \sum_{j:z>0}(1-h/r)\le(k-2)(1+\tau)/2
$$
si el desequilibrio $t=|z|$ no es cero. Ahora multiplicar por $2w(t)$ donde
$$
                         w(t)=\frac{t(1+t)}{2-9t}.
$$
El denominador es al menos $1/2$. Pasando todo a la izquierda se concluye
$$
                         \sum_{j\in R} Q_{y,\tau}(z)\le0,
\qquad
 Q_{y,\tau}(z)=
 \begin{cases}
  (1+\tau)z(1-z)/(2+9z),&z\le0,\\
  z(1-\tau-2y-(1+\tau)z)/(2-9z),&z\ge0 .
 \end{cases}                                                       \tag{2}
$$
También vale para $t=0$. Las variables y,z se toman en el enlace de $R\setminus\{j\}$ con vértice j.

Demostraremos que la media en cada enlace no constante es positiva. Si $y<0$, todo z es positivo y el segundo numerador es positivo porque $\tau\le k/(6(k-2))<1/5$ y $z\le1/6$. Suponer pues $0\le y<0.1337$. Como
$$
       \tau-\tfrac16\le\frac{1}{3(k-2)}
          =\frac{a}{6(1-2a)}\le \frac{3a}{14},\qquad
       0\le w(t)\le 7/18 ,
$$
se cumple $Q_{y,\tau}(z)\ge Q_{y,1/6}(z)-a/12$.

## 3. Una recta inferior uniforme

Para $0\le y\le0.1337$ y $-y\le z\le1/6$ vale
$$
 Q_{y,1/6}(z)\ge A(y)(z-L(y)),\qquad
                   A(y)=\frac{7(1+y)^2}{12(1-y)(2-9y)} .             \tag{3}
$$

Para $z\le0$, la función $Q_{y,1/6}$ es cóncava, pues es menos $7/6$ veces $w(-z)$, y $w''(t)=44/(2-9t)^3$. La cota es igualdad en $z=-y$ y vale en cero por $L(y)\ge0$.

Para $z\ge0$, multiplicar la diferencia por el factor positivo $12(1-y)(2-9y)(2-9z)$. Se obtiene $B_2 z^2+B_1 z+B_0$ con
$$
 \begin{aligned}
 B_2&=35+280y-63y^2,\\
 B_1&=6-249y+466y^2-27y^3,\\
 B_0&=14(1+y)y(1-3y).
 \end{aligned}
$$
Los coeficientes cuadrático y constante son no negativos y el cuadrático es positivo. Para $y\le0.01$ también es positivo el lineal. En el intervalo restante se usa
$$
 \begin{aligned}
 P(y)&=4B_0 B_2-B_1^2\\
     &=-36+4948y-55833y^2+191624y^3-270586y^4+35748y^5-729y^6 .
 \end{aligned}
$$
Este polinomio es positivo en $[0.01,0.1337]$. En efecto $P'''(y)>0$ en $[0,0.134]$ al usar $1149744-6494064\cdot0.134-87480\cdot0.134^3>0$ como cota inferior. Además $P''(0.134)<-14000$, de modo que P es cóncavo. Finalmente $P(0.01)>8$ y $P(0.1337)>1/2$. Todos los decimales son exactos. Esto prueba (3).

Por (1) y (3), la media de $Q_{y,\tau}(z)$ es al menos
$$
                   A(y)(\mu-L(y))-a/12\ \ge\ (7/24-1/12)a>0.
$$
Sumando sobre todos los enlaces se contradice la suma de (2) sobre todos los núcleos mixtos.

## Control

La [lectura del peso racional](../review-835-doce.md) comprobó las desigualdades numéricas. El [programa de aritmética exacta](../../experiments/835/links.py) reconstruye el polinomio y un certificado alternativo de positividad. En [Lean](lean.md), no_raw_cut contradice los dos presupuestos normalizados de enlace y los de mayoría por núcleos. La reducción desde un corte del grafo sigue en papel.
