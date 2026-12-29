# Una cota de 30.672 mediante diferencias con punto medio cerca de un extremo

29 de diciembre de 2026 UTC. Mejora cuantitativa para [Erdős 153](https://erdosproblemaday.com/problem/153). Esta demostración utiliza la reducción, las líneas locales, los pesos y la partición de [la nota de 30.5841](cota.md), con los antecedentes que allí se indican, en particular la [prueba de mrm-vdb](https://github.com/mrm-vdb/sidon-gap-bounds/blob/main/proof.md). La mejora incorpora la posición conjunta de las dos marcas que realizan cada diferencia. La divergencia que pide el problema sigue abierta.

**Proposición.** En cualquier sucesión de conjuntos de Sidon de n enteros, si $s_1<\cdots<s_t$ son sus sumas distintas incluyendo dobles, $t=n(n+1)/2$, entonces
$$
 \liminf_{n\to\infty}\frac1t\sum_{i<t}(s_{i+1}-s_i)^2\ge 30.672.
$$

## 1. Dónde se puede cobrar una interacción adicional

Usar la [notación de la primera prueba](cota.md). El conjunto A tiene extremos 0 y D, sus sumas forman B y sus diferencias no nulas forman E. Como antes, $P_j(X)$ cuenta pares de X con separación j para j positivo. Conservar las líneas $(a_k,b_k)$ sobre los huecos de B, su índice $k=k(z)$ para la posición normalizada z del inicio del hueco, las líneas $(c,d)$ de E y los pesos $W=(40,26,8,-4,-6,-2)$, extendidos por cero a $j>6$.

Para $5\le m\le64$, sea $r_m$ la frontera de paso de $m-1$ a m al acercarnos a 0 desde 1 en la partición de las sumas. Se tiene $k(z)\ge m$ en los extremos $[0,r_m]$ y $[2-r_m,2]$ salvo la posible convención en las fronteras. Los radios son menores que $1/2$. Escribimos $B_m^-$ y $B_m^+$ para las sumas que al dividir por D pertenecen a esos dos intervalos respectivamente.

Se añaden pesos enteros $\alpha_m\ge0$, con $\alpha_5=1,\alpha_6=4,\alpha_7=3$. Para $8\le k\le64$ se define
$$
 w_j^-=W_j+\sum_{5\le m<k}\alpha_m(m-j)_+,\qquad
 \alpha_k=\min_{1\le g<k}
 \left\lfloor\frac{5(k-g)(k-g+1)-\sum_{j=g}^{k-1}w_j^-}{(k-g)(k-g+1)/2}\right\rfloor .
$$
El [programa](../../experiments/153/extremos/local.py) genera estos enteros y el [verificador](../../experiments/153/extremos/check.py) comprueba su signo y las desigualdades que siguen. En total hay 38 pesos estrictamente positivos.

La desigualdad local de B sigue siendo cierta cobrando en lugar de $W_j$ los pesos
$$
 w_{j,k}=W_j+\sum_{5\le m\le\min(k,64)}\alpha_m(m-j)_+ .
$$
Para $k=4$ es la desigualdad anterior. Para $5\le k\le7$, la verificación construye de nuevo los potenciales sobre las historias de seis bits y examina todos los estados impares y los huecos del 1 al 9. Los huecos mayores conducen al mismo estado que 9 sin interacciones y aumentan $5g^2-a_kg$. Para $8\le k\le64$, todos los pesos son no negativos y nulos en $j\ge k$. En el extremo derecho de un hueco g sólo pueden cobrarse interacciones de distancia $j\ge g$ con lo ya recorrido. Si $g<k$, su suma no supera
$$
 \sum_{j=g}^{k-1}w_{j,k}\le5(k-g)(k-g+1)=5g^2-a_kg+b_k .
$$
Para $g\ge k$ el último miembro es no negativo. Para índices mayores que 64 los pesos quedan fijos y para $g<64$ el último miembro aumenta con k. En todos los casos de índice al menos 8 basta potencial cero.

Al sumar las desigualdades de B, aparte del cobro anterior $T_0(B)$ se obtiene al menos
$$
 \sum_{m=5}^{64}\alpha_m\sum_{\sigma\in\{-,+\}}
 \sum_{j=1}^{m-1}(m-j)P_j(B_m^\sigma)-O(1).\tag{1}
$$
Si un par está en uno de los dos intervalos, el inicio del hueco que termina en el segundo elemento del par también lo está. Las coincidencias exactas con una frontera sólo afectan a un número acotado de cobros. Los potenciales de las historias siguen telescopando en cada intervalo de índice constante, como en la primera prueba.

## 2. Qué diferencias generan esas interacciones

Fijar m y escribir $r=r_m$. Elegir un ancho $s=s_m\in(0,r)$ que se especificará después. Definir
$$
 Y^-_m=\{a-c\ne0:a,c\in A,\ a+c\le rD,\ |a-c|\le sD\}.
$$
Para $Y^+_m$ reflejar las marcas por $a\mapsto D-a$ en la misma definición. La condición $a+c\le rD$ localiza el punto medio de las dos marcas. Permite incluso que una de ellas supere $rD/2$.

Para todo $1\le j<m$ se cumple
$$
 P_j(Y^-_m)\le 4P_j(B^-_m)+O(1).
$$
En efecto, tomar dos diferencias $a-c$ y $d-b$ de $Y^-_m$ en ese orden y con separación positiva j. Se obtiene
$$
 (c+d)-(a+b)=j,\qquad (c+d)+(a+b)\le2rD .
$$
Ambas sumas están en $B^-_m$ salvo que la mayor pertenezca a $(rD,rD+j/2]$, intervalo con $O(1)$ enteros. Para cada par de sumas fijado, la unicidad de sumas de Sidon deja a lo sumo dos ordenaciones de cada pareja de sumandos. Esto da el factor cuatro, también en la excepción. La reflexión prueba la misma cota para el otro extremo.

Por otra parte, quedándonos sólo con pares consecutivos de $Y=Y_m^\sigma$ y acotando su diámetro por $2sD$ se tiene
$$
 \sum_{j=1}^{m-1}(m-j)P_j(Y)\ge m(|Y|-1)-2sD .
$$
En cada hueco g se usa $(m-g)_+\ge m-g$ y el caso vacío es inmediato. Al multiplicar (1) por cuatro, el cobro adicional es pues al menos
$$
 \sum_m\alpha_m\big(m(|Y_m^-|+|Y_m^+|)-4s_m D\big)-O(1).\tag{2}
$$
Una diferencia puede pertenecer a varios de los conjuntos Y. Cada m utiliza su propio sumando en $w_{j,k}$.

## 3. Paso a la cota integral

Tomar la subsucesión de límite inferior finito Q de la [primera prueba](cota.md), con $D/n^2\to L$, densidad límite p de las marcas, $\int p=1$ y $\int p^2\le L$. La unicidad de las diferencias no nulas implica que $|Y^-_m|/n^2$ converge a la integral de $p(x)p(y)$ sobre
$$
 R_m^- = \{(x,y)\in[0,1]^2:x+y\le r_m,\ |x-y|\le s_m\}.
$$
La diagonal y las fronteras tienen masa límite cero. Reflejar ambas variables para obtener $R_m^+$. El argumento de normalización de la primera prueba multiplica por cuatro la suma de desigualdades en B y divide por $n^2$ para que el lado izquierdo tienda a $10Q$. Por (2) se obtiene
$$
 10 Q\ge M' L-\iint \big[2b(x+y)-c(x-y)-K(x,y)\big]p(x)p(y)\,dx\,dy,
$$
donde
$$
 M'=M-4\sum_m\alpha_m s_m,\quad
 K(x,y)=\sum_m m\alpha_m\big({\bf1}_{R_m^-}(x,y)+{\bf1}_{R_m^+}(x,y)\big).
$$
Aquí $M=5290024888916228480/10^{16}$ es la constante anterior. Usaremos $C=30.672$ y el operador S de núcleo simétrico
$$
 10C+2b(x+y)-c(x-y)-K(x,y).
$$
Es estrictamente positivo. En efecto, $c\le130$, $b\ge104$ y cada descuento de $m\alpha_m$ está contenido en el soporte del escalón positivo $2(b_m-b_{m-1})$ de la parte de suma. Se verifica $m\alpha_m\le b_m-b_{m-1}$ en cada paso. Así basta certificar $Sf\le M'f$ con f acotada y separada de cero, por el mismo argumento de Schur. No se supone simetría de p.

## 4. Control de primitivas con los descuentos

Para $v$ simétrica respecto de $1/2$, escribir $F(z)=\int_0^z v$ si $z>0$, con valor cero para $z\le0$. En $0\le x\le1/2$ la acción es
$$
 (Sv)(x)=(10C+78)F(1)+\sum_r w_r\{F(r-x)+F(r-1+x)\}
 -\sum_{m:2x\le r_m+s_m} m\alpha_m\{F(U_m(x))-F(L_m(x))\}.
$$
Los $w_r$ y r son las 888 contribuciones positivas de la [fórmula original](cota.md), esta vez con la constante modificada. En esta mitad sólo intervienen las regiones $R_m^-$. Los extremos de la sección vertical son
$$
 L_m(x)=\max(0,x-s_m),\qquad U_m(x)=\min(r_m-x,x+s_m).
$$
La acción en la otra mitad se obtiene por simetría.

Tomar la función escalonada simétrica v dada por el [vector entero](../../experiments/153/extremos/test.txt), poner $f=Sv$ y denotar por P las medias en las celdas. El verificador comprueba
$$
 Pf\le525.3982\,v,\qquad
 \left|\int_0^z(f-Pf)\right|\le\varepsilon\int_0^z Pf\quad(0\le z\le1),\qquad
 \varepsilon=1/700000.\tag{3}
$$
Para aplicar la segunda desigualdad, agrupar los términos por signo en la fórmula de S, de forma que los términos negativos sean únicamente $-m\alpha_m F(U_m(x))$. Al usar la primitiva G de Pf, su magnitud total N es a lo sumo $S(Pf)(x)$. En efecto $G(U_m(x))\le G(r_m-x)$ y el escalón con radio $r_m$ procedente de b tiene coeficiente al menos $2m\alpha_m$. Los demás términos positivos sólo aumentan el margen. Por (3), la suma de valores absolutos da
$$
 |S(f-Pf)(x)|\le\varepsilon(S(Pf)(x)+2N)\le 3\varepsilon S(Pf)(x).
$$
Se concluye que
$$
 Sf\le (1+3\varepsilon)525.3982\,f < M'f.
$$

## 5. Datos exactos y reproducción

Con $D_0=10^{16}$, los radios $r_m$ tienen numerador entero $R=D_0 r_m$. Elegir
$$
 s_m=\big(R-2\lfloor 2R/5\rfloor\big)/D_0.
$$
Se obtiene $M'=5254068855694369928/10^{16}$. Usar la malla de la primera prueba con sus 9621 celdas por mitad y añadir para cada m con peso positivo los cortes $s_m,(r_m-s_m)/2,(r_m+s_m)/2$ en la primera mitad y sus reflejos en la segunda. Todos los cortes son múltiplos de $1/D_0$ y quedan 9735 celdas por mitad.

En cada celda $[l,u]$ donde el descuento está activo, las dos funciones $L_m,U_m$ son afines de pendiente $0,1$ o $-1$. Para cada una de ellas, digamos $\theta$, el doble de la integral de $F(\theta(x))$ en la celda es $|J(\theta(u))-J(\theta(l))|$ si la pendiente es no nula, donde $J$ es dos veces la primitiva de F. Para pendiente cero es $2(u-l)F(\theta(l))$. El coste adicional para acotar la oscilación de f es
$$
 m\alpha_m\left(|F(U_m(u))-F(U_m(l))|+|F(L_m(u))-F(L_m(l))|\right).
$$
En las demás operaciones se siguen exactamente las cotas de oscilación y de primitivas de la [primera prueba](cota.md), que ya controlaban el valor absoluto del error mediante las medias de los dos tramos de cada celda. El verificador usa enteros, longitudes multiplicadas por $D_0$ y núcleo multiplicado por 1000.

Desde la raíz del proyecto, con Python 3.10 o posterior, sin paquetes externos y con las aserciones activas, ejecutar

```sh
python3 -E -s -B experiments/153/extremos/check.py
```

El [verificador](../../experiments/153/extremos/check.py) importa también las líneas originales, la partición y la comprobación local de la carpeta vecina [independent](../../experiments/153/independent/). No requiere ningún testigo anterior. Para repetir opcionalmente la búsqueda numérica del vector, sin garantía de redondeos idénticos, usar

```sh
cd experiments/153/extremos
c++ -std=c++20 -O3 solve.cpp -o solve
python3 -B input.py | ./solve 30.672 45 > candidate.txt
```

La malla y el vector de prueba son datos fijos. Ninguna convergencia numérica se presupone.
