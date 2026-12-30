# Símbolos cuadráticos en una rejilla simulada

30 de diciembre de 2026 UTC. Partimos del [problema de los dos mcm](frontera.md) y de [soluciones locales](local.md) para cada razón admisible $R=b/a>1$. Damos una prueba de compatibilidad de los símbolos de Jacobi naturales entre las celdas, junto con congruencias arbitrariamente precisas sobre productos de filas y columnas. El resultado se refiere a la relajación definida aquí. No imponemos las congruencias completas en los primos de las celdas.

## 1. Datos y afirmación

En cada primo $p\le k$ tomar una solución $n_p,m_p$ de local §2. Sea
$$
 A_i=\prod_{p\le k}p^{v_p(n_p+i)},\qquad B_j=\prod_{p\le k}p^{v_p(m_p+j)}.
$$
Las letras p en los productos recorren primos. Trabajar con las unidades
$$
 N_i=((n_p+i)/A_i)_{p\le k},\qquad M_j=((m_p+j)/B_j)_{p\le k}
       \in\prod_{p\le k}\mathbb Z_p^\times .
$$
Por las valoraciones $\prod B_j=R\prod A_i$ y por las ecuaciones locales $\prod N_i=\prod M_j$. Sea H cualquier entero de soporte primo hasta k, múltiplo de 8 y de todo primo impar hasta k.

Buscamos $k^2$ primos distintos $g_{ij}>k$, con productos de filas y columnas congruentes a $N_i,M_j$ módulo H. Exigimos además, para toda celda $\alpha=(i,j)$, las identidades
$$
 \left(\frac{\prod_t g_{h t}}{g_\alpha}\right)
   =\left(\frac{(h-i)A_h}{g_\alpha}\right)\quad(h\ne i),\qquad
 \left(\frac{\prod_s g_{s l}}{g_\alpha}\right)
   =\left(\frac{(l-j)B_l}{g_\alpha}\right)\quad(l\ne j).           \tag{1}
$$
En una colisión real, al tomar los mcd de las partes libres de primos hasta k se obtiene una matriz de enteros coprimos dos a dos, posiblemente unos o compuestos, con los productos de filas y columnas prescritos para los datos de esa colisión. Cumple (1) en símbolos de Jacobi porque $n+i,m+j$ son múltiplos de la celda. Para la propia fila y columna se puede dividir los productos de todas las otras usando la igualdad total, de modo que el símbolo de la razón de los dos cofactores ya está determinado.

**Proposición.** Hay tales primos para cada una de las siguientes condiciones suficientes.

* Existe un primo $k/2<p<k$ con $v_p(R)$ impar. Esta parte es uniforme, sin cómputos.
* $6\le k\le64$, para **todas** las razones admisibles. Esta parte usa una eliminación finita sobre el cuerpo de dos elementos.

El primer caso deja una fracción a lo sumo $3^{-t}$ de las razones, con t el número de primos estrictamente entre $k/2$ y k. En efecto los exponentes de $R$ se eligen independientemente entre $-v_q(L_k/k)$ y $v_q(L_k/k)$ antes de retirar el vector cero y pasar a la mitad por inversión. Para cada uno de esos t primos el intervalo es $[-1,1]$. Quitar el vector cero sólo disminuye la fracción descartada. No se afirma que los primos de la proposición puedan ser a la vez divisores de los términos de una solución.

## 2. Datos lineales y reciprocidad

Escribir los símbolos aditivamente sobre $\mathbb F_2$, con $[c/g]=1$ para el valor $-1$. Para $g$ coprimo con H y $c$ de soporte primo en H, el símbolo depende sólo de g módulo H, por reciprocidad cuadrática. Se permite así g dado por unidades locales. En primer lugar elegir una matriz de unidades módulo H con productos de filas y columnas pedidos. Las primeras $(k-1)^2$ entradas son libres y la igualdad de productos da el último vértice. En cada celda registrar las coordenadas
$$
 e_\alpha=[-1/g_\alpha],\qquad z_{\alpha,p}=[p/g_\alpha]\quad (p\le k).
$$
Aquí $g_\alpha$ designa de momento sólo una clase residual. Para cada coordenada se permite añadir cualquier matriz $C$ de sumas de filas y columnas cero, independientemente. En efecto, hay una unidad que invierte sólo ese símbolo por el teorema chino y las dos leyes suplementarias, eligiendo primero módulo ocho y luego en cada primo impar. Multiplicarla en dos vértices opuestos de un rectángulo y aplicar la inversa en los otros dos conserva todos los productos. Los rectángulos con vértice común $(k,k)$ generan el espacio W de tales C.

Sea L la matriz de incidencia de las celdas contra las $2k$ líneas, es decir, filas y columnas. La fila $\alpha$ de L lleva un uno en i y en $k+j$. Formar T, de igual tamaño, con los lados derechos de (1) en notación aditiva. En cada una de las dos líneas propias sin especificar poner la suma de los otros $k-1$ valores del mismo tipo, para que ambas mitades sumen cero. Para la matriz X de símbolos $X_{\alpha\beta}=[g_\beta/g_\alpha]$ entre celdas distintas las condiciones son
$$
          XL=T,\qquad X+X^t=E:=ee^t+\operatorname{diag}(e).  \tag{2}
