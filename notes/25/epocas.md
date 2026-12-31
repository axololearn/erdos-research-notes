# Trayectorias de aciertos con multiplicidad arbitrariamente grande

31 de diciembre UTC. [Antecedentes](frontera.md). ¿En qué se usa realmente que cada entero se cuente por su primer acierto en el argumento de [acoplamiento](acoplar.md)? Aquí se realiza la trayectoria con enteros y activación en el módulo, incluyendo congruencias en posiciones donde el módulo ni siquiera interviene. Los aciertos evitan todas las épocas anteriores. Si se permite perder la unicidad **dentro** de una época, las conclusiones sobre las trayectorias pueden darse con densidad natural de la unión tan pequeña como se quiera.

## 1. Enunciado

Sea $\mu$ Haar en los enteros profinitos, y sea $\lambda$ la ley de sus órdenes Y en los primos, con $\lambda(Y_p\ge a)=p^{-a}$ para cada primo p y cada entero $a\ge0$. Poner $Q_N(Y)=\prod_{p\le N}p^{Y_p}$. Fijar $\eta>0$ y enteros $K_j\ge1$ arbitrarios.

Existen niveles $N_j\to\infty$, una familia con **una sola clase** $[a_q]_q$ por módulo usado, $0\le a_q<q$, repartida en épocas finitas j, y una probabilidad $\pi$ de pares $(z,Y)$ con las siguientes propiedades.

* Las dos marginales están dominadas por múltiplos constantes de $\mu$ y $\lambda$, respectivamente. Casi seguramente para $\pi$, z evita la unión U de todas las clases.
* Los módulos de la época j están entre $N_j^{1/3}$ y $N_j^{3/4}$. Se puede exigir $N_j^{1/3}>N_{j-1}$ y cualquier separación mayor dada de antemano.
* Para $\pi$-casi todo par hay un conjunto de j de densidad inferior positiva en que $q=Q_{N_j}(Y)$ se usa en la época j y
$$
                 n_j=q+a_q<2q\le N_j,\qquad
                 n_j\equiv z\pmod{\prod_{p\le N_{j-1}}p^j}.        \tag{1}
$$
Por tanto $q$ acierta con cociente menor que dos, y el mismo $n_j$ evita todas las clases anteriores a la época j. Para todo entero b fijo se tiene $n_j\equiv z\bmod b$ eventualmente en esa lista común.
* En dichos j, salvo finitos, hay al menos $K_j$ módulos menores que q y al menos $K_j$ módulos mayores que q de esa misma época que dan **ese mismo entero** en la forma $q'+a_{q'}=n_j$.
* Los enteros con algún acierto activado tienen densidad natural $\mu(U)<\eta$.

En particular no se puede omitir la condición de primer acierto en un intento de contradecir la existencia de la ley de [acoplar §1](acoplar.md) por sí sola. La construcción no da un fallo de densidad. Usaremos los bloques de [colorear](colorear.md) con parámetros variables y con las etiquetas codificadas en los factores del nivel siguiente.

## 2. Diseño de los bloques

En cada época j habrá $H_{j-1}$ grupos disjuntos de primos nuevos, empezando con $H_0=1$. Cada grupo tiene suma recíproca en $[L_j,L_j+L_j^{-4}]$, con $L_j$ entero tan grande como convenga y todos los primos mayores que $L_j^4$ y $N_{j-1}$. Usar $N_0=1$. Existen por divergencia de la serie. Al terminar una época se habrán fijado todos sus primos y parámetros antes de iniciar la siguiente.

En un grupo, llamar **alto** para x al suceso de tener más de $L_j+u_j\sqrt{L_j}$ coordenadas nulas módulo p. Son posiciones con resto cero, sin condición en las demás cifras. Usar un intervalo I de tallas de partes y otro J de tallas de soportes, redondeados hacia dentro,
$$
 I=[L_j-A_j\sqrt{L_j},L_j+A_j\sqrt{L_j}],\qquad
 J=[L_j+v_j\sqrt{L_j},L_j+(v_j+1)\sqrt{L_j}],
