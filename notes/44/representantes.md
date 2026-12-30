# Las colisiones de Costas en un intervalo de enteros

30 de diciembre UTC. [Frontera](frontera.md). Considerar la notación de [Costas](costas.md) para q primo p, que tiende a infinito. Se permite variar todos los parámetros con p. Sea $L=p(p-1)$, y sea g una raíz primitiva módulo p.

## 1. Proposición

Supongamos $n=2rd=o(p^{1/4})$, y
$$
                   h\le(1/8-\eta)\,p/(nr)
$$
con $\eta>0$ fijo. Para cada $x\in D$ elegir un representante entero $u_x$ con
$$
         g^{u_x}=x,\qquad u_x=f_i(x)\pmod p\quad(x\in C_i).
$$
Los representantes pertenecen a un mismo intervalo de longitud a lo sumo $L+o(L)$, con comienzo libre. Supongamos que forman un conjunto Sidon de **enteros**.

Entonces para p suficientemente grande el modelo sobre las clases se completa a una única fórmula
$$
                    f_i(x)=b+c x^s\quad(x\in C_i),
       \qquad c\ne0,\quad (s,p-1)=1.
$$
Se habla de igualdad de valores en cada clase y no se afirma igualdad en el cuerpo de funciones.

## 2. La posición de salida y la diferencia

Fijar $\lambda\in\mathbf F_p^\times\setminus\{1\}$ y las funciones $g_i(X)$ de Costas §3. Todas son no constantes. En efecto, si alguna fuese constante, en esa clase todos los pares $(x,\lambda x)$ conservados darían la misma diferencia entera módulo L por el teorema chino del resto. Hay al menos $(p-1)/r-2h$ pares, cantidad que tiende a infinito. En el intervalo de diferencias, de longitud inferior a $4L$, hay a lo sumo cuatro representantes, imposible por Sidon. Los grados son menores que p, así que hay separabilidad.

Supongamos que existe una componente geométrica definida sobre $\mathbf F_p$ del producto $g_i(X)=g_j(Y)$ distinta de los gráficos de Costas (1). Trabajemos en su normalización C. Las dos proyecciones tienen grados entre uno y n y el género es a lo sumo $(n-1)^2$. Escribir $x=a_iX^r$, $y=a_jY^r$. Se omiten los ceros y polos de X,Y y los polos de las cuatro funciones de segunda coordenada evaluadas en $x,\lambda x,y,\lambda y$, en total $O(n^2)$ puntos geométricos. Quedan $(1+o(1))p$ puntos racionales por Hasse–Weil.

Si B es el comienzo del intervalo, las posiciones de partida y la diferencia común, normalizadas y tomadas módulo uno, son
$$
   A_x=\frac{\log_g x}{p-1}-\frac{f_i(x)}p-\frac BL,\qquad
   A_y=\frac{\log_g y}{p-1}-\frac{f_j(y)}p-\frac BL,\qquad
   T=\frac{\log_g\lambda}{p-1}-\frac{g_i(X)}p.
$$
En efecto para un residuo u se tiene $u/L=u/(p-1)-u/p$. Las posiciones de llegada son $A_x+T,A_y+T$ módulo uno. Se consideran todos los puntos racionales de este abierto, antes de aplicar los borrados de D.

Cada pareja $(A_x,T)$ y $(A_y,T)$ es equidistribuida en el toro bidimensional. Para la primera, una frecuencia fija $(a,b)\ne(0,0)$ da, salvo constante de módulo uno, la suma en C del carácter mixto
$$
    \chi(X)^{ra}\ e_p(-a f_i(a_iX^r)-b g_i(X)),
    \qquad \chi(g)=e^{2\pi i/(p-1)},\quad e_p(z)=e^{2\pi iz/p}.
$$
Si $a\ne0$, en un cero de X en C el orden de $X^{ra}$ es distinto de cero y de valor absoluto a lo sumo $rn|a|<p-1$. Así el factor de Kummer es geométricamente no trivial. Su orden es primo con p, mientras que el de Artin–Schreier divide a p, por lo que no hay cancelación. Si $a=0$, la fase aditiva es no constante de grado a lo sumo $n^2<p$ en C, con algún polo de orden entre 1 y $p-1$. No es de la forma $Z^p-Z$ más constante sobre la clausura.

La cota para esta suma es $O((n^2+1)\sqrt p)=o(p)$. En detalle, en el abierto anterior el producto de los dos haces de caracteres es liso de rango uno con monodromía finita. La ramificación de Kummer es moderada. El conductor de Swan del factor aditivo en cada punto se acota por el orden del polo de la fase, de suma $O(n^2)$. La fórmula de Grothendieck–Ogg–Shafarevich, la afinidad y la no trivialidad geométrica dan dimensión $O(n^2)$ en cohomología de soporte compacto de grado uno y cero en los demás grados. Aplicar la fórmula de trazas y el peso a lo sumo uno en grado uno. Para la segunda pareja se usa $g_j(Y)$ y la otra proyección. Esto prueba la equidistribución por Weyl sin exigir independencia triple.

## 3. Proporción de colisiones enteras

Tomamos representantes de las fases en $[0,1)$. Salvo $o(p)$ puntos, las cuatro posiciones quedan fuera de la franja inicial de amplitud $o(1)$ donde la elección de un representante un periodo más adelante sería posible. Esto se deduce de las dos equidistribuciones, también para las llegadas, acotando primero por una franja fija y luego haciéndola tender a cero.

Para $T<1/2$ la proporción de puntos en los que falla $A_x+T<1$ es, sobre **todos** los puntos, $\int_0^{1/2}t\,dt+o(1)=1/8+o(1)$ al incluir esa restricción sobre T. Igual para y. Por unión quedan al menos $1/4-o(1)$ con ambas llegadas sin cruzar el fin del periodo y $T<1/2$. Simétricamente, cuando $T>1/2$ quedan al menos $1/4-o(1)$ cruzando ambos. Así en al menos $(1/2-o(1))p$ puntos las dos diferencias de representantes coincidirían como enteros, ambas $LT$ o ambas $L(T-1)$, si se conservaran sus cuatro marcas.

Los gráficos diagonales quitan a lo sumo $2nr$ puntos, como en Costas §2. En el resto $x\ne y$. La supresión de h entradas del dominio elimina a lo sumo $4nrh$ puntos, pues una entrada ausente en cualquiera de las cuatro posiciones restringe la coordenada de la proyección correspondiente a no más de r valores y cada fibra tiene a lo sumo n puntos. La hipótesis sobre h deja al menos $(4\eta-o(1))p$ colisiones enteras no triviales, contradicción.

Por tanto se cumple Costas (1) para todo cociente $\lambda\ne1$. Desde ahí se aplica la media de Frobenius de §2 y el argumento de polos de §3 de aquella nota, que ya no usan las cotas numéricas de borrados. Se obtiene la fórmula de §1.
