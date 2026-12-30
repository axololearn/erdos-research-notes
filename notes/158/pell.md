# Cuatro parejas en coronas desplazadas arbitrariamente delgadas

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Sea $T_u(m,n)=(m+u)^2+(n+u)^2$ como en [coronas](../749/coronas.md).

Para todo real u y todo $\epsilon>0$ hay infinitos grupos de cuatro parejas de enteros positivos, con ocho índices distintos tendiendo a infinito y cuatro valores de $T_u$ dentro de un mismo intervalo de longitud $\epsilon$ en cada grupo. Para u racional esto ya se sigue, con cualquier multiplicidad, de coronas §2. Demostramos para **cada u irracional** que además se pueden exigir las sumas de índices en progresión de paso positivo fijo, y los ocho índices a distancia $O(\sqrt X)$ entre sí, donde X es el mayor del grupo.

Ésta es una afirmación sobre las coronas reales. La multiplicidad no crece en la conclusión y no se afirma que al redondear los valores individuales ya se obtengan cuatro representaciones de la misma suma entera.

## 1. Cuatro puntos

Sean $Q,x,y$ enteros positivos con
$$
                      x^2-17y^2=8Q^2.
$$
Poner $S=156xy/Q$ y considerar los siguientes desplazamientos y alturas en el orden indicado
$$
 (b_i)=(-135Q,-45Q,45Q,135Q),\qquad
 (D_i)=(195y+108x,\ 117x+60y,\ 117x-60y,\ 195y-108x).
$$
Los cuatro puntos $(S+b_i,D_i)$ están en una misma circunferencia centrada en el origen. En efecto las semisumas de los cuadrados de las dos alturas exteriores y de las dos interiores difieren en
$$
       195^2y^2+108^2x^2-117^2x^2-60^2y^2=-2025(x^2-17y^2)=-16200Q^2 ,
$$
compensando la diferencia $(135^2-45^2)Q^2$. Los términos cruzados se cancelan porque $195\cdot108=135\cdot156$ y $117\cdot60=45\cdot156$.

Buscamos un entero N con $|S-N-u|<\epsilon/(1080Q)$. Entonces para
$$
                     (m_i,n_i)=(N+b_i+D_i,N+b_i-D_i)
$$
se cumple
$$
         T_u(m_i,n_i)-T_u(m_j,n_j)=4(N+u-S)(b_i-b_j),
$$
de módulo menor que $\epsilon$. Si fijamos Q y hacemos $y\to\infty$ en estas condiciones, $x/y\to\sqrt{17}$, $N\asymp_Q y^2$ y las ocho desviaciones de N divididas por y tienden a los ocho valores distintos
$$
           \pm(195\pm108\sqrt{17}),\qquad \pm(117\sqrt{17}\pm60).
$$
Esto da la localización, distinción y positividad requeridas.

## 2. La elección de los residuos

Tomar $L=414=\operatorname{mcm}(18,46)$ y $Q=19^a47^b$ con a,b múltiplos positivos de L. Para $n\ge1$ definir
$$
    x+y\sqrt{17}=(5+\sqrt{17})(6+\sqrt{17})^{2a}
                   (8+\sqrt{17})^{2b}(33+8\sqrt{17})^{Ln}.
$$
Las normas de las cuatro bases son $8,19,47,1$, respectivamente. Vamos a demostrar que $156xy$ recorre módulo Q todos los residuos congruentes con 207 módulo $893=19\cdot47$, cada uno infinitas veces.

Para $p=19,47$ tomamos una raíz e de 17 a todas las potencias de p, dada módulo $p^2$ en la tabla. Es una raíz simple y se levanta recursivamente, corrigiendo un múltiplo de $p^j$ con derivada $2e$ unidad para pasar al módulo $p^{j+1}$. Las dos últimas columnas se calculan por reducción ordinaria para la segunda expresión y potenciación modular para la primera.

| p | e módulo $p^2$ | $(33-8e)^{2L}$ módulo $p^2$ | $-156(5-e)^2/(4e)$ módulo p |
|---|---|---|---|
|19|146|$1+2p$|17|
|47|133|$1+p$|19|

Escribir $p^j$ para la potencia exacta en Q. En las dos filas $x+ey\equiv0\pmod {p^j}$, por el factor $6+e$ o el $8+e$ respectivamente. Los factores correspondientes con signo contrario son unidades, al igual que los de normas primas con p. De ahí
$$
156xy\equiv\frac{-156}{4e}(5-e)^2(6-e)^{4a}(8-e)^{4b}
                   \big((33-8e)^{2L}\big)^n\pmod {p^j}.
$$
El prefactor hasta $(8-e)^{4b}$ se reduce módulo p a la última columna por la elección de L. La base de la potencia n tiene orden exacto $p^{j-1}$ por la penúltima columna. En efecto al elevar $1+p^h v$, con $h\ge1$ y v unidad, a la potencia p, el orden de divisibilidad de la diferencia con uno pasa a $h+1$ por el binomio, usando que p es impar. Hay exactamente $p^{j-1}$ unidades congruentes con uno módulo p, luego se recorre todo ese grupo. Los dos órdenes para n son coprimos. Por el teorema chino se logran simultáneamente todas las elecciones y cada una reaparece en una progresión infinita de n.

## 3. La órbita del centro

Usamos el [teorema de Furstenberg, en el enunciado de Lindenstrauss, teorema 1](https://publications.mfo.de/bitstream/handle/mfo/3525/OWR_2016_21.pdf?isAllowed=y&sequence=1#page=29). Para u irracional, $Qu/893$ con los Q de §2 es denso módulo uno, aplicando el teorema a las bases multiplicativamente independientes $19^L,47^L$ y empezando en el irracional $(19\cdot47)^L u/893$. Por tanto para algún Q y algún entero A se cumple
$$
              A\equiv207\pmod {893},\qquad |A-Qu|<\epsilon/1080.
$$
Fijarlo y escoger por §2 una progresión infinita de n con $156xy\equiv A\pmod Q$. Poniendo $N=(156xy-A)/Q$ se obtiene la aproximación de §1. Como y tiende a infinito, esto termina la prueba para u irracional.
