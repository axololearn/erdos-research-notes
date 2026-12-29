# Dos sucesiones infinitas para los extremos, con colas exponenciales en cada escala

29 de diciembre de 2026 UTC. Candidata de IA para estudiar qué parte de [Erdős 153](https://erdosproblemaday.com/problem/153) pueden detectar los reescalados de los extremos. No prueba que el coste global pueda ser acotado. El antecedente finito de [Ruzsa, *Sumsets of Sidon sets*, §3](https://matwbn.icm.edu.pl/ksiazki/aa/aa77/aa7744.pdf#page=3) da un máximo de huecos de orden $N^{1/3}$ en el intervalo completo de las sumas, eligiendo el conjunto según N. Aquí se usan las **mismas** marcas para todos los cortes. En la cota del máximo se pierde un factor logarítmico. No se afirma prioridad.

## 1. Enunciado

Hay dos conjuntos infinitos E y F de enteros no negativos, ambos con cero, tales que

* E y F son de Sidon y sus diferencias positivas son disjuntas.
* Ambos tienen $\asymp T^{1/3}$ marcas hasta T, para todo T grande.
* Para $U,V\in\{E,F\}$, cualquiera de los dos signos y cada $X=2^j$ grande, j entero, tomar las posiciones
$$
 B_X=\{b\pm a\in[X,2X]:a\in U,\ b\in V,\ a,b\le 4X\}.
$$
Añadir las dos fronteras X y $2X$ y llamar g a las longitudes de los huecos consecutivos de esta lista sin repeticiones. Hay constantes positivas A y h para las que, simultáneamente,
$$
 \sum_g\exp(hg/X^{1/3})\le A X^{2/3}.                     \tag{1}
$$

En particular, el coste cuadrático de cada banda es $O(X^{4/3})$. Para $E+E$ y $F+F$ es el orden correcto por Cauchy y la cantidad de marcas. También se tiene $\max g=O(X^{1/3}\log X)$. La restricción a $4X$ sirve para poder cortar las sucesiones incluso al usar las diferencias.

## 2. Selección y borrado

Distinguir las dos etiquetas aun para sitios con el mismo valor numérico. Elegir ambos ceros. Elegir independientemente los sitios positivos m de ambas etiquetas con probabilidad
$$
                       p_m=c\,m^{-2/3}
$$
para una constante absoluta $0<c<1/2$ bastante pequeña. En esta primera muestra buscar todos los conflictos entre dos realizaciones distintas de una misma diferencia positiva, cada realización entre marcas de una misma etiqueta. Pueden ser realizaciones de etiquetas distintas. Borrar en cada conflicto todos los sitios que alcanzan su valor máximo. Se aplican los borrados simultáneamente, sin recuperar ningún sitio. El conjunto superviviente satisface la condición de diferencias por construcción. Los ceros quedan.

Un sitio positivo borrado de valor m pertenece a una relación lineal homogénea entre a lo sumo cuatro sitios etiquetados distintos, todos de valor a lo sumo m. Sus coeficientes son enteros no nulos de suma de módulos a lo sumo cuatro. En efecto, la igualdad de dos diferencias da esa relación, agrupando los términos repetidos. Un sitio que se cancelase obligaría a coincidir los dos extremos correspondientes y entonces las dos diferencias serían la misma realización.

Para cada X diádico llamar regular a la primera muestra si se cumplen ambas condiciones siguientes.

1. En $[0,4X]$ hay a lo sumo $C_0 cX^{1/3}$ sitios en total, con $C_0$ absoluto grande.
2. En $[X/4,4X]$, todo intervalo de longitud a lo sumo $X^{1/3}(\log X)^2$ tiene a lo sumo 20 sitios.

La primera falla con probabilidad $\exp(-\Omega(cX^{1/3}))$ o menor, por la suma de las medias y Chernoff. Para la segunda basta considerar $O(X)$ comienzos enteros y longitud redondeada hacia arriba, recortando a la banda. La media por intervalo es $O(c X^{-1/3}\log^2 X)$ y la probabilidad de 21 aciertos o más es a lo sumo la potencia 21 de la media por la cuenta de sublistas. Por sumabilidad sobre las potencias de dos, casi seguramente todas las escalas suficientemente grandes son regulares. La regularidad se conserva al quitar sitios.

## 3. Estimación para muchas ventanas

Fijar U,V, el signo y una familia de k ventanas disjuntas de enteros consecutivos dentro de $[X,2X]$, todas de longitud
$$
          d=\lceil R X^{1/3}\rceil,\qquad
          1\le R\le C_1\log X,\qquad 1\le k\le\lceil\log X\rceil .
$$
$C_1$ podrá ser cualquier constante fija. Escribir W para la unión. Probaremos, para X bastante grande según $c,C_1$,
$$
 \mathbb P(\text{regular y } B_X\cap W=\varnothing)
                  \le C_2\exp(-a_0 c^2 kR),                  \tag{2}
$$
con $C_2,a_0>0$ absolutos independientes también de $C_1$. Las constantes implícitas en las cuentas de este apartado son absolutas.

**Muchas parejas disjuntas en la primera muestra.** Como primer sitio tomar $x\in[X/8,X/4]$ de U y como segundo $y\in V$ con $y\pm x\in W$. Para cada x hay $kd$ sitios posibles y, todos en $[3X/4,3X]$. Se pueden encontrar en la primera muestra al menos $c_0 c X^{1/3}$ primeros sitios x con vecindades de segundos sitios disjuntas, salvo una probabilidad $\exp(-\Omega(c X^{1/3}))$, para $c_0>0$ absoluto pequeño. En efecto, ensayar sucesivamente sitios x sin revelar ningún y, descartando al encontrar un acierto x las posiciones de primeros sitios en $x+(W-W)$. Cada descarte elimina $O(k^2 d)$ posiciones, así que hasta conseguir el objetivo redondeado hacia arriba los descartes suman $o(X)$. Se pueden ensayar al menos $\lfloor X/16\rfloor$ sitios si no se alcanza la meta antes. Cada prueba nueva tiene probabilidad al menos $cX^{-2/3}$, independientemente de la historia en el sentido de cota condicional. Basta acoplar con ese número de ensayos de Bernoulli de parámetro $cX^{-2/3}$ y aplicar Chernoff.

Revelar ahora los segundos sitios. Para cada vecindad, de forma independiente, la probabilidad de al menos un acierto es $\gg c kd X^{-2/3}$, pues $kd X^{-2/3}=o(1)$ y cada sitio tiene probabilidad $\gg cX^{-2/3}$. Otro uso de Chernoff muestra que, salvo una probabilidad $O(\exp(-\Omega(c^2 k R)))$, existen al menos
$$
                   m=\lceil c_1 c^2 k R\rceil
$$
parejas disjuntas con $y\pm x\in W$, donde $c_1>0$ es absoluto y pequeño. Si el número antes de redondear es menor que uno se puede aumentar la constante multiplicativa en la probabilidad excepcional.

**Certificados externos.** Si hay m parejas pero ninguna sobrevive completa, fijar esas m por una regla cualquiera y para cada una un conflicto que borró uno de sus sitios. Todo sitio del conflicto está en $[0,4X]$. Colorear cada sitio positivo elegido de rojo o azul con probabilidades iguales y de modo independiente, y los ceros de azul. Una pareja resulta roja con todos los sitios de su conflicto ajenos a ella azules con probabilidad al menos $2^{-5}$. Con probabilidad al menos $1/64$ hay al menos $m/64$ de estas parejas. Basta comparar la esperanza con m veces la probabilidad buscada más $m/64$. No hace falta independencia entre los conflictos.

Condicionar sólo sobre los sitios azules, sin condicionar sobre las parejas ni sobre la regularidad de la muestra completa. Si la muestra completa era regular, los sitios azules también cumplen las dos cotas de regularidad. Una vez fijados los azules, en cada sitio positivo no azul la condición de ser rojo es independiente de las demás y su probabilidad es $p_i/(2-p_i)\le p_i$. Acotaremos el número de parejas posibles x,y con $y\pm x\in W$ que admiten una relación como en el §2 con al menos un sitio de la pareja y el resto exterior azul. Se incluyen relaciones innecesarias en esta cota.

* Si la relación usa sólo un sitio de la pareja, los otros a lo sumo tres sitios azules de la relación y sus coeficientes determinan ese sitio. Hay $O((cX^{1/3})^3 kd)$ posibilidades contando el compañero. Lo mismo acota el caso en que se usan ambos sitios con coeficientes que no son proporcionales a los de $y\pm x$. Dados los otros a lo sumo dos sitios, los coeficientes y el valor de $y\pm x$, el sistema determina ambos.
* Si se usan ambos con coeficientes proporcionales, el valor de $y\pm x$ lo determina una combinación de a lo sumo dos sitios azules. Como pertenece a $[X,2X]$ y la suma de módulos de los coeficientes restantes no supera dos, uno de esos sitios tiene valor al menos $X/2$. Fijados los coeficientes y el posible otro sitio, en cada ventana el sitio grande queda limitado a un intervalo de longitud a lo sumo d. La regularidad azul lo deja en $O(1)$ posibilidades. Hay por tanto $O(c X^{1/3} k)$ valores posibles, y a lo sumo $O(X)$ parejas por valor.

El número de parejas candidatas es en total $O((c^3+c)Xkd)$. Cada una tiene probabilidad condicional $O(c^2 X^{-4/3})$ de ser roja. La suma de estas probabilidades es $O(c^3 kR)$. Para
$\ell=\lceil m/64\rceil$, la probabilidad de $\ell$ candidatas rojas disjuntas es a lo sumo
$$
 \frac{(C_3 c^3 kR)^\ell}{\ell!}
        \le\left(\frac{e C_3 c^3 kR}{\ell}\right)^\ell.
$$
En efecto, para una familia disjunta se multiplican las probabilidades y se pueden ordenar sus parejas de $\ell!$ formas. Tomar c absoluto tan pequeño que la base de la última potencia no supere $1/2$. La cota vale para toda elección regular de azules. Multiplicar por 64 y añadir la probabilidad excepcional de la primera muestra prueba (2).

## 4. Del azar a una pareja fija de sucesiones

Poner $a=a_0 c^2$. Tomar $C_1>10/a$ fijo. Con $R_*=\lfloor C_1\log X\rfloor$ y $k=1$ en (2), por unión sobre comienzos enteros y sumabilidad, casi seguramente en las escalas grandes no hay ventanas vacías de esa longitud. Así, incluyendo las fronteras, ningún hueco supera $2C_1 X^{1/3}\log X$.

Para cada entero $1\le R\le R_*$ dividir la banda de enteros desde X en ventanas consecutivas de longitud $d=\lceil R X^{1/3}\rceil$, despreciando el resto final. Sea N su número y Z el número de ventanas vacías. Usar $k=\lceil\log X\rceil$ y promediar (2) sobre las subfamilias de k ventanas. Con $(z)_k=z(z-1)\cdots(z-k+1)$ se obtiene
$$
 \mathbb E\left[{\bf1}_{\rm regular}(Z)_k/(N)_k\right]
                    \le C_2 e^{-akR}.
$$
Elegir $0<b<a/2$ con $b C_1<1/4$. Se cumple $N e^{-bR}\ge 2k$ para X bastante grande. Si $Z>2Ne^{-bR}$ entonces $(Z)_k/(N)_k\ge e^{-bkR}$. La probabilidad de este exceso en una muestra regular es a lo sumo $C_2 e^{-(a-b)kR}$. Sumando sobre R y las potencias de dos X, casi seguramente $Z\le 2 N e^{-bR}$ simultáneamente en las escalas grandes. Se aplica todo lo anterior a las finitas elecciones de U,V y signo.

Cada hueco de longitud al menos $4d$ contiene estrictamente una ventana entera de la partición, sin que se use una misma ventana para dos huecos. Por tanto el número de esos huecos es $O(X^{2/3} e^{-bR})$. Para los huecos cortos basta que hay $O(X^{2/3})$ parejas posibles por regularidad. Agrupando las longitudes en bandas consecutivas de anchura $8X^{1/3}$, usando además el máximo ya demostrado, se obtiene (1) con $0<h<b/8$, con alguna constante A fija. Por Cauchy, el coste cuadrático en (1) fuerza $\gg X^{2/3}$ sumas distintas en cada banda de sumas propias. Cada conjunto tiene entonces $\gg X^{1/3}$ marcas hasta $2X$, y la cota inversa viene de la regularidad. Esto termina la prueba del enunciado.

## 5. Inserción en un conjunto grande

Sea H un Sidon de n enteros y diámetro $O(n^2)$, trasladado para tener mínimo cero. Sea $1\ll T=o(n^2)$. Se obtendrá un Sidon formado por una copia a escala constante de H salvo $O(T^{2/3})$ borrados, más $O(T^{1/3})$ marcas, cuyos huecos recortados por cada uno de los intervalos
$$
             [0,T],\quad [D-T,D+T],\quad [2D-T,2D]             \tag{3}
$$
cuesten $O(T^{4/3})$ en cuadrados, donde 0 y D son los nuevos extremos. La conclusión sobre borrados es útil para $T\le c_2 n^{3/2}$ con $c_2$ pequeño. Para $T=o(n^{3/2})$ se pierden $o(n)$ marcas del núcleo y el coste en cada intervalo de (3) es $o(n^2)$.

Cortar E y F a la altura $8\lceil T\rceil$ y llamarlos $E',F'$. Borrar de H una marca por cada diferencia positiva suya que aparezca en $E'$ o $F'$. La unicidad de las diferencias en H y el tamaño de los cortes dan la cuenta de borrados. Llamar $H'$ al resto. Tomar
$$
                 7 E',\qquad 7(H'+M)+1,\qquad D-7F'
