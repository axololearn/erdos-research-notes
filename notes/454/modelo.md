# Una sucesión cribada con mínimo simétrico acotado

30 de diciembre de 2026 UTC. [Pregunta y antecedentes](frontera.md). Este es un obstáculo al método. La sucesión construida cuenta enteros que pueden ser compuestos. El problema para los primos queda abierto.

## 1. Enunciado

Poner $\operatorname{li}(x)=\int_2^x dt/\log t$ y $F=\operatorname{li}^{-1}$. Existe una sucesión estrictamente creciente de enteros positivos impares $a_n$ con las propiedades siguientes.

* $a_n=F(n)+O(\log n)$. Para n grande sus saltos están entre $(\log n)/20$ y $3\log n$.
* Para cada $\alpha<1/2$, finalmente ningún primo $p\le (\log n)^\alpha$ divide a $a_n$. En cada módulo fijo, los términos se equidistribuyen entre las clases reducidas, con error $O_q(\sqrt N\log N)$ en las cuentas hasta N.
* Si
$$
       H(n,i)=a_{n+i}+a_{n-i}-2a_n,\qquad
       H(n)=\min_{1\le i<n}H(n,i),
$$
entonces $\limsup H(n)=2$. Sin embargo hay $\gg\sqrt{N/\log N}$ índices n en $[N,2N]$ para los que simultáneamente
$$
       H(n)=2,\qquad
       H(n,i)\ge\frac13\log n\quad
        \left(1\le i\le\sqrt n\exp(-5\sqrt{\log n})\right).
$$

El error de tamaño en el primer apartado implica un error $O(1)$ en el recuento frente a li, pues $F'(t)=\log F(t)\sim\log t$. Usaremos además $F''(t)=\log F(t)/F(t)\sim1/t$. Ambos equivalentes resultan de $\operatorname{li}(x)\sim x/\log x$ por derivación del cociente límite.

## 2. Dos centros y sus prolongaciones

Para cada cuadrado grande $m=j^2$ reservar la zona $|n-m|\le \sqrt m/3$. Son disjuntas. Poner $L=\log m$ y
$$
 P=\prod_{p\le\sqrt L}p,\qquad
 R=\big\lfloor \sqrt m\,\exp(-4\sqrt L)\big\rfloor .
$$
Por el teorema de los números primos $P\le \exp(2\sqrt L)$ para m grande. Elegir un entero impar A en $[F(m),F(m)+P)$ congruente con dos módulo cada primo impar del producto. Existe por el teorema chino. Tomar el primer índice c a partir de m tal que $F(c)-A\ge .4 L$. Entonces $c-m=O(P+1)$ y
$$
        D=F(c)-A\in[.4L,1.42L].
$$
Esto usa que los saltos de F son $(1+o(1))L$ en la zona.

Por aproximación de Dirichlet aplicada a $RF'(c)/P$ con límite $100P$, hay $s\in[R,100PR]$, múltiplo entero de R, y B múltiplo entero de P, con
$$
                         |sF'(c)-B|\le .01.
$$
Elegir r la primera potencia de dos con $4r\ge .55D$. Entonces $4r<1.10D$. Se reservan las posiciones siguientes como marcas y en ellas se definen directamente los valores

$$
 \begin{array}{c|l}
 z&a_z\\ \hline
 c&A\\
 c+s&A+B\\
 c-ts&A-tB+4t-2\\
 c+(1+t)s&A+(1+t)B+4t-2
 \end{array}
$$
donde t recorre $1,2,4,\dots,r$ en las dos últimas filas. Todas las posiciones hasta $c\pm(2r+2)s$ están dentro de la zona pues $Ls=o(\sqrt m)$. Las marcas distan entre sí al menos R en esa zona.

Todas sus etiquetas son impares. Módulo cualquier primo impar del producto valen dos en los centros y $4t$ en las otras posiciones, potencias de dos en ambos casos. Para $d_z=F(z)-a_z$ se tiene

$$
 d_c=D,\qquad d_{c+s}=D+O(1),\qquad
 |d_z-(D-4t+2)|\le .01(1+t)+o(1)
$$
en las otras filas. Esto sigue del desarrollo lineal con resto $O((Ls)^2/m)=o(1)$. Como $t\le r<.275D$, para m grande se cumple
$$
 - .16 L\le d_z\le1.43 L
 \quad\text{siempre},\qquad
 d_z\le .46 D \quad\text{si }t=r.                       \tag{1}
$$

## 3. Llenado de los demás lugares

Cada posición grande n sin marca recibe un objetivo $T_n=F(n)$, salvo si es la predecesora inmediata de una marca z con $d_z>.9L$. En esa excepción poner
$$
                       T_{z-1}=F(z-1)-(d_z-.9L).
$$
No hay dos excepciones consecutivas ni una excepción es marca. Se elige un entero $a_n=T_n+o(\log n)$ sujeto a dos condiciones adicionales como sigue.

En la banda $2^h\le n<2^{h+1}$ escribir $J=h\log 2$, $Y=\sqrt J/\log J$. Sea b el mayor factorial no superior a $\log J$. A cada n en la banda, incluidas provisionalmente las marcas, asignar una clase reducida módulo b recorriendo cíclicamente todas en cualquier orden fijo. Para una posición sin marca elegir el entero en esa clase evitando todos los divisores primos hasta Y.

