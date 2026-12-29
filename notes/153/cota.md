# Una cota de 30.5841 para la media de los cuadrados de los huecos de las sumas de un conjunto de Sidon

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 153](https://erdosproblemaday.com/problem/153). En todo conjunto de Sidon A de n enteros, ordenar las $t=n(n+1)/2$ sumas de pares no ordenados, incluidos dobles, como $s_1<\cdots<s_t$. Se obtiene
$$
 \liminf_{n\to\infty}\frac1t\sum_{i<t}(s_{i+1}-s_i)^2\ge 30.5841
$$
para cualquier sucesión de esos conjuntos. La pregunta de si el límite es infinito sigue abierta.

**Procedencia.** [Bendkule, §3](https://aixiv.online/abs/2612.03871) dio una cota de 28.0121 y [Prieto](https://erdosproblemaday.com/submission/yxb9hh) comunicó una de 30.14. La [prueba de mrm-vdb](https://github.com/mrm-vdb/sidon-gap-bounds/blob/main/proof.md) anuncia la fracción $152910491032464648367873346597/4999999999999991210001021150$, entre 30.58209 y 30.58210. Tomamos de ese trabajo el argumento de los seis desplazamientos, los pesos y las desigualdades locales. Para situar las fronteras macroscópicas partimos de sus valores aproximados. Damos una fórmula distinta para las escalas pequeñas y todos los datos necesarios para el certificado. La modificación aquí es certificar el operador de Schur mediante una aproximación de las **primitivas** de su función test. La partición, su escala entera y el vector que se verifica quedan especificados abajo. La mejora cuantitativa es pequeña. No se afirma prioridad bibliográfica.

## Reducción a dos desigualdades locales

Trasladamos el mínimo de A a cero y llamamos D a su máximo. Sean $B=A+A$, $E=(A-A)\setminus\{0\}$ y $P_j(X)$ el número de pares de X con diferencia j. Para j positivo fijo,
$$4P_j(B)=P_j(E)+O(n).$$
En efecto, los recuentos ordenados de sumas y de diferencias tienen las mismas autocorrelaciones por reordenación de las cuatro marcas. El primero es $2\mathbf1_B-\mathbf1_{2\cdot A}$ y el segundo es $\mathbf1_E+n\mathbf1_{\{0\}}$. Los términos de corrección cuestan $O(n)$ porque j no es cero. Tomar
$$W=(40,26,8,-4,-6,-2),\qquad T_0(X)=\sum_{j=1}^6W_j P_j(X).$$

Se emplean los siguientes pares de coeficientes de mrm-vdb,
$$
 (c,d)\in\{(-6,0),(4,2),(36,10),(41,12),(83,33),(88,36),(120,60),(130,68)\},
$$
$$
 (a_k,b_k)=(47,104),(51,124),(63,196)\text{ para }k=4,5,6,
 \quad (a_k,b_k)=(10k+5,5k(k+1))\text{ para }k\ge7 .
$$
Para un entero u no negativo poner $w(u)=\sum_{j=1}^6 W_j\operatorname{bit}_{j-1}(u)$, desde el bit menos significativo.

1. En el recorrido de E de izquierda a derecha, el estado u antes de una posición contiene los seis indicadores anteriores, el más cercano en el bit cero. Al leer el indicador z, el estado pasa a $v=(2u+z)\bmod64$. Para cada par c,d existe un potencial en esos 64 estados con $zw(u)\ge cz-d+V(v)-V(u)$.
2. Para B se parte de un estado u impar tras haber leído un punto. Al recorrer un hueco $g\ge1$, el estado pasa a $v=(2^g u+1)\bmod64$. Para cada par a,b existe un potencial con $5g^2-w(2^{g-1}u)\ge ag-b+V(v)-V(u)$.

El [programa de verificación](../../experiments/153/independent/check_30584.py) construye potenciales por relajación y verifica explícitamente todas las desigualdades, para k de 4 a 7 y $g\le9$ en la segunda familia. Para esos k, todo $g>9$ tiene el mismo estado final y cobro de interacción que 9 y aumenta $5g^2-ag$. Para $k>7$ basta el potencial cero. Si $g>6$ no hay interacción y $5(g-k)(g-k-1)\ge0$. Para $g\le6$ la holgura mínima entre $k\ge7$ está en $k=7$ y se comprueba por separado.

Pueden elegirse los pares por intervalos en particiones fijas de $[-1,1]$ para las diferencias divididas por D y de $[0,2]$ para las sumas divididas por D, usando el inicio de cada hueco. El estado no se reinicia al cruzar una frontera. El potencial telescopa en cada intervalo con pérdida acotada independiente de n. La suma de las interacciones da $T_0(E)$ y $T_0(B)$ respectivamente, pues se cobra cada par en su extremo derecho.

## Normalización

Pasar a una subsucesión que realice un límite inferior finito Q. Los huecos suman $2D$, así que $D=O(n^2)$ por Cauchy, y la unicidad de diferencias positivas da $D\ge n(n-1)/2$. Podemos suponer $D/n^2\to L>0$ y que las probabilidades empíricas de las marcas divididas por D tienen límite débil. Este límite tiene densidad p en $[0,1]$ con $\int p^2\le L$. En efecto, sumar a cada marca los enteros de 0 a $h-1$, con $n=o(h)$ y $h=o(D)$. Los recuentos resultantes tienen suma nh y suma de cuadrados a lo sumo $nh+h(h-1)$ por unicidad de diferencias. Convertirlos en densidades de probabilidad constantes sobre celdas de ancho $1/D$ da norma al cuadrado a lo sumo $D(nh+h(h-1))/(nh)^2\to L$ y el mismo límite débil. Se aplica compacidad débil en $L^2([0,2])$ y el límite se apoya en $[0,1]$.

Las medidas empíricas de B y E normalizadas por t y $n^2$ convergen a las densidades de suma y diferencia de dos muestras independientes de p, ya que las diagonales pesan $O(1/n)$. Las fronteras de las particiones no tienen masa límite. El hueco máximo es $O(n)=o(D)$ por la hipótesis sobre Q, luego las sumas de longitudes de huecos ponderadas por a dan integrales de Riemann al dividir por D. Sumando las desigualdades locales y usando $4T_0(B)=T_0(E)+O(n)$, se deduce, con todos los núcleos escalados por 10,
$$
 10 Q\ge M L-\int_0^1\int_0^1 [2b(x+y)-c(x-y)]p(x)p(y)\,dx\,dy,
 \qquad M=4\int_0^2 a-\int_{-1}^1 d.
$$
El factor de a procede de $2D/t\to4L$, el de c de $n^2/(2t)\to1$ y el de d de $D/(2t)\to L$.

## El operador y el certificado nuevo

Elegir a,b simétricos respecto de 1 y c,d pares. Los intervalos se describen al final. Definir $C=30.5841$ y el operador T de núcleo simétrico
$$
 10C+2b(x+y)-c(x-y)>0
$$
sobre $[0,1]$. Basta hallar una función $f>0$ acotada y separada de cero con $Tf\le M f$. En efecto, multiplicando por el núcleo la desigualdad $2p(x)p(y)\le p(x)^2 f(y)/f(x)+p(y)^2 f(x)/f(y)$ e integrando se obtiene $\langle p,Tp\rangle\le M\int p^2\le ML$. La desigualdad previa da $Q\ge C$ porque $\int p=1$.

Para cualquier función simétrica v respecto de $1/2$, sustituir y por $1-y$ sólo en la parte c. Resulta la misma acción sobre v que con el núcleo de suma
$$H(s)=10C+2b(s)-c(s-1),\qquad s=x+y.$$
En $[0,1]$ la función H es decreciente en sentido amplio y en $[1,2]$ se refleja. Es una constante positiva $H_*=10C+78$ más 888 contribuciones escalonadas de pesos positivos $w_r$ sobre los intervalos extremos de longitud r. Hay 885 radios distintos. Si $F(z)=\int_0^z v$ para $z>0$ y F vale cero para $z\le0$, se tiene
$$
 (Tv)(x)=H_* F(1)+\sum_r w_r\{ F(r-x)+F(r-1+x)\}. \tag{1}
$$
La reflexión conserva la simetría. La fórmula sólo se aplica a funciones simétricas. No se supone que p lo sea.

Tomar la función escalonada simétrica v de [este testigo](../../experiments/153/independent/test_values.txt) en la partición que se indica abajo. Nuestra función test es $f=Tv$. Es positiva, acotada y separada de cero por (1). Denotar por P la operación de sustituir una función por su media en cada celda. El programa verifica
$$
 Pf\le 529.0016\,v,\qquad
 \int_0^z f\le(1+1/700000)\int_0^z Pf \quad(0\le z\le1). \tag{2}
$$
La segunda cota es sobre primitivas. Por (1), $Tf\le(1+1/700000)T(Pf)\le(1+1/700000)529.0016 f$. El coeficiente es menor que
$$M=5290024888916228480/10^{16}.$$
Así se prueba la afirmación.

Para comprobar (2) en cada celda $I=[l,u]$ de la primera mitad, poner $h=u-l$, $U_I=2\int_I f$ y
$$
 O_I=\sum_r w_r\{F(r-l)-F(r-u)+F(r-1+u)-F(r-1+l)\}.
$$
Por monotonía de F la oscilación de f sobre I no supera $O_I$. Al integrar $f-Pf$ hasta un punto en la celda, las celdas completas anteriores no contribuyen. Si el tramo parcial tiene longitud t, la integral en valor absoluto es a lo sumo $t(h-t)O_I/h$, por diferencia de las medias de los dos tramos. Usar $hO_I/4$ y dividir por la integral acumulada de Pf anterior a I da la pérdida relativa $hO_I/(2\sum_{J<I}U_J)$. En la primera celda se usa $tO_I$ y se divide por $tU_I/(2h)$, con el origen trivial. La segunda mitad se obtiene por simetría, pues el error absoluto es el mismo en z y $1-z$ y el denominador aumenta. El programa comprueba que todas las pérdidas son a lo sumo $1/700000$.

## Partición explícita

Trabajar en coordenadas enteras de denominador $D_0=10^{16}$. Para c,d sobre el intervalo de diferencias, comenzar con $(-6,0)$ y avanzar a la pareja siguiente de la lista por cada radio que supere el valor absoluto del argumento. Los siete radios son

$$ (8803,8136,5618,3959,2480,940,600)/10000. $$

En $[0,1]$ para a,b, recorrer el intervalo desde 1 hacia 0. Empezar en $k=4$. Pasar sucesivamente a $k=5,6,7,8,9,10$ en las fronteras

$$ (4382,3225,2422,1864,1477,1197)/10000. $$

Desde $i=10$, pasar de i a $j=i+\max(1,\lfloor i/80\rfloor)$ en la frontera

$$
 \frac{1}{D_0}\left\lfloor D_0\left(\frac{4000}{579(i+j+1)}\right)^2\right\rfloor.
$$

Detener los cambios al alcanzar por primera vez un índice al menos $10^6$ y mantener ese par de coeficientes hasta cero. Reflejar con respecto a 1 para el otro lado del intervalo de sumas. Los valores en las fronteras son irrelevantes. El [cálculo de la partición](../../experiments/153/independent/partition.py) comprueba que las fronteras tienen el orden estricto requerido. La fórmula de los pasos pequeños surgió de comparar los cambios de las tangentes con la aproximación empírica $0.579\sqrt{s}$ para la correlación normalizada cerca del extremo. Sólo se usan los valores racionales explícitos en la prueba.

Para la malla de v, en coordenadas enteras de denominador $D_0$, partir de cero y reemplazar x por $\min(D_0/2,x+\max(1,\lfloor x/300\rfloor))$ hasta la mitad. Las 9621 celdas sucesivas reciben en orden los enteros del [vector de prueba](../../experiments/153/independent/test_values.txt). Se reflejan la malla y los valores para la segunda mitad. En las variables del programa las longitudes se miden en coordenadas enteras y el núcleo se multiplica por 1000. Por eso el cociente de la media de f entre v incorpora una división por $1000D_0$. En las pérdidas relativas los factores de escala se cancelan.

## Reproducción exacta

Usar Python 3.10 o posterior desde la raíz del proyecto, sin paquetes externos y con las aserciones activas.

```sh
python3 -E -s -B experiments/153/independent/check_30584.py
```

El programa comprueba los doce sistemas locales, el orden de las fronteras, la cantidad de sumandos y de radios distintos, la masa, los valores positivos del vector, las medias y las pérdidas relativas de cada celda. La tabla F integra exactamente v. La tabla J integra el doble de F. Dentro de cada celda F es lineal, así que la regla del trapecio para J es exacta. El programa evalúa ambas también en los cortes interiores de las celdas. No se usa coma flotante para decidir ninguna desigualdad.

## Búsqueda del testigo

Se incluye el [programa de búsqueda](../../experiments/153/independent/search.cpp) para explicar el origen de los enteros. Se iteró el operador proyectado y se normalizó por el valor de la última celda de la primera mitad. La prueba no exige convergencia. Una compilación distinta podría redondear algún entero de otra manera. Las comprobaciones anteriores usan el vector entero suministrado.

```sh
cd experiments/153/independent
c++ -std=c++17 -O3 search.cpp -o search
python3 partition.py | ./search 300 30.5841 45 > candidate.txt
```
