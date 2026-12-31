# Ninguna extracción afín de la construcción con anclas resuelve el 195

31 de diciembre UTC. [Comparación](frontera3.md). Una manera de usar las pocas progresiones de una enumeración es muestrear copias afines, pasar a una subsucesión y comprobar que el orden límite aún tiene pasados finitos. Aquí clasificamos las escalas que impiden ese procedimiento para [la construcción con anclas de peso sumable](finito.md), incluso con la regulación de §4.

## 1. Resultado

Sea $\prec$ cualquiera de las enumeraciones de [finito §§2–4](finito.md) con los pesos $w_a=(1+|a|)^{-2}$ y con la función radial concreta de §2 o la construida por la integral de §4. Sea
$$
                   x_i=A+Bi,\qquad i\in\mathbb Z,\quad B\ne0.
$$
A y B son enteros arbitrarios que pueden ir cambiando a lo largo de una sucesión. Comparar índices por sus imágenes en $\prec$. En cualquier límite puntual de estos órdenes ocurre al menos una de dos alternativas.

* Algún i tiene infinitos predecesores.
* Hay progresiones aritméticas en orden de **todas** las longitudes finitas.

Por límite puntual entendemos que cada pareja de índices se compara de manera estable a partir de cierta etapa. Esto trata incluso elecciones adaptadas de la progresión de muestreo, con cualquiera de los signos. No excluye combinar comparaciones de varias muestras ni modificar las etiquetas antes de comparar.

Abreviamos la clave de la construcción como
$$
       Q(x)=f(\log L(x))+G(x)+\sum_aw_a U_a(x,L(x)),
       \qquad L(x)=\log_2(4+|x|).
$$
Aquí $f'(s)>0$ para s grande y $1/f'(s)$ es no decreciente, de Lipschitz acotado, y crece a infinito. En particular $f'(s)\gg1/s$.

## 2. En una clase

En una clase C módulo $2^e$, las contribuciones del sumatorio son constantes fuera de los casos $C\subseteq C_a$ o $C_a\subsetneq C$. Para el segundo caso su suma tiene oscilación a lo sumo
$$
              \sum_{a\in C,\ r_a>e} w_a\ll4^{-e}.
$$
En efecto $2|a|+2>2^e$ y las etiquetas están espaciadas por $2^e$. En el primero hay a lo sumo un a **perteneciente a C**, por $2|a|+2\le2^e$. Para $x\ne a$ el numerador $\nu_2(x-a)-r_a$ es menor que $L(x)$ por $|x-a|\le(4+|x|)2^{r_a}$. No hace falta truncar. Las otras anclas con $C\subseteq C_a$ y $a\notin C$ dan una contribución conjunta $J/L(x)$ con numerador constante en C, pues entonces $\nu_2(x-a)<e$ no varía. En particular $0\le J\le e\sum w_a$.

Si A,B permanecen fijos, para cada longitud k se obtienen progresiones de k términos en orden entre los índices. Elegir un primo impar p que no divida a B y un entero $u\in[2^l,2^{l+1})$ con $pu\equiv1\pmod{2^l}$. Tomar los índices $u+j2^l$ para $0\le j<k$. Sus imágenes x comparten una clase módulo $2^l$. Cualquier representante a de esa clase satisface $pa\equiv pA+B\bmod 2^l$ sin igualdad como enteros. Luego $|a|\gg_{p,A,B}2^l$. El mismo argumento a cada nivel $j<l$ muestra que un ancla con $\nu_2(x-a)=j$ satisface $2^j\le|p(a-A)-B|\ll_{p,A,B} 1+|a|$, así que $j-r_a$ está acotado superiormente y $J=O_{p,A,B}(1)$. La oscilación del sumatorio es $O_{p,A,B,k}(4^{-l}+1/l^2)$ y la de G a lo sumo $3^{-l}$. Los módulos sucesivos de las imágenes tienen cociente mayor que $1+c_k$ para l grande, con $c_k>0$, así que la ganancia radial en cada paso es $\gg_k1/(l\log l)$. Por tanto se obtienen los órdenes pedidos.

## 3. Escalas divergentes

Pasar libremente a subsucesiones. Resta $\max(|A|,|B|)\to\infty$. Suponer que $A/B$ converge en la recta extendida a c. Con
$$
     L=\log_2(4+\max(|A|,|B|)),\qquad
     \delta=\frac{|B|}{\max(|A|,|B|)}
$$
y salvo el posible índice $i=-c$, tenemos, para cada i fijo,
$$
     L_i=L(x_i)=L+\delta(\ell_i+o(1)).
$$
Si c es finito, $\ell_i=\max(1,|c|)\log_2(|i+c|/\max(1,|c|))$. Si $c=\pm\infty$, $\ell_i=\pm i/\log 2$ con ese mismo signo. Lo segundo se sigue por desarrollo de la diferencia de los dos logaritmos, pues el sumando 4 es común.

