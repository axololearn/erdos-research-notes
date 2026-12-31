# Dos retornos simétricos y el crecimiento en los cruces

31 diciembre UTC. [Notación y precedentes](frontera.md). Escribimos $g_i=\log(T/X_i)$, $X_i=s_T(n+i)$ en el intervalo de T términos tras n. La dirección de [saltos](saltos.md) era libre. Aquí ambos ejes deben volver a la etiqueta exacta, en los dos sentidos.

## 1. Afirmación

Fijar $0<\epsilon<1/4$, $0<2b<I(1-\epsilon)$ con $I(a)=1-a+a\log a$, y $0<u<1/2$. Sea $G\to\infty$ con $G\le\log T$. Hay un conjunto común de posiciones B con
$$
          |B|/T\le G^{-I(2-2\epsilon)+o(1)}.                 \tag{1}
$$
Salvo a lo sumo $T G^{-I(1-\epsilon)+o(1)}$ posiciones, para toda i con $g=g_i\ge G$, $x=X_i$, $H=\lfloor g^b\rfloor$, hay enteros positivos k, l con las propiedades siguientes. Las posiciones
$$
                 j_{a,c}= i+x(ak+cl),\qquad
                      -H\le a,c\le H                             \tag{2}
$$
son interiores al intervalo y todas distintas. Los cuatro vecinos axiales $j_{\pm1,0},j_{0,\pm1}$ tienen etiqueta **igual** a x. Para $ac\ne0$ todas las posiciones de (2) pertenecen a B, y una proporción al menos $c(u)>0$ de ellas cumple
$$
                 X_{j_{a,c}}\ge x\,e^{(1-u)g}
                             = T\,e^{-ug}.                     \tag{3}
$$

Así en un fallo normalizado en el sentido de McKenna, tomando $G=(\log\log T)^2$, casi todas las posiciones disponen de tales testigos. Los cuatro valores axiales requieren divisibilidad por x y ausencia de todo factor primo menor que T en su cociente, incluso de aquellos que dividen a x.

## 2. Muchos retornos

Para una posición de brecha g grande, $M=e^g=T/x$, poner
$$
    D=\lfloor M/g^3\rfloor,\qquad
    S_i=\{1\le v\le D:\ i\pm vx\text{ están en el intervalo y }
                                      X_{i+vx}=X_{i-vx}=x\}.
$$
Excepto $O(T G^{-2})$ posiciones con $g\ge G$ se tiene
$$
                        |S_i|\ge D\exp(-(\log g)^{13}).       \tag{4}
$$
Para verlo fijar x. Las posiciones de esa etiqueta están en una progresión de paso x con a lo sumo $M+1$ sitios. Identificarla con su intervalo de índices y dividirlo en tramos de D sitios, salvo quizá el último. Sea A el conjunto de índices de las posiciones que fallan (4) en uno de los tramos. Afirmo que $|A|\le D g^{-4}$.