$$
donde $v_j>u_j>A_j>0$. Cada parte de talla en I recibe un color en $[1,H_j]$. Sólo cuentan partes del grupo correspondiente. Las tablas de colores se precisarán en §4.

Definir el siguiente suceso periódico $B_j$ en x. Empezar en el único grupo de la primera época. Mientras el grupo actual no sea alto, se puede pasar al grupo siguiente indexado por el color de **cualquier** parte de sus ceros de talla en I. Si no hay ninguna, esa ruta se termina. Se pide una ruta que llegue a un grupo alto por primera vez en j. También usaremos $B_j^*$, en que se olvida la condición de que los grupos anteriores no sean altos, manteniendo las elecciones de partes. Así
$$
             B_j^*\subseteq\bigcup_{i\le j} B_i .
$$
La distinción será útil para contar las colisiones.

## 3. Parámetros y probabilidad de subir

Escribir $\epsilon_j=2^{-j-14}\min(1,\eta)$, $\delta_j=\epsilon_j/(1+K_j)$ y $\rho_j=1-2^{-j}$. Exigiremos que, cualquiera que sea x, el número de rutas que salen de la etapa j sin haber encontrado un grupo alto hasta entonces sea a lo sumo $H_j^{\rho_j}$. Se permite contar con multiplicidad las elecciones de partes, incluso si tienen el mismo color.

Para diseñar los soportes Y trabajar con la ley $\lambda_0$ obtenida de $\lambda$ al condicionar a que todos los órdenes sean cero o uno. El suceso tiene probabilidad $\prod_p(1-1/p^2)>0$ y los indicadores siguen siendo independientes con probabilidades $1/(p+1)$. La talla de un soporte en un grupo, bajo $\lambda_0$, y la cantidad de ceros en él, bajo $\mu$, tienen ambas ley asintóticamente normal con centro $L_j$ y escala $\sqrt{L_j}$ al elegir $L_j$ grande con los demás parámetros de esa etapa fijos. En efecto los sumandos independientes están acotados, las dos medias y las dos varianzas son $L_j+O(L_j^{-3})$, y se aplica el teorema central del límite. Los errores pueden hacerse uniformes para todos los grupos en esa etapa, por el mismo argumento para cualquier sucesión de elecciones.

Fijar $A_j$ con probabilidad normal fuera de $[-A_j,A_j]$ menor que $\epsilon_j/2$. Para la primera etapa tomar $u_1>A_1$ suficientemente grande para tener $\mu(B_1)\le\delta_1$ al elegir $L_1$ grande. Tomar $v_1$ aún mayor, de modo que $(u_1+A_1)/(v_1-A_1)<\rho_1$. Se condicionará $\lambda_0$ desde el principio a que la talla del soporte del primer grupo pertenezca a J. Esto cuesta un factor constante finito porque el intervalo normal correspondiente tiene probabilidad positiva.

Para $j\ge2$ elegir constantes $\sqrt{\rho_{j-1}}<a_j<b_j<1$ con $a_j/b_j<\rho_j$. Se puede porque $\rho_j^2>\rho_{j-1}$. Con $H=H_{j-1}$ poner
$$
         u_j=a_j\sqrt{2\log H},\qquad v_j=b_j\sqrt{2\log H}.
$$
Pedir a la etapa previa que H sea suficientemente grande para que
$$
          u_j>A_j,\qquad (u_j+A_j)/(v_j-A_j)<\rho_j .
$$
Las probabilidades normales de superar $u_j$ y de caer en $[v_j,v_j+1]$ son, al crecer H, $H^{-a_j^2+o(1)}$ y $H^{-b_j^2+o(1)}$ por la densidad normal. Exigir H tan grande, y después $L_j$ tan grande para ese H, que las probabilidades por grupo satisfagan
$$
 \begin{split}
  \mu(\text{alto})&\le \delta_j H^{-\rho_{j-1}},\\
  \lambda_0(\text{talla del soporte en J})&\ge H^{-1}\log(1/\epsilon_j).
 \end{split}                                                        \tag{2}
$$
Pediremos además que las probabilidades de la segunda línea sean todas iguales entre sí salvo un factor $1+\epsilon_j$ entre la mayor y la menor. Es posible por convergencia al mismo límite positivo una vez fijado H.

