# Reducción a colisiones entre ventanas solapadas

30 de diciembre de 2026. Punto de partida de [Davis y Codex](https://itsdavis.com/solved-conjectures/results/erdos-1206-sidon-cubes/infinite/) y [Koch §3](https://doi.org/10.5281/zenodo.25694385). Una fase común con ventanas que se estrechan permite controlar la raíz aislada para conseguir cotas sublineales. Para la pregunta lineal se puede usar una fase distinta por intervalo mucho mayor y mantener una proporción fija.

Fijar $0<δ<3/4$. Para el 1206 es equivalente buscar una sucesión de raíces de densidad inferior positiva que evite solamente las colisiones $a^3+d^3=b^3+c^3$ con $a<b<c<d$ y $a≥d^δ$. En otras palabras, se puede trabajar con las ventanas solapadas $[X_j^δ,X_j^D]$ para $1<D<3/(4δ)$ fijo, $X_j=2^{D^j}$ y j grande, pidiendo evitar colisiones enteramente dentro de cada una. Es indispensable mantener **un mismo conjunto** en los solapamientos.

## Prueba

La dirección desde un conjunto de Sidon es inmediata. Partir, en sentido contrario, de B de densidad inferior positiva que evita las colisiones con $a≥d^δ$. Elegir $Dδ<ρ<γ<3/4$. Borrar de B los valores d de colisiones con $b<d^γ$, que cuestan en cada intervalo diádico $[X,2X)$ sólo $O(X^{4γ/3}(\log X)^2)=o(X)$ por [Koch (1)](https://doi.org/10.5281/zenodo.25694385). Seguir llamando B al conjunto resultante. Para cada j grande usar una fase independiente $θ_j$ uniforme en $[0,X_j^{-3ρ}]$. En cada raíz de B exigir
$$
                 \|θ_j n^3-1/2\|_{\mathbb R/\mathbb Z}<1/12
                 \quad\text{si}\quad X_j^γ≤ n<X_j^D.
$$
Ningún n soporta más de $M=2+\lceil\log(D/γ)/\log D\rceil$ pruebas, por la razón D de los logaritmos de los extremos sucesivos $X_j$. En una colisión con $X_j≤d<X_j^D$ que persista se tiene $b≥d^γ$, de modo que b,c,d deben pasar esta prueba juntos. Luego $θ_j a^3$ está a distancia menor que 1/4 de 1/2, imposible para $a<d^δ$ porque $θ_j a^3≤X_j^{3Dδ-3ρ}=o(1)$.

Queda verificar densidad simultánea para B arbitrario, que no tiene por qué estar distribuido en residuos. Tomar una función lisa periódica $0≤f≤1$ soportada en la ventana abierta alrededor de 1/2, de media fija μ positiva. En cada intervalo diádico $[Y,2Y)$ partir los n de B según las fases que les corresponden y sumar los productos de los valores de f sobre n. El número de partes está acotado. Cada n tiene esperanza de producto al menos $μ^M-o(1)$, por integración de cada período. En efecto $n^3 X_j^{-3ρ}$ crece al menos como una potencia positiva de Y en todo intervalo activo.

Para el segundo momento dentro de una parte poner $σ=3−3ρ/γ>0$. Las longitudes de los intervalos de las fases son $\gg Y^{-3+σ}$ por $X_j≤(2Y)^{1/γ}$. Fijar $0<τ<\min(1,σ)/10$. Descartar las parejas n,m con
$$
             |h n^3+k m^3|≤Y^{3-σ/2}
$$
para algún par de enteros no ambos nulos con módulos $≤Y^τ$. Son $O(Y^{1+2τ}(1+Y^{1-σ/2}))$ parejas como máximo, fijando n y los coeficientes y usando el espaciamiento de los cubos de m para $k≠0$. Los términos con $k=0$ no dan tales parejas. Para las restantes, truncar la serie de Fourier de f a ese corte con error uniforme $O(Y^{-τ})$. Las normas de suma absoluta están acotadas y toda frecuencia no constante en el producto de dos factores se promedia a coste $O(Y^{-σ/2})$ por integración. Independencia de las fases da covarianza $O(Y^{-τ})$ entre los productos. Así la varianza de la suma por parte es $O(Y^{2-τ})$.

Chebyshev y Borel–Cantelli a nivel $Y^{1-τ/4}$ dan, casi seguramente, al menos
$$
       μ^M |B\cap [Y,2Y)|-o(Y)
$$
supervivientes para todos los Y diádicos grandes. Sumar hasta la última potencia de dos inferior al corte preserva una densidad inferior positiva. Se suprime un segmento inicial para garantizar el argumento de las fases y se concluye.

Exigir independencia en todas las ventanas enunciadas es una hipótesis suficiente porque una colisión con $a≥d^δ$ está dentro de una de ellas. La implicación inversa desde el 1206 no requiere elegir fases.
