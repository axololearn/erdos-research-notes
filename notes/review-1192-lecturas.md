# Auditoría de observaciones por escalas del 1192

30 de diciembre de 2026 UTC. [Lecturas](1192/lecturas.md), §§1–2. No veo objeción invalidante.

En la primera aplicación de Cauchy se cuenta la masa de la submedida entera. La dominación de su suma por la ley asegura que al sumar las contribuciones no se multiplique indebidamente la masa en coincidentes. Jensen se aplica a la inversa de un entero estrictamente positivo. La transformada no normalizada de la masa por celda vista como función de z es el producto de la transformada del indicador por la transformada conjugada de la ley. Dos factores N en el denominador se deben a Parseval y a la media. Se obtiene un peso total uno y cota por coordenada $N^{-2}\sum |P|^2\le1/M_j$, suficiente para la envolvente por el reordenamiento de los u. Las submedidas pueden variar libremente, incluso al tomar supremos por escala.

## Mejora de la constante

Si $M_{j-1}/M_j\le b<1$ para b positivo se puede usar
$$
       C_r(b)=\frac{(1-b)^{r-1}}{(1-b^{1-1/r})^r}.
$$
Poner $q=1-1/r,\rho=b^q,\lambda=M_{j-1}/M_j$ y $x_j=M_j^{-q}\int_0^{M_j}u$, con $x_0=0$. Entonces $M_j^{1/r}D_j\le x_j\le\lambda^q x_{j-1}+(1-\lambda)^q a_j$. Para $t=\lambda/\rho^{1/(r-1)}\le\rho<1$ escribir la última expresión como
$$
 t^q \rho^{1/r}x_{j-1}+(1-t)^q\left(\frac{1-\lambda}{1-t}\right)^q a_j .
$$
Hölder da $x_j^r\le \rho x_{j-1}^r+[(1-\lambda)/(1-t)]^{r-1}a_j^r$. El cociente crece en $\lambda$ hasta $(1-b)/(1-\rho)$. Sumar y absorber el desplazamiento. Con $b=1/2$ se gana un factor $2^{r-1}$. En el ejemplo de etapas y en §3 se admite $b=2^{-r}$. Para la envolvente abstracta esta cota es óptima por escalas en progresión geométrica con el mismo $a_j=1$ y u constante en cada intervalo, salvo el ajuste inicial necesario para que u sea decreciente. El ejemplo de la envolvente no implica optimalidad para medidas en grupos finitos.

## Aplicación

Cada intervalo observado da un resultado determinado por los dígitos elegidos, los dígitos fijos del traslado y sólo el acarreo entrante, de valor cero o uno. El desbordamiento de la última posición se pierde al reducir. La correlación entre varios acarreos únicamente disminuye la cota por producto. La suma de masas al cuadrado de las restricciones es al menos $1/s_j$. Las clases de suma entera que llegan al mismo residuo corresponden a cocientes entre cero y r−1, lo que da el factor r por Cauchy. El ejemplo obliga a que el soporte de las primeras j etapas satisfaga la cota de patrones indicada, que no se deduce de sólo tener n palabras distintas. Con esa premisa y cardinal conservado, $s_j^r\le M_j$ y Jensen tiene el sentido exigido. En §3 la primera posición está entre las observadas y la pérdida de acarreos puede bajarse de $2^{r^2}$ a $2^{r(r-1)}$.