En efecto, sea $m=\lceil \exp(C(\log g)^{12})\rceil$, con C suficientemente grande para que toda parte de $[1,m]$ de densidad $g^{-4}/4$ contenga una progresión de tres términos no trivial por [Kelley–Meka en la versión de Bloom y Sisask](https://arxiv.org/pdf/2302.07211).

Trasladar el tramo a $[1,D]$ e insertar A en $\mathbb Z/P$ con P primo entre $2D$ y $3D$, posible para D grande por el teorema de los números primos. Si $|A|>D g^{-4}$, una progresión de m términos con origen uniforme y paso uniforme no nulo tiene densidad en A al menos $g^{-4}/4$ con probabilidad $\gg g^{-4}$, por la media. Cada progresión buena contiene una terna ordenada no trivial de A equidistante en el grupo y por $P>2D$ también entre enteros. Una terna fija determina la progresión dados sus índices en la lista, con a lo sumo $m^3$ opciones. Habría $\gg g^{-4}D^2/m^3$ ternas, más que $2D^2\exp(-(\log g)^{13})$ para g grande, imposible al sumar (4) fallida en los centros.

En total la pérdida para cada x es $O(M g^{-4})$. Sumando por bandas unitarias en g y usando $\sum_{e^{-1}Y<x\le Y}1/x=O(1)$ resulta incluso $O(TG^{-3})$.

## 3. Una estimación para formas con dos variables

Fijar i con (4). Tomar k y l independientes uniformes en $S_i$. Para $ac\ne0$ en (2), poner
$$
            Y=q+ak+cl,\qquad q=(n+i)/x .
$$
Con $R=\exp((\log g)^{14})$, $V=M/R$, vale uniformemente
$$
 \sum_{\substack{1<d\le V\\p\mid d\Rightarrow p>R}}
        |\Pr(d\mid Y)-1/d|\ll R^{-1/2}.                     \tag{5}
$$
La restricción es sobre los factores primos. No se exige que d sea libre de cuadrados.

Escribir $F(t)=\mathbb E \exp(2\pi i kt)$, y $V_r=\sum_{1\le h\le r,(h,r)=1}|F(h/r)|^2$. Al expandir la condición por caracteres y agrupar por denominador reducido, el error individual es a lo sumo
$$
                     d^{-1}\sum_{\substack{r\mid d\\r>1}} V_r .
$$
En efecto a y c son unidades en esos módulos, y la suma de los productos de los dos módulos de Fourier está acotada por Cauchy. La suma de los errores es por tanto a lo sumo
$$
                      (1+g)\sum_{R<r\le V} V_r/r .
$$
Por la criba grande,
$\sum_{r\le B}V_r\ll(D+B^2)/|S_i|$.
Para comprobarla, los puntos están separados por $1/B^2$ en el círculo. En arcos disjuntos de esa longitud comparar el valor central de $|F|^2$ con su promedio más la integral de $2|F F'|$, y sumar usando Cauchy y Parseval. Sumando por diádicos sale una cota $O((1+g)(D/R+V)/|S_i|)$, suficiente por (4).

## 4. Concentración

Usar $h\le g<2h$ con $h=2^r G$, r entero no negativo, y $z=\exp(h/(\log h)^2)$. Como en [saltos §§2–3](saltos.md) tomar para B la unión de las condiciones $\omega_z(n+j)\ge (2-2\epsilon)\log h$ al recorrer los h hasta $\log T$, y descartar las fuentes donde $\omega_z(n+i)<(1-\epsilon)\log h$ para algún h de la lista. Esto da (1) y el coste indicado de fuentes, pues $\omega_z$ cuenta primos distintos hasta z.

Toda la rejilla queda en el interior estricto si se retiran los centros a distancia a lo sumo $2T/G$ de los bordes, coste admisible. Las colisiones tienen probabilidad $O(H^4/|S_i|)=o(1)$, por unión sobre pares de posiciones.

Si $\omega_z(x)\ge(2-2\epsilon)\log h$, todas las posiciones quedan en B por divisibilidad. En otro caso contar los primos $R<p\le z$ que dividen Y sin dividir x. La pérdida en la suma de recíprocos es $O(\log\log g)$ por Mertens y porque x sólo tiene $O(\log h)$ factores primos distintos en la banda. Sea Z el recuento. Por el argumento de Bonferroni de [saltos §2](saltos.md) para $t=1-\epsilon$, truncar el desarrollo de $t^Z$ a orden par $2\lceil 50\log h\rceil$ da
$$
                 \mathbb E t^Z \le h^{t-1+o(1)} .
$$
En efecto cada producto de primos considerado es menor que V, los coeficientes tienen módulo a lo sumo uno, y (5) limita el error total respecto al modelo independiente. En éste, si $\lambda$ es la suma de recíprocos, la cola absoluta se acota por la de $\sum_j\lambda^j/j!$ con $\lambda\le 2\log h$, despreciable. Así $\Pr(Z<(1-\epsilon)\log h)\le h^{-I(1-\epsilon)+o(1)}$. Para todos los $O(H^2)$ puntos con $ac\ne0$ obtenemos la pertenencia a B simultáneamente con probabilidad $1-o(1)$, por la restricción impuesta a b.

## 5. Ganancia en la etiqueta

Para cada forma del §3 tomar $k_0=\lceil4/u\rceil$ y contar en Y los primos de la banda
$$
                  M^{(1-u)/k_0}<p\le M^{(1-u/2)/k_0}.
$$
Como en [Foundation-0 §3](https://github.com/Foundation-0/math0/blob/f19431067fd71efa4540faccb4a250ad9f1cebfe/studies/erdos-open-progress-2/erdos_461/PROOFS.md), los momentos binomiales de órdenes $j=k_0,k_0+1$ del recuento A valen $\lambda^j/j!+o(1)$, con $\lambda=\log((1-u/2)/(1-u))<1$. Ahora la justificación es (5), pues el exponente del producto de hasta $k_0+1$ de esos primos es menor que $1-u/4$. Los términos con repeticiones en el desarrollo de la potencia de la suma de recíprocos tienen coste o(1) y se aplica Mertens.

Por $\binom A{k_0}-(k_0+1)\binom A{k_0+1}\le\boldsymbol1_{A=k_0}$, la probabilidad de (3) es al menos $(1-\lambda)\lambda^{k_0}/k_0!+o(1)$. En efecto $X_{j_{a,c}}=x\,s_T(Y)$, y todos esos primos son menores que T. Tomar la esperanza de la fracción de aciertos y descontar la probabilidad de fallo de §4 y de colisión. Se obtiene el resultado con la mitad de esa constante inferior, sin presuponer independencia de formas distintas.
