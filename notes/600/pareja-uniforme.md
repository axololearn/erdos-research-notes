# Volver a la pareja de vértices uniformes sin regularidad

29 de diciembre de 2026 UTC. Consecuencia de [tercio](tercio.md). Mantener sus hipótesis de salto $o(d)$ y sus supresiones arbitrarias salvo que $\epsilon_r$ puede reducirse según r. Poner
$$
              \gamma=\frac2{(r-1)(r+1)}.
$$
**Corolario.** Existen $\epsilon'_r,\delta'_r>0$ tales que, tras suprimir a lo sumo $\epsilon'_r d^2$ aristas, la probabilidad de que dos vértices **uniformes e independientes** tengan algún vecino común es al menos
$$
                  \frac23-\frac{(1-\gamma)^2}{6}+\delta'_r .
$$
Esta cantidad supera $1/2$ para todo r fijo y en el primer salto supera $35/54$.

Sea U la ley uniforme sobre los vértices. Usaremos la notación $\sigma R\mu$ para la probabilidad de arista de R entre dos extracciones independientes de leyes $\sigma,\mu$. Como en la nota anterior, R excluye las parejas adyacentes en G y las iguales, cuya masa total en U es $o(1)$. Tomar $\eta=b/d^2$. De los grados extremos y de las incidencias de triángulos,
$$
 \frac{\min_x\pi(x)}{\max_x\pi(x)}
 \ge\frac{\delta(G)}{(r-1)\Delta(G)}\ge\gamma-o(1).
$$
Entonces $U=\lambda\pi+(1-\lambda)\nu$ para una ley $\nu$, con $\lambda=\gamma-o(1)$, por ejemplo $\lambda=\min(\gamma,1/(n\max_x\pi(x)))$. Se tiene $\nu(x)\le 3/n$ porque $\gamma\le2/3$.

En la tabla de una esquina contra un triángulo, tomar la esquina con ley $\nu$ y el triángulo uniforme de G. La probabilidad de que el vértice elegido se una por R a dos o más esquinas del triángulo es $O_r(W/(nm))=O_r(\eta)$ usando la sección 2 de [tercio](tercio.md). Por tanto $\nu R\pi\le1/3+O_r(\eta)$.

También $\nu R\nu\le1/2+O_r(\eta^{1/8})$. Para verlo, tomar tres extracciones de $\nu$. La probabilidad de triángulo de R es $O_r(\eta^{1/8})$ por (3) de la nota anterior y la cota de densidad de $\nu$. Si $p=\nu R\nu$ y $a(x)=\nu(N_R(x))$, la masa de la intersección de dos vecindades es al menos $a(x)+a(y)-1$. Integrar sobre las parejas adyacentes en R. La probabilidad de triángulo resulta al menos $2\mathbb E_\nu a(x)^2-p\ge2p^2-p$, suficiente.

Finalmente $\pi R\pi\le1/3-2\delta_r$ para $\eta$ bastante pequeño, y la mezcla da
$$
 U R U\le\frac13+\frac{(1-\lambda)^2}6-2\lambda^2\delta_r
                           +O_r(\eta^{1/8}).
$$
Reducir la constante de las supresiones para absorber el error con parte de $2\lambda^2\delta_r$, y luego tomar n grande para absorber el error de $\lambda$ y las parejas excepcionales. Ésta es una cota de probabilidad global y no determina cuántos testigos tiene una pareja individual.

## Refinamiento por la variación total en el primer salto

Para $r=2$ se puede subir la constante $35/54$ a
$$
                  2/3-(5-2\sqrt6)^2>0.6564 ,
$$
con un margen positivo para supresiones suficientemente pequeñas en la escala $d^2$. Esta ampliación es posterior a la revisión de la primera cota.

En efecto, las densidades $n\pi(x)$ van de a hasta b con $a/b\ge2/3-o(1)$ y media uno. La masa común z de las partes positiva y negativa de $\sigma=U-\pi$ es la media en U de $(n\pi(x)-1)_+$. Por la cuerda de esa función convexa, si $a<b$,
$$
 z\le\frac{(1-a)(b-1)}{b-a}
   =\frac{1+a/b-1/b-a}{1-a/b}
   \le\frac{1-\sqrt{a/b}}{1+\sqrt{a/b}}
   \le5-2\sqrt6+o(1).
$$
Si las densidades son constantes $z=0$.

Para cualquiera de las dos partes positivas $\mu$ de masa z, poner $p=\mu R\mu$. Si $z>0$, el argumento de vecindades para su normalización da
$$
                2p^2-z^2p\le O(z\eta^{1/8}),
$$
porque la masa sin normalizar de triángulos de R bajo $\mu^{\otimes 3}$ es $O(\eta^{1/8})$ por $\mu(x)=O(1/n)$. De aquí $p\le z^2/2+O(\eta^{1/16})$, usando $2(p-z^2/2)^2\le 2p^2-z^2p$ cuando $p\ge z^2/2$. Vale también si $z=0$. Al descartar el término cruzado negativo obtenemos $\sigma R\sigma\le z^2+O(\eta^{1/16})$.

Escribir $A=1/3-\pi R\pi\ge2\delta_2$. Por la mezcla anterior $U R\pi\le1/3-\lambda A+O(\eta)$. Por tanto
$$
 U R U=2U R\pi-\pi R\pi+\sigma R\sigma
       \le 1/3-(2\lambda-1)A+z^2+O(\eta^{1/16}).
$$
Se usa que $\lambda\to2/3$ para absorber los errores. La afirmación numérica sigue por resta.