Por independencia de los bloques y la cota del número de rutas, (2) implica $\mu(B_j)\le\delta_j$. Para la ley de órdenes la probabilidad de que **ningún** grupo tenga soporte de talla en J es a lo sumo $\epsilon_j$. La probabilidad bajo $\mu$ de que la cantidad de ceros esté en I se exige al menos $1-\epsilon_j$ por grupo, también en la primera etapa.

Para cerrar la inducción tomar
$$
  \frac{u_j+A_j}{2\rho_j}<D_j<\frac{v_j-A_j}{2},\qquad
  H_j=\left\lceil\exp(D_j\sqrt{L_j}\log L_j)\right\rceil .
$$
En un grupo que no es alto, el número de maneras de escoger una parte de sus ceros con talla en I es a lo sumo
$$
 \sum_{k\in I}\binom{\lfloor L_j+u_j\sqrt{L_j}\rfloor}{k}
 \le \exp\left(\left(\frac{u_j+A_j}{2}+o(1)\right)
                          \sqrt{L_j}\log L_j\right).
$$
Se usa la cota binomial con el tamaño complementario. El multiplicador de las rutas previas ya es fijo, y por tanto el número total está acotado por $H_j^{\rho_j}$ para $L_j$ grande. Podemos hacer $H_j$ arbitrariamente grande para las exigencias de la etapa siguiente. Todo este procedimiento sólo impone condiciones finitas en cada etapa.

## 4. Selección de los grupos y de las partes

Describimos primero la ley ideal, con sorteos auxiliares independientes que en §5 se leerán de factores del módulo. Partir de la ley $\lambda_0$ condicionada en el primer grupo como en §3. En cada etapa posterior hacer lo siguiente con los grupos cuyos soportes tienen talla en J. Si la probabilidad de ser tal grupo es p y el mínimo de esas probabilidades en la etapa es r, conservarlo con probabilidad $r/p$ usando un sorteo independiente por grupo. Así las marcas de conservación son Bernoulli independientes de la misma media r. Si no hay ninguno, registrar fallo. Si los hay, escoger uno por una permutación uniforme de los índices. El índice elegido $w_{j-1}\in[1,H_{j-1}]$ es uniforme dado que la etapa j no falla. El primer grupo es automático. Los fallos de este paso suman en probabilidad a lo sumo $\sum\epsilon_j$. Condicionar por ahora a que no haya ninguno en ninguna etapa. Esto es un condicionamiento por etapas independientes.

Escribir $S_j$ para el soporte en el grupo elegido en j, con $s_j=|S_j|\in J$. Condicionado a su tamaño y al grupo, su ley es la de los indicadores con parámetros $1/(p+1)$ a ese tamaño. La selección no observa las posiciones dentro de él. El color que se pedirá a ese grupo es **el índice $w_j$ del grupo elegido en la etapa siguiente**. Es uniforme e independiente de los datos hasta j. Así, antes de usar la tabla de la etapa j, se puede proceder en el siguiente orden para los datos pertinentes:

1. Dado el grupo de j, sortear $s_j$ y $S_j$ con las leyes indicadas.
2. Sortear k según la cantidad de ceros bajo $\mu$ en ese grupo condicionada a I. Sortear $w_j$ uniforme. Tomar un orden uniforme de las partes del grupo.
3. Entre las k-partes de $S_j$ de color $w_j$ tomar la primera T del orden, pero sólo si hay al menos $(1-\epsilon_j)\binom{s_j}k/H_j$ de ellas. Si no, registrar fallo.
4. Generar en el grupo un vector de restos con ceros exactamente en T y las demás posiciones independientes uniformes no nulas. En los grupos no elegidos de la etapa generar todos los restos según la ley uniforme sin restricciones.

Se permite sortear de antemano datos auxiliares para cada grupo posible, usando sólo los necesarios. Al pasar a la etapa siguiente se conserva su índice ya elegido. Los soportes en los grupos no elegidos no hacen falta en este procedimiento. Pueden conservarse con su ley condicional. En particular, no se están sorteando por segunda vez las marcas que determinan el índice $w_j$.

