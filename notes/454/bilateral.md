# Ambos signos en ventanas tan lentas como se quiera

30 de diciembre de 2026 UTC. El punto de partida, sugerido en la revisión de coordinación, fue usar las dos orientaciones en [tasa](tasa.md) con un error aditivo en cada desigualdad de Jensen. En lugar de tomar una clase módulo un entero mayor que ese error, pagaremos el error en el tamaño de las etiquetas y aplicaremos [una criba simultánea](paquetes.md) a los valores de una progresión corta elegida después de las concentraciones.

## 1. Resultado y distinción de cuantificadores

Para $p_n$ el primo de índice n, poner
$$
        H(n,i)=p_{n-i}+p_{n+i}-2p_n,\qquad 1\le i<n .
$$
Para **cualquier** función positiva $\omega(N)\to\infty$, salvo $o(N)$ índices $n\in[N,2N)$, hay saltos $i\le\omega(N)$ con
$$
         H(n,i)>\log N/\omega(N)
$$
y también otros con
$$
         H(n,i)<-\log N/\omega(N).
$$
El número de saltos de **cada** tipo se puede exigir tendiendo a infinito, con una cota inferior uniforme fuera de la excepción. Se permiten ventanas tan lentas que no se puedan especificar de antemano mediante una fórmula concreta.

Este control de la oscilación con i variable permite excepciones infinitas. En el [454](frontera.md) interesan precisamente las excepciones al segundo signo y se necesitaría una afirmación sobre **todos** los saltos en un mismo centro. El argumento no da ese salto de cuantificadores.

Usaremos una versión parametrizada. Tomar $Z\to\infty$ con $Z\le Y$ para $Y=\log\log N$, y $D=e^{-Z}\log N$, $k=\lceil e^{Z^{3/4}}\rceil$ como en paquetes. Con
$$
      Q=\left\lceil\exp(\exp(Z^{1/8}))\right\rceil,\qquad
      U=\left\lceil 2Q\exp(\exp(\sqrt Z))\right\rceil,
$$
salvo $O(N Z^{-c})$ índices, existen al menos $\sqrt Q$ saltos entre Q y U con diferencia superior a D y al menos otros tantos con diferencia inferior a $-D$. Aquí c es el mismo exponente absoluto de tasa. Tenemos $U=N^{o(1)}$ y $U=\exp(k^{o(1)})$. Para deducir el enunciado inicial basta hacer crecer Z suficientemente despacio para que $U\le\omega(N)$ y $e^Z\le\omega(N)$.

## 2. Progresiones de índices

Fijar un signo $\tau\in\{-1,1\}$. Supongamos que para $2\alpha N$ índices n o más, con $\alpha=Z^{-c}$, hay menos de $\sqrt Q$ saltos i en $[Q,U]$ que incumplen
$$
        u_{n-i}+u_{n+i}\ge2u_n-D,\qquad u_n=\tau p_n .       \tag{1}
$$
Elegir q primo uniforme en $[Q,2Q]$. Para cada uno de estos centros, la probabilidad de que alguno de los incumplimientos tenga q por divisor es
$$
      \ll\sqrt Q\frac{\log U}{\log Q}\frac{\log Q}{Q}
       = O(\log U/\sqrt Q)=o(1).
$$
Podemos pues fijar un solo q que conserve al menos $1.9\alpha N$ centros donde valga (1) a todos los saltos múltiplos de q en ese rango.

Sea B el entero de [planos](planos.md) y $\nu$ su tolerancia de huecos en §2. Poner de nuevo $c=\nu/(32\log100)$ y
$$
 J=\left\lfloor\frac{\log Z}{4\log100}\right\rfloor,\qquad
 L_j=\max\{B^l:l\in\mathbb N,\ \log(B^l)\le\exp(\sqrt Z\cdot100^{j-J})\},
 \quad 0\le j\le J.
$$
En particular $\log L_0\gg\exp(Z^{1/4})$, $qL_J\le U$ y
$$
          \log L_{j-1}\ll(\log L_j)^{1/100}.
$$

Dentro de cada clase módulo q de $[N,2N)$ partir en tramos de $L_J$ índices consecutivos **de la clase**, descartando la sobra. Eliminar también cualquier tramo que contenga un índice cuyo primo sea un ancla de paquetes. Todos los primos de interés están en el rango de esa nota por el teorema de los números primos. El total de posiciones descartadas es a lo sumo
$$
           qL_J+ L_J N\exp(-kZ/2)=o(\alpha N).
$$
En cada tramo restante se aplica (1) en la nueva coordenada, con todos los saltos que quepan dentro del tramo, para cada centro conservado.

Sea $V=q Z^2\log N$. Para cada nivel j retirar los centros que estén en celdas de $L_j$ posiciones con variación total de u en la clase superior a $L_j V$. La suma de variaciones en todas las clases es $O(q N\log N)$, porque cada brecha de primos se suma a lo sumo q veces. Así se pierden $O((J+1)N/Z^2)=o(\alpha N)$ centros.

## 3. Etiquetas y masa en un conjunto de Bohr

Quedan al menos $\alpha N$ centros. Aplicar [tasa §1](tasa.md) con Z en lugar de Y. El argumento de aumento de densidad termina porque $\alpha(1+\nu/2)^J>1$. Se obtiene una celda de longitud $RS=L_j$, $S=L_{j-1}$, con al menos $(1-\nu)R$ subceldas activas de longitud S, cada una con densidad de centros al menos $\alpha/2$. La variación del padre es a lo sumo $RE$, y la de cada subcelda activa a lo sumo E, con $E=SV$.