En efecto, en la progresión de paso b cada primo $p\le Y$ que no divide b prohíbe una clase de índices módulo p y los restantes primos no prohíben nada. Todas las clases se trasladan simultáneamente a cero por el teorema chino. Por la [cota de Iwaniec](https://doi.org/10.1515/dema-1978-0121) para la función de Jacobsthal, con k primos se puede evitar la unión en cualquier intervalo de $O(k^2\log^2(2k))$ índices con constante suficientemente grande. Para $k\le\pi(Y)$ esto cuesta $O(bY^2)=o(J)$ en el valor de $a_n$. Así se logra el objetivo y se asegura la condición sobre divisores para cada $\alpha<1/2$. Las marcas ya la cumplen directamente. Los lugares iniciales que queden sin definir se pueden llenar con los primeros impares, pues $F(n)/n\to\infty$.

Todo módulo fijo q divide finalmente a b y todas sus clases reducidas tienen el mismo número de elevaciones reducidas módulo b. El error en una banda parcial es pues $O(b)$ antes de reemplazar las marcas. La suma de estos errores hasta N es $O_q(\log N\log\log N)$. Sólo hay $O(\sqrt N\log\log N)$ marcas, por su número por cuadrado y la separación entre zonas.

Comprobemos los saltos. Fuera de las marcas y de las posiciones retocadas son asintóticos a $\log n$. El paso desde una posición ordinaria hasta la retocada $z-1$ pierde a lo sumo $.53 L+o(L)$, y el paso siguiente mide $.1 L+o(L)$. Si el predecesor no se retocó, el paso hasta la marca mide $L-d_z+o(L)$ con $d_z\le.9L$. El paso desde una marca mide $L+d_z+o(L)$. Junto con (1) se obtienen el orden estricto y las cotas anunciadas.

## 4. El mínimo real

En los centros $c,c+s$ usar el salto s. Las otras dos posiciones involucradas fuera del par de centros tienen $4t-2=2$ para $t=1$, así que se alcanza $H(n,s)=2$ en cada uno. Para una marca con $t<r$ en las otras dos filas usar el salto $ts$ hacia su centro y hacia la marca de parámetro $2t$. Las cancelaciones son exactas porque
$$
                      (8t-2)-2(4t-2)=2.
$$
En una marca terminal $t=r$ usar el mismo salto hacia su centro y hacia la posición ordinaria de parámetro $2r$. El aporte de F a la diferencia es $o(1)$ por la longitud de la zona usada, el del centro es $-D+O(1)$ y el de la posición ordinaria es $o(L)$. La resta de dos veces la corrección de la propia marca sólo puede compensar con $.92D$ por (1). Por tanto la diferencia es negativa.

Para una posición retocada $n=z-1$ usar el salto uno. La diferencia es
$$
                      -d_z+2(d_z-.9L)+o(L)<0.
$$
La posición $z-2$ es ordinaria por separación. Para cualquier otra posición grande n no marcada usar como extremo un centro c con $|n-c|=O(\sqrt n)$, que existe por el espaciado entre cuadrados. El resto de F es $O(1)$ en esa diferencia. El centro aporta a lo sumo $-(.4+o(1))\log n$. El otro extremo, aun si es marca, no aporta más de $(.16+o(1))\log n$.
Así $H(n)\le2$ finalmente y sólo los centros y marcas no terminales pueden dar máximos positivos.

En toda marca no terminal $t\le r/2$ se tiene
$$
                     d_z\ge(.44+o(1))D\ge .175L.
$$
Los centros también cumplen esta última cota. Para los i del enunciado ambos vecinos están dentro de la zona y no son otras marcas ni predecesores de otras marcas porque $i+1<R$. La única posible corrección es la propia en $z-1$ si $i=1$. Resulta entonces en todo ese tramo
$$
            H(z,i)\ge 2d_z-(d_z-.9L)_++o(L)
                       \ge \tfrac13\log z.
$$

## 5. Cuántos índices alcanzan dos

Tomar x en $[1.1N,1.9N]$ con $F'(x)$ irracional. Se alcanza un mínimo único de $a_j-F'(x)j$ por el crecimiento superlineal y la integridad. Su índice n verifica
$$
                           |n-x|\ll\sqrt{N\log N}.
$$
En efecto, en $[N/2,3N]$ la diferencia $F(j)-F(x)-F'(x)(j-x)$ es $\gg(j-x)^2/N$. Fuera del intervalo hasta $3N$ es al menos de orden N por convexidad y la misma cuenta en el borde izquierdo. A partir de $3N$ además crece con derivada acotada inferiormente por una constante positiva, ya que $F'(3N)-F'(x)=\int_x^{3N}F''(u)\,du$. Así los errores $O(\log (2j))$ se absorben al comparar con el entero más próximo a x. Eligiendo x por separado en intervalos distantes más de dos veces la cota de localización, salen $\gg\sqrt{N/\log N}$ índices diferentes en $[N,2N]$. Para cada uno $H(n)>0$ al sumar las dos desigualdades estrictas de soporte. Por paridad y §4 vale exactamente dos.
