# Cuánto se pierde al bajar la base de la parábola

## 1. Enunciado

Sea p un primo impar, $p\le B\le2p$ una base entera y $f(x)=ax^2+bx+d$ en $\mathbf F_p$ con $a\ne0$. Identificamos cada elemento del cuerpo con su representante en $[0,p)$ en las expresiones enteras. Tomamos un subconjunto cualquiera E de filas de $[0,p)$ tal que
$$
                  \{Bi+f(i):i\in E\}
$$
sea Sidon en los enteros. Se permite variar f y E con p. Para todo intervalo I de filas consecutivas,
$$
 |E\cap I|\le \frac{1+B/p}{3}|I|+o(p). \tag{1}
$$
En particular la máxima razón asintótica entre cardinal y raíz de la longitud de un intervalo de tamaño comparable a $p^2$ que contenga esas marcas es a lo sumo $1/\sqrt2$. En efecto, si la amplitud en filas es $(s+o(1))p$, $s\in(0,1]$, y $B/p\to\beta$, el cociente es a lo sumo
$$
       \sqrt s\,\frac{1+\beta}{3\sqrt\beta}\le1/\sqrt2 .
$$
El extremo $B=2p$ es la construcción clásica de Erdős y Turán y la afirmación es estricta si $\beta<2$. Se permite añadir $o(p)$ puntos fuera de esta familia si el conjunto sigue siendo Sidon. Para el uso de (1) basta el caso de intervalos de $s>0$ por compacidad. Con $s=0$ el cardinal ya es $o(p)$ y no afecta a la conclusión en longitud comparable a $p^2$.

## 2. Sistema modular y mezcla de parejas

En el cuerpo, sean
$$
 y=x+h,\quad z=w-1-h,\quad
 f(y)+f(z)-f(x)-f(w)=B,\quad T=f(y)-f(x).
$$
La ecuación se escribe
$$
 (h+1)w=hx+h^2+h+\eta,\qquad \eta=(a-b-B)/(2a). \tag{2}
$$
Inicialmente se admiten $h=0,-1$, que aportan solo $O(p)$ ternas. Las dos parejas son $(x,y)$ y $(w,z)$. Para **cualesquiera** funciones F,G acotadas por uno en módulo, y cualesquiera m,n enteros fijos, se tiene para cada par cruzado $(u,v)$ con $u\in\{x,y\}$, $v\in\{w,z\}$,
$$
 \frac1{p^2}\sum_{(2)} F(u)G(v)e_p(mh+nT)
 ={\bf1}_{m=n=0}\mathbb EF\,\mathbb EG+o(1), \tag{3}
$$
con $e_p(t)=\exp(2\pi it/p)$ y medias uniformes. El error es uniforme en F,G y f.

Basta probarlo para $(x,w)$ y $(x,z)$. La sustitución
$$
 (x',y',w',z')=(-y,-x,-z,-w),\quad f'(u)=f(-u)
$$
preserva h y cambia los signos de B y T, y da las dos parejas restantes. La prueba en el cuerpo sirve para B arbitrario.

Para $(x,z)$ hay una única solución
$$
 h=(z+1-\eta)/(x-z-1)
$$
salvo $O(p)$ soluciones o pares degenerados en total. Es decir, si $x=z+1$ la ecuación es imposible o $x=\eta$ y h es libre. Para frecuencias cero esto basta. Para las demás, fijado $x\ne\eta$, la fase racional $mh+n(ah^2+(2ax+b)h)$ tiene un polo en $z=x-1$ de orden dos si $n\ne0$ y uno en otro caso. Al restar la fase para dos filas distintas no se cancelan estos polos. La suma sobre z del carácter aditivo de la diferencia es $O(\sqrt p)$ por Weil. Cauchy en z tras quitar G da así $O(p^{7/4})$ antes de normalizar, contando trivialmente los $O(p)$ pares de filas excepcionales.

Para $(x,w)$, la ecuación en h es
$$
 h^2+(x+1-w)h+\eta-w=0,\qquad
 Q_x(w)=(x+1-w)^2+4(w-\eta)