Para obtener las tablas fijas, operar como en [colorear §§2–4](colorear.md). Para $s\in J,k\in I$,
$$
 \binom sk/H_j\ge
 \exp\left(\left(\frac{v_j-A_j}{2}-D_j-o(1)\right)
                                    \sqrt{L_j}\log L_j\right).
$$
Para cada grupo la media sobre tablas de colores independientes uniformes de la probabilidad de fallo del paso 3, con los sorteos indicados en ese grupo, es a lo sumo $\epsilon_j$ si $L_j$ es grande, por la varianza binomial. Fijar una tabla con esa cota para cada grupo. En la ley ideal, condicionada al éxito de las selecciones de grupo, la probabilidad de algún fallo de la elección de partes es a lo sumo $\sum\epsilon_j$, por unión. Aquí los datos aleatorios pueden generarse incluso después de un fallo.

### Control de la ley de los restos

Condicionados al grupo, al tamaño s y a k, cada parte fija de S de talla k se elige, contando el posible fallo, con probabilidad a lo sumo $1/((1-\epsilon_j)\binom sk)$, por el color uniforme y la permutación del paso 2. Una k-parte uniforme de S, al promediar sobre S a tamaño s, tiene ley dominada por $1+\epsilon_j$ veces la del conjunto de ceros uniformes a tamaño k, aumentando $L_j$ si hace falta. En efecto en [colorear §2](colorear.md) ahora los s ensayos usan pesos $1/p$ en lugar de $1/(p-1)$. La ausencia de repeticiones cuesta $1+O(L_j^{-3})$ y la razón entre los pesos normalizados de una k-parte con los dos sistemas de pesos difiere de uno en $O(L_j^{-3})$, al ser $k\le2L_j$ y $p>L_j^4$.

Por la elección de k y la generación de los restos no nulos, la ley de salida en toda la etapa sobre el éxito de la elección de parte, **sin normalizar ese éxito**, queda dominada por
$$
                    C_j=\frac{1+\epsilon_j}{(1-\epsilon_j)^2}
$$
veces la ley uniforme. Vale para cada índice de entrada, promediando sobre el índice de salida. Esto basta para iterar: para cada lista finita de etapas, aplicar la dominación desde la última hacia atrás a un suceso producto, con la cota uniforme en su índice de entrada. Los datos de la etapa siguiente, dado ese índice, son independientes de los utilizados en esta etapa, salvo el propio índice. Por suma sobre puntos se cubre todo suceso en esos productos finitos. Podemos añadir los restos en todos los demás primos y las cifras superiores de todas las coordenadas mediante sorteos uniformes independientes, formando z. Sobre el éxito de todas las elecciones de partes, su subprobabilidad está dominada por $(\prod C_j)\mu\le 2\mu$, primero en cilindros y después en los borelianos. Es esencial que se promedie sobre el color al estimar la etapa **anterior** a la que éste designa.

## 5. Convertir los sorteos en datos del entero q

La ley de la que partimos para Y es $\lambda_0$ condicionada sólo en el primer grupo. Para el acoplamiento con los sorteos de este apartado trabajar **antes** de condicionar por el éxito de los grupos, y descartar los fallos al final.

En la etapa j poner
$$
       M_j=\prod_{p\le N_{j-1}}p^j .
$$
Una vez fijados los grupos y sus tablas, se conocen todos los sorteos auxiliares finitos de esa etapa. Incluir los del marcado y desempate de grupos, los de k y los órdenes para las partes, y los restos no nulos y uniformes necesarios del paso 4, siempre para todas las posibles elecciones. Incluir además cuantos dígitos uniformes independientes se necesiten para completar $z\bmod M_j$ a partir de lo que se podía leer antes. Ningún dígito se sortea dos veces. En particular las primeras cifras no determinadas por los grupos en los primos de la época anterior se pueden sortear ahora. Los sorteos de esta etapa no requieren saber todavía los primos de las posteriores. Para conocer $z\bmod M_j$ se necesitan las T hasta $j-1$, cuya última depende del grupo elegido en j, pero **no** la T de j.