$$
con $M=10\lceil T\rceil$, $D=7(\max H+2M)+3$. Los tres grupos son disjuntos y los extremos son 0 y D. Las seis sumas de dos clases entre 0,1,3 son incongruentes módulo siete. Dentro de cada grupo hay unicidad y las sumas mixtas de dos grupos fijos no se repiten porque sus diferencias positivas internas son disjuntas.

Para las franjas extremas sirven $7(E'+E')$ y $2D-7(F'+F')$. Para la central se usa $D+7(E'-F')$, con los dos signos según el lado de D. Las sumas y diferencias necesarias hasta $T/7$ quedan incluidas por el límite de $4X$ en (1). Explicamos el paso de bandas a intervalos completos pues añadir fronteras artificiales puede disminuir el coste. Cada banda diádica suficientemente grande contiene un sitio estrictamente interior. Al retirar sus fronteras, salvo la región inicial fija, cada hueco cruza a lo sumo una de ellas. Por $(u+v)^2\le2(u^2+v^2)$ se pierde como máximo un factor dos. La región inicial cuesta una constante que sólo depende de la elección de E,F. Se puede tomar la última banda completa y después recortar por el punto final requerido. Sumar $O(X^{4/3})$ en progresión geométrica y aplicar el factor $7^2$ da la conclusión. Las posiciones adicionales de la unión sólo subdividen los huecos.

Para $T=o(n^{3/2})$ el núcleo y el conjunto final tienen el mismo perfil débil de probabilidad en coordenadas normalizadas por sus respectivos diámetros. Esto se debe a los $o(n)$ cambios de marcas, a $T=o(n^2)$ y a $\max H\ge n(n-1)/2$. Los diámetros no normalizados sí difieren por el factor siete asintóticamente. En (3) sólo se controlan los tramos de los huecos tras recortarlos por los intervalos. El coste del resto puede ser enorme. El paso de $T\asymp n^{3/2}$ a las escalas mayores sigue pendiente.
