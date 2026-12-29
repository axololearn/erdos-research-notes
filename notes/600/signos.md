# Ganancia cúbica sin pérdida logarítmica

29 de diciembre de 2026 UTC. Complemento a la [prueba espectral](espectro.md) con el redondeo por signos propuesto en la [revisión de esa prueba](../review-600-19.md). Usamos $y_r(m)=2F_r(m)/m^2$ con la misma convención para el máximo de triángulos por arista.

**Proposición.** Para $1\le n/m\le2$ se cumple
$$
                 y_3(n)\ge y_2(m)-2/(3n^2).
$$
En cada intervalo compacto interior $1+\eta\le n/m\le2-\eta$, con $0<\eta<1/2$, hay $c_\eta>0$ tal que para m suficientemente grande
$$
                 y_3(n)\ge y_2(m)+c_\eta y_2(m)^3.                         \tag{1}
$$

Para la primera desigualdad aplicar al peso constante $w_i=n/m$ el redondeo determinista del apartado 4 de la prueba espectral. Para la segunda bastará mejorar su (3) a $\langle h,Kh\rangle\ge c q^2$. El caso de grados irregulares y el redondeo final ya admiten esa escala, pues $m^2p^3\to\infty$ en los óptimos.

## Signos gaussianos

Con las matrices de los apartados 2 y 3 de la prueba espectral, sea R la covarianza allí elegida. Poner $a(C)$ igual a la media de las entradas de C, diagonal incluida, y $b(C)$ a la media sobre las aristas orientadas de H. Entonces
$$
                       \langle x,Kx\rangle=(b-a)(xx^t).
$$
Tomar un vector gaussiano centrado de covarianza $R/4+\operatorname{diag}(1-R_{ii}/4)$, semidefinida positiva de diagonal uno. Para el vector S de sus signos se tiene
$$
       \mathbb E[S_iS_j]=(2/\pi)\arcsin(R_{ij}/4)\qquad(i\ne j).
$$
En efecto dos coordenadas son proyecciones de un gaussiano plano isotrópico sobre vectores unitarios cuyo ángulo es $\arccos(R_{ij}/4)$. La probabilidad de que sus signos difieran es ese ángulo dividido por $\pi$. Si se usa la fórmula en toda la matriz hay que restar en $b-a$ una corrección entre cero y $1/M\le q^2/900$ por la diagonal. Como $|R_{ij}|\le1$, basta usar
$$
 |\arcsin x-x|\le x^2\quad(|x|\le1/4),\qquad
 x\le\arcsin x\le1.1x\quad(0\le x\le1/4),
$$
que se obtienen integrando la derivada.

* Si $U=\operatorname{tr} K_+^3\ge0.1$ entonces $(b-a)(R/4)=qU/12$. El promedio sobre todas las entradas de $R_{ij}^2$ vale $q^2\operatorname{tr} K_+^4/9\le q^2U/3$ porque $\|K\|_{\rm op}<3$. En aristas la media de esos cuadrados es a lo sumo $1/q$ veces la media total. Así el error por linealizar el arcoseno en la diferencia de promedios es a lo sumo $(1+1/q)q^2U/48\le qU/24$, antes de multiplicar por $2/\pi$. Resulta $\mathbb E\langle S,KS\rangle\ge(2/\pi)qU/24-q^2/900>0.001q$. Restar la media de S cuesta a lo sumo $2D'/q\le4\cdot10^{-6}q$ porque $|S_i|=1$, $|\bar S|\le1$ y $\langle\mathbf1,K\mathbf1\rangle=0$.
* Si $U<0.1$ entonces R tiene entradas no negativas. El argumento del cuadrado de Q da $b(R)\ge0.99q^2/9$ y $a(R)\le0.68q^2/9$. En esta rama
$$
 \mathbb E\langle S,KS\rangle\ge (2/\pi)(0.99-1.1\cdot0.68)q^2/36-q^2/900>0.002q^2.
$$
  Además $\mathbb E\bar S^2\le(2/\pi)1.1\cdot0.68q^2/36+q^2/900\le q^2$. Por tanto el coste esperado de restar la media no supera $2qD'/q=2D'$.

En ambos casos alguna realización de $h=(S-\bar S\mathbf1)/2$ cumple la cota mejorada, tiene media cero y módulo a lo sumo uno. Esto prueba (1).
