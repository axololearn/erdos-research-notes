# Recortar por el grado medio

30 de diciembre de 2026 UTC. [Antecedentes](frontera-dual.md), [notación de pesos y costes](union.md). El lema B.1 de [Van Diest](https://zenodo.org/records/25523606) permite recortar masa $r\le .15$ con una pérdida lineal en el número de aristas cuando el grado medio es al menos .16. Aquí se obtiene una curva de parámetros, una corrección por la varianza de los grados y una aplicación a ambos lados de cualquier corte. No se mejora directamente el resultado global de densidad de ese trabajo.

## 1. Una cota sin hipótesis sobre el grado máximo

Sea m el grado medio de una plantilla ponderada sin triángulos. Tomar $m\le M\le 1/2$ y
$$
      0<r<1/2,\qquad 0\le\theta\le1,\qquad
      Mr\le4(1-\theta)(M-r)(1-r),\qquad r\le M.                     \tag{1}
$$
Hay una selección de masa $1-r$ y coste a lo sumo
$$
 \frac{M(1-2r)}2-\min(r,(1-r)^2)J,\qquad
 J=(1/2-M)(M-m)+\theta\,\mathbb E(d-M)^2 .                        \tag{2}
$$
La esperanza usa los pesos de vértice y d es el grado. En particular con $M=m$ basta $m\ge4r(1-r)/(4-5r)$ para conseguir el coeficiente $1-2r$ aplicado al coste total. Se tiene $m\le1/2$ por Mantel, o bien sumando $d_i+d_j\le1$ sobre aristas y usando Cauchy. Para $m\ge.16$ sirve ya $r=.152$ por sustitución. La fracción crece con m. Con $m=.30$ sirve $r=.27$. La igualdad con el coeficiente lineal para $M=m$ sólo es posible en plantillas regulares, y en éstas se consigue por [unión §1](union.md).

Para cada vértice escribir S para la integral de los grados en su vecindad. Sea
$$
        F(d)=Md-(M-m)/2+(1-\theta)(d-M)^2 .
$$
Como $\mathbb E S=\mathbb E d^2$, se tiene $\mathbb E(S-F)=J$. Elegir un vértice con $S\ge F(d)+J$.

* Si $d\ge r$, retirar la proporción $r/d$ de su vecindad, independiente. El coste queda en $m/2-rS/d\le M(1-2r)/2-(r/d)J$ porque $(M-m)(1-r/d)\ge0$.
* Si $d<r$, quitar toda la vecindad y dejar una proporción $(1-r)/(1-d)$ en el resto. Antes del último escalado, la cota necesaria para S es
$$
 \frac m2-\frac{M(1-2r)}2\frac{(1-d)^2}{(1-r)^2}
 =Md-\frac{M-m}2+\frac{Mr}{1-r}(r-d)
       -\frac{M(1-2r)}{2(1-r)^2}(r-d)^2 .
$$
La parte lineal en $r-d$ es a lo sumo $(1-\theta)(M-d)^2$ por (1) y $(M-d)^2\ge4(M-r)(r-d)$. Queda el ahorro $J(1-r)^2/(1-d)^2$ o mayor. Esto prueba (2).

Para la igualdad con $M=m$ poner $\theta=0$. Si el mínimo es $M(1-2r)/2$, ningún vértice puede tener $S>F(d)$, luego todos tienen igualdad. La rama baja sería estricta por el último cuadrado. En la alta el sumando $(d-M)^2$ debe ser cero en todos los vértices.

## 2. Los dos lados de un corte

En un eventual contraejemplo al 128, para cualquier región H de masa $s>1/2$ poner $r=1-1/(2s)$, $t=s-1/2$, $A=e(H)$ y $B=e(\overline H)$. Escribir D para el grado medio del grafo entero y $m=2A/s^2$ para el de la región normalizada.

Para
$$
    0< r\le r_*:=\frac{34-\sqrt{276}}{110}=.15806138\ldots,
$$
se tiene
$$
        A>\frac1{50}\frac{s}{1-s},\qquad
        B>\frac{2s}{50}-tD+\frac ts A.                               \tag{3}
$$
En efecto, si fallara la primera se tendría $m\le M=.16(1-r)^2/(1-2r)\le1/2$. La condición (1) con $\theta=0$ equivale a $4-34r+55r^2\ge0$ en este tramo. La selección de (2) escalada por s tendría masa media y coste a lo sumo $s^2 M(1-2r)/2=.02$, contradicción. La segunda desigualdad resulta de tomar todo el complemento y proporción $t/s$ de H, con coste $B+(t/s)(D/2-A-B)+(t/s)^2 A$.

Por tanto las dos mejoras de Van Diest, apéndice B, para el lado pesado y el ligero se pueden usar en la primera rama hasta $t=r_*/(2(1-r_*))=.09386\ldots$, frente al cambio previo en $3/34$. No se atribuye al presente argumento la segunda desigualdad aislada. Además para todo $0<r<1/2$ la estimación conserva la ganancia obtenida hasta $r_*$: si $r>r_*$, aplicar la primera parte con $M=m$ y $r_*$ siempre que $m\ge4r_*(1-r_*)/(4-5r_*)$. Si m es menor, usar ese umbral como M en (2). En este segundo caso se contradice el fallo escalando lo obtenido por $(1-r)/(1-r_*)$. En el primero el resultado es
$$
            A>\frac{4s^2}{50}\frac{(1-r_*)^2}{1-2r_*}.
$$