Reservar a continuación una banda finita de primos frescos y disjunta de todos los grupos. A partir de los bits de soporte de Y en esta banda se puede simular la lista de sorteos con error de variación total a lo sumo $\epsilon_j$. En efecto la masa del mayor átomo de las entradas es el producto de los $p/(p+1)$, arbitrariamente pequeño al extender la banda. Ordenar esos átomos y redondear las sumas parciales de las probabilidades de salida a los límites de átomos más cercanos basta para una lista finita. Fijar la función simuladora. Se puede acoplar la salida con los sorteos ideales de modo que coincidan salvo probabilidad $\epsilon_j$, compartiendo las masas mínimas en cada valor. Hacerlo independientemente entre bandas y del resto de órdenes. La ley de Y no cambia y los sorteos ideales siguen independientes de los soportes de **los grupos**. Los demás dígitos de z, incluidos los de las bandas auxiliares, usan datos ideales propios y no una copia de los órdenes de Y en esos primos.

Sea $D$ una cota de los primos usados hasta aquí. Elegir $N_j$ tan grande como se requiera, imponiendo, con $P_j$ el producto de todos los primos en los grupos de la etapa j,
$$
     M_j P_j < N_j^{1/12},\qquad
     \prod_{p\le D}p<N_j^{1/12},\quad D<N_j^{1/100}.
$$
Las épocas sucesivas sólo utilizan primos nuevos por encima de este $N_j$. Sea $R_j$ el producto de los primos en todos los grupos desde el comienzo hasta j. Pedir además
$$
                R_j/N_j^{1/3}\le\delta_j.
$$

Los órdenes entre D y $N_j$ permiten asegurar que
$$
    N_j^{1/3}<Q_{N_j}(Y)\le N_j^{3/4}
    \quad\text{y su mayor factor primo está en }(N_j^{1/3},N_j^{1/2}]         \tag{3}
$$
en un conjunto de j de densidad inferior positiva casi seguramente. En efecto pedir que por encima de $N_j^{1/100}$ y hasta $N_j$ esté activo exactamente un primo, en $(N_j^{1/3},N_j^{1/2}]$. Su probabilidad es
$$
   \prod_{N_j^{1/100}<p\le N_j}\frac p{p+1}
           \sum_{N_j^{1/3}<p\le N_j^{1/2}} \frac1p ,
$$
acotada inferiormente por Mertens. Independientemente pedir que entre D y $N_j^{1/100}$ el logaritmo del producto activo sea a lo sumo $(\log N_j)/10$. Su esperanza es a lo sumo $(\log N_j)/100+O(1)$ por la suma de $\log p/p$, y basta Markov. Juntas las dos condiciones y la cota hasta D implican (3). Son ensayos independientes entre etapas con probabilidades separadas de cero. La frecuencia inferior positiva se deduce por varianza de la suma hasta J de orden $O(J)$, Chebyshev en los cuadrados e interpolación.

## 6. Las clases y la ley conjunta

Para una época j tomar los q libres de cuadrados que satisfacen las condiciones de tamaño y mayor factor de (3). Su factorización especifica los bits de Y hasta $N_j$. Mediante las funciones simuladoras, exigir que se puedan elegir los grupos hasta j y las partes hasta $j-1$, sin fallo. Se exige en particular la talla en J para el primer grupo. Esos datos determinan un valor $z_j\bmod M_j$ y la lista de grupos elegidos. Para $d_j$ el producto de los primos del soporte seleccionado en el último grupo, imponer
$$
                  n\equiv z_j\bmod M_j,\qquad n\equiv0\bmod d_j.
$$
Los módulos son coprimos y su producto es menor que q. Poner n igual a la primera solución en $[q,2q)$ y $a_q=n-q$. Es una sola clase. Cada primo exigido para las T de las etapas anteriores pertenece al soporte de q, y el resto de n en él es cero por la primera congruencia. También cada primo de $d_j$ divide a q y a n. Por tanto la clase completa $[a_q]_q$ está contenida en $B_j^*$, pues los índices de grupo son los colores de esas T y la última talla está en J. Si se falla al reconstruir los datos, no se asigna clase de este tipo para q.

