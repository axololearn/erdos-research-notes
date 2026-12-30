# Barrera de la contabilidad por descuentos en un rectángulo

30 de diciembre de 2026 UTC. [Juego de cliques, primera variante](frontera2.md). Se estudia la posibilidad de retirar la excepción en [parada](parada.md) mediante descuentos adaptativos, sin alterar la estimación de precio usada para contar jugadas. Esto identifica una pérdida del método incluso permitiendo elegir los descuentos a posteriori. Es una prueba sobre desigualdades auxiliares. No afirma que una partida siguiendo la estrategia alcance los peores datos de dichas desigualdades.

Fijar $x=\ln n$, $s\sim2x/\ln 2$, $q=s+1$ y tomar centros U de tamaño $h=\lfloor A n/s\rfloor$ para A constante positiva. Usar $N=\binom{n-h}2$. En [precio §2](precio.md) una arista de corte e cara con descuento $\delta_e$ computa un crédito proporcional a $\delta_e\lambda W_e/T$ tras normalizar. Una barata roja cuesta a lo sumo $1/(Nx)$. Para que esto acote el número de caras hacen falta créditos suficientes aunque sólo se sepa la cota inferior $\lambda W_e/T\ge1/(Nx)$.

Considérese un conjunto H del otro lado y una lista de las $m=h|H|$ aristas rojas de $U\times H$, con $\delta_e\in[0,1]$ arbitrarios. Para permitir que una descripción de una sola q-clique Q siga llegando al peso necesario tras todos los descuentos, si se paga un factor inicial a lo sumo $n^C$ por los descuentos, la condición de cobertura usada en precio exige
$$
     \prod_{e\in E(Q)\cap(U\times H)}(1-\delta_e/2)^{-1}\le n^C .
$$
Se impone para todas las Q con $b=\lfloor q/2\rfloor$ vértices en U y $q-b$ en H. Aquí ambas partes del rectángulo tienen al menos q vértices. Tomando logaritmos y usando $-\ln(1-t)\ge t$ resulta $\sum_{e\in E(Q)}\delta_e\le2Cx$, con descuento cero fuera. Elegir esos dos subconjuntos uniformemente e independientemente da
$$
                    \sum_{e\in U\times H}\delta_e\le
                    \frac{2Cx}{b(q-b)}m=O_C(m/x).
$$

Tomar en particular $|H|=\lfloor n/\sqrt x\rfloor$. Aun cobrando un crédito de $\delta_e/(Nx)$ por cada arista y un importe adicional igual por jugadas azules, la cota numérica por créditos
$$
                         2\sum_e\delta_e\le j+O(Nx^{-3})
$$
es compatible con $j=\lfloor N/x^2\rfloor$ jugadas baratas rojas y con $m=\Theta_A(N/x^{3/2})$. En efecto el lado izquierdo es $O_{A,C}(N/x^{5/2})=o(j)$. Sin embargo el tiempo de parada $t_j$ usado en parada permanece acotado, y todos los centros tienen $|H|\gg n/s$ contactos, donde la razón tiende a infinito. Para todo centro eludir H en una base de tamaño $s-1$ costaría un factor $\exp(-\Theta(\sqrt x))$ incluso con bases uniformes. El cálculo usa $\binom{n-h-|H|}{s-1}/\binom{n-h}{s-1}$.

Cambiar sólo el crecimiento de T en [reloj §4](reloj.md), sustituyendo el factor $1+g$ tanto en T como en los multiplicadores de bases, tampoco produce un crédito lineal gratuito. Para un término de l bases con prefactor $T^{1-l}$, el factor lineal por el crecimiento puro es el de una sola base, que se cancela al dividir por T. Quedan los términos de compensación por aristas libres, como en (8) de aquella nota.

El cálculo no cubre un argumento que deduzca de las propias cargas que se paga mucho más que el precio mínimo en un rectángulo, que descarte tempranamente las Q concentradas mediante jugadas interiores, o que cuente también bases con radios azules previos. La primera opción requiere acotar los precios a lo largo de la partida y no sólo en un estado aislado.
