# Grado máximo en tableros regulares y límite unilateral para las jugadas alternas

29 de diciembre de 2026 UTC. Dos aplicaciones del argumento de [la constante](constante.md). En el juego de ofertas se obtiene el término principal de la desviación en **todo** grafo regular. En el juego alterno de [Erdős 778(iii)](https://erdosproblemaday.com/problem/778) sólo se acota un extremo. Queda por comparar los dos grados máximos obtenidos en la misma partida. La variante de controlar uno de ellos se suele llamar juego de grados de Maker y Breaker. Véanse los antecedentes en [Győrffy, §2.1](https://arxiv.org/pdf/2608.11007#page=2) y las referencias allí. Para las ofertas ver [Krivelevich y Trumer](https://arxiv.org/pdf/1807.11109#page=23).

## 1. Enunciados

Sea G cualquier grafo simple con n vértices, grado máximo a lo sumo d y $d/\ln n\to\infty$. Escribir
$$
       R=\ln(n/\sqrt d),\qquad
       E=\ln n+\sqrt{d/\ln n}\,\ln\ln n,\qquad d\le n-1 .
$$
Todos los resultados son uniformes en G. Se fija un entero $q\ge1$.

* En Waiter–Client con las [reglas de ofertas](ofertas.md), el elector puede garantizar en **cada** vértice i
$$
                (q+1)d_R(i)-d_G(i)\le\sqrt{2 q d R}+O_q(E).          \tag{1}
$$
Si G es d-regular, el oferente puede garantizar en algún vértice la desigualdad inversa con el mismo orden de error. En particular, si G es d-regular y $d=n^{a+o(1)}$ con $0<a\le1$, el grado rojo máximo con juego óptimo es
$$
               \frac{d+(\sqrt{(2-a)q}+o(1))\sqrt{d\ln n}}{q+1}.
$$

* En el juego alterno, Alice elige una arista libre y la pinta de rojo, Bob elige otra y la pinta de azul, y así hasta agotar las aristas. Bob puede garantizar (1) con $q=1$ en cada vértice. En particular en $K_n$ puede imponer
$$
           \max_i d_R(i)\le \frac{n-1}2+\frac12\sqrt{n\ln n}
                        +O\left(\sqrt{\frac n{\ln n}}\,\ln\ln n\right). \tag{2}
$$
No se asegura que Bob llegue a ese grado con sus propias aristas.

## 2. Parámetros y ofertas

Usar las definiciones y las copias detenidas de [constante, §2](constante.md#2-pesos-y-estados-de-un-turno) con los siguientes cambios de parámetros
$$
       \lambda=\sqrt{\frac{2R}{qd}},\qquad
       T=\frac n{\sqrt d}(\ln n)^4 .
$$
El caso $T>n$ es legítimo. El número M de copias sigue siendo $O(\ln n)$, $\lambda=o(1)$ y
$$
 \frac{\lambda n M^2}{T}=O_q((\ln n)^{-3/2}),\qquad
 k\le 2nM/T=O(\sqrt d/(\ln n)^3).                                  \tag{3}
$$
La cota de k se deduce como en [constante, §4](constante.md#4-coste-acumulado), pues su demostración sólo usa que cada arista se trata a lo sumo una vez y la primera estimación de (3). Las letras $d_i$ en la nota citada son contadores de incidencias secundarias, distintos de los grados $d_G(i)$.

En Waiter–Client los mismos cálculos de [constante, §§3–5](constante.md#3-estrategia-del-elector) acotan todos los $z_i$ por $\lambda^{-1}\ln(2MT)+O_q(1+k)$. Ahora $c_i\le d$ y la recuperación de las puntuaciones da
$$
   x_i\le \frac R\lambda+\frac{qd\lambda}2+
                O_q\left(\lambda^{-1}\ln\ln n+d\lambda^2+k+1\right).
$$
Ésta es (1).

## 3. Jugadas alternas

Usar los parámetros de la sección 2 con $q=1$. Si hay apertura roja, dejarla fuera de los contadores y de los saldos durante la estrategia y sumarla al final, con coste a lo sumo uno por vértice. Agrupar las demás jugadas por parejas **azul, roja**, con una posible azul final. Antes de la azul ya se conocen todos los $W_i,m_i$ actuales de la construcción de las copias. Se actualizan sólo al cerrar la pareja. Si queda sólo la azul, jugarla sin incremento de contadores secundarios, lo cual únicamente disminuye los pesos vivos de sus extremos.

Poner $h=\lambda(1+\beta)$, con $\beta=\ln(\cosh\lambda)/\lambda$, y $U=4MT$. Distinguir dos casos al comienzo de una pareja.

**Ningún extremo libre supera U en peso.** Bob escoge la arista de mayor suma de $m_iW_i$ en sus extremos. No se altera ningún contador secundario. Sea cual sea la respuesta roja, los extremos comunes no incrementan sus pesos, porque reciben una incidencia de cada color. Tras excluirlos, la suma de $m_iW_i$ de la azul es al menos la de la roja. Las primeras copias vivas se multiplican por $e^{-h}$ y las segundas por $e^{\lambda(1-\beta)}$. Los dos factores suman dos. Por tanto no crece $\Phi$. En la pareja sólo pueden aumentar valores de z que terminan a lo sumo en $B'=\lambda^{-1}\ln U+2$.

**Algún extremo libre supera U en peso.** Bob toma cualquier arista incidente en el vértice i de mayor peso entre los que tienen aristas libres. Se sabe que i es activo. Si después Alice elige una arista sin extremos activos al comienzo de la pareja, no cambiar contadores. El descenso en i es al menos $(1-e^{-h})U$, mientras que el aumento total es a lo sumo $2MT(e^{\lambda(1-\beta)}-1)$, incluso si las dos jugadas se tocan fuera de i. Por la misma suma de factores, $\Phi$ no aumenta. Los únicos aumentos de z terminan por debajo de $B'$.

Si en cambio la roja toca algún activo, designar i representante de la azul y cualquier extremo activo representante de la roja. Incrementar en uno el contador por cada incidencia secundaria activa, como en una oferta cubierta de [constante, §3](constante.md#3-estrategia-del-elector). El representante rojo tenía peso a lo sumo el de i, exactamente lo necesario para que los factores anteriores no incrementen la suma de los representantes. Si son el mismo vértice, el efecto neto en él es no positivo. Los secundarios activos sólo pueden bajar por su papel secundario. El eventual secundario inactivo j de la roja es así el único coste y contribuye a lo sumo $O(M\lambda W_j)$.

Esto reproduce la cuenta de (3). Para verificar también el paso de las sumas de subconjuntos en [constante, §5](constante.md#5-sumas-de-subconjuntos-y-recuperación-de-los-saldos), usar $B'$ en lugar de B. Sólo en el último caso puede subir una suma de valores que terminan todos sobre $B'$. Debe entonces estar en el subconjunto el representante de la roja y faltar el de la azul, que al empezar tenía z al menos tan grande. La misma inducción, con incremento máximo uno, se aplica sin cambio. Recuperar los saldos y agregar la arista inicial concluye (1) para el juego alterno. Para $d=n-1$, $R=(\ln n)/2+O(1/n)$ y se obtiene (2).

## 4. Cota inferior con ofertas en grafos regulares

Sea ahora G d-regular. Hay un conjunto B de $b=\lfloor n/(5\ln n)\rfloor$ candidatos con a lo sumo $d/\ln n$ vecinos en B cada uno. Para verlo elegir uniformemente $\lfloor n/(2\ln n)\rfloor$ vértices. Condicionado a la elección de un vértice su grado medio dentro del conjunto es a lo sumo $d/(2\ln n)$. Por Markov y promediado se puede quitar a los de grado interno excesivo y conservar al menos b entre los restantes.

Cada candidato dispone de $r=\lfloor d(1-1/\ln n)\rfloor$ aristas elegidas hacia fuera de B. Las listas de candidatos distintos son disjuntas. Se puede aplicar el proceso de [ofertas, §2](ofertas.md#2-candidatos-y-barreras) durante r etapas. En la etapa j usar la arista j de cada candidato que entra en un bloque completo de $q+1$ a saldo común. En esta aplicación **no se requiere un centro común**, porque sólo se pretende conservar el grado de un candidato y ningún extremo exterior pertenece a B. Usar barreras
$$
 H=\left\lceil\sqrt{2qd(R-8\ln\ln n)}-A_q\ln n\right\rceil,
 \qquad L=\lceil 3\sqrt{qd\ln n}\rceil
$$
con $A_q$ una constante suficientemente grande. H es positiva para n grande y $H=\sqrt{2qd R}-O_q(E)$.

En el paseo de la nota citada, para cada entero $\ell$ con
$H\le s=(q+1)\ell-r\le H+\sqrt{d/\ln n}$, Stirling como en [constante, §6](constante.md#6-ajuste-del-lado-inferior) da
$$
          \Pr[S_r=s]\gg_q d^{-1/2}
              \exp\left(-s^2/(2qr)-C_q |s|^3/r^2\right).
$$
El exponente de pérdida satisface
$$
            s^2/(2qr)+C_q |s|^3/r^2\le R-8\ln\ln n+O_q(1).
$$
En efecto el error cúbico es $O_q((\ln n)^{3/2}/\sqrt d)$. Si $H_0=\sqrt{2qd(R-8\ln\ln n)}$, pasar de $H_0$ a $H_0-A_q\ln n$ reduce el término cuadrático en al menos $c_q A_q(\ln n)^{3/2}/\sqrt d$ para n grande, pues $\ln n=o(H_0)$. El cambio de d a r y el paso al intervalo de s cuestan $O_q(1)$ en el término cuadrático. Elegir $A_q$ después de fijar las constantes de la cota cúbica. Hay $\gg_q\sqrt{d/\ln n}$ valores enteros de $\ell$. Se obtiene así probabilidad total $\gg_q (\sqrt d/n)(\ln n)^{15/2}$.

La probabilidad de tocar la barrera inferior en r pasos es a lo sumo $n^{-9/2+o(1)}$ por la martingala de [constante, §6](constante.md#6-ajuste-del-lado-inferior) con $\theta=L/(qr)$. En este cálculo basta $r\theta^3=o(\ln n)$. Por lo tanto $bp_r(0)\gg_q\sqrt d\,(\ln n)^{13/2}$, que domina el coste $q(H+L-1)$ de los restos. Un candidato alcanza H y las ofertas finales sobre sus aristas incidentes permiten conservar al menos $H-q$. Esto prueba la cota inferior.