$$
La diagonal de X se auxilia para que la suma de cada fila sea cero. La segunda ecuación es la ley de reciprocidad.

La condición necesaria y suficiente para (2) es
$$
                    L^tT+T^tL=L^t E L.                        \tag{3}
$$
En efecto T se anula en el núcleo de L, generado por el vector de unos. Restar a X una matriz triangular superior $X_0$ con $X_0+X_0^t=E$. Se prescribe así la aplicación de una matriz simétrica en el espacio generado por las columnas de L. El emparejamiento prescrito allí es simétrico precisamente por (3). Completar una base y usar simetría en los demás bloques, dejando libre el último bloque diagonal simétrico, da la extensión.

Una vez resuelto (2) elegimos los primos mayores que k de uno en uno. Por el teorema chino y el teorema de Dirichlet se puede conservar la clase módulo H y realizar cualquier signo en cada primo anterior eligiendo un residuo no nulo. Los signos opuestos quedan garantizados por reciprocidad.

## 3. Reducción al bloque mixto

Los bloques entre líneas del mismo tipo de (3) son automáticos. Para verlo en las filas, levantar $n_p$ a un solo entero positivo n por el teorema chino con precisión suficiente para que $(n+i)/A_i$ sean enteros coprimos con H y de clases $N_i$. Son coprimos dos a dos. Para $h\ne i$ se cumple
$$
     [(n+h)/A_h\ \big/\ (n+i)/A_i]=[(h-i)A_h/N_i].
$$
El lado derecho es la suma de las entradas de T en la columna h sobre la fila i de la rejilla. Aplicar reciprocidad entre los dos cocientes enteros. Las diagonales de (3) se anulan. El mismo razonamiento sirve para las columnas.

Sea $\Delta$ el bloque fila-columna de la diferencia en (3). Pertenece a W porque ambos miembros de (3) anulan el vector de unos y ya hay igualdad en los otros bloques. Para un primo p sea $K_p$ la matriz simétrica de entradas $v_p(|h-i|)\bmod2$ fuera de la diagonal, con diagonal tal que las sumas de filas sean cero. Definimos también $K_{-1}$ poniendo $[h<i]$ en la posición $(i,h)$ fuera de la diagonal y completando del mismo modo. Para p primo poner $r_p=v_p(R)\bmod2$ y poner $r_{-1}=1$. Al variar la coordenada p por $C\in W$ el cambio de $\Delta$ es
$$
    \mathcal D_p(C)=K_p^t C+C K_p+r_p C.                       \tag{4}
$$
En efecto el coeficiente del símbolo p en la mitad de T correspondiente a las filas, para una celda de la fila i, se lee en la fila i de
$$
 K_p+\mathbf1\mu^t+\left(\sum_h\mu_h\right)I,\qquad
                   \mu_h=v_p(A_h)\bmod2
$$
si p es primo. Para las columnas se toma B. Los términos constantes por columna desaparecen y las sumas de valoraciones dan $r_p$. Para $-1$ sólo intervienen los dos $K_{-1}$, más C de la diagonal de E. La contribución de $ee^t$ a (3) permanece fija porque no cambian las sumas de fila ni columna de e.

Si $k/2<p<k$, $K_p$ es la suma en bloques disjuntos de matrices de unos de tamaño dos y de ceros. Así $K_p^2=0$. Para $r_p=1$, (4) es una involución de W, y basta tomar $C=\mathcal D_p(\Delta)$. Esto termina el primer caso.

## 4. La comprobación de dimensión

Escribir $W=U\otimes U$ donde $U=\{x\in\mathbb F_2^k:\sum x_i=0\}$. Para abreviar sea $T_p=K_p^t|_U$. Un funcional lineal que anule las imágenes de todas las aplicaciones (4) equivale a una forma bilineal B en U con
$$
        B(T_p v,w)+B(v,T_p w)+r_p B(v,w)=0                  \tag{5}
$$
para todos p, incluido $-1$. En la base $b_i=e_i+e_{i+1}$, $1\le i<k$, se tiene $T_{-1}b_i=i b_i$. Por tanto $B(b_i,b_j)=0$ para i,j de la misma paridad. Para estos pares aplicar (5) con los primos. Resulta un sistema sin dependencia de R para las entradas de paridades distintas. El coeficiente de $b_j$ en $T_p b_i$ para $i\ne j$ se obtiene sumando sus primeras j coordenadas, o las últimas $k-j$, lo cual da por cancelación
$$
      v_p(|i-j|)+\begin{cases}v_p(i)&j<i,\\ v_p(k-i)&j>i.\end{cases}