Para controlar también la densidad natural añadiremos clases auxiliares, igualmente con una sola clase por módulo usado. Cada $B_i^*$ es unión finita de conjuntos de múltiplos de b, donde b es el producto de las partes de una ruta y de una parte de tamaño estrictamente mayor que el umbral del último grupo. Esto es literal porque en $B_i^*$ no hay restricciones de no ser alto. Para cada uno de esos b con $i\le j$, y cada primo
$$
                       N_j^{1/2}<r\le N_j^{2/3},
$$
usar la clase cero para $q=br$. Las repeticiones se toman sólo una vez. Puesto que $b\le R_j\le M_j P_j$, los tamaños son los indicados y los mayores primos distinguen estas clases de las anteriores. No hay conflicto entre épocas por la separación de los $N_j$.

En el espacio de la ley ideal con los acoplamientos de §5, restringir a que no haya fallos de grupos ni de partes ni errores de simulación, y además $z\notin\bigcup B_i$. El suceso tiene probabilidad positiva. Antes de condicionar en el éxito de los grupos, la probabilidad de algún fallo de grupo o de simulación no supera $2\sum\epsilon_j$. Condicionados los éxitos de grupos, la probabilidad de algún fallo de parte es a lo sumo $\sum\epsilon_j$ y la de caer en la unión de los $B_i$ **con las partes elegidas sin fallo** es a lo sumo $2\sum\delta_i$, por §4. No se necesita independencia de los errores de simulación respecto de estos sucesos.

Normalizar esa restricción da $\pi$, con las dominaciones anunciadas por §4 y el condicionamiento inicial de $\lambda$. Se tiene $U\subseteq\bigcup B_i$ y por tanto $z\notin U$. En los j de (3), el q de la trayectoria satisface todas las pruebas y las congruencias de (1). En particular $n_j$ evita los $B_i$ para $i<j$, porque todos sus primos ya se leen en $M_j$. También evita todas las clases de épocas anteriores, y pertenece necesariamente a $B_j$. Esto da la parte de (1) sin la afirmación de multiplicidad.

## 7. Densidad y colisiones

Poner $B=\bigcup B_i=\bigcup B_i^*$. Casi seguramente bajo $\mu$, para todo j hay algún primo auxiliar posterior que divide al punto, por independencia, Mertens y las bandas disjuntas. Por tanto casi todo punto de B pertenece a U, por las clases auxiliares del §6. En particular $\mu(U)=\mu(B)\le\sum\delta_i<\eta$.

La densidad natural inferior de la unión activada es al menos $\mu(U)$ por periodicidad de cada prefijo salvo finitos enteros iniciales. Para la superior, si $n\le X$ tiene acierto en la época j, entonces $N_j^{1/3}<X$ y $n\in\bigcup_{i\le j}B_i$. El conjunto $B_i$ es periódico de período $R_i$. Para $X>N_i^{1/3}$ tiene proporción hasta X a lo sumo $\delta_i+R_i/X\le2\delta_i$. La cola desde i grande es por tanto uniformemente pequeña y la unión de los $B_i$ hasta un corte fijo da la cota superior anunciada al hacer crecer el corte.

Para las colisiones contemos sólo las clases **no auxiliares** de la época j. Para $N=N_j$ y q de la época se tiene
$$
             \Pr_\pi(Q_N(Y)=q)\ll_\pi \frac1{q\log N}
$$
por la dominación por $\lambda$ y Mertens. Para cada $n\in B_j$ ordenar los q de esa época con $n=q+a_q$. Marcar los $K_j$ primeros y los $K_j$ últimos de su lista, o todos si no llega a haber tantos. El coste total de todos los marcados en esta probabilidad es a lo sumo
$$
 \frac{2C_\pi K_j}{\log N}
       \sum_{\substack{N^{1/3}<n\le N\\n\in B_j}}\frac1n
      \ll_\pi K_j\delta_j .
$$
Usamos $n<2q$ y la cota de cada prefijo de $B_j$ desde $N^{1/3}$ por sumación parcial. El error es sumable en j y por Borel–Cantelli se obtiene la última afirmación sobre las trayectorias. Incluso sin contar las clases auxiliares, se puede así hacer que la aplicación de q a su entero en (1) pierda una multiplicidad arbitrariamente grande.
