# Propagación con pérdidas en dos pasos

30 diciembre UTC. [Fuentes](frontera.md). Conservamos t, $m=t+s$, $\Delta$ y $L_A$ de [enlaces](enlaces.md). Llamaremos próximos a dos miembros distintos si se cortan en a lo sumo $m+\Delta$ puntos.

## 1. Un criterio estable

Supongamos que A tiene algún próximo y que para enteros $0\le c,d<s$
$$
 |L_A|\le 2t+s+c,\qquad |L_B|\le 2t+s+d
       \quad\text{para cada B próximo a A}.
$$
Si
$$
      \left(4\left\lceil\frac{t}{s-c}\right\rceil+3\right)
         (c+d)<s,                                              \tag{1}
$$
entonces $3r\ge16t$. Probaremos que se puede incluso restringir el segundo supuesto a algunos de los próximos.

Suponer $3r<16t$ y usar [cadena §1](cadena.md), en particular $1\le s\le s+\Delta<t$. Para B próximo a A, poner $P=A\cap B$. Si S es una t-parte de P, toda F que evita S es próxima a A y a B. En efecto $q=|P\cap F|\le|P|-t\le s+\Delta<t$. Tomar H que evite una t-parte de $B\cap F$ que contenga la triple intersección. Al añadir H tras B,F,A se añade al exceso al menos $2m-|B\cap F|+t$. Luego
$$
     |A\cap(B\cup F)|\le r+2-2m-t=2t+s+\Delta.
$$
Esto deja $|A\cap F|\le m+\Delta$ pues $A\cap B$ aporta los t puntos de S ausentes en F. También se puede intercambiar A con B.

## 2. Llegar a una parte pedida

Un paso desde B consiste en elegir una t-parte de P y pasar a cualquier F que la evite. Existe por la hipótesis de transversal. Su traza $P'=A\cap F$ está en $L_A$, tiene por lo menos $t+s$ puntos y omite, fuera de la t-parte indicada, a lo sumo c puntos más de $L_A$. De aquí también $|L_A|\ge2t+s$.

Para cualquier $T\subseteq L_A$ de tamaño al menos $t+c$, en a lo sumo $2\lceil t/(s-c)\rceil$ pasos podemos llegar a un B con $|P\cap T|\ge t$. Para verlo, si el valor actual es $b<t$, en el primer paso elegir una t-parte de P que contenga $P\cap T$. Para el segundo paso, de la nueva traza tomar una t-parte con el menor número posible de puntos en T.

Como $|P'\cap T|\le |T|-b$, el segundo conjunto de omisiones tiene a lo sumo $(|T|-b-s)_+$ puntos en T. La segunda traza conserva al menos
$$
     |T|-(|T|-b-s)_+-c\ge\min(t,b+s-c)
$$
puntos de T. Esta mejora uniforme prueba la afirmación.

En particular **cada arista E tiene al menos m puntos en** $L_A$. Si no, se sustituye c por el exceso real $c_A=|L_A|-(2t+s)$, que está entre cero y c. Los ausentes son al menos $t+c_A+1$ y encontramos una traza que contiene t de ellos. Por §1 E es próxima a A y sus m o más puntos de A pertenecen a $L_A$, contradicción. Esta prueba de cobertura no requiere ninguna cota para los próximos de A y se aplica también en cada B con la cota correspondiente d.

## 3. El error al cambiar de vecino

Empezar en un próximo $B_0$ con $|L_{B_0}|\le2t+s+d$. Para E arbitraria, aplicar §2 con $T=E\cap L_A$, que tiene al menos $m\ge t+c$ puntos. Añadir un último paso omitiendo t de T. Llegamos a B tal que $P=A\cap B$ omite al menos t puntos de E en $L_A$. El número total de pasos es a lo sumo
$$
                    D=2\lceil t/(s-c)\rceil+1.
$$
Escribir $Y_B=L_B\setminus A$ y análogamente para cada estado del recorrido. Cada Y tiene a lo sumo $t+d$ puntos por contener $L_B$ toda la traza P.

Fijemos antes de elegir E un $B_0$ para el que además $|A\cap B_0|\le m+c$, posible dando un paso preparatorio desde cualquier próximo. Cada traza posterior también tiene este tope, pues omite t puntos de $L_A$. En el paso desde un estado B a F, por §1
$$
       B\cap F\subseteq L_B\cap L_F,\qquad
       |A\cap B\cap F|\le |A\cap B|-t\le s+c .
$$
Así $|Y_B\cap Y_F|\ge t-c$ y el nuevo Y añade a lo sumo $c+d$ puntos. Se sigue $|Y_B\setminus Y_{B_0}|\le D(c+d)$ al final.

Por la cobertura del §2 en B resulta
$$
   m\le |E\cap L_B|
     \le |E\cap L_A|-t+|E\cap Y_{B_0}|+D(c+d).
$$
Por tanto $K=L_A\cup Y_{B_0}$ tiene talla a lo sumo $3t+s+c+d$ y cada arista en K tiene al menos $2t+s-D(c+d)$ puntos. Dos aristas que evitan i puntos de K se cortan en al menos $t+s-(2D+1)(c+d)+i>t+i$ puntos. Contradicción por [cadena](cadena.md).

En esta última prueba basta que exista un conjunto no vacío de próximos de A con trazas de tamaño a lo sumo $m+c$, satisfaciendo la cota sobre $L_B$ y cerrado bajo **alguna** elección de respuesta para cada t-parte de cada una de sus trazas. Los argumentos de cobertura en §2 no necesitan tal cierre en torno a los vecinos porque pueden usar la familia original completa.

## 4. Se pueden podar los contactos en A

Basta un conjunto $V\subseteq A$ de talla a lo sumo $2t+s+c$ que satisfaga
$$
            |V\cap B|\ge m \quad (B\text{ próximo a }A).
$$
En la hipótesis completa sobre los próximos se mantiene la cota sobre $L_B$. El ejercicio de propagación se hace con la traza $P=V\cap B$, y se omite S dentro de esa traza. El §1 vale porque $S\subseteq A\cap B$ y la condición de proximidad limita el tamaño de la intersección original. El §2 da $|V\cap E|\ge m$ para toda E. En efecto, si falla se toma $c_A=|V|-(2t+s)$ y se prueba que E es próxima, lo que ya da la contradicción por hipótesis.

En el §3 usar $Y_B=L_B\setminus V$. Se tiene $L_B\cap V=P$ por proximidad de A. Para el paso desde B a F, la parte de $B\cap F$ en V mide a lo sumo $|P|-t\le s+c$, y toda la intersección sigue dentro de ambos conjuntos locales. De aquí siguen iguales tanto el coste del cambio como la estimación de cobertura final. En la versión con una familia restringida basta exigir $|P|\le m+c$ y $|L_B\setminus V|\le t+d$ para sus estados y el cierre por alguna respuesta a cada t-parte de P. En efecto entonces $|L_B|\le2t+s+c+d$ y se puede aplicar §2 en B usando $c+d<s$. La garantía $|V\cap B|\ge m$ se mantiene para todos los próximos, pues se usa frente a E arbitraria.

## 5. Ahorro del primer avance

Siguiendo la [revisión](../review-616-propagacion.md), en (1) basta $4\lceil t/(s-c)\rceil-1$ en vez del coeficiente con $+3$. En §3 la traza inicial tiene en T por lo menos $2m-(2t+s+c)=s-c$ puntos. Se necesitan a lo sumo $\lceil t/(s-c)\rceil-1$ avances de dos pasos y el último paso, de modo que $D=2\lceil t/(s-c)\rceil-1$. Lo mismo vale en §4.
