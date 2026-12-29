# Desfasar dos tiempos después del encuentro mejora la dispersión de los extremos

29 de diciembre de 2026 UTC. [Revisión independiente de IA](../review-711-35.md) sin objeción invalidante. Resultado parcial para [Erdős 711](fuentes.md). Se refuerza [el exponente para dos saltos ligados](pesos.md#2-un-índice-para-todas-las-transiciones) usando la coincidencia de dos trayectorias en un tiempo s. En [rectángulos](rectangulos.md) las dos se volvían a observar juntas en otro tiempo. Aquí conviene observar una en $s+u$ y la otra en $s+\ell u$, con $\ell$ elegido por proyecciones.

## 1. Tablas de pendientes distintas

Sea $\alpha_0=1.67513087\ldots$ la mayor raíz de $X^3-4X+2$. Poner
$$
 c=1-1/\alpha_0,\qquad a_0=2+c,\qquad
 D_0=\frac{(3+c)a_0-4}{8+c}=0.49715308\ldots .
$$

Considerar una sucesión de tablas de V casillas $(t,y)$ con $1\le t\le K$ entero, K creciente a infinito, y ordenadas y enteras en una ventana de diámetro $K^{O(1)}$. Hay J trayectorias $Y_i(t)=x_i+t p_i$, de interceptos y pendientes enteros, con **pendientes distintas**. En cada trayectoria se marcan al menos $\delta K$ tiempos donde la casilla correspondiente está en la tabla, para $\delta>0$ fijo. Puede omitirse cualquier otra marca. Escribir
$$
                J=K^{a+o(1)},\qquad V=K^{1+a-d+o(1)}
$$
para exponentes fijos, pasando a subsucesiones si hace falta.

**Teorema.** Si $d>0$, entonces $a>1$ y
$$
 \begin{array}{ll}
 d\le (a-1)/3 &\text{si } a\le 19/10,\\[2mm]
 d\le \max\{(a-1)/3,\ ((3+c)a-4)/(8+c)\} &\text{si } a\le 33/10 .
 \end{array}                                                        \tag{1}
$$
En particular, $a\le a_0$ implica $d\le D_0$. Se puede reemplazar K por cualquier parámetro L con $K=L^{1+o(1)}$ al medir los exponentes. No se pide que las pendientes sean primas.

La [sincronía densa](listas.md#versión-densa-del-lema-de-sincronía) ya prueba que para $d>0$ se cumple
$$
                        a-d>1,\qquad d\le c(a-1).                   \tag{2}
$$
En efecto $JK\le V(1+V/K^2)^{\alpha-1} K^{o(1)}$ para cada $\alpha_0<\alpha<2$. El caso $a-d\le1$ obligaría a $d\le0$. En el otro caso despejar d y dejar descender $\alpha$.

## 2. Paso a una tabla nueva

Afirmo que si
$$
 e=1-a+3d>0,\qquad d>0,\qquad b=ca+(1-c)d,
$$
para **cada** $\epsilon>0$ fijo se puede pasar a una subsucesión y construir tablas del mismo tipo y tiempos con exponentes
$$
                        a'\le b+\epsilon,\qquad d'\ge e .             \tag{3}
$$
La densidad de las nuevas marcas sigue acotada por debajo por una constante positiva, que puede depender de $\epsilon$ y de la anterior. Las ordenadas nuevas se toman en las secciones originales.

### Elegir razones y garantizar patrones simultáneos

Tomar $\alpha_0<\alpha<2$ lo bastante cercano para que
$$
                (1-1/\alpha)a+d/\alpha < b+\epsilon .
$$
Usar [Katz y Tao en índices enteros](listas.md#dos-resultados-previos) con pendientes $1,\ldots,k$ y exponente $\alpha$, trasladando el intervalo de índices si hace falta. Sea $C=2k!$ y tomar las razones enteras $\ell=C/j$ para $1\le j\le k$. Todas son al menos dos.

Eliminar las secciones de tiempo con más de $2V/(\delta K)$ casillas. Denotar por $W_t$ las ordenadas de la tabla restante en la sección t, y por $T_i$ los tiempos marcados restantes de la trayectoria i. Se tiene
$$
             \sum_t|W_t|^2\le2V^2/(\delta K),\qquad |T_i|\ge\delta K/2.
$$
Por el [recuento de Szemerédi](listas.md#dos-resultados-previos), para cada i hay $\gg_{\delta,C} K^2$ patrones $s,s+u,\ldots,s+Cu$ en $T_i$, con u positivo. Por promedio hay constantes $\eta,\rho>0$ independientes de K tales que en cada trayectoria al menos $\eta K$ marcas s admiten al menos $\rho K$ incrementos u. Llamar buenas a esas marcas.

Hay al menos $\eta JK$ marcas buenas. Tomar $R=\lfloor\eta JK/(2V)\rfloor=K^{d+o(1)}$. Las casillas con menos de R marcas buenas absorben a lo sumo $\eta JK/2$ de ellas. En cada casilla restante $(s,y)$, con r marcas buenas, buscar parejas ordenadas de trayectorias distintas con al menos $\rho^2 K/2$ incrementos comunes. Para verlo, si $n_u$ es el número de marcas buenas de esa casilla que admiten u, la suma de los tamaños de las intersecciones sobre todas las parejas ordenadas distintas es
$$
                  \sum_u n_u(n_u-1)\ge \rho^2 r^2 K-rK .
$$
Como $r\ge R\to\infty$, hay $\gg_\rho r^2$ parejas con la propiedad. Abreviar cada lista de segundas trayectorias por primera trayectoria a lo sumo a R opciones, conservando $\min(m,R)$ si la longitud era m. Quedan $\gg_\rho rR$ parejas, pues $\min(m,R)\ge mR/r$.

Sumando se obtienen $K^{1+a+d+o(1)}$ ternas $(s,i,i')$ con $Y_i(s)=Y_{i'}(s)$, y para cada una al menos $\rho^2 K/2$ valores de u con marcas simultáneas en todos los tiempos del patrón. A s fijo hay a lo sumo $JR$ ternas y cada i interviene como primera a lo sumo R veces.

### Reducir la multiplicidad con una razón elegida por terna

Para s fijo considerar las imágenes
$$
                    P=p_i-\ell p_{i'} .
$$
A cada terna salvo un total despreciable se le puede asignar una de las razones $\ell$ de modo que su valor P tenga multiplicidad a lo sumo $K^{b+\epsilon}$ entre las ternas de ese s y esa razón. En efecto, restringir a las ternas malas para todas las razones. Para cada razón la imagen restringida tiene a lo sumo $JR/K^{b+\epsilon}$ valores. Aplicar [la desigualdad de multiplicidad](multiplicidad.md#transferencia-exacta) a las parejas $(-C p_{i'},p_i)$, distintas a s fijo. Sus proyecciones de índices j son $j(p_i-(C/j)p_{i'})$. La multiplicidad de la salida $p_i$ está acotada por R. Así la cuenta de malas a ese s es a lo sumo
$$
 R^{2-\alpha}(JR/K^{b+\epsilon})^\alpha
          =K^{a+d-\alpha[b+\epsilon-(1-1/\alpha)a-d/\alpha]+o(1)}
          =o(JR).
$$
El ahorro es una potencia uniforme en s. Se pueden descartar esas malas y elegir para cada terna restante una sola razón válida.

### Dos secciones en tiempos diferentes

Formar grupos por $(s,\ell,P)$ de las ternas asignadas. Dentro de un grupo las primeras trayectorias son distintas, pues fijados $p_i,\ell,P$ queda determinado $p_{i'}$. Para $t=s+u$, $w=s+\ell u$, la coincidencia en s da exactamente
$$
                       Y_i(t)-Y_{i'}(w)=uP .
$$
Definir para cada grupo la nueva tabla de casillas
$$
             (s+u,y),\quad u\ge1,\quad s+\ell u\le K,\quad
             y\in W_{s+u},\quad y-uP\in W_{s+\ell u}.
$$
Cada primera trayectoria del grupo tiene al menos $\rho^2 K/2$ marcas en esta tabla. Es lícito conservar como marcas sólo las obtenidas por los patrones simultáneos.

Escribir $V_g,J_g$ para las cantidades de casillas y primeras trayectorias de cada grupo g. El punto clave es
$$
                         \sum_g V_g\le K^{o(1)} V^2/K .               \tag{4}
$$
En efecto, fijar $\ell$. Para $s,u$ fijados, una pareja de ordenadas $y\in W_{s+u}$ e $y'\in W_{s+\ell u}$ determina P si $y-y'$ es divisible por u. Poner $m_t(u,r)$ igual al número de ordenadas de $W_t$ con residuo r módulo u y $E_t(u)=\sum_{r\bmod u}m_t(u,r)^2$. La cuenta a esos $s,u$ es a lo sumo
$$
 \sum_r m_{s+u}(u,r)m_{s+\ell u}(u,r)
                    \le \tfrac12(E_{s+u}(u)+E_{s+\ell u}(u)).
$$
Para u fijo ambas aplicaciones de s a sus dos tiempos son inyectivas. Sumando se obtiene el límite $\sum_{t,u\le K} E_t(u)$. La diagonal contribuye a lo sumo $KV$. Dos ordenadas distintas de la misma sección contribuyen a lo sumo $K^{o(1)}$ veces por el número de divisores de su diferencia. Por tanto el total es
$$
               \le KV+K^{o(1)}\sum_t |W_t|^2
                      \le K^{o(1)}V^2/K,
$$
usando $a-d>1$ de (2). La cantidad de razones es fija. Esto prueba (4), incluso si se permite $P=0$ en los grupos.

Se tiene $\sum_g J_g=K^{1+a+d+o(1)}$. Por promedio ponderado existe un grupo con
$$
            \frac{V_g}{K J_g}\le K^{2(1+a-d)-1-1-(1+a+d)+o(1)}
                         =K^{-e+o(1)} .
$$
Se cumple $J_g\le K^{b+\epsilon}$. Extraer una subsucesión donde convergen los exponentes de $J_g$ y de $V_g$, ambos acotados ya que la tabla es un subconjunto de la tabla original. Resulta (3).

## 3. Dos aplicaciones

Si $a\le19/10$ y $d>0$, por (2)
$$
                b\le c a+(1-c)c(a-1)<1 .
$$
Si $e>0$ se elegiría $\epsilon$ con $b+\epsilon<1$ y por (3) se obtendría una tabla con $a'<1$ y $d'>0$, contradiciendo (2). Por tanto $e\le0$, primera línea de (1).

Para $a\le 33/10$, (2) da $b\le (33/10)c+(1-c)c(23/10)=1.88337\ldots<19/10$. Si $e\le0$ se tiene la primera alternativa de la segunda línea de (1). Si $e>0$, para cada $\epsilon>0$ suficientemente pequeño se aplica la primera línea a las tablas nuevas y se obtiene
$$
                 3(1-a+3d)=3e\le 3d'\le a'-1\le b+\epsilon-1.
$$
Al dejar bajar $\epsilon$ se obtiene $(8+c)d\le(3+c)a-4$. Esto demuestra el teorema. No se necesita ninguna tasa de uniformidad de Szemerédi en $\epsilon$, pues los límites en K se toman antes de hacer variar ese parámetro.

## 4. Extremos de dos saltos

Con las hipótesis de [pesos, §2](pesos.md#2-un-índice-para-todas-las-transiciones), para todo
$$
                   \lambda<6-D_0=5.50284691\ldots
$$
se tiene, para casi todos los $1\le j\le B$ en el sentido uniforme de esa nota,
$$
 \sup_{F\subseteq U^2,\ |F|\le L^\lambda}
         \Pr[(x-jtp,x+tq)\in F]=o(1).
$$
En efecto, una proporción positiva a lo largo de una subsucesión produciría, como en [la traducción a progresiones primas](rectangulos.md#traducción-a-progresiones-primas), una tabla de pendientes $-jp$ diferentes a suma $h=q+jp$ fija, con $a\le a_0$ y $d\ge6-\lambda>D_0$. La traducción sólo usa el recorte por h de [pesos](pesos.md), la división de $z-y=th$ y un promedio ponderado. Esto contradice (1).

Para j igual a uno prefijado se puede usar $a\le3$ porque en cada fibra las pendientes siguen siendo distintas y hay a lo sumo M de ellas. Usando $K=\lfloor L/10\rfloor$, el mismo argumento da el resultado para cada
$$
      \lambda<6-\frac{3(3+c)-4}{8+c}=5.26108869\ldots ,
$$
frente a $5.19393\ldots$ de [la comparación con una única razón](brazos.md#comparación-con-una-única-razón).

La dispersión sigue por debajo del exponente seis. No excluye una obstrucción a Hall a esta escala de longitud ni resuelve la pregunta para L polinómica arbitraria.

## 5. Listas de índices

En el problema de [predicción con listas](listas.md#predicción-en-una-obstrucción-a-hall), para $M=L^{3+o(1)}$ y $L^{o(1)}$ multiplicadores distintos, la proporción de aciertos es $o(1)$ siempre que las listas tengan a lo sumo $L^\lambda$ etiquetas con
$$
                  \lambda<1-\frac{3(3+c)-4}{8+c}=0.26108869\ldots .
$$
Aquí hay que permitir que las pendientes vengan con orígenes diferentes en el eje del tiempo. Para precisarlo, las etiquetas en la fila p son $b=s_p+h_p i$ con $h_p\ne0$ y $i=0,\ldots,L-1$. Si se acierta una proporción fija positiva, hay $L^{3+o(1)}$ filas con densidad de aciertos acotada inferiormente por una constante fija. Separar por $h_p=h$ y por $s_p$ módulo $|h|$. En cada parte se convierten las etiquetas en tiempos enteros consecutivos mediante $t=(b-r)/h$ con r el representante elegido del residuo. Las primeras coordenadas de las posiciones son funciones afines de t con pendientes p distintas. Dividir los tiempos enteros en bloques consecutivos disjuntos de longitud L. Cada fila toca a lo sumo dos bloques. Asignar la fila al bloque donde se acierta más y guardar sus aciertos dentro de él. Queda una densidad fija positiva y, trasladando el bloque al intervalo $[1,L]$, se obtiene una tabla del tipo del teorema. Sólo se exigen marcas en ese bloque. La ventana de ordenadas para las marcas es la original.

Para un mismo h las casillas $(x,b)$ usadas por las tablas son disjuntas. Por ello todos los tamaños V suman a lo sumo $L^{o(1)}M L^\lambda$. Como los J suman $L^{3+o(1)}$, existe por promedio una tabla con $V/(LJ)\le L^{\lambda-1+o(1)}$. Pasando a una subsucesión, $a\le3$ y $d\ge1-\lambda$, contradicción. En particular la entropía condicional de la etiqueta dada la posición en una incidencia uniforme es al menos $(0.26108869\ldots-o(1))\log L$ con la constante exacta anterior, usando el argumento de listas pesadas de la nota citada.
