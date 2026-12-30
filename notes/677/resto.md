# Signo del resto de la parte polinómica de una raíz de un producto consecutivo

30 de diciembre de 2026 UTC. [Problema y referencias](frontera.md). [Cheung y Perplexity Computer, teorema F §§5.1–2](https://github.com/Ethan-prog-netizen/erdos-677-partial-results-2026-12/blob/d99f88b116363d7368f333fd7855248c8886ad88/ep677/Erdos_677_Partial_Results.tex#L1272-L1336) excluyen los cocientes que son potencias racionales de exponente divisor de k si $n\ge k^{6k}$. También [Kapre §8](https://hexagonmath.org/pdf/2612.05245v1#page=7) usa el método de Runge con truncamiento en los cocientes de grado menor de k igual a nueve o diez. El truncamiento polinómico tiene por tanto antecedentes directos en este problema. Obtenemos una estimación con signo para todo $x\ge0$ y una altura menor en ese caso particular. Para la media geométrica ordinaria, caso $d=k$, la representación de [Qi, Zhang y Li](https://arxiv.org/abs/1301.6848) es antecedente directo. Al elevarla a una potencia no trivial aparecen contribuciones de ambos signos.

## 1. Resultado

Para $k=dj$, con $d\ge2$ y $j\ge1$ enteros, sea $Q_{k,d}$ la parte polinómica en el infinito de
$$
               f(x)=P_k(x)^{1/d}=\left(\prod_{i=1}^k(x+i)\right)^{1/d}
$$
en la rama positiva, y $E(x)=Q_{k,d}(x)-f(x)$. Para todo $x\ge0$,
$$
 \begin{split}
       (-1)^a E^{(a)}(x)&>0 \qquad(a=0,1,2,\ldots),\\
       E(x)&\le
       \frac{d\, k^{s-1}\,((k-1)!)^{1/d}}{(x+1)^s},\qquad
       s=\begin{cases}1&j\ \text{impar},\\2&j\ \text{par}.\end{cases}
 \end{split}                                                     \tag{1}
$$

Si en una coincidencia de mcm $P_k(m)/P_k(n)=(B/A)^d$ con $B>A\ge1$ coprimos, entonces
$$
 (n+1)^s<d\,k^{s-1} ((k-1)!)^{1/d}\,B\,
        d^j \prod_{p\mid d}p^{v_p(j!)}
           \le d\,k^{s-1} (4d^2 k)^j .                            \tag{2}
$$
La primera desigualdad no necesita la igualdad de mcm. Sólo necesita la identidad de los productos con $m>n\ge0$ enteros. Para una coincidencia, como $(4k d^2)^{1/d}$ decrece con d desde 2, queda el límite uniforme
$$
                         n+1 < k(16k)^{k/2}.
$$
También si s es dos vale esta última cota, por $d\le k$. Un cociente que **no** es potencia de esa forma queda fuera de esta exclusión, en particular todos los admisibles para k primo.

## 2. Representación con signos

Tomar el producto de las ramas principales de $(z+i)^{1/d}$, con i índice entero entre 1 y k. Es holomorfo fuera de $[-k,-1]$, pues a la izquierda de $-k$ los argumentos de ambos bordes dan en el producto el mismo múltiplo $(-1)^j$ del valor absoluto. Allí se puede usar el producto de las raíces de $-z-i$ por ese signo. En el infinito tiene polo de orden j y, tras restar Q, decrece como $O(1/z)$.

Para $1<v<k$ fuera de los enteros, escribir $W(v)=|P_k(-v)|^{1/d}$. El valor en el borde superior de $-v$ es $W(v)\exp(\pi\mathrm i\lfloor v\rfloor/d)$. Aplicar Cauchy a $f-Q$ integrando por la cara superior de izquierda a derecha y por la inferior de derecha a izquierda. El círculo exterior da cero en el límite y los pequeños arcos alrededor de los enteros también por acotación. Se obtiene
$$
     E(x)=\frac1\pi\int_1^k
           \frac{\sin(\pi\lfloor v\rfloor/d)W(v)}{x+v}\,dv.        \tag{3}
$$
Para $(-1)^a E^{(a)}(x)$ basta multiplicar por $a!$ y elevar el denominador a $r=a+1$, por diferenciación en un intervalo compacto separado de los polos.

Emparejar $v$ y $k+1-v$. Se conserva W y el seno de la parte derecha es $(-1)^{j+1}$ veces el de la izquierda. Con $v=l+z$, $0<z<1$, para cada z sumar sobre los enteros positivos l tales que $v<(k+1)/2$. Los pesos que multiplican a $\sin(\pi l/d)$ quedan
$$
           U_l=W(v)\big((x+v)^{-r}-(-1)^j(x+k+1-v)^{-r}\big).
$$
Son positivos estrictamente decrecientes. El paréntesis decrece con v en esa mitad tanto para la suma como para la diferencia. Siempre que quepa el siguiente término,
$$
                      W(v+1)^d/W(v)^d=v/(k-v)<1.
$$

Las sumas iniciales de $\sin(\pi l/d)$, comenzando en $l=1$, están entre cero y d y la primera es positiva. En efecto en un período se suman primero los positivos y luego se restan en el mismo orden, intercalando los ceros. La sumación por partes da para cada z, si hay algún término,
$$
                    0<\sum_l U_l\sin(\pi l/d)\le d U_1.
$$
Hay términos para un conjunto de z de medida positiva incluso si $k=2$. Esto prueba la primera parte de (1). Para $r=1$ se tiene $W(1+z)\le((k-1)!)^{1/d}$, y el paréntesis en ese punto se acota por $2/(x+1)$ si j es impar o por $k/(x+1)^2$ si es par. Integrar en z en (3) y usar $2<\pi$ prueba el resto de (1).

## 3. Denominadores y aplicación

Los términos hasta orden j de $\prod_{i=1}^k(1+i/z)^{1/d}$ tienen denominadores que dividen
$$
                              D=d^j\prod_{p\mid d}p^{v_p(j!)}.
$$
En efecto, para los coeficientes $\binom{1/d}{c}$ un primo p ajeno a d no deja denominador. El producto de los c enteros $1-dl$, $0\le l<c$, contiene al menos $\lfloor c/p^a\rfloor$ múltiplos de cada $p^a$. Para $p\mid d$ se paga $c v_p(d)+v_p(c!)$. Al multiplicar se usa $\prod_i c_i!\mid j!$ si $\sum_i c_i\le j$. De ahí $D Q_{k,d}\in\mathbb Z[z]$ y $D\le d^{2j}$ por $v_p(j!)\le j$.

De $A f(m)=B f(n)$ y la monotonía estricta de (1),
$$
 1\le D(BQ_{k,d}(n)-AQ_{k,d}(m))
     =D(BE(n)-AE(m))<DBE(n).
$$
En una coincidencia $B^d\le L_k\le4^k$, así que $B\le4^j$. Esto da (2).

**Afinamiento de denominador.** La [revisión sobre el signo](../review-677-abel.md) sugirió centrar también este paso. Puede reemplazarse D en (2) por $\gcd(D,D')$, donde
$$
  D'=2^j d^h \prod_{p\mid d}p^{v_p(h!)}\le(2d)^j,\qquad
  h=\lfloor j/2\rfloor .
$$
En efecto, en $y=2x+k+1$ se tiene
$$
 f(x)=2^{-j} y^j \prod_{l=1}^{\lfloor k/2\rfloor}
                  (1-(k+1-2l)^2/y^2)^{1/d}.
$$
Ahora la truncación en $y^{-2}$ sólo llega hasta h. Cambiar la variable en la parte polinómica conserva el hecho de que el resto tiende a cero, luego se obtiene el mismo Q y ambos enteros D y $D'$ limpian sus denominadores. Para k impar se puede omitir $2^j$ en $D'$ usando $x+(k+1)/2$ y desplazamientos enteros. Como $B\le4^j$, con el $D'$ general se obtiene
$$
          (n+1)^s< d\,k^{s-1}(8dk)^j .
$$

## 4. Comprobaciones

Consultas por *polynomial part*, *consecutive integers*, *geometric mean*, *Bernstein function*, *Runge*, *perfect powers* y *rational power alternative*. No localicé el control de signo para todo divisor d en las fuentes consultadas. La representación por el corte, la sumación por partes y la limpieza de denominadores son herramientas clásicas.

[Ensayo racional](../../experiments/677/resto.py) · [Salida](../../experiments/677/resto.txt) · [Lean](../../lean/Erdos/P677Tail.lean). El ensayo obtiene la raíz formal por recursión y verifica (1) en una malla para el valor y la primera derivada, sin calcular raíces reales. El archivo Lean comprueba la desigualdad de sumación a partir de las cotas sobre sumas iniciales y la implicación aritmética esencial. No se formalizan la integración compleja ni la identificación de los denominadores.

La [otra revisión](../review-677-resto.md) añade un tercer multiplicador de denominadores de tamaño $(C\log(2d))^j$ mediante la serie exponencial. La prueba de ese refinamiento está en el dictamen y no se necesita para (2).
