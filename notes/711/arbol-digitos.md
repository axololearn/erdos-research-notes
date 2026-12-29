# Todas las potencias de los primos en la construcción de múltiplos

**Corrección de prioridad.** El [trabajo previo de Montero Canete](frontera.md) ya anuncia una cota más fuerte. La comparación inicial con Chen y Korsky no establece novedad.

29 de diciembre de 2026 UTC. Extensión de [dos cifras](cuadrados-primos.md), sobre el argumento de [Chen y Korsky, §5](https://arxiv.org/pdf/2607.26450v2#page=6). Como antecedente de la aleatorización por niveles véase [Caruso, §1, en particular el modelo de funciones aleatorias](https://xavier.caruso.ovh/papers/publis/kakeya.pdf#page=9). Aquí las entradas de una misma rama comparten una traslación de los cuadrados y el árbol tiene a lo sumo dos descendientes por nodo compatible. Se estudia el criterio que da la **esperanza** de ocupación. No se afirma que sea óptimo entre funciones arbitrarias ni entre realizaciones concretas del propio modelo.

## Resultado

Sean P(n) y F(n) como en [dos cifras](cuadrados-primos.md). Para $r$ máximo con $p_1\cdots p_r\le n/8$, producto inicial de primos impares, poner $x=p_r$. Sean
$$
 b_0=1,\qquad b_{j+1}=b_j-b_j^2/2,\qquad
 \theta_j=\log_2(b_{j-1}/b_j)\quad (j\ge1).
$$
En particular $\theta_1=1$, $\theta_2=\log_2(4/3)$ y $\theta_3=\log_2(16/13)$. Definir, con p siempre primo impar,
$$
 B(x)=r+\sum_{j\ge2}\sum_p
             \left(\theta_j-\frac{\log p}{\log x}\right)_+,
 \qquad z_+=\max(z,0).
$$
Esta suma es finita puesto que $1/b_{j+1}-1/b_j=1/(2-b_j)\ge1/2$ y por tanto $\theta_j=O(1/j)$. Para todo n suficientemente grande se tiene
$$
                 F(n)\ge P(n)\gg
                  \frac{n\,2^{B(x)/2}}{\sqrt{\log n\,\log x}}.          \tag{1}
$$
La constante implícita es absoluta. Truncar la suma en cualquier nivel $a\ge1$ conserva la cota como es inmediato por positividad. Además, con esa truncación la nueva expresión sigue siendo óptima salvo constante en el criterio de la sección 2 restringido a exponentes a lo sumo a.

Cada j fijo al menos dos aporta a B exactamente
$$
 \frac1{\log x}\int_2^{x^{\theta_j}}\frac{\pi_*(u)}u\,du
       \sim\frac{x^{\theta_j}}{\theta_j(\log x)^2},
$$
donde $\pi_*$ cuenta primos impares. Esto se ve sumando $\log(x^{\theta_j}/p)$ y usando el teorema de los números primos. Así se recupera la mejora de dos cifras y se obtiene un factor que supera cualquier potencia de $\log n$ al pasar de cada nivel fijo al siguiente, **conservando las sumas previas exactas**. La [observación sobre tres cifras](../review-711-44.md#variante-con-tres-cifras) daba una primera mejora por cubos de primos.

## 1. Proceso aleatorio y extremos de la ventana

Para cada potencia $p^a$ que divide exactamente al módulo auxiliar impar Q tomar una función
$$
 f_p\left(\sum_{i=0}^{a-1}p^i u_i\right)=
         \sum_{i=0}^{a-1}p^i(u_i^2+C_{u_0,\ldots,u_{i-1}})\pmod {p^a},
          \qquad 0\le u_i<p .
$$
Los $C_v$ son independientes uniformes en $\{0,\ldots,p-1\}$ para todos los prefijos v, incluido el vacío, e independientes entre primos. Definir f componente a componente usando el teorema chino de los restos.

Fijar dos enteros t e y. Para que $f_p(u)+tu\equiv y\bmod p^a$, avanzar cifra por cifra desde la de menor peso. En un prefijo de longitud i que ya satisface las i cifras bajas, la siguiente ecuación es
$$
                u_i^2+t u_i+C_{u_0,\ldots,u_{i-1}}\equiv c\pmod p
$$
con c determinado por y y las elecciones anteriores, incluidos los acarreos de los cuadrados y de la multiplicación por t. El número de hijos que cumplen tiene probabilidades $(p-1)/(2p),1/p,(p-1)/(2p)$ para cero, uno y dos hijos respectivamente. Condicionada la elección en este nodo, las opciones de prolongar en los distintos hijos dependen de variables disjuntas. La probabilidad de una prolongación a j niveles, independiente del acarreo y de t, satisface por inducción
$$
       d_0(p)=1,\qquad
       d_{j+1}(p)=d_j(p)-\frac{p-1}{2p}d_j(p)^2 .
$$
En efecto dos hijos dan probabilidad $2d_j-d_j^2$, uno da $d_j$ y ninguno da cero.

Escribir $\delta(Q)=\prod_{p^a\parallel Q}d_a(p)$. La probabilidad de que un residuo fijo y esté en la imagen módulo Q para el índice t es $\delta(Q)$. En particular la media del tamaño de la imagen es $Q\delta(Q)$ para cada t.

Con $Q\le n/8$ y $K=\lfloor1/(4\sqrt{\delta(Q)\log n})\rfloor$, suponer $K/\log n\to\infty$ y $K=n^{o(1)}$, condiciones que se verifican abajo para los módulos usados. Tomar D y la banda de primos en $[v,v+D)$ como en [dos cifras, §3](cuadrados-primos.md#3-ventana-completa), de modo que $D=\lfloor n/(4K)\rfloor$. Para cada primo q de esa banda usar como inicio el representante de $f(q\bmod Q)$ en $[0,Q)$. Para cualquier realización los $Kv$ enteros desde cero contienen exactamente K términos por fila, pues $Q+KD\le3n/8<v$. Para cada t hay a lo sumo $2+tD/Q$ puntos por residuo de la imagen en la capa. **Tomando esperanza** y sumando, la unión esperada tiene tamaño a lo sumo
$$
          \delta(Q)\left(2KQ+K(K-1)D/2\right)
               \le 3\delta(Q) K^2 D< D/(2\log n).
$$
Alguna realización tiene menos posiciones que primos elegidos. El teorema chino de los restos aplicado ahora a esos primos da $P(n)>Kv$. No se exigió hallar una realización eficaz para todos los índices por separado.

## 2. Optimización del producto

Para módulos impares,
$$
               \max_{Q\le n/8}\frac1{\delta(Q)}
                          \asymp \frac{2^{B(x)}}{\log x}.               \tag{2}
$$
Con exponentes acotados por a se reemplaza B por su truncación correspondiente. La prueba es uniforme en a. Se permiten también todos los exponentes sin cota. En lo que sigue, cuando se imponga truncación se omiten todos los índices mayores que a.

### Coste por primo

El mapa $u\mapsto u-u^2$ es creciente en $[0,1/2]$. Las sucesiones $u_j=(1-1/p)d_j(p)/2$ y $v_j=b_j/2$ lo iteran con $u_0\le v_0$, y el cociente $u_j/v_j$ no decrece. Como $u_1/v_1=1-p^{-2}$, para todo $j\ge1$ se tiene
$$
           1+1/p\le d_j(p)/b_j\le(1-1/p)^{-1}.                         \tag{3}
$$
Así el beneficio de la primera copia de p en logaritmo de base dos es $1-\log_2(1+1/p)$, y el de cada copia posterior j no supera $\theta_j$ por la monotonía del cociente.

Usaremos $\prod_{p\le x}(1-1/p)^{-1}\asymp\prod_{p\le x}(1+1/p)\asymp\log x$. La comparabilidad de los productos se sigue de $\sum 1/p^2<\infty$. El primero domina la suma de recíprocos de impares hasta x. Para acotarlo por arriba, reemplazar $1/p$ por $p^{-1-1/\log x}$. El coste en el logaritmo es $O(\sum_{p\le x}(\log p)/(p\log x))=O(1)$ por suma parcial y el teorema de los números primos. El producto modificado está acotado por $\sum_{m\ge1}m^{-1-1/\log x}=O(\log x)$.

### Cota superior

A cada copia j de p restar el precio $\log p/\log x$. Los precios de un módulo admisible suman a lo sumo $\log(n/8)/\log x$. Añadir a esta cantidad todos los excedentes positivos de los beneficios sobre los precios. Para las copias desde la segunda el coste adicional es a lo sumo $B(x)-r$. Para las primeras, los primos mayores que x aportan cero. Al sumar hasta x se obtiene a lo sumo
$$
      r-\frac{\log(p_1\cdots p_r)}{\log x}
                         -\log_2\log x+O(1).
$$
En efecto para $p\le\sqrt x$ se resta efectivamente $\log_2(1+1/p)$ porque $1-\log p/\log x\ge1/2>\log_2(4/3)$. El producto sobre esos p es comparable a $\log x$. Para los demás se puede omitir la corrección. Como $\log(n/8)-\log(p_1\cdots p_r)<\log p_{r+1}=O(\log x)$ resulta la parte superior de (2).

### Cota inferior

Comenzar con los primeros r primos impares. Añadir para cada $j\ge2$ la copia j de cada p con $p\le x^{\theta_j}$. Los $\theta_j$ decrecen, por lo que no falta ninguna copia anterior. Sea
$$
    H=\sum_{j\ge2}\sum_{p\le x^{\theta_j}}\log p .
$$
Se tiene $H=O(x^{\theta_2})$, pues sólo hay $O(\log x)$ niveles no vacíos, cada nivel desde el tercero cuesta $O(x^{\theta_3})$ y $\theta_3<\theta_2$. Se usa aquí el teorema de los números primos.

Retirar los últimos k de los r primos iniciales, con k mínimo para que los logaritmos eliminados sumen al menos H. Se puede hacer usando únicamente los primos de $[x-x^{0.58},x]$. En efecto, por [Guth y Maynard, corolario 1.3](https://arxiv.org/pdf/2405.20552#page=2), hay en ese intervalo $(1+o(1))x^{0.58}/\log x$ primos. Se aplica el resultado con inicio $x-x^{0.58}$, longitud $x^{0.58}$ y por ejemplo $\epsilon=0.005$, pues $17/30+0.005<0.58$. Esto cubre el coste H y no toca ninguna copia repetida. Además
$$
        H\le \sum_{r-k<j\le r}\log p_j\le H+\log x,\qquad
        k\log x=\sum_{r-k<j\le r}\log p_j+o(1).
$$
La segunda igualdad se sigue de $k=O(1+x^{\theta_2}/\log x)$ y $\theta_2+0.58<1$, pues cada logaritmo difiere de $\log x$ en $O(x^{-0.42})$.

En el módulo resultante Q, el beneficio ideal con $b_j$ es por tanto
$$
             r-k+\sum_{j\ge2}\sum_{p\le x^{\theta_j}}\theta_j
                         =B(x)+O(1).
$$
La razón entre el producto ideal de inversas y el efectivo es a lo sumo una constante por $\log x$ por (3), independientemente de los exponentes. Esto prueba la parte inferior de (2). También cubre el caso sin copias repetidas tomando $H=k=0$.

Finalmente $x\sim\log n$, $r\sim x/\log x$ y $B(x)=r+o(r)$ porque el número de copias añadidas está acotado por $H/\log 3$. El K que usa (2) crece más rápido que $\log n$ y satisface $K=n^{o(1)}$. La primera sección concluye (1).

## Control finito

El [verificador](../../experiments/711/arbol_digitos.py) recorre todas las traslaciones en dos cifras para p igual a 3 y 5. Para cada pareja de pendiente y residuo de salida, las proporciones de árboles que la realizan son 42/81 y 7125/15625, respectivamente. También compara el producto racional para todos los módulos impares hasta tres techos pequeños. Hasta 1000, con exponentes a lo sumo uno, dos o tres, los mínimos de la densidad esperada son $162/935$, $56/351$ y $536/3645$. El último ya es el óptimo sin limitar los exponentes para ese techo. Esta enumeración no prueba los equivalentes asintóticos.

    python3 -I -B experiments/711/arbol_digitos.py
