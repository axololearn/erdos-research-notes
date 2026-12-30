# El color de los extremos y el de la suma

30 diciembre UTC. [Antecedentes](frontera.md). Se deriva una limitación para las construcciones que guardan colores en perturbaciones por diferencias de prefijos. El método de enfocar un color tras otro proviene de [Moreira](https://arxiv.org/abs/1605.01469). Cuidamos el coste del desplazamiento racional y los casos en que la discrepancia sólo se controla localmente.

## 1. Recurrencia con pasos prefijados

Dados $m\ge1$ y $\delta>0$ existen $L\ge1$ y $\rho>0$ con lo siguiente. Sean $d_1,\ldots,d_m$ enteros positivos y $E\subseteq[N]$ de tamaño al menos $\delta N$, con $N\ge L\sum d_i$. Para algún entero $1\le a\le L$ hay al menos $\rho N$ puntos z de E tales que
$$
                    z\pm a d_i\in E\qquad(1\le i\le m).
$$

En efecto, por el [teorema multidimensional de Szemerédi](https://annals.math.princeton.edu/2007/166-3/p07), elegir L para que cualquier subconjunto de $[L]^m$ de densidad al menos $\delta/4$ contenga el centro y los puntos de una cruz en las direcciones coordenadas con paso entero común positivo a. Para cada traslación h considerar la condición $h+\sum d_i t_i\in E$ en la caja. Hay a lo sumo $2N$ traslaciones que pueden contribuir, y la suma sobre ellas de las densidades es $|E|$. Al menos $\delta N/2$ traslaciones aportan una cruz. Fijar un mismo a por palomar y recordar que el mismo centro z viene de a lo sumo $L^m$ traslaciones. No se exige independencia entre los pasos.

## 2. Una paleta finita y un desplazamiento racional

Sea $\alpha=p/b$ con b natural positivo, $|\alpha|\le A$. Dados r colores y $K,Q\ge1$ enteros fijos hay $C,\lambda>0$ sólo dependientes de $A,r,K,Q$ con la siguiente propiedad para cualquier coloración de los enteros positivos. Para todo N suficientemente grande en función de estos datos y b se encuentran un k impar y al menos $\lambda N$ centros distintos x tales que
$$
  K< k\le C b^{2^r-1},\quad k\equiv1\pmod {2bQ},\qquad
  x-\tfrac{k-1}2,\quad x,\quad x+\tfrac{k-1}2,\quad
                         kx+(k-1)\alpha                         \tag{1}
$$
dan en la lista final cuatro enteros del mismo color, todos en $[1,C b^{2^r-1}N]$. En particular una paleta acotada no puede separar siempre los extremos de un intervalo de enteros del color de su suma, tomando $\alpha=0$.

Partir de $M_0=1$ y formar productos $M_{j+1}=M_j y$ con $y\equiv1\pmod{2bQ}$. Definir para $i\le j$
$$
       X_i(z)=M_i(z+\alpha)-\alpha,\qquad Y_{ij}=M_j/M_i.
$$
Al terminar la etapa j habrá un conjunto $E_j\subseteq[N]$ de densidad acotada inferiormente de manera independiente de b y colores $c_0,\ldots,c_j$. Para todo z en él y cada $0\le i\le j$, los tres enteros
$$
               X_i(z),\qquad X_i(z)\pm(Y_{ij}-1)/2             \tag{2}
$$
son positivos y de color $c_i$. Comenzar con un color frecuente entre $N/2<z\le N$.

Para pasar a $j+1$ aplicar §1 en $E_j$ con los $j+1$ pasos
$$
              d_i=bQK Y_{ij}^2,\qquad i=0,\ldots,j.
$$
Con el a producido tomar $y=1+2bQK M_j a$. Se cumple
$$
           M_i a d_i=Y_{ij}(y-1)/2.
$$
Por tanto (2) para $j+1$ se deduce en cada centro conservado usando en $j$ los puntos $z\pm ad_i$ con el signo correspondiente, así como z. El nuevo centro $X_{j+1}(z)$ es entero por congruencia y positivo para N grande. Restringir los centros conservados a un color frecuente de este nuevo valor, perdiendo a lo sumo el factor r.

Hay a lo sumo r transiciones hasta que aparece por primera vez $c_j=c_i$ con $i<j$. Parar ahí. Las densidades y los límites de a se pueden fijar recursivamente antes de conocer b y los productos. De $M_{j+1}\ll b M_j^2$ resulta $M_j\ll b^{2^j-1}$. Por ello los pasos y todos los requisitos sobre N se acotan a priori para cada b fijo. En (2) poner $x=X_i(z)$ y $k=Y_{ij}$. El cuarto entero de (1) es $X_j(z)$ y x crece estrictamente con z. Las cotas siguen por construcción aumentando C.

## 3. Consecuencia para sumas en ventanas

Sea $a_n$ una sucesión estrictamente creciente de enteros positivos. Para $s>0$ y $c\in\mathbb R$ definir
$$
        E_n=\sum_{j=1}^n(a_j-sj-c),\qquad E_0=0.
$$
Supongamos que existe $B>0$ tal que para cada longitud fija h se cumple
$$
  \#\{n\le X: |E_{n+h}-E_n|>B\}=o_h(X).                     \tag{3}
$$
Si $c/s$ es racional o de Liouville, entonces para cada $K,Q\ge1$ existen longitudes $k>K$, $k\equiv1\pmod Q$, de acotado tamaño en función de estos datos y del modelo, para las que el **conjunto de comienzos**, reuniendo esas longitudes, tiene densidad inferior positiva entre índices. Aquí se exige que la suma de k términos consecutivos sea otro término de la lista. Por tanto no hay lista admisible con esas propiedades.

El alcance incluye errores acumulados globalmente acotados, y también saltos de cualquier tamaño en el error acumulado sobre un conjunto de índices de densidad nula. La cota B debe ser común a todas las longitudes h. Un error simplemente acotado de los términos individuales no da (3).

Colorear n por las celdas de $E_{n-1},E_n$ módulo $4B+2$ en una partición finita de la circunferencia en intervalos de diámetro menor que $1/8$. Sea r el número de colores disponibles. Para $A=|c/s|+1$ y los K,Q fijados obtener C por §2. Elegir una fracción $\alpha=p/b$ con $|\alpha|\le A$ y
$$
                   C b^{2^r-1}|s\alpha-c|<1/4.                \tag{4}
$$
Es posible por la definición de número de Liouville, y con igualdad a cero dentro del valor absoluto en el caso racional. Esta es la única condición de aproximación utilizada.

Para cada N grande aplicar (1). Poner $u=x-(k-1)/2$, $v=x+(k-1)/2$ y $y=kx+(k-1)\alpha$. Salvo en $o(N)$ centros, simultáneamente
$$
         |E_v-E_{u-1}|\le B,\qquad |E_y-E_{y-1}|\le B.
$$
En efecto hay una lista finita de longitudes y por cada una u e y dependen inyectivamente de x, con índices $O(N)$ para los datos fijados. Por el color la diferencia de estas dos diferencias dista menos de $1/4$ de un múltiplo del período. Sólo puede ser el múltiplo cero. De aquí
$$
  \left|\sum_{n=u}^v a_n-a_y\right|
      \le (k-1)|c-s\alpha|+
                    |(E_v-E_{u-1})-(E_y-E_{y-1})|<1.
$$
La integridad fuerza la igualdad y la positividad da $y>v$. Para cada N la longitud es común a todos los centros elegidos y sus comienzos son distintos. Cambiar N por el piso de $X/(Cb^{2^r-1})$ da la conclusión inferior sobre índices. Alguna longitud fija aporta densidad superior positiva.

## 4. Varios modelos locales en la misma lista

Se pueden alternar pares de parámetros $(s_l,c_l)$, $1\le l\le m$, con $s_l>0$ y $\alpha_l=c_l/s_l$ racionales. Sea $l(n)$ la etiqueta elegida en el índice n, con densidad superior nula de los cambios $l(n+1)\ne l(n)$. Poner ahora
$$
             E_n=\sum_{t=1}^n (a_t-s_{l(t)}t-c_{l(t)}).
$$
Suponiendo (3), se mantiene la conclusión de §3 con los mismos cuantificadores. Por ejemplo, esto permite alternar las dos ordenadas $0,1$ con una pendiente entera $s\ge2$, en bloques de longitudes que tienden a infinito, incluso si cada bloque no sigue la progresión exacta.

Tomar b denominador común y definir el color de cada n como su etiqueta junto a las dos celdas de §3. Si hay r colores así, repetir la construcción de §2 con $r^m$ en lugar de r y con los centros simultáneos
$$
          X_{i,l}(z)=M_i z+(M_i-1)\alpha_l .
$$
Para cada z retenido en la etapa i se registra como un solo color **el vector** de m colores de estos centros. La inducción exige (2) coordenada a coordenada. Los pasos y la identidad de traslación de §2 valen simultáneamente en todas las coordenadas y basta un palomar sobre los vectores. Por tanto al parar hay $i<j$ cuyos vectores coinciden, y una proporción positiva de z con todas las identidades de color.

Dentro de la etapa i todos los centros y sus dos extremos distan entre sí a lo sumo una constante, uniforme en N. Fuera de $o(N)$ puntos z, el intervalo entero que los abarca tiene una única etiqueta d. En efecto, cada cambio de etiqueta hasta un múltiplo fijo de N sólo descarta un número acotado de z porque $X_{i,1}$ es inyectiva y sólo hay finitos productos posibles. La etiqueta d es común a todos los z restantes por la constancia del vector. **Elegir ahora la coordenada d**. Poner $x=X_{i,d}(z)$ e $y=X_{j,d}(z)$. Por coincidencia de vectores, y tiene también etiqueta d, y por construcción
$$
                  y=kx+(k-1)\alpha_d,\qquad k=Y_{ij}.
$$
Por ello en el intervalo completo de extremos $x\pm(k-1)/2$ y en el objetivo y se usa el mismo modelo d. Aplicar el argumento de discrepancia e integridad de §3 con error de aproximación cero.

## 5. Limitación del método de aproximación

Hay una obstrucción a redondear por separado los centros de la misma cadena. Supongamos que $\alpha$ satisface $\|d\alpha\|_{\mathbb R/\mathbb Z}\ge c_0/d$ para todo d positivo. Para tres centros enteros $X_0,X_1,X_2$ y multiplicadores $Y_{01}=m>1$, $Y_{12}=n\ge m$, $Y_{02}=mn$, definir
$$
       \delta_{ij}=X_j-Y_{ij}X_i-(Y_{ij}-1)\alpha.
$$
La identidad $\delta_{02}=n\delta_{01}+\delta_{12}$ fuerza
$|\delta_{02}|+|\delta_{12}|\ge nc_0/(m-1)>c_0$.
En §2 el segundo paso ya exige $n\ge m$. Por ello no se puede imponer a todas las parejas un error arbitrariamente pequeño con la misma receta de dos pasos. Esto no excluye la existencia de una sola pareja del color requerido.

Órdenes observó tras revisión dos precisiones. En §4 si se consideran sólo índices con $|a_n-s_{l(n)}n-c_{l(n)}|\le B$, su densidad es uno y dos de ellos sucesivos tienen razón tendente a uno. Por crecimiento estricto y finitud de las pendientes, entre éstos no se puede descender de pendiente a partir de cierto índice. Acaba quedando una pendiente salvo excepciones de densidad nula. Las distintas ordenadas conservan su interés.

Para §5 incluso el grafo de todas las parejas de error a lo sumo $c_0/2$ de una cadena larga es un bosque. Si $l<i<j$, los multiplicadores de §2 cumplen $Y_{ij}\ge M_i\ge Y_{li}$. El cálculo de tres centros prohíbe simultáneamente las parejas $lj,ij$ sin exigir nada de $li$. Un ciclo daría dos entradas en el máximo.
