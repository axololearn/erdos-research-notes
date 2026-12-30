# Continuar la recta de Shearer después de limitar la pendiente

30 de diciembre de 2026 UTC. Partimos de [Lopez, suplemento §§4,15](https://github.com/Javilop/erdos-719/tree/1d8622bdf05648b45ec4fdc3a14cf222511188e3/supplements/marked-pairs) y la [cota de Shearer para grafos sin triángulos](https://www.sciencedirect.com/science/article/pii/0012365X8390273X).

Este argumento baja a 12288 la talla de partida para un ahorro de 1.004 por fila empaquetada. [El teorema y sus consecuencias](#5-el-caso-de-12288-puntos-por-fila) se dan en §5. La construcción y la geometría del muestreo se usan en la versión de Lopez. Aquí se dan primero las sustituciones en dos lugares de su prueba.

## 1. Contar aristas rojas de dos clases

En un grafo finito marcar b aristas rojas y dentro de ellas marcar $b_*$ con una segunda señal. Sean n el orden, d el grado medio, T el total de triángulos y t los triángulos que no tienen roja o tienen **una sola roja y sin segunda señal**. Poner
$$
                  B=\tfrac32(b+b_*)+t .
$$
Al borrar la vecindad cerrada de v, llamar $L_v,J_v$ a las pérdidas de aristas y de B. Todas las señales se conservan en los objetos no borrados. Se cumple
$$
          \sum_v J_v\ge3T,\qquad
          \sum_v(L_v+J_v)\ge nd^2.                                   \tag{1}
$$
En efecto cada triángulo incluido en t desaparece en sus tres vértices. De los demás triángulos, cada arista roja desaparece al borrar la vecindad del tercer vértice. Cada triángulo no incluido en t tiene al menos dos rojas o una de señal doble, así que pierde al menos tres por esa cuenta. No se repite el par de una roja y un vértice común pues determina el triángulo. La suma de los $L_v$ es la suma de los cuadrados de los grados menos $3T$ como en Lopez.

## 2. La función de soporte

Para $y>1$, $C=y(y+2)$, poner
$$
 F(d)=
 \begin{cases}
 (2y-d/2)/C & 0\le d\le y,\\
 \displaystyle\frac{d}{(d-1)^2}\left[\log(d/y)+\frac1d-\frac1y+
           \frac{3(y-1)^2}{2C}\right]& d>y .
 \end{cases}
$$
Entonces
$$
                 \alpha\ge n F(d)- B/C.                              \tag{2}
$$
El tramo lineal con todas las rojas de señal doble da la desigualdad (1) del suplemento. La novedad consiste en prolongar la función sin aumentar el precio de los defectos B.

En el tramo superior F resuelve $(d+1)F+(d^2-d)F'=1$, coincide en valor y primera derivada en y y cumple $F'<0$ por encima de y. En efecto $F'(y)=-1/(2C)$ y $F$ es positiva por la fórmula o por la misma ecuación. En un primer cero de la derivada se tendría $(d^2-d)F''=-F-3dF'<0$, imposible. Además $G=-F-3dF'$ vale cero en y y en todo cero a partir de y su derivada por la derecha es $-4F'>0$. Así $F''\ge0$ a la derecha de y. Globalmente F es convexa, $-2F'\le1/C$ y
$$
       1-(d+1)F-(d^2-d)F'\ge0
$$
pues en la recta la izquierda da $(d-y)^2/C$.

Para la inducción tomar el término $nF(d)$ igual a cero en el vacío. Tras borrar la vecindad cerrada de v, extender cualquier independiente por v y usar la hipótesis inductiva y la tangente en d. Con $e=nd/2$ se obtiene
$$
 \alpha\ge 1+(n-1-d_v)(F-dF')+2(e-L_v)F'-(B-J_v)/C .
$$
Promediar y usar (1) da una ganancia respecto al lado derecho de (2) de al menos $1-(d+1)(F-dF')-2d^2 F'\ge0$. En grafos aleatorios, escribiendo $N=\mathbb E n>0$, se deduce
$$
     \mathbb E\alpha\ge N F(2\mathbb E e/N)-\mathbb E B/C               \tag{3}
$$
por la tangente en el cociente de medias.

## 3. Aplicación al muestreo de Lopez

Para precisar la aplicación, un contacto es una fila con dos a cuatro propietarios dentro del empaquetamiento máximo M de m filas. Los propietarios de cualquier fila son los miembros de M con los que comparte cara. Se fijan x e Y según la comparación de cargas (5L) explicada en §5. Los candidatos son los de §10 de Lopez, parejas de contactos que no se tocan, con un propietario común llamado centro. Los demás propietarios son los auxiliares y cada auxiliar del primer contacto difiere en al menos tres puntos de cada auxiliar del segundo. Dos candidatos entran en conflicto cuando algún contacto de uno toca a alguno del otro, incluida la igualdad.

Se usa el muestreo de §12 del suplemento. Dar a un contacto con 2, 3 o 4 propietarios masa $t_B$ igual a h, j o u respectivamente, según §5 de esta nota. Con centro v, poner $g_v=\max(\theta,\sum_{B\text{ de }v}t_B)$, donde se suma sobre todos los contactos de la subfamilia de trabajo con ese propietario. Al candidato $P=(v;B,E)$ asignar $\mu(P)=2t_Bt_E/g_v$. Muestrear propietarios independientemente con probabilidad s y guardar el candidato si se han muestreado sus a auxiliares y una moneda independiente de probabilidad $As\mu(P)/s^a$ lo permite. No se condiciona el centro. Una familia independiente en el grafo de conflictos seleccionado tiene tamaño a lo sumo el número de propietarios muestreados, pues si excediese esa cantidad, sustituir todos los propietarios muestreados y los centros empleados por los dos contactos de cada candidato daría un empaquetamiento mayor que M.

Las expresiones usadas de Lopez son
$$
\begin{aligned}
 z_0 &=1-\theta/4-16kh-2p/Y, & B_0&=4s(4p+k),\\
 C_0 &=8s(1/Y+2(k+1)h)+8hB_0/(\theta Y),\\
 U &=9p/Y+12(k+4)h+36j/s,\\
 V &=336h+(16h/\theta)(9kp/(2Y)+18j/s),\\
 W &=(2/\theta)(5184h^2/s+216hj/s^2+27j^2/s^3),\\
 R_0&=4(1+3s)\max(h,j/s,u/s^2)(1+24h/(s\theta)),\\
 E_0^*&=U+V+W+R_0 .
\end{aligned}
$$

Mantengo las notaciones y los argumentos del suplemento en §§9–14. N es allí $M_0$. Se distinguen en rojo los conflictos entre candidatos que compartan algún propietario, incluido el centro. La segunda señal se reserva a los que compartan alguno de sus dos contactos. Así, poniendo
$$
 D=B_0/Y+E_0^*,\quad
 R=14skp/Y+E_0^*,\quad R_*=14skp/Y+R_0 ,
$$
tenemos por §§12–14
$$
       \frac{2}{AN}(\mathbb E e,\mathbb E b,\mathbb E b_*)
                       \le (D,R,R_*).
$$
Para los conflictos de segunda señal basta el término de repetición (15) para su exceso, pues el resto de las cotas de exceso trata explícitamente los casos sin repetición. Conservar la carga roja ordinaria entera es admisible también en ese subconjunto.

Para los triángulos sin roja se mantiene (17) con su misma constante $C_0$. Si la única roja $PQ$ carece de segunda señal, condicionar a que ambos candidatos hayan sido escogidos. El tercero W no tiene propietarios en común con ellos. Así conserva su probabilidad de selección por independencia de las monedas y por disjunción de auxiliares. La suma de esas probabilidades es a lo sumo $AC_0$ de nuevo. En efecto si un contacto de W toca un contacto de cada candidato, los dos últimos son distintos por ausencia de segunda señal. Su posible cara común, cuando la usa W, no es base porque eso obligaría a compartir propietario con W. El resto de este caso da los mismos $k+1$ o menos vecinos permitidos. Si W usa dos contactos para tocar a P y Q, el centro de W sigue sin pertenecer a los propietarios de Q y quedan las ocho opciones en la última parte de (17).

Por tanto $2\mathbb E t/(AN)\le AC_0(B_0/(3Y)+R)$, al contar los triángulos con una sola roja por esa arista y los restantes por cualquiera de sus tres aristas. Si
$$
         H=\tfrac32(R+R_*)+AC_0(B_0/(3Y)+R),
$$
al combinar (3) con $\mathbb E\alpha\le sm$, $N\ge Asmz_0$ y $z_0>0$, se obtiene la nueva condición necesaria para (5) de Lopez
$$
              1\ge A z_0\left(F(AD)-\frac{AH}{2C}\right).            \tag{4}
$$
Se usa que F es no creciente. Sólo se necesita cuando el paréntesis es positivo. Para un precio Y que viole (4), manteniendo las monedas admisibles en $x_0$, la misma violación vale para toda $x\ge x_0$ manteniendo A, $\theta$, s, y, Y fijos. En efecto $z_0$ no disminuye y D,H no aumentan.

## 4. Control conjunto de dos, tres y cuatro marcas

Usar §§5–8 de Lopez con q primo impar y N etiquetas, aquí N denota el tamaño del alfabeto en vez del promedio. Mantener los ensayos finitos de Lopez, incluso $h_3=185/648$. Escribir $(d)_j$ para el factorial descendente. Poner $r=k-1$, $P_j=(N)_j/N^j$,
$$
  L=(1-q^{-3})^{N-r},\qquad
  V=(1-2q^{-3}+q^{-4})^{N-k},
  \qquad
  g(n,a)=\sum_{d=a}^8 h_d\binom nd q^{-d}(1-1/q)^{n-d}.
$$
La densidad $p_0$ de marcas preliminares cumple
$$
  (1-1/(q-1)) P_r L g(r,0)/q\le p_0\le P_r L g(r,0)/q=:p_+.
$$
En efecto, una vez fijada la base y sus elevaciones, cada etiqueta no usada escapa a la igualdad prohibida con probabilidad $1-q^{-3}$ independientemente de las demás. Usamos la cota inferior de invertibilidad de §8. Como allí se adelgaza independientemente hasta p como máximo el extremo inferior y se permuta el universo.

Para $i,j=0,1$ escribir
$$
 D_{ij}=(k)_2 P_k V q^{-2}
    \left(g(r-1,i) g(r-1,j)+(r-1)/q^2\right).
$$
Entonces sirven las cotas conjuntas
$$
 \begin{aligned}
 (k)_2 w_2&=(k)_2 p_+/N+kP_r L g(r,1)/q + D_{00},\\
 (k)_3 w_3&=3D_{10},\qquad (k)_4 w_4=3D_{11}.
 \end{aligned}                                                     \tag{5}
$$
O sea, las probabilidades de las b marcas especificadas se acotan por $w_b$.

Para ver (5) contar las listas ordenadas de omisiones marcadas antes de adelgazar. Con etiquetas repetidas sólo puede marcarse una pareja si las omisiones quitan una misma etiqueta, el único duplicado. Para dos omisiones fijadas cuesta a lo sumo $p_+/N$. Con etiquetas distintas hay a lo sumo dos representaciones, cada una con hasta dos omisiones que pasan las pruebas. Dos omisiones de la misma representación exigen que la primera cara tenga al menos un cero en sus propias coordenadas. Hay como máximo una segunda elección por cada primera de ese tipo. Por tanto se pagan con el segundo sumando de la cota para $w_2$.

Para dos omisiones ordenadas con representaciones distintas, exigiendo que las caras respectivas tengan al menos i y j ceros en sus propias coordenadas, su **recuento esperado** es a lo sumo $D_{ij}$. En efecto, el argumento de §8 del suplemento da las dos listas de $r-1$ coeficientes uniformes e independientes en la parte común. La probabilidad de una intersección de ceros es a lo sumo $(r-1)/q^2$ incluso si al descartar las hipótesis sobre esos ceros usamos la cota trivial uno para el pase de los dos ensayos. Con listas de ceros disjuntas, los ensayos son independientes y quitar la condición de disjunción en la suma de los productos da $g(r-1,i)g(r-1,j)$. Las dos pruebas de nivel en las elevaciones cuestan $q^{-2}$ por independencia de las imágenes de dos vectores linealmente independientes.

Además las aplicaciones de elevación de las dos bases difieren, pues una de ellas ya da en la etiqueta omitida un valor distinto de la columna de elevación de esa etiqueta. Coinciden en las $r-1$ columnas comunes. Tras fijarlas, para cada etiqueta fuera de las k usadas la probabilidad de incumplir alguna de las dos exclusiones es $2q^{-3}-q^{-4}$, por la fracción $1/q$ del espacio donde las dos aplicaciones coinciden. Esto permite conservar V como factor superior, condicionado en todos los datos de las k etiquetas.

Si las dos representaciones tienen a y b omisiones válidas, contando con cero las ausentes, se cumple
$$
 (a+b)_3=3((a)_2 b+(b)_2 a),\qquad (a+b)_4=6(a)_2(b)_2 .
$$
Por tanto el primer recuento queda acotado en esperanza por $3D_{10}$ y el segundo por $3D_{11}$, porque elegir dos de una misma representación exige por lo menos un cero en la primera cara. Esto acaba la demostración al dividir las esperanzas por la cantidad de listas posibles.

## 5. El caso de 12288 puntos por fila

**Teorema.** Para cualquier familia de k-conjuntos con $k\ge12288$, si las caras tienen tamaño $k-1$ se cumple
$$
              \tau\le (k-1.004)\nu .                                  \tag{6}
$$
En particular vale el [719](frontera.md) para todo orden cuando $r\ge12287$. El umbral previo utilizado en este cálculo es 16383 para r. No se tratan aquí todos los r menores.

Precisamos la dependencia. Se usan las demostraciones de las secciones 2–3, 5–8, 9–15 y 18 del [suplemento citado](https://github.com/Javilop/erdos-719/tree/1d8622bdf05648b45ec4fdc3a14cf222511188e3/supplements/marked-pairs), con la sustitución de parámetros de esta sección. Ninguna inferencia usa que el número k sea potencia de dos. Elijo los mismos ensayos de cinco y seis puntos de su §6 y tomo sus verificaciones finitas como entrada. A continuación se detallan los parámetros que afectan al argumento.

Primero fijar
$$
 k=12288,\quad q=4919,\quad N=3000000000,\quad
 kp=1.24407,\quad k^2w_2=2.641,\quad k^3w_3=4.026,\quad k^4w_4=3.396 .
$$
Son válidos por §4 y la [cuenta racional](../../experiments/719/precio.py). Los $w_b$ dados son mayores o iguales que las expresiones (5) tras dividir por los factoriales descendentes. Cada fila admite a lo sumo cuatro marcas entre sus caras. El primo q es impar, así existe el no cuadrado requerido.

Sea M un empaquetamiento máximo de m filas, $m>0$. Sus km caras son las bases. Cada fila exterior toca a b propietarios de M, uno por cada una de sus b bases. Se protege la única base de cada fila con $b=1$. Si hay al menos 6m bases protegidas se ahorra ya $1.5m$ por la prueba del lema 3 de Lopez, suficiente para (6). Reservar las bases protegidas en el caso restante.

Sólo hay que asegurar las filas con $2\le b\le4$, llamadas contactos. Pesar cada una por $w_b$. Trabajar sobre cualquier subfamilia no vacía, de peso total mx. Denotar por carga de una cara la suma de los pesos de las filas de la subfamilia que la contienen. Las compras son de coste p en las bases, por impedir allí la pérdida por marca, y de coste uno fuera por tomar directamente la cara. Tras una compra se eliminan de la lista todos sus contactos. Para $Y>0$, si las cargas no cumplen las dos restricciones
$$
         D(f)\le px/Y\quad\text{en bases},\qquad
         D(f)\le x/Y\quad\text{fuera de bases},
$$
se puede comprar una cara a coste por unidad de peso retirada menor que $Y/x$. Denominamos a estas restricciones (5L) por ser (5) de Lopez.

En el muestreo individual de Lopez §9 usar la implicación de (5L)
$$
  1\le I(s)/x+(4p+ks)/Y,\qquad
  I(s)=\max_b w_b s^{1-b}+12w_2/s+4kw_2 .
$$
Sólo exige $w_2\ge w_3,w_4$ y $0<s<1$. En el muestreo por parejas de §§10–15 tomar
$$
          h=\frac{w_2}{2x},\quad j=\frac{w_3}{3x},\quad u=\frac{w_4}{4x}.
$$
Las comparaciones de pesos usadas allí son $h\ge2j\ge4u$ y se verifican con estos datos. El resto de los insumos son los conteos de intersecciones según el número de propietarios entre dos y cuatro. Se usan los parámetros positivos $A,\theta,0<s<1$ que satisfacen
$$
           2Ah^2\le\theta s,\qquad 2Aj^2\le\theta s^3,\qquad
           2Au^2\le\theta s^5,\qquad Az_0>1 .
$$
En particular todas las monedas están en $[0,1]$. Con (5L) son necesarias (4) de §3 y la desigualdad ordinaria $Az_0\le1+AD$ de Lopez (16). En (4) el parámetro y se permite independiente de $Az_0-1$, al contrario que en la prueba de (18) de Lopez.

### Recorte inicial

Fijar $X=2^{72},\ c=1/6,\ C'=22000000$. Elegir una subfamilia de contactos maximal sujeta a cargas a lo sumo $cX$ dentro y $C'X$ fuera. Si $x\ge X$, el mismo muestreo individual con los dos topes de carga sustituidos por separado daría
$$
      1\le I(s)/X+4c+ksC'<1,\qquad s=6\cdot10^{-13},
$$
imposible. La primera desigualdad conserva los sumandos de carga $4cX/x$ y $ksC'X/x$ para base y externa antes de sustituir $X/x\le1$. Hacer una compra en cada cara con carga al menos 999/1000 de su tope. Cada contacto excluido debe contener una pues $1000w_2<cX$. Las sumas de las cargas de cada tipo son como máximo $4mX$ y $kmX$, por lo que el coste dividido por m es a lo sumo
$$
         \frac{1000}{999}(4p/c + k/C') < 0.002992 .
$$

### Integración de precios

Partir de los contactos no cubiertos tras el recorte, con $x<X$. Para
$$
       x_0=2^e i/64,\quad -5\le e<72,\quad 64\le i<128
$$
se certifica un precio Y que contradice (5L) a ese valor de x, y por monotonía a todos los superiores. Se usa (4) para $e<14$, el test ordinario para $14\le e<22$ y el individual en el resto. Los parámetros por exponente se fijan en PARAMS. El parámetro s y el precio se proponen con flotantes pero se rechazan salvo comprobación racional estricta, incluidas las cotas de las monedas y $Az_0>1$ cuando corresponden.

Para cada x usar el mínimo de los Y ya certificados por debajo o en x, dividido por x, y tomar como máximo uno. Si aún no hay certificados usar uno. Este precio unitario es no creciente con x. Si vale uno se termina pagando directamente las reparaciones tras marcar, cada una con coste esperado a lo sumo su peso. Si es menor, se hace la compra a ese precio o menos, que elimina al menos un contacto de la lista. El coste esperado dividido por m de cada salto de x a $x'$ menor está acotado por la integral del precio unitario en $[x',x]$. Para cada intervalo $[2^ei/64,2^e(i+1)/64]$ se usa el mínimo de su longitud y
$$
                  \frac{\min_{x_0\le 2^ei/64}Y(x_0)}{2}
                  \left(1/i+1/(i+1)\right)
$$
por convexidad de $1/x$. Los totales redondeados hacia arriba para los tres regímenes son 0.178608, 0.008722 y 0.017407. Se añade $1/32$ antes del primer intervalo.

La [comprobación](../../experiments/719/precio.py) se reproduce desde la raíz con `python3 -O experiments/719/precio.py`. Para los productos de etiquetas se redondea cada paso hacia afuera a 18 decimales. Para potencias de $1-x$ en las probabilidades se usa Bonferroni en grados 23 y 24. Para $d>y$ se minora el logaritmo en F por la suma de grados impares hasta 31 de $2\operatorname{arctanh}((d-y)/(d+y))$, redondeando el argumento hacia abajo a nueve decimales antes de sumar. Todas las comparaciones decisivas usan enteros y fracciones, y siguen activas con `-O`.

### Cierre y extensiones

En M cada fila conserva al menos una cara porque hay a lo sumo cuatro marcas. Las privadas y las de cinco o más propietarios también conservan una cara. La reparación de las demás ya se pagó cuando se calculó el precio de los contactos. El ahorro total esperado por miembro de M supera
$$
       (k-6)p-0.002992-1/32-0.178608-0.008722-0.017407>1.004 ,
$$
lo que da (6) para este k.

Usar ahora el paso en enlaces de Davis y colaboradores, como en Lopez §2. Si (6) vale en k, tomar una familia no vacía de filas de tamaño $k+1$ y un punto presente v. En las filas por v quitar v, hallar un empaquetamiento máximo de tamaño a y una cubierta por a lo sumo $(k-1.004)a$ caras. Comprar esas caras con v repuesto y comprar además cada una de las a filas sin v. Toda fila original que toque una de las a elevadas queda cubierta. Las restantes tienen empaquetamiento de tamaño a lo sumo $\nu-a$ y son estrictamente menos que al principio. Inducción sobre el tamaño de la familia en rango $k+1$ da el coste total a lo sumo $(k+1-1.004)\nu$, con base trivial en familia vacía.

Para la r-gráfica G del problema, con $r\ge12287$, tomar como filas sus símplices completos en $k=r+1$ puntos. Quitar una cubierta mínima da una familia sin símplices y prueba
$$
       |G|-r\nu\le T_r(n)-0.004\nu.
$$
El miembro izquierdo cuenta las piezas del empaquetamiento máximo con todas las aristas restantes por separado.

### Control de las tablas de torneos

Como contraste adicional, [torneos.py](../../experiments/719/torneos.py) rehace las pruebas de cinco y seis etiquetas de Lopez §6 por recorrido de los 32768 torneos de seis vértices. Construye todas las renumeraciones de las palabras 66 y 200 del suplemento. Sus órbitas son disjuntas de tamaños 120 y 24. Al proyectar a cinco vértices dieron respectivamente 16640, 4608 y 11520 torneos con cero, una y dos supresiones aceptadas. Al hacer antes de cada proyección el cambio de corte que convierte al vértice suprimido en sumidero, la decisión es independiente de esa elección y se aceptan 4608 torneos. En siete vértices, tres supresiones aceptadas tendrían un vértice común admisible como sumidero. Hacerlo sumidero en todo el torneo daría tres supresiones aceptadas de cinco vértices dentro de seis, imposible. Reproducción con `python3 -O experiments/719/torneos.py`.