En las posiciones activas tomar un centro por subcelda y su valor de u. El error en la convexidad aproximada de planos §1 es ahora a lo sumo $D+2E\le3E$, usando (1) con saltos múltiplos de $qS$. La contracción de planos §2 sigue funcionando con este error y constante inicial uno. Imponer también, como en [alturas §4](alturas.md), variación $\le100E|I|$ en el descendiente de $|I|\ge R^{.15}$ subceldas con fracción activa mayor que media.

De aquí, en un tramo de $T=S|I|$ índices dentro de la misma clase, hay $\gg\alpha T$ centros con
$$
             |u_n-a x-b|\ll E,\qquad  |a|\ll V,               \tag{2}
$$
donde x es la posición del índice n dentro de ese tramo, de 1 a T. Se toman todos los centros de las subceldas activas, usando su variación interna y la pendiente por subcelda $O(E)$ como en alturas. No hace falta una cota inferior para la pendiente.

En el grupo de orden primo P entre $4T$ y $8T$ marcar las x de (2) con el piso de $(u_n-a x-b)/D$, trasladando todas las etiquetas a $[1,K]$ con $K\ll E/D$. La masa marcada es al menos $\sigma$ con $\sigma$ una constante absoluta positiva por $\alpha$. Tenemos
$$
 \log(K+1)\ll \log S+\log q+\log Z+Z
                 \ll(\log T)^{1/100}.
$$
Así con $M=(\log T)^{1/30}$ se cumple $\log(K+1)\le M$ y $\sigma^{-1}=M^{o(1)}$.

Hay una modificación en [alturas §§1–3](alturas.md). Se prohíbe sólo la progresión con etiqueta del centro **al menos dos unidades mayor** que la de cada extremo. En efecto se interpreta sin vuelta modular y los residuos de los extremos antes del piso están entonces más de D por debajo del residuo del centro en unidades originales, en contradicción con (1). En un padre con masa marcada al menos $\sigma/2$, si no hay etiqueta de masa $\sigma/8$, tomar los niveles inferiores hasta alcanzar por primera vez $\sigma/8$, **omitir el nivel siguiente**, y tomar como superiores todos los demás. Los inferiores pesan menos de $\sigma/4$, los superiores al menos $\sigma/8$. El producto prohibido de alturas (1) sigue siendo nulo. El nivel omitido sólo se ignora para este producto y sigue contando con su masa completa en el potencial. Las estimaciones de [tasa §2](tasa.md) se mantienen.

En consecuencia una misma etiqueta tiene masa $\ge\sigma/8$ en una traslación de un conjunto regular de Bohr de rango $d\le M^2$ y radio r con $\log(1/r)\ll M^2\log M$.

## 4. Paso a un ancla

Tomar $k^2$ posiciones en progresión. Como en alturas §5, aproximar las d frecuencias simultáneamente por Dirichlet para escoger un paso entero v con
$$
               1\le v\le\lceil 100 k^2/(\eta r)\rceil^d=T^{o(1)},
               \qquad \eta=M^{-8},
$$
para el que los primeros $k^2$ múltiplos estén en el margen de regularidad. No se aproxima la pendiente a. El logaritmo del límite superior es
$$
          O(M^2(\log k+M^2\log M))=o(\log T)
$$
porque $\log k\ll Z^{3/4}$ y $\log T\gg\exp(Z^{1/4})$. Se tiene $k^2 v=o(T)$. Al promediar las progresiones de paso v desde la traslación regular obtenida, hay una con al menos $\sigma k^2/9>k$ posiciones de esa etiqueta. Se ha perdido sólo $O(\epsilon)=O(M^{-4})$ en proporción. Entre las posiciones marcadas las diferencias se leen sin vuelta modular por $P>4T$.

Tomar el primo de la primera de esas posiciones como p y otros $k-1$ de los marcados después. Para sus distancias $t_i$ dentro de la progresión de paso v se cumple
$$
             |p_{n_i}-p-\tau av t_i|<D .
$$
En efecto la coincidencia de etiqueta implica esta desigualdad por resta. El tamaño del paso verifica
$$
       |av|\ll V T\le Z^2 U\log N
                  = o(e^{\sqrt k}\log N).
$$
Es por tanto un ancla, imposible tras el descarte completo del tramo inicial. Esto prueba la versión parametrizada y el enunciado de §1, usando una vez cada signo.

## 5. El régimen extremo

El argumento del revisor de [paquetes §3](paquetes.md) permite tomar $Z=Y$, así que $D=1$ y el número excepcional es $O(N(\log\log N)^{-c})$. Esto recupera las dos partes de la pregunta 5.1 de McNew con la tasa anterior. Para la primera basta el salto con $H(n,i)<-1$. Para la segunda, por el teorema de los números primos y telescopado, la suma sobre n de $p_{n+U}-p_{n-U}$ es $O(UN\log N)$, de modo que salvo $N^{2/3+o(1)}$ índices esta diferencia es a lo sumo $N^{1/3}$. Con el salto que da $H(n,i)>1$ resulta
$$
         p_{n+i}p_{n-i}-p_n^2
      = p_n H(n,i)-(p_{n+i}-p_n)(p_n-p_{n-i})>0
$$
al ser el segundo término de módulo $\le N^{2/3}$. Ninguno de estos centros es bueno. Sumando intervalos diádicos de índices hasta $\pi(x)$ como en [tasa](tasa.md) se obtiene la cota conjunta.

Esta vía prescinde de Roth y de aproximar la pendiente junto a las frecuencias. Usa la contracción de [planos §2](planos.md), la concentración de [alturas §§1–3](alturas.md), la contabilidad de [tasa](tasa.md) y una criba con más de tres desplazamientos.
