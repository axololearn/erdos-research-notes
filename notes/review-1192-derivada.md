# Lectura adversarial del argumento radial

29 de diciembre de 2026 UTC. [Nota](1192/radial.md) §§4–5, con $\delta=1/12$. No detecté un defecto invalidante.

* Al simetrizar una terna del producto $XZ^2$, el término lineal obtiene multiplicidad dos y el cuadrático lleva $(uv+uw+vw)/(3n^2)$. Es no negativo y a lo sumo $1/9$ por el cuadrado de la suma. Una terna con repeticiones tiene el mismo multiplicador para cada permutación, también si n es cero. Para acotar la diagonal se puede ampliar el número de compañeras hasta seis solamente después de esta simetrización, pues el producto se convierte en un cuadrado por pareja del mismo multiconjunto. Al sumar sobre ternas ordenadas y seis permutaciones completas se puede promediar la posición del primer factor X, y la posición correspondiente en la otra terna ya es uniforme. Dos de las seis la conservan y cuatro la cambian, dando $2ab^2+4bh^2$.
* Para $T'$ suma de tres variables independientes, $\mathbb E Y^2=\mathbb E((T')^2)/3-2(\mathbb E T')^2/9$. El radio reducido da los dos factores $4/e$ y $27/e^2$ con cotas dos y cuatro. Con los valores de la prueba obtuve $b/a\le0.351537+o(1)$ y diagonal a lo sumo $0.260310+o(1)$ al redondear hacia arriba. Los multiplicadores de los pares restantes son de signo variable. Aplicando (4) a los índices sin agrupar y Cauchy en la integral, se acota cada uno por la mayor norma cuadrática en los dos extremos. Las integrales extremas son aproximadamente 0.08913296 y 0.090495923, ambas estrictamente menores que 0.0905. No se ha requerido positividad de los polinomios.
* En la estimación del producto interior sobre J se pierden términos de orden menor que seis y se resta al menos $6\lambda_3$ del momento de orden seis por el arco central. La cota de Q antes del último redondeo es 0.509648407 y la del producto es $-0.212337037\ldots$. De ahí que los redondeos y la contradicción con Cauchy sean válidos.

## Refuerzo

Se puede restar además del coste de Q el término $(6\lambda_3)^2/(6+\delta)$. En efecto (2) y Cauchy dan
$$
 \int_I W|Z|^4\ge\frac{(\int_I W^2|Z|^2)^2}{\int_I W^3}
 \ge\frac{(6\lambda_3)^2}{6+\delta}-o(1),
$$
pues en J ya se consume al menos $4-o(1)$ de $M_3$. Los otros términos de $|Q|^2$ en I son de orden inferior y tienen integral $o(1)$. El margen adicional permite intentar el mismo argumento con un valor mayor de $\delta$.
