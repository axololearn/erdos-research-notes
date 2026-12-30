# Frecuencia por debajo del exponente siete octavos

30 de diciembre de 2026 UTC. [Comparación de tres alturas](ternas.md). Para $\beta\in[.867,7/8]$ escribir
$$
 C=\frac45\left(\frac78-\beta\right),\qquad
 D(\beta)=\frac34+C\left(\frac{85}2-\frac3\beta\right).
$$
La densidad superior ordinaria de $\{n:h(n)\ge\beta n\}$ no excede de $D(\beta)$. Lo mismo vale para $\{n:B(n)\le\exp((1-\beta)n)\}$. En particular, para $\beta=.87$ la cota es inferior a $0.90621$, y para $\beta=.8699$ es inferior a $0.90933$. En toda la franja es estrictamente menor que uno, como se ve por sustitución en $.867$ y monotonía.

La cota $6(1-\beta)$ de [Rusakiewicz Serna, teorema 2](https://github.com/jrusakie/erdos-317/blob/dc5d1d27f34388601fc03b17ea716f991309b342/317.tex) se demuestra allí para $\beta>7/8$. El paso por $7/8$ de esta nota necesita una terna y un término de borde en la suma de desigualdades. La nueva cota enlaza en ese extremo con la anterior. La existencia de ventanas donde falla la tasa $.8699$, debida a [Yuan](https://github.com/AOZHIER/erdos-317-part2/blob/v0.3.1-preprint/manuscript/Records_FiveRecord_Bounds_zh.md), por sí sola no da esta proporción de fallos.

## 1. Alturas recortadas

Marcar los enteros con $h(n)\ge\beta n$. El razonamiento vale también para $\beta$ en un entorno ligeramente mayor hacia abajo, donde puede dar una cota trivial.

Fijar $\epsilon>0$ pequeño y $\lambda=\beta/(1+\epsilon)$. Hasta el entero X empezar por la primera marca $s_1$ mayor que un umbral fijo grande. Tomar después de $s_i$ la primera marca $s_{i+1}$ de altura al menos $(1+\epsilon)h(s_i)$. Si la última elegida es $s_k$, poner $s_{k+1}=X$. Sea
$$
       y_i=\min\{h(s_i),\lambda s_{i+1}\},\qquad 1\le i\le k.
$$
Así $y_{i-1}\le\lambda s_i\le y_i$ y $y_k\le\lambda X$. Toda marca entre $s_i$ inclusivo y $s_{i+1}$ exclusivo es a lo sumo $y_i/\lambda$, y la marca final si la hay satisface la misma cota. En total se cuentan como máximo
$$
 \lambda^{-1}\sum_{i=1}^k(y_i-\lambda s_i)+O_\epsilon(1+k).
$$
Si no hay marcas tras el umbral se concluye directamente.

Los $h(s_i)$ crecen geométricamente y son comparables a $s_i$ en ambos sentidos. Por tanto $k=O_\epsilon(\log X)$, $\sum s_i=O_\epsilon(X)$ y cualquier suma de errores uniformes $o(s_i)$ es $o_\epsilon(X)$, por corte de la parte inicial. Además para umbral grande cada nuevo mínimo elegido es menor que la mitad del anterior.

## 2. Una suma telescópica

Con $s_i=y_i=0$ para $i\le0$ tenemos
$$
 3y_{i-1}+y_i\le 7s_i/2+o(s_i),\qquad
 33 y_{i-2}+14y_{i-1}+3y_i\le 3s_{i-1}+79s_i/2+o(s_i).
$$
En efecto aplicar (3) y (2) de ternas a las alturas **antes** del recorte y luego disminuirlas. Si $s_{i-2}\le s_i/2$ la segunda cota es inmediata por $h(s)\le s+o(s)$, como también los casos iniciales sin tres o dos marcas.

Escribir $v=\frac45(7/8-\lambda)$, $u=(1-50v)/4$, ambos no negativos en la franja elegida para $\epsilon$ pequeño. Por $4u+50v=1$ y $7u/2+85v/2=\lambda$, multiplicar las dos desigualdades por u y v da
$$
 \lambda s_i-y_{i-1}\ \ge\ U_i-U_{i-1}+o(s_i),
 \qquad U_i=(u+3v)y_i-33v y_{i-1}+3v s_i.
$$
En el último paso, $s_k\ge y_{k-1}/\lambda$ y $y_{k-1}\le y_k$. Como $-33+3/\lambda<0$, queda
$$
 U_k\ge (u-30v+3v/\lambda)y_k=(1-D(\lambda))y_k .
$$
Por suma telescópica la cantidad de marcas hasta X es a lo sumo
$$
 \lambda^{-1}(y_k-U_k)+o_\epsilon(X)\le D(\lambda)X+o_\epsilon(X).
$$
Hacer $X\to\infty$ y después $\epsilon\downarrow0$. Para la afirmación de B basta sustituir primero $\beta$ por $\beta-\delta$ usando $\log L_n=n+o(n)$ y luego enviar $\delta$ a cero.


## 3. Cerca del límite de la comparación

Con $b_0$ y $F,R$ de [ternas](ternas.md), sea $0<d<10^{-3}$. Para los enteros que cumplen $h(n)<(b_0+d)n$ hay cotas inferiores
$$
 \underline{\mathrm{dens}}\gg d^{1+\alpha},\qquad
 \underline{\mathrm{dens}}_{\log}\gg\frac d{\log(1/d)},\qquad
 \alpha=\frac{\log1.04}{\log9}<0.018.
$$
Se entiende por densidad logarítmica inferior el límite inferior de la suma de recíprocos hasta X dividida por $\log X$. Las constantes implícitas son absolutas. Las mismas cotas valen para $B(n)>\exp((1-b_0-d)n)$ al tomar primero $d/2$ y usar el teorema de los números primos.

Usar $\beta=b_0+d$, $\lambda=b_0+d/2$, $\eta=1+d/3$. Se verifica $\lambda\eta<\beta$. Por la fórmula de ternas §4, $R-F(R)\ge c d$ para una constante absoluta $c>0$, y en $[1,1.04]$ la derivada de F está entre 9 y 11. En efecto es $(11-1/\lambda)/r^2$. Para X suficientemente grande según d se tiene
$$
                  r_1\le R+cd/44,\qquad r_2\le R-cd/2
$$
si existen esas razones, absorbiendo el $o(1)$ uniforme del paso recurrente por $cd/4$. Desde $i=2$ se deduce $R-r_{i+1}\ge9(R-r_i)$ mientras existan las razones de ternas §3.

Como todas las razones son al menos uno, hay $k\le\log(1/d)/\log9+O(1)$ pasos tras la primera razón $r_0$. El producto es a lo sumo $2(1.04)^k$. Así en ternas se puede tomar $A=C_0 d^{-\alpha}$ con una constante absoluta suficientemente grande. Aplicando el resultado a $[X/A,X]$ encontramos al menos $(\eta-1)X/A-O(1)$ enteros del conjunto buscado. Aplicándolo a cada tramo $[A^j,A^{j+1})$ a partir de uno fijo, la suma de recíprocos en cada uno es al menos $\log\eta-O(A^{-j})$. La segunda cota se sigue por suma hasta el último tramo completo.

[Comprobaciones parciales en Lean](lean-ternas.md).
