# Afinar el resto del techo móvil

29 de diciembre de 2026 UTC. Esta nota desarrolla la sugerencia del [dictamen 8](../review-1159-8.md). Es una modificación de [móvil](movil.md), cuyos símbolos y números de ecuaciones se conservan. Sólo se usa la estructura de incidencias del plano.

## Enunciado

Fijar $\beta>1$. Para todo plano proyectivo de orden q suficientemente grande hay S de tamaño $q(x-y)+O_\beta(q)$ tal que, en cada recta L,
$$
   1\le |S\cap L|\le
   \left\lceil \mathrm e x-(\mathrm e+1/2)y+\beta y/z\right\rceil,
   \qquad x=\log q,\quad y=\log x,\quad z=\log y.
$$
En particular para el mínimo tope universal, sin condición sobre el tamaño, el límite superior del resto dividido por $y/z$ es a lo sumo uno. Esto no da una cota inferior para el mínimo.

## Umbrales y control de las capas

Elegir $\mathrm e<\rho<4$, $H>1$ y $\tau$ tales que $H\log\rho<\tau<\beta$. Poner
$$
 c=(\tau-H\log\rho)/2,\qquad
 0<\epsilon<\min(1,H-1),\qquad s=\lceil 3/\epsilon\rceil.
$$
En (2) de móvil usar k del enunciado, $h=\lceil H y/z\rceil$, $d=\lceil12z/c\rceil$ y
$k_i=k-d-64s-m+i$. Las s etapas de empaquetamiento necesitarán 64 plazas cada una. Conservar $m=\lceil2y\rceil$ y $\mu=x-3y+30$. En (5) usar $\Phi_i\le qx\exp(-\tau y/z)$, lo cual garantiza
$$
 |\mathcal J_i|\le \rho^h \Phi_i\le qx\exp(-c y/z)\le qx/y^{12}.
$$
Las constantes implícitas pueden depender de los parámetros fijos.

En (3) se mantiene $v\Pr(J=k_0)\ll q\exp((5-2\mathrm e)y-\beta y/z+d)=o(q)$, por lo que se conserva (4). En los momentos usar bases $\mathrm e$ y $\rho$. Para dividir los tres rangos reemplazar $20y$ por $Cy$ con $C(\log\rho-1)>1+2(\rho-\mathrm e)$. En el rango bajo se gana $C(\log\rho-1)y-(\rho-\mathrm e)i>y/2$ y en el intermedio sigue habiendo $O(y)$ sumandos a los que se aplica (3). Así
$$
     \mathbb E\Phi_i\ll qxy\exp(-\beta y/z+d).
$$
La suma de probabilidades de falla del nuevo (5) es $O(y^2\exp(- (\beta-\tau)y/z+d))=o(1)$.

Para cada entero $r>h$ se tiene
$$
                   \frac{6^{r+1}}{r!}\le x^{-1-\epsilon}\rho^{-r}.
                   \tag{A}
$$
En efecto $6(6\rho)^h/h!=x^{-H+o(1)}$ y el cociente decrece a partir de h. Aplicando (A) a (6) en lugar de (7) el número esperado de puntos borrados es $O(qx^{-\epsilon})$. El coste de vacías reabiertas queda en $O((M_i+q)x^{-\epsilon})$, por la misma suma de incidencias de (8). El error de coeficiente cabe en $O(y^{-9})$, y el aditivo es $O(qx^{-\epsilon})$. La pérdida esperada de tamaño admite Markov y unión al umbral $q/y$ pues $y^2 x^{-\epsilon}=o(1)$. Iterar (8) como en móvil da (9) con el nuevo tope de potencial. En particular se dispone de $M_m\le qK/16$ y $|U_m|=q(x-y)+O(q)$.

## Refinar el cobro de vacías reabiertas

En cada etapa de [móvil, §4](movil.md#4-dos-empaquetamientos-con-plazas-reservadas), mantener su notación. El potencial se multiplica a lo sumo por $4\exp(6(\rho-1))$ en cada realización que se elige abajo. Como s es fijo,
$$
     \Phi\ll qx\exp(-\tau y/z),\qquad |\mathcal J|\le qx\exp(-c y/z)
$$
en todas las etapas, absorbiendo las constantes al pasar de $2c$ a c. Suponer $M\le qK/16$, con lo que $M+|\mathcal J|\le qK/8$. Aplicar el [empaquetamiento](empaquetamiento.md) con el mismo control (10).

En cada L con margen $r=a+64-n_L$ sobrepasado retirar **todos** los puntos de $W\cap L$. Necesariamente $r>h$ por las plazas de control. Para cada $P\in L$ eligiendo r puntos adicionales, la cota conjunta del empaquetamiento da
$$
 \Pr(P\in W,\ |W\cap L|>r)\le
       \binom{\Delta-1}{r}(6/\Delta)^{r+1}
       \le \Delta^{-1}x^{-1-\epsilon}\rho^{-r},
$$
pues $r+1\le k+1\le\lceil 4x\rceil$. Sea $b_P$ el número de rectas de $\mathcal H$ por P. Sumando primero en cada L se paga $\sum_{P\in L} b_P\le M+q$. Así la esperanza de vacías reabiertas es a lo sumo
$$
   (M+q)\Delta^{-1} x^{-1-\epsilon}\rho^{-64}\Phi
       \ll (M+q)x^{-\epsilon}.
$$
La estimación evita el factor K de la cota por peor punto. La nueva selección sigue respetando el tope y la cota esperada del potencial, pues borrar sólo disminuye las cargas.

Elegir por Markov una realización dentro del factor cuatro en las tres estimaciones de móvil, con este nuevo pago añadido a (10) para las vacías. Así se añaden a lo sumo $28q$ puntos y el nuevo número de vacías satisface
$$
    M'\le C_1 x^{-\epsilon} M+C_1 q\exp(-c y/z).
$$
Se usó $K>x/200$ y $x^{-\epsilon}\le\exp(-c y/z)$ para q grande. El lado derecho es $o(qK)$ uniformemente en el rango permitido para M, lo que conserva la hipótesis inicial. Tras s aplicaciones resulta
$$
   M\ll q x^{1-s\epsilon}+q\exp(-c y/z)
         \le q\exp(-c y/(2z))
$$
para q grande, absorbiendo también la constante implícita en la última cota.

Se tiene entonces el análogo de (11), con ese nuevo límite de M. En (12) el exponente satisface
$(\rho M/\Delta)^{d-1}\le\exp((-6+o(1))y)$, suficiente para que la suma por variable sea $o(x^{-2})$. El mismo lema local concluye la selección. Las s etapas y la reparación final añaden $O_\beta(q)$ puntos. $\square$
