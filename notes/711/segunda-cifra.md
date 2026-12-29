# Cuándo es óptima la fracción 3/8 para dos cifras

29 de diciembre de 2026 UTC. Complemento de [cuadrados de primos](cuadrados-primos.md) y [árbol de dígitos](arbol-digitos.md). Las afirmaciones son para la ocupación media o máxima de todo el módulo, sin una selección previa de los pasos.

## Dos condiciones alternativas

Sea p primo impar. Toda función f de $\mathbb Z/p^2\mathbb Z$ en sí mismo cuya reducción módulo p depende sólo de la entrada módulo p se escribe
$$
        f(a+pb)=g(a)+p h_a(b)\pmod{p^2},\qquad 0\le a,b<p,
$$
con g y los $h_a$ arbitrarios sobre el cuerpo primo. Se usan representantes de cero a $p-1$ y las pendientes se escriben $t=s+pv$ de la misma manera. Definir
$$
 m_{a,s}=|\{a':g(a')+s a'=g(a)+s a\}|,\qquad
 r_{a,s}=\frac{|\{h_a(b)+s b:b\in\mathbf F_p\}|}{p},
$$
con las igualdades e imágenes en $\mathbf F_p$. Poner
$$
 E=\frac1{p^2}\sum_{a,s}\mathbf1_{m_{a,s}\ge3},
 \qquad D=\frac1{p^2}\sum_{a,s}(1/2-r_{a,s})_+ .
$$
Entonces
$$
 \boxed{\quad\frac{1}{p^2}\sum_{t\bmod p^2}
                \frac{|\{f(u)+tu:u\bmod p^2\}|}{p^2}
       \ \ge\ \frac38+\frac1{8p}-\min(E/2,D).\quad}                     \tag{1}
$$
En particular basta que **una** de las dos capas tenga una regla cuadrática de coeficiente principal no nulo, incluso con coeficientes altos distintos para cada a. Más generalmente, basta $E=o(1)$ o $D=o(1)$ para que la fracción $3/8+o(1)$ de [dos cifras, §1](cuadrados-primos.md#1-dos-cifras) sea óptima en el término principal, tanto para el promedio como para el máximo sobre t. La prueba no exige que sean pequeñas ambas pérdidas.

## Prueba

Agrupar los a para cada s por el valor bajo $z=g(a)+s a\bmod p$. Sea G un grupo no vacío de tamaño m y escribir $r_a=r_{a,s}$. La imagen alta para a tiene densidad $r_a$ y se traslada por $va$ más un término de acarreo que depende sólo de a,s,z. Sea U la densidad de la unión de esas imágenes altas, promediada en v. Para dos a distintos la diferencia de los desplazamientos es uniforme. Luego para cualquier par distinto $a,a'\in G$ se tiene
$$
             U\ge r_a+r_{a'}-r_a r_{a'} ,
$$
con igualdad si $m=2$. En un grupo unitario $U=r_a$. El lado izquierdo de (1) es $p^{-2}\sum_s\sum_G U$, pues cada z contribuye $pU$ valores en promedio.

Para la primera cota poner $F(r)=r-r^2/2$. En un grupo de dos se tiene $U\ge F(r_a)+F(r_{a'})$ por $(r_a-r_{a'})^2\ge0$, y en uno unitario $U\ge F(r_a)$. En un grupo mayor podemos perder a lo sumo $m/2$ respecto de $\sum F(r_a)$. Para $0<r\le1$,
$$
       F(r)-\frac58+\frac1{8r}
                      =\frac{(1-r)(2r-1)^2}{8r}\ge0.
$$
Para a fijo el promedio en s de $1/r_{a,s}$ es a lo sumo $2-1/p$. En efecto, por Cauchy $1/r_{a,s}$ no supera la suma de cuadrados de las multiplicidades de la imagen alta dividida por p. Al sumar en s, cada par ordenado de b distintos se cuenta una vez y cada par idéntico p veces. Promediar la desigualdad de F da (1) con pérdida $E/2$.

Para la otra cota, si $m\ge2$ la unión de cualesquiera dos imágenes altas garantiza
$$
             U\ge 3/4-\sum_{a\in G}(1/2-r_a)_+ .
$$
Basta la monotonía y el cambio a lo sumo uno por unidad de cada argumento en $u+v-uv$. Si $m=1$ la misma afirmación vale con $1/2$ en vez de $3/4$. Los dos casos implican
$$
             U\ge \frac{m(5-m)}8-\sum_{a\in G}(1/2-r_a)_+ ,
$$
pues el máximo entero de $m(5-m)$ es seis. Como $\sum_G m=p$ y $\sum_s\sum_G m^2=2p^2-p$ por la misma cuenta de pares, se obtiene (1) con pérdida D.

## Límite del argumento

La media $2-1/p$ de las multiplicidades bajas vistas por entrada y el límite $2-1/p$ para el promedio de inversas de las densidades altas no bastan solos para concluir $3/8-o(1)$ sin hipótesis. En una distribución abstracta que ignora los errores de redondeo, dar la mitad de la masa de entradas a grupos bajos unitarios con densidad alta $1/3$ y la otra mitad a grupos de tres con densidad alta uno. Las dos medias valen dos. Cada tipo aporta una unión promedio de $1/3$ por entrada. No se afirma que estos números provengan de funciones reales. La dependencia entre las direcciones de las distintas proyecciones es una restricción adicional.
