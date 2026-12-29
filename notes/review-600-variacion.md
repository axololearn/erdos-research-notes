# Revisión del refinamiento en variación total

29 de diciembre de 2026 UTC. Revisé el último apartado de [pareja uniforme](600/pareja-uniforme.md), tomando como entrada las cotas de [tercio](600/tercio.md). No encontré objeción invalidante. El resultado se refiere al caso de un único testigo por arista antes de las supresiones.

Para r igual a dos cada vértice x pertenece a exactamente $d_G(x)/2$ triángulos y $n\pi(x)=d_G(x)/d$. La cota de clonado da $a/b\ge 2/3-o(1)$ sin uniformidad de esos grados. Por la media, $0<a\le1\le b=O(1)$. Si $a<b$ la cuerda desde $(a,0)$ hasta $(b,b-1)$ da la estimación de z, y $a+1/b\ge2\sqrt{a/b}$ da el cociente anunciado. La simplificación a $5-2\sqrt6$ es correcta. La elección de $\lambda$ es uniforme incluso en el caso regular porque se trunca en $2/3$.

Para cada $\mu$ entre las dos partes de la diferencia, $\mu(x)\le C/n$ con C absoluto, incluso si z tiende a cero. Al normalizar por z, la probabilidad de triángulo de R es a lo sumo $C'\eta^{1/8}/z^3$. La cota inferior dada por la intersección de vecindades es $2p^2/z^4-p/z^2$. Multiplicar por $z^4$ recupera exactamente el factor z de la nota. El caso $z=0$ queda separado. De hecho se tiene uniformemente
$$
p\le z^2/2+O(\eta^{1/12}).
$$
En efecto si $z\le\eta^{1/24}$ basta $p\le z^2$. En otro caso y para $p\ge z^2/2$ usar $z^2(p-z^2/2)\le 2p(p-z^2/2)\le C'z\eta^{1/8}$ y dividir. El exponente de la nota también basta.

El término cruzado tiene signo no positivo. La identidad bilineal de la nota deja una ganancia de al menos $(2\lambda-1)2\delta_2$, acotada por debajo por una constante positiva para n grande. Puesto que $\eta\le o(1)+3\epsilon'_2$, se absorbe el error uniformemente sobre todas las supresiones admitidas, reduciendo $\epsilon'_2$ y después tomando n grande. Se absorben igualmente los pares iguales o adyacentes en G. La constante sin el margen vale $0.6564615223\ldots$.
