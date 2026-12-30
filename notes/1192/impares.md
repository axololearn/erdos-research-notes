# Omisiones de las curvas de potencias impares en todos los marcos afines

29 de diciembre de 2026 UTC. Tercer cambio. Se intenta cubrir un espacio finito con varias listas de representaciones expresadas sobre curvas. Véase [frontera](frontera.md) para la comparación con los teoremas 13.1 y 14.1 de [Hong](https://hexagonmath.org/pdf/2612.07885v1), que usa ya la independencia por ramificación y la reconstrucción por contactos. La curva aquí tiene dirección de grado mínimo y mapa a las direcciones de grado dos. En este caso los contactos constituyen una configuración de signos con un peso doble.

## 1. Enunciado

Sea $r\ge3$ fijo, $q$ potencia de un primo $p>4r+12$, y
$$
             X(t)=(t,t^3,\ldots,t^{2r-1}),\qquad C=X(\mathbb F_q).
$$
Para $1\le i\le M$ elegir $L_i\in\mathrm{GL}_r(\mathbb F_q)$ y $v_i\in\mathbb F_q^r$. La lista i representa los puntos de
$$
                  v_i+L_i(rC),
$$
donde $rC$ es la suma de r copias y se permiten repeticiones. Suponer distintos los pares $(v_i,L_i C)$. Hay una constante $B_r$ tal que el número de puntos omitidos por todas las listas es
$$
       (1-1/r!)^M q^r + O(B_r^M q^{r-1/2}).                       \tag{1}
$$
En particular cualquier cobertura por estas listas requiere $\gg_r\log q$ listas. Este orden se alcanza por traslaciones. La energía de orden r de C es $O_r(q^r)$.

Cada lista usa un único marco para **todos** sus sumandos. Por ejemplo, (1) trata $r(C+D)$ para cualquier conjunto de desplazamientos D, con las listas indexadas por $rD$. No trata en general las sumas que mezclan marcos lineales diferentes en una misma representación. La restricción importa si se quiere usar una unión de curvas como base. La cuestión sobre enteros queda abierta.

## 2. Coordenadas racionales por las potencias impares

Trabajamos sobre la clausura algebraica. Para una r-tupla de parámetros $t_i$ poner $s_j=\sum_i t_i^{2j+1}$, $0\le j<r$, y
$$
 P(Y)=\prod_i(1-t_iY)=A(Y^2)-YB(Y^2),
 \qquad \deg A\le b=\lfloor r/2\rfloor,\quad
 \deg B\le a-1=\lceil r/2\rceil-1,\quad A(0)=1.
$$
El cociente truncado
$$
 H(Y^2)=\frac1Y \frac{P(-Y)-P(Y)}{P(-Y)+P(Y)}
       =\frac1Y\tanh\left(\sum_{j<r}s_j\frac{Y^{2j+1}}{2j+1}\right)\pmod{Y^{2r}}
$$
se escribe $H(Z)=\sum_{j<r}h_jZ^j$ y satisface $h_j=s_j/(2j+1)$ más un polinomio en las entradas anteriores. Se usa el logaritmo de $P(-Y)/P(Y)$ hasta grado $2r-1$ y la exponencial truncada para recuperar el cociente. Todos los denominadores son invertibles.

En $AH=B\bmod Z^r$, las b ecuaciones de grados $a,\ldots,r-1$ determinan los coeficientes $A_1,\ldots,A_b$ cuando
$$
                D(s)=\det(h_{a+i-j})_{0\le i<b,\ 1\le j\le b}\ne0.
$$
D sólo depende de $s_0,\ldots,s_{r-2}$. Los grados inferiores dan B. Si dos soluciones existen, sus productos cruzados tienen grado a lo sumo $r-1$ y coinciden módulo $Z^r$, por lo que coinciden exactamente.

Cuando no hay dos parámetros de posiciones distintas opuestos, incluidos dos ceros, A y B son coprimos. Una raíz común distinta de cero daría raíces opuestas de P, y cero no anula A. Además $\deg P\ge r-1$, así que A o B alcanza su cota de grado. Por el producto cruzado, cualquier segunda solución sería un múltiplo común, necesariamente constante e igual a uno. Esto demuestra $D(s)\ne0$ en estas tuplas. Recíprocamente, si hay dos parámetros opuestos se pueden quitar ambos sin cambiar H, y multiplicar la solución reducida por cualquier $1+cZ$. De ahí $D(s)=0$.

En el abierto $D\ne0$ la inversión da un isomorfismo con un abierto del espacio de polinomios mónicos $Y^rP(1/Y)$ de grado r. En efecto, el inverso está dado por las ecuaciones lineales, y el sistema triangular de los $h_j$ recupera todos los $s_j$ iniciales. El morfismo de tuplas ordenadas a sumas en ese abierto es el de ordenar las raíces. Fuera de la colisión de dos raíces es una cubierta finita étale de grupo $S_r$, geométricamente conexa por ser el abierto de un espacio afín de tuplas. En el punto genérico de la colisión hay una sola raíz doble y las demás son simples. Sobre la clausura algebraica del cuerpo residual, la inercia es generada por la transposición del par doble. En coordenadas de raíces se puede ver directamente tomando el estabilizador del divisor $t_1=t_2$. Los demás parámetros son independientes sobre ese divisor y el único intercambio que actúa trivialmente en su cuerpo de funciones es el del par.

## 3. Reconstrucción mediante los contactos

Escribir $n=r-1$ y llamar $\mathcal B$ a la clausura de la imagen de
$$
                    2X(t_1)+X(t_2)+\cdots+X(t_n).
$$
Es la hipersuperficie de colisión de §2, irreducible y con intersección densa en $D\ne0$. En un punto genérico el espacio tangente está generado por $X'(t_i)$, independientes por Vandermonde en los $t_i^2$. La dirección normal genérica $[\xi_0:\ldots:\xi_n]$ determina las n parejas $\pm t_i$ mediante las raíces del polinomio
$$
                  \sum_{j=0}^n(2j+1)\xi_j Z^j,
$$
que son $t_1^2,\ldots,t_n^2$. Las raíces son distintas y no nulas para una dirección genérica y el mapa a direcciones normales es dominante. Para esa dirección, los puntos lisos que tienen allí su normal son exactamente la configuración
$$
 \left\{\sum_{i=1}^n c_i X(t_i):
           (c_i)\text{ es una permutación de }(\pm2,\pm1,\ldots,\pm1)\right\}. \tag{2}
$$
Los signos son independientes. Para verlo basta calcular en el abierto liso parametrizado por n parámetros no nulos con cuadrados distintos. Los puntos excluidos forman una parte de dimensión menor que n y sus normales no pueden dominar el espacio proyectivo de direcciones. Todas las elecciones genéricas con cambios de signo y orden siguen en el abierto. Los vectores $X(t_i)$ son independientes por la misma matriz de Vandermonde, de modo que los puntos mostrados son distintos.

La configuración determina su centro por promedio, pues tiene $n2^n$ puntos. Así, cualquier transformación afín que preserve $\mathcal B$ fija el origen. En la base $X(t_i)$ de la envolvente lineal de la fibra, la suma de matrices $cc^{\mathsf T}$ de las coordenadas de (2) es $2^n(n+3)I_n$, invertible. Por tanto cualquier aplicación lineal que lleve una fibra genérica a otra, escrita en sus bases respectivas, conserva la forma $\sum c_i^2$.

En esas coordenadas las diferencias de dos puntos de longitud cuadrada 4 son exactamente los vectores $\pm2e_i$. Si el 2 está en la misma posición, el cuadrado suma 4 por cada signo simple cambiado y 16 si cambia el del 2. Si las posiciones dobles son distintas, el resultado es dos módulo cuatro como entero. Todos los cuadrados son a lo sumo $4n+12<p$, así que esto también distingue los elementos en el cuerpo. Para obtener cada eje elegir el 2 en otro eje, posible porque $n\ge2$. Las diferencias de longitud cuadrada 4, divididas por dos, recuperan precisamente los vectores $\pm X(t_i)$. Al variar la normal genérica se obtiene un subconjunto denso de la curva, que es cerrada por ser un grafo. Se concluye que el estabilizador afín de $\mathcal B$ preserva la curva X y es lineal.

Además $\mathcal B$ no es un cilindro en ninguna dirección. Una dirección de traslación contenida en todas las tangentes sería anulada por toda normal genérica, imposible por dominancia. En consecuencia, para las listas distintas del enunciado, las hipersuperficies
$$
                  \mathcal B_i=v_i+L_i\mathcal B
$$
son distintas entre sí y ninguna está contenida en el lugar $D(L_j^{-1}(s-v_j))=0$ para ningún j. Para la primera afirmación, una igualdad daría por la reconstrucción anterior el mismo desplazamiento y la misma curva transformada sobre la clausura, y por tanto los mismos puntos racionales. Para la segunda, cada componente del lugar indicado es cilíndrica al faltar la última coordenada antes del cambio afín.

## 4. Conteo de las pruebas simultáneas

Para cualquier sublista no vacía de tamaño l, sobre el cuerpo de funciones geométrico de los blancos, tomar la composición de los l cuerpos de ordenación de raíces. Su grupo se proyecta sobreyectivamente en cada factor $S_r$. La inercia en $\mathcal B_i$ actúa en ese factor por una transposición y en todos los demás trivialmente, por §§2–3. En efecto en los otros factores el punto genérico pertenece al abierto étale y en el factor i la inercia del compuesto se proyecta sobre la del subcuerpo de Galois. Esto también se ve tras henselización estricta en el divisor, donde los otros factores se escinden. Conjugando se obtienen todas las transposiciones en ese factor sin actuar en los otros. El grupo es el producto completo $S_r^l$.

Formar la variedad afín de blancos s, las l tuplas ordenadas y un escalar $z_i$ por tupla, con ecuaciones por lista
$$
       s=v_i+L_i\sum_{\nu=1}^r X(t_{i,\nu}),\qquad
       z_i \prod_{\nu<\mu}(t_{i,\nu}^2-t_{i,\mu}^2)=1.
$$
Por §2 esto es exactamente el producto de las cubiertas étales sobre el abierto que excluye para esas l listas tanto el lugar D nulo como la colisión. Es geométricamente irreducible de dimensión r por el producto de grupos anterior, pues la fibra genérica es un cuerpo y todas las componentes de esta cubierta finita étale dominan la base conexa.

Con $N=r+(r+1)l$ variables las ecuaciones tienen grado a lo sumo $d=r(r-1)+1$. Por [Wan y Zhang, corolario 1.1.4](https://arxiv.org/pdf/2501.12623#page=3), la suma de números de Betti con soporte compacto es menor que $3(24d+12)^N$. La fórmula de trazas y las cotas de pesos de Deligne dan
$$
 \#V(\mathbb F_q)=q^r+O(C_r^l q^{r-1/2})
$$
para una constante $C_r$ que sólo depende de r. El término de grado $2r$ aporta $q^r$ por irreducibilidad geométrica y lisura. En los grados inferiores los valores absolutos de los autovalores están acotados por $q^{r-1/2}$.

El conjunto excepcional por blanco de alguna de las l listas tiene cardinal $O_r(l q^{r-1})$, porque sus ecuaciones se obtienen a partir de D y del discriminante tras eliminar denominadores, con grados acotados en función de r y polinomios no nulos. Fuera de él, un blanco representado por todas las l listas da exactamente $(r!)^l$ puntos racionales de V. Los demás dan cero. Dentro del conjunto excepcional V no tiene fibra. Por tanto la intersección de los l conjuntos de blancos representados tiene tamaño
$$
           q^r/(r!)^l+O(C_r^l q^{r-1/2}),
$$
ampliando $C_r$ si hace falta. Por inclusión-exclusión resulta (1) con $B_r=1+C_r$. En particular si $M\le c_r\log q$ y $c_r\log(B_r/(1-1/r!))<1/2$, el término principal domina al error para q suficientemente grande. En sentido contrario, una única lista tiene densidad al menos $1/(2r!)$ para q grande, por lo que $O_r(\log q)$ desplazamientos independientes dejan una esperanza menor que uno de blancos omitidos.

## 5. Energía de una curva

Si dos tuplas tienen la misma suma vectorial, dan el mismo cociente $P(-Y)/P(Y)$ como función racional. En efecto la igualdad módulo $Y^{2r+1}$ basta por los grados de los productos cruzados. Cancelar en cada tupla todos los pares no nulos opuestos y quitar todos los ceros. La fracción reducida, normalizada por el término constante, determina el multiconjunto restante por el denominador. Si éste tiene tamaño j, hay a lo sumo $q^j$ elecciones. Cada una de las dos tuplas admite $O_r(q^{\lfloor(r-j)/2\rfloor})$ modos de completarla por pares opuestos y ceros contando las permutaciones. La suma sobre j prueba la cota de energía.