$$
El [programa](../../experiments/677/reciprocidad.py) calcula el rango por eliminación binaria con pivote en el bit más alto. Verifica además los coeficientes utilizados a partir de las matrices de §3. La [salida](../../experiments/677/reciprocidad.txt) para $6\le k\le64$ da dimensión restante uno para k impar, dos para k par. Se trata de una comprobación exhaustiva en ese intervalo, sin extrapolación.

Una base la forman $v^t w$ y, sólo para k par, $v^t J w$ donde J invierte las coordenadas. En efecto, en nuestra base son la adyacencia del camino y su reflexión en una variable. Tienen sólo entradas entre paridades distintas y son independientes cuando se usan ambas. Como $K_p$ para p primo es simétrica y conmuta con J, cumplen (5) si todos los $r_p$ de primos son cero. De haber un primo con $r_p=1$, el mismo cálculo muestra que sólo la combinación nula satisface (5). En ese caso las imágenes generan W y ya está probado el resultado.

## 5. Razones cuadradas

Si R es un cuadrado, falta demostrar que los dos funcionales anteriores se anulan sobre $\Delta$, usando el segundo únicamente si k es par. Sea $\sigma(i)=i$ o $\sigma(i)=k+1-i$, respectivamente. En el primer caso escribir $\delta=-1$ y en el segundo $\delta=1$. Escribimos $e(N)=[-1/N]$. Afirmamos que
$$
 \sum_i\Delta_{i,\sigma(i)}=
 \sum_i\big([\delta B_{\sigma(i)}/N_i]+[A_i/M_{\sigma(i)}]
                         +e(N_i)e(M_{\sigma(i)})\big).         \tag{6}
$$
Para comprobarlo sumamos los dos miembros de (3) sobre las posiciones indicadas. Para la celda $(i,j)$ con $j\ne\sigma(i)$ los factores de diferencias del lado de T se multiplican a $(\sigma(i)-j)(\sigma(j)-i)$, un cuadrado por $\delta$. Los otros dos factores son $B_{\sigma(i)} A_{\sigma(j)}$. Para $j=\sigma(i)$ se toman las dos sumas de la posición faltante. Los productos de diferencias de (1) en ambas direcciones se multiplican a un cuadrado para la identidad y a un cuadrado por $(-1)^{k-1}=-1$ para la inversión. En los dos casos el signo es $-\delta$. El producto de todos los A y B es un cuadrado, de modo que los factores omitidos $A_i B_j$ tienen el mismo símbolo que los restantes juntos. El signo extra se cancela con la contribución de $\operatorname{diag}(e)$ y $ee^t$ da el último término de (6).

Usamos los [símbolos de Hilbert cuadráticos](https://www.ma.imperial.ac.uk/~anskor/arith_geom_files/TCCnotes.pdf#page=9) aditivos $h_p$ en $\mathbb Q_p$ y escribimos h para su suma sobre los primos hasta k, aplicada a familias locales. Por la ley de producto $h(A_i,\delta B_{\sigma(i)})=0$, pues el primer argumento es positivo y no se omitieron primos en su soporte ni en el del segundo. Para un entero c de ese soporte con cualquier signo y una unidad local N se tiene $h(c,N)=[c/N]$. Basta levantar N a un entero positivo de la clase módulo H y aplicar la misma ley, ya que en primos impares fuera del soporte la contribución de un divisor primo del levantamiento es el símbolo de Legendre por su multiplicidad. Para unidades N,M se tiene $h(N,M)=e(N)e(M)$ por la fórmula en 2. Por bilinealidad el lado derecho de (6) es
$$
           \sum_i h(n_p+i,\delta(m_p+\sigma(i))).
$$
En cada sumando poner $s=n_p+i$, $t=-\delta(m_p+\sigma(i))$. Por la relación $h_p(x,1-x)=0$ y $h_p(x,-x)=0$,
$$
               h_p(s,-t)=h_p(t/s,s-t).
$$
La diferencia $s-t$ es constante al variar i, e incluso localmente no puede ser cero, pues entonces el producto de $t/s$ sería 1 cuando por las ecuaciones locales vale R. Aquí se usa k par para la inversión. Como R es un cuadrado, la suma es cero en cada primo. Esto demuestra (6) con valor cero y completa la prueba por dualidad.

Aun con todos estos símbolos pueden fallar condiciones más finas, por ejemplo la igualdad de los residuos completos en las celdas o el tamaño de los productos. La comprobación de dimensión de §4 sólo afecta al segundo caso de la proposición.

## Alcance formal

[P677Symbols](../../lean/Erdos/P677Symbols.lean) verifica la extensión de §2 dada una inversa generalizada S con $LSL=L$, $TSL=T$, la involución de (4) si $K^2=0$, y la identidad local de §5 a partir de las leyes del símbolo. La existencia de S se obtiene en papel tomando una sección de L sobre su imagen y extendiéndola por cero en un complemento. Las condiciones aritméticas, las demás reducciones y el cálculo de rango no se han formalizado.
