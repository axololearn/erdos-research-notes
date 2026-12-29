# Pasos dispersos y un alfabeto de alturas para los inicios

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 711](fuentes.md) a partir de [levantamientos](levantamientos.md). [Revisión adversarial de IA](../review-711-10.md) sin objeción invalidante tras explicitar el uso de una longitud par. Sin revisión humana ni formalización.

## Resultado

Conservar los M pasos, los inicios $b_q$ y la unión $U_L$ de las primeras L capas de la nota anterior. Sea $1\le Q\le n/2$ libre de cuadrados, con factores primos $n^{o(1)}$ uniformemente. Para cada $p\mid Q$ fijar una función arbitraria $f_p$ del cuerpo primo en sí mismo. Supongamos
$$
           b_q\equiv f_p(q\bmod p)\pmod p\quad(p\mid Q),
           \qquad 0\le b_q<Q .
$$
**Teorema.** Si $|U_L|\le M$ y $L\ge n^\epsilon$ con $\epsilon>0$ fijo, entonces
$$
                   M L\le Q n^{o(1)},\qquad L^4\le Q n^{o(1)}.          \tag{1}
$$
En particular se tiene $L\le n^{1/4+o(1)}$ sin hipótesis de densidad sobre los pasos. La conclusión no se ha establecido para inicios arbitrarios, que podrían no admitir la regla local anterior.

## Un lema para inicios arbitrarios

Usar la notación de [la desigualdad de levantamientos](levantamientos.md#desigualdad-para-residuos-arbitrarios) con $1\le R\le n$, $2K\le L$, sin exigir $T\le K/8$. Sea $\Gamma=\{b_q:q\in\mathcal D\}$. Poner
$$
 \Delta=\{(b-b')/R:b,b'\in\Gamma,\ R\mid b-b'\},\quad
 W=|\Delta-\Delta|,\quad
 \kappa=2\max_{1\le m\le 10n^2}\tau(m).
$$
Suponer $|U_L|\le M$, de donde $L\le M\le n$. Para cada r entero al menos dos,
$$
 H(q\mid A)\le (r-1) H(A\mid Z,I)
 +\log\left(\left(1+\frac{\kappa W}{K}\right)^r
                +2T\left(\frac{\kappa W}{K}\right)^{r-1}\right).        \tag{2}
$$

En efecto, en la prueba de aquella desigualdad sustituir las restricciones $|i_1a_1-i_j a_j|\le2T$ en $N(\boldsymbol i)$ por
$$
                       i_1a_1-i_j a_j\in\Delta-\Delta .
$$
Para garantizar estas restricciones se fija **el par A** por cada posición, tal como permite el argumento entrópico. Restar la lista de referencia da diferencias de inicios múltiplos de R, tanto en la posición primera como en j. De ahí se obtiene la pertenencia a $\Delta-\Delta$.

Al sumar N sobre las listas de índices, poner $s=i_1a_1$. Para cada posición posterior hay a lo sumo $\kappa W$ elecciones de $i_j,a_j$ con producto no nulo porque ese producto pertenece a $s-(\Delta-\Delta)$ y su módulo no supera $2n^2$. Hay K elecciones adicionales con producto cero sólo si $s\in\Delta-\Delta$. Cuando $s=0$ también se tienen K elecciones iniciales. Para $s\ne0$ en ese conjunto hay a lo sumo $\kappa W$ elecciones iniciales en total. Para los s restantes se acota su número total de elecciones por $2KT$. Así la suma es a lo sumo
$$
   (K+\kappa W)^r+2KT(\kappa W)^{r-1}.                                  \tag{3}
$$
Aplicar el argumento de entropía de la prueba de levantamientos, dividiendo (3) por $K^r$ dentro del logaritmo y usando $H(X)\le\log M$, da (2).

## Deducción para las reglas locales

Tomar $K=\lfloor L/2\rfloor$. Fijar $0<\delta<\epsilon/2$. Elegir como R el producto de los primeros factores primos de Q en cualquier orden, deteniéndose al alcanzar $Q n^\delta/K$ por primera vez o usando $R=1$ si ese objetivo no supera uno. Se obtiene
$$
        R\le\max(1,Qn^\delta/K)n^{o(1)},\qquad
        W\le 1+4Q/R\ll K n^{-\delta}.
$$
Por la cota usual del número de divisores, $\kappa=n^{o(1)}$. Fijar $r>1+2/\delta$ de modo que el logaritmo en (2) sea acotado incluso con $T\le n$. En la cadena de cifras hasta R el término E de la nota anterior es cero y hay $o(\log n)$ factores distintos, todos menores que K. Por tanto $H(A\mid Z,I)=o(\log n)$ por (3) de aquella nota. Además $H(A)\le\log R$ porque las componentes del paso determinan las del inicio. Esto incluye $R=1$ con cadena vacía.

Se deduce $M\le R n^{o(1)}$. Como $M\ge L\ge n^\epsilon$, se excluye el caso de objetivo menor o igual a uno. Así $ML\le Q n^{\delta+o(1)}$. Al ser $\delta$ arbitrariamente pequeña queda la primera cota de (1). Para aplicar el lema de caminos conservar sólo las primeras $2\lfloor L/2\rfloor$ capas. Su número es par, al menos cuatro para n grande, y siguen teniendo unión de cardinal a lo sumo M. Sus posiciones están en $[0,n^2-1]$. Entonces [Chen y Korsky, lema 2.1](https://arxiv.org/pdf/2607.26450v2#page=3) dan $L^3\ll M n^{o(1)}$ porque todas las diferencias no nulas de la ventana tienen módulo a lo sumo $n^2$ y por ello a lo sumo $n^{o(1)}$ divisores. Multiplicar ambas cotas da la segunda de (1). ∎
