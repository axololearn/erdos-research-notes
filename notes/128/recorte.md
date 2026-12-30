# Pagar primero la parte de grado bajo

30 de diciembre de 2026 UTC. Mismas [fuentes](frontera-dual.md) y [notación](media.md). Se mejora el paso de [media §2](media.md) hasta **r=.16**, incluido el precio que queda para valores superiores de r. La selección no usa la misma fracción de toda una vecindad. Se reserva primero la parte cuyos grados están por debajo del tamaño requerido y se controla la presencia simultánea de esos puntos en varias vecindades.

## 1. Enunciado

En una plantilla ponderada sin triángulos de masa uno, con grado medio $m\le M\le.5$, suponer
$$
 .158\le r\le.16,\qquad M\ge .16\frac{(1-r)^2}{1-2r}.
$$
Hay una submasa $1-r$ de coste a lo sumo $M(1-2r)/2$. Para el 128 se puede sustituir $r_*$ por .16 en la conclusión completa de [media §2](media.md). Esto da $t_*=2/21$ en vez de $3/34$ en el apéndice B de Van Diest. En efecto, la prueba de ese apartado usa precisamente los casos M igual al umbral y M igual al grado medio una vez que éste excede el umbral. El intervalo $r<.158$ ya estaba cubierto para esa aplicación.

Suponer en adelante que no hay la submasa afirmada. Poner
$$
  a=M-r,\qquad K=Mr/(1-r),\qquad q= M(1-2r)/(2(1-r)^2).
$$
Se tiene $a>0$ y $q\ge.08$. Por [media §1](media.md) podemos suponer $K>4a$, de modo que $M<4r(1-r)/(4-5r)\le.168$, $a<.01$. Además
$$
 K/a\le5.25 .
$$
En efecto el cociente disminuye con M. En el umbral vale $r(1-r)/(1-8.25r+13.5r^2)$, creciente en el intervalo y con valor 5.25 en el extremo derecho.

## 2. Los dos pagos

Denotar por d el grado de cada punto y por S la suma ponderada de los grados de sus vecinos. Poner
$$
    P=Md-(M-m)/2-S .
$$
Por simetría,
$$
          \int [P+(d-M)^2]=-(.5-M)(M-m).                             \tag{1}
$$
Dividir los puntos entre bajos L, con $d<r$, y altos H, los demás.

En un punto bajo poner $z=(M-d)/a>1$. La elección de quitar la vecindad entera y recortar proporcionalmente el resto, como en media §1, da
$$
 \frac{P+(d-M)^2}{a^2}
   > -\phi(z),\qquad
 \phi(z)=(K/a)(z-1)-z^2-q(z-1)^2.                                  \tag{2}
$$

En un punto alto sea $\ell$ la masa de vecinos bajos y $y=(d-M)/a\ge-1$. Quitar masa r de la vecindad, conservando primero los bajos. Los vecinos que se conservan tienen masa $d-r$, de la que $\min(d-r,\ell)$ es baja. Si sobran sitios se eligen los restantes entre los de menor grado de los altos presentes. Afirmo
$$
               P\ge a\min(d-r,\ell).                               \tag{3}
$$
Si todos los conservados son bajos, su suma de grados es a lo sumo $M(d-r)-a(d-r)$. Si se necesita conservar también altos, cada alto conservado tiene grado como máximo M. En efecto los retirados se eligen entre los r de mayor grado, en masa, y por el fallo su suma de grados es menor que $Mr-(M-m)/2$. Por tanto, en las dos ramas se tiene $S<Md-(M-m)/2-a\min(d-r,\ell)$, lo que da (3), incluso estrictamente.

Para $v\ge0$ resulta
$$
   \frac{P+(d-M)^2}{a^2}
   \ge 2vy-v^2+\min(v+.75,\ell/a).                               \tag{4}
$$
En efecto $y^2-2vy+v^2+1+y\ge v+.75$ por el cuadrado $(y-v+.5)^2$.

## 3. Compatibilidad de las dos clases

Sea x la masa de L. Si es cero, (1) contradice (3) estricta. En caso contrario escribir z ahora para la media de z en L. Por concavidad de $\phi$, (1) a (3) exigen $\phi(z)>0$. En particular
$$
  z<3.7,\qquad \phi(z)\le5.25(z-1)-z^2-.08(z-1)^2<2 .
$$
El grado medio en L supera .1421, pues $z^2<(K/a)(z-1)$ implica
$$
        M-az>M\left(1-\frac{r}{1-r}(1-1/3.7)\right)>.1421 .
$$
Aquí $M\ge.16(1-.158)^2/(1-2\cdot.158)>.1658$. Por Mantel dentro de L,
$$
                \int_H\ell\ge x(M-az)-x^2/2 .                     \tag{5}
$$
Además $\int_H y=xz-(M-m)/a$.

Si $x<.012$, usar (4) con $v=0$. Como $a<.01$ y $\ell\le x$, el mínimo es al menos $60\ell$. Por (5) se gana más de $60x(.1421-.006)>2x$, contradiciendo (1) y (2).

Si $x\ge.012$, poner $v=.405$. Entonces $a(v+.75)<.012$ y el mínimo de (4) es al menos $(v+.75)\ell/x$. Al integrar y aplicar (5), (1) y (2) se obtiene
$$
 x\phi(z)>
 2vxz-v^2(1-x)+(v+.75)(M-az-x/2)+
      \frac{M-m}{a^2}(.5-M-2va).
$$
El último término es no negativo. El término independiente de x es mayor que $1.155\cdot.1421-.405^2>0$. El coeficiente de x excede $\phi(z)$, ya que para todo z real
$$
 2vz+v^2-(v+.75)/2-[5.25(z-1)-z^2-.08(z-1)^2]>0
$$
por discriminante negativo. Esto da la contradicción.