Poner $e=\nu_2(B)$. Si e permanece acotado, la separación de las imágenes de dos índices fijos distintos es en un nivel acotado. Al igualar las L en sus claves, todos los sumandos de la serie favorecen débilmente la comparación de G y el coste de restituirlas es $O_i(1/L)$ por [finito §2](finito.md). Así, entre índices pares e impares, exceptuado a lo sumo un índice, se impone la preferencia entre hijos del nodo común a nivel e. Ésta es fija en una subsucesión, dejando infinitos predecesores a cada miembro del segundo hijo.

## 4. Un ancla activa

Supongamos $e\to\infty$. En la clase común de las imágenes módulo $2^e$ usar §2. Si hay un ancla a del primer caso perteneciente a la clase común, escribir
$$
   W=w_a,\quad m=e-r_a,\qquad z=(a-A)/B.
$$
Si falta tomar $W=m=z=0$. Siempre $0\le m\le e\le L$, y z tiene denominador impar. Por diagonalización estabilizar los residuos de z módulo cada potencia fija de dos. Salvo a lo sumo un índice adicional, las valoraciones $\nu_2(i-z)$ se estabilizan en valores finitos $v_i$. Cada valor entero no negativo se realiza en una clase de índices módulo $2^{v_i+1}$.

Escribir $G(x_i)=G_*+3^{-e}G_i$ quitando las primeras e cifras comunes, con $0\le G_i\le1$. Pasar a límites $G_i\to g_i$ para cada i. Si $i\equiv j\bmod 2^l$, se tiene $|g_i-g_j|\le3^{-l}$. Además en la separación al nivel l, es decir $l=\nu_2(i-j)$, la diferencia tiene módulo al menos $3^{-l-1}$. Las orientaciones entre pares e impares son siempre comunes a todos esos pares.

Poner
$$
   u=f'(\log L),\quad R=(Wm+J)/L,\quad S=u-R,\qquad
   D=\max(W,L3^{-e},|S|\delta,u\delta^2/(2L)).
$$
Salvo los índices excepcionales, al restar una constante $Q_*$ común a todos (que puede cambiar en la sucesión) se obtiene
$$
   L(Q(x_i)-Q_*)=S\delta\,\ell_i+\frac{u\delta^2}{2L}\ell_i^2+Wv_i+L3^{-e}G_i+o_i(D).        \tag{1}
$$
En efecto, el error $O(L4^{-e})$ de las anclas menores es $o(D)$. En la principal el numerador es $m+v_i$. Con $t=L_i-L$ queda
$$
   L\left(\frac{W(m+v_i)+J}{L_i}-R\right)=Wv_i-Rt+R t^2/L+O_i(W/L+R\delta^3/L^2).
$$
La variación radial multiplicada por L es $ut-ut^2/(2L)+O_i(u\delta^3/L^2+u^2\delta^2/L)$ por la condición sobre $1/f'$ (en argumentos a distancia $O_i(\delta/L)$ la derivada varía en $O_i(u^2\delta/L)$). Usar $R=u-S$, $u=o(1)$ y $t=\delta(\ell_i+o(1))$ tras sumar. Se obtiene (1) incluso con cancelación lineal exacta.

## 5. Clasificación

Al dividir (1) por D y pasar a una última subsucesión, toda desigualdad estricta entre
$$
      H_i=\alpha\ell_i+\eta\ell_i^2+\beta v_i+\gamma g_i,\qquad
      \eta,\beta,\gamma\ge0,\quad\max(|\alpha|,\eta,\beta,\gamma)=1
$$
se conserva en el orden límite de los índices no excepcionales.

Si $(\alpha,\eta)\ne(0,0)$, fijar k y tomar $i_j=i_*+j2^l$ para $1\le j\le k$ con $v_{i_*}=0$. Para l grande no hay excepciones y todas las valoraciones siguen siendo cero. Las diferencias consecutivas de las $\ell_{i_j}$ son del mismo signo y de módulo separado de cero. Como sus argumentos tienden juntos a uno de los dos infinitos, esto sigue valiendo al aplicar el polinomio no constante. El error de las $g_{i_j}$ es a lo sumo $3^{-l}$. De ahí una progresión de k términos en uno de los dos sentidos.

Si $\alpha=\eta=0$ y $\beta>0$, un índice de valoración bastante grande tiene clave estrictamente mayor que todos los de valoración cero. Si sólo queda $\gamma$, tomar los dos hijos par e impar. En ambos casos quedan infinitos predecesores, como se quería.

La segunda alternativa en sí permite muchas progresiones finitas sin pasar a una sola progresión infinita. No se requiere intercambiar límites en la sucesión original y en k.