$$
con discriminante $Q_x$. Como polinomio en w, este último tiene discriminante $16(\eta-x)$. Los $Q_x,Q_{x'}$ para dos filas distintas sin degeneración tienen conjuntos de raíces distintos. Salvo $O(p)$ pares estos conjuntos son disjuntos, porque una raíz w prescribe una ecuación cuadrática mónica en $x'$.

En frecuencias cero el número de raíces en h es $1+\chi(Q_x(w))$ para el carácter cuadrático con $\chi(0)=0$. Cauchy en w y Weil para $\chi(Q_x Q_{x'})$ dan la cota de error. Para las otras frecuencias aplicamos Cauchy en w a la matriz
$$
 K(x,w)=\sum_{h\text{ solución}}e_p(mh+nT).
$$
La correlación de dos filas genéricas es una suma de carácter aditivo sobre
$$
                s^2=Q_x(w),\qquad s'^2=Q_{x'}(w).
$$
Es geométricamente irreducible por las clases cuadradas independientes (raíces simples y disjuntas). Su modelo proyectivo liso tiene género acotado por Riemann–Hurwitz para la cubierta biquadrática de la recta de w. La carta afín es lisa y se agregan a lo sumo cuatro puntos al infinito. Las dos raíces h y $h'$ se escriben usando s y $s'$ respectivamente, con $2h=w-x-1+s$. Por la ecuación cuadrática,
$$
 mh+nT=(m+n(a(x-1+w)+b))h+na(w-\eta).
$$
Así la diferencia de fases no es constante, ya que el coeficiente de s es no nulo como función de w y $1,s,s'$ son linealmente independientes sobre $\overline{\mathbf F}_p(w)$. Solo tiene polos en el infinito y de orden acotado, luego para p grande no es de la forma $g^p-g+$ constante. El [teorema de Bombieri, véase §3.2](https://www.mdpi.com/2227-7390/4/2/32) da $O(\sqrt p)$ para la correlación. Los pares excepcionales aportan $O(p)$ cada uno. Como antes, la desigualdad de Cauchy deja $O(p^{7/4})$, lo que prueba (3).

## 3. Escoger un acarreo entero

Pasamos a una subsucesión donde $B/p\to\beta<2$ y los extremos de I, divididos por p, convergen a los de un intervalo J de longitud s positiva. Para fila u escribimos su perfil
$$
                 P_u=(u/p,f(u)/p)
$$
en el toro unidad de dimensión dos. La distribución de los perfiles tiende a Lebesgue por sumas cuadráticas de Gauss. Si $D(u)={\bf1}_{u\notin E}$, las medidas de perfiles ponderadas por D, con normalización $1/p$, tienden tras otra subsucesión a una medida $\nu$ dominada por Lebesgue.

La consecuencia precisa de (3) es la siguiente. Para cualquier par cruzado y pesos en cada extremo iguales a 1 o D, la medida ponderada de
$$
           (P_u,P_v,h/p,T/p)
$$
sobre las ternas (2) con normalización $p^{-2}$ converge al producto de las dos medidas límite de los perfiles y Lebesgue en las dos últimas coordenadas. Basta absorber caracteres de perfiles en F,G y aplicar el criterio de Fourier. En particular se pueden imponer restricciones de borde nulo que involucren también los otros perfiles, reconstruidos módulo uno mediante
$$
 P_y=P_x+(h/p,T/p),\qquad
 P_z=P_w+(-(h+1)/p,B/p-T/p).
$$
El error de sustituir $1/p$ por cero y $B/p$ por su límite al ensayar fronteras nulas se controla por vecindades arbitrariamente pequeñas de esas fronteras.

Sea $l=1-\beta/2$ y $0<\epsilon<\min(l,s)/10$. Restringimos a
$$
 \epsilon<h/p<2\epsilon,\qquad
 |T/p-\beta/2|<\epsilon,\qquad P_x,P_w\in J_\epsilon\times(0,l-3\epsilon),
$$
donde $J_\epsilon$ elimina $3\epsilon$ de cada extremo de J. Para p suficientemente grande se tiene en enteros
$$
 y=x+h,\quad z=w-h-1,\quad
 f(y)=f(x)+T,\quad f(z)=f(w)+B-T .
$$
En efecto, con los márgenes indicados no hay desbordamiento en ninguna suma y $T,B-T$ están estrictamente entre 0 y p. Por consiguiente
$$
      (By+f(y))+(Bz+f(z))=(Bx+f(x))+(Bw+f(w)).
$$
La igualdad es no trivial porque $y+z=x+w-1$ y la aplicación de las filas a las marcas es inyectiva. Al menos uno de los cuatro vértices debe estar borrado.

Condicionamos a esta restricción, de masa límite positiva para cada $\epsilon$. Primero p crece y después $\epsilon$ tiende a cero. Denotamos
$$
 L_0=\nu(J\times(0,l))/(sl),\qquad
 H_0=\nu(J\times(\beta/2,1))/(sl).
$$
Las probabilidades de borrado de x y w tienden a $L_0$, las de y y z a $H_0$. Para todo par cruzado la probabilidad de ambos borrados tiende al producto correspondiente. En efecto, al fijar los dos últimos parámetros, cada perfil del par se exige en su propia caja, la de x o w o su trasladada. Para una coordenada alta la traslación en la fila tiende a cero y la de altura tiende a $\beta/2$. Como $\nu$ es dominada por Lebesgue, las cajas trasladadas tienen los límites indicados uniformemente en esa restricción. La normalización común es el área de la ventana de los parámetros por el cuadrado del área de una caja. No se usa independencia dentro de la misma pareja.

## 4. Cuatro eventos

Para cada árbol generador del ciclo bipartito de los cuatro pares cruzados, la suma de los indicadores de borrado menos la suma de los productos sobre sus tres aristas es al menos uno. En efecto cuenta componentes del subbosque inducido por los borrados, no vacío. Promediando sobre los cuatro árboles y pasando a los límites,
$$
 1\le2(L_0+H_0)-\tfrac34(L_0+H_0)^2.
$$
En particular $L_0+H_0\ge2/3$. Las dos cajas son disjuntas por $\beta\ge1$. Se han perdido al menos $sl(2/3)=(2-\beta)s/3$ de masa total de filas. Esto prueba (1) en toda subsucesión y por tanto uniformemente.
