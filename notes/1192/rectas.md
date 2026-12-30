# De una proporción positiva de proyecciones uniformes a un número acotado de rectas

30 de diciembre de 2026 UTC. [Problema 1192](frontera.md). Esta nota sustituye la conclusión de [planos](planos.md) por una más fuerte. Usa de allí únicamente §2. La idea de pasar a las fibras que evitan curvas no lineales se sugirió al revisar la primera cota. La dificultad adicional es que la parte de cada recta ocupada por el conjunto puede ser arbitraria.

## 1. Resultado

Fijar $C\ge1$ entero y $\delta>0$. Sea A un multiconjunto de $cp$ puntos de $\mathbb F_p^r$, con $1\le c\le C$ entero, r fijo al menos dos y p primo. Una forma lineal es uniforme si cada fibra tiene exactamente c puntos, con multiplicidades. Si hay al menos $\delta p^r$ formas uniformes, el soporte de A está contenido en una unión de $O_{r,C,\delta}(1)$ rectas afines.

Por tanto, en $\mathbb F_p^r$, si r conjuntos no vacíos $A_i$ dan multiplicidad constante k en la suma transversal, para k fijo y $p\to\infty$ se tiene
$$
                       \max_i E_r(A_i)\gg_{r,k} p^{2r-1}.           \tag{1}
$$
En efecto aplicar la prueba de [planos §1](planos.md) con rectas en vez de planos. Si los tamaños son $O(p)$ la cota tiene el orden mayor posible, ya que $2r-1$ variables determinan la última. Este orden se alcanza para todo k fijo y $p\ge k$ con los r ejes coordenados, reemplazando el primero por la unión de k paralelas distintas. Para k igual a uno se conoce el resultado más preciso de Rédei. La afirmación (1) no excluye construcciones con multiplicidad no constante.

Basta probar el teorema para el plano. Fijar una forma uniforme s. Para t uniforme al azar en el dual, la esperanza de la fracción de $m\in\mathbb F_p$ para los que $t+ms$ es uniforme en A es al menos $\delta$. Por tanto una proporción al menos $\delta/2$ de t da al menos $\delta p/2$ de esos m. Para p grande elegir entre ellas $t_2,\ldots,t_r$ que junto con s formen una base. En cada plano de coordenadas $(s,t_i)$ hay al menos $\delta p(p-1)/2$ formas uniformes contando los múltiplos. Se aplica la versión plana con parámetro $\delta/4$. Toda recta vertical aporta a lo sumo c puntos, y éstos pueden cubrirse por rectas no verticales individuales. Al cruzar las listas de ecuaciones $t_i=a_i s+b_i$ se cubre el soporte por un número acotado de rectas en el espacio. Para p acotado basta cubrir cada punto por una recta.

## 2. El caso plano y las curvas auxiliares

Sea A como arriba en el plano. Todas las multiplicidades son a lo sumo c. Podemos suponer $p>C$. La misma demostración de [planos §2](planos.md), con los pesos de multiplicidad, da
$$
        \sum_{x\in A} Q(x)=0\quad\text{en }\overline{\mathbb F}_p
             \quad\text{para }\deg Q\le\lfloor\eta p\rfloor,
             \qquad \eta=\min(\delta/2,1/4).                     \tag{2}
$$
El lema de interpolación allí probado sitúa el soporte en una curva de grado acotado. Una componente geométrica no definida sobre el cuerpo primo contiene sólo $O(1)$ puntos racionales, por intersección con su conjugada y Bézout. Cubrir éstos por rectas racionales adicionales. Tenemos así una lista de rectas afines racionales $\mathcal L$ y una lista de curvas absolutamente irreducibles racionalmente definidas $B_1,\ldots,B_h$ de grados $d_i\ge2$, todas distintas, con grados y número acotados.

Elegir coordenadas donde las rectas de $\mathcal L$ no sean verticales. Sea $G$ el conjunto de pendientes m tales que la proyección $y-mx$ es uniforme. Quitando la dirección vertical y las pendientes de la lista, aún quedan al menos $\delta p/2$ para p grande. Para una recta móvil $\ell(m,b)$ de ecuación $y=mx+b$ definir $F(m,b)=1$ si no contiene ningún punto racional afín de las $B_i$, y cero en otro caso. Escribir
$$
           \rho=\prod_i \frac{\#\{\sigma\in S_{d_i}:
                         \sigma\text{ sin puntos fijos}\}}{d_i!}.
$$
Está separada de cero. Si la lista es vacía ya terminamos. Probaremos
$$
 \sum_{m\in G}\sum_b F(m,b)=\rho |G|p+o(p^2).                        \tag{3}
$$
Además para cualquier recta racional fija $L(u)=(u,au+d)$ y para pesos arbitrarios $0\le w(u)\le C$,
$$
 \sum_{m\in G}\sum_u w(u)F(m,(a-m)u+d)
          =\rho |G|\sum_u w(u)+o(p^2).                           \tag{4}
$$
Los errores son uniformes para las listas anteriores.

Para deducir el resultado, asignar cada punto sobre alguna recta de $\mathcal L$ a una sola de ellas con todo su peso. Escribir $w_L$ para los pesos así obtenidos. Al multiplicar (3) por c, el lado izquierdo cuenta los puntos con multiplicidad en las fibras que faltan a todas las $B_i$. Cada uno está sobre una de las rectas. Por ello es exactamente la suma sobre L de los lados izquierdos de (4). Se deduce que
$$
                     cp-\sum_{L,u}w_L(u)=o(p).
$$
De hecho no puede quedar un solo punto fuera de las rectas. En (2) usar como Q el producto de las ecuaciones de las rectas multiplicado por una forma afín por cada punto restante del soporte salvo uno elegido. Se toma cada forma nula en su punto y no nula en el elegido. El grado es $o(p)$ y la suma es no nula. Esto da la contradicción.

## 3. La prueba de la uniformidad contra pesos

Para (4) sea $T(m,u)=F(m,(a-m)u+d)-\rho$. Basta comprobar
$$
 \mathbb E_{m_1,m_2,u_1,u_2}
      \prod_{i,j\in\{1,2\}} T(m_i,u_j)=o(1).                     \tag{5}
$$
En efecto por dos aplicaciones de Cauchy, la cuarta potencia de la media de $g(m)v(u)T(m,u)$ para $|g|,|v|\le1$ está acotada por el lado izquierdo de (5). Tomar $g=1_G$ y $v=w/C$. Para (3) se puede aplicar (4) con $w=1$ y una recta auxiliar, pues $u\mapsto(a-m)u+d$ es biyectiva salvo para $m=a$. También se puede usar esta observación si $\mathcal L$ es vacía.

Se demuestra (5) sobre los cuatro parámetros libres por independencia de las permutaciones de Frobenius en las intersecciones de las cuatro rectas con las curvas. Se excluyen conjuntos algebraicos propios de grado acotado, que cuestan $O(1/p)$ en esta media. Toda afirmación geométrica siguiente es sobre la clausura algebraica y para p suficientemente grande en función de los grados.

### Una curva y una recta móvil

Para una curva irreducible B de grado $d_B\ge2$, la acción geométrica en los $d_B$ puntos de la sección por una recta genérica es doblemente transitiva. En efecto los pares de puntos distintos con su recta forman un abierto de $B\times B$ al quitar las degeneraciones. El abierto es no vacío por la transversalidad de la sección genérica. El divisor de rectas tangentes en el plano dual proporciona una transposición. Una tangente genérica tiene contacto dos en un único punto suave y las demás intersecciones son transversales en puntos suaves. Así la acción es el grupo simétrico.

Para precisar esa afirmación elegir una carta afín con coordenada x separante y tangente de pendiente $m=dy/dx$, $b=y-mx$. Se puede tomar x no constante, de grado menor que p en la normalización. La función m no es constante, pues de otro modo $y-mx$ tendría diferencial cero y grado menor que p y sería constante. Por las derivadas parciales de una ecuación de B, el grado de m es a lo sumo $d_B(d_B-1)$, menor que p. Luego $dm\ne0$. El contacto genérico es dos por la segunda derivada en el parámetro x, y en la curva dual se tiene $db/dm=-x$. Así se recupera el punto de tangencia genérico, la dual no es recta y determina B. Las tangentes genéricas evitan los puntos singulares y los del infinito, pues los haces por esos puntos son rectas duales. El contacto doble da una ramificación simple, que se ve también al variar b transversalmente con m fijo en la expansión local cuadrática. Los otros divisores posibles de mala sección están contenidos en rectas duales, correspondientes a puntos singulares y puntos del infinito. Los grados de estas excepciones y de la dual están acotados por los grados iniciales.

### Cuatro rectas

El cambio $(m,u)\mapsto(m,(a-m)u+d)$ es birracional. El divisor de tangencia tiene en el abierto $m\ne a$ transformada estricta que es una curva irreducible que depende de ambas variables, pues ni $m$ constante ni $u$ constante da la dual no lineal de B. Son respectivamente una recta del dual y un haz de rectas por un punto de L. En el espacio de cuatro parámetros el divisor de cada pareja $(m_i,u_j)$ sigue irreducible. Dos parejas distintas no lo comparten porque depende de las dos variables de la pareja. Para la misma pareja las duales de curvas distintas son distintas. Tampoco coincide con la transformada de una recta dual para esa pareja, ni con el divisor degenerado $m_i=a$.

Por ello para cada curva y cada pareja hay una transposición en su factor y la identidad en los demás, obtenida por inercia en ese divisor. La proyección del grupo geométrico conjunto sobre cada factor es todo el simétrico por el cambio birracional y las dos variables trascendentes adicionales. Conjugando cada transposición aislada se obtiene el producto entero de los grupos simétricos. El grupo aritmético preserva los factores y por tanto coincide con el geométrico.

Finalmente, para cada patrón de tipos de ciclos las frecuencias en los puntos racionales del abierto son las del producto uniforme con error $O(p^{-1/2})$. Para recordar el argumento, ordenar todos los puntos de cada sección define una cubierta finita étale geométricamente irreducible del abierto por el producto completo recién probado. Para cada elemento del producto torcer la cubierta por esa permutación de los órdenes. Los puntos racionales del giro son los órdenes donde Frobenius actúa por la permutación prescrita, con la convención inversa equivalente para tipos de ciclos. Hay $p^4+O(p^{7/2})$ por Lang–Weil. Los errores son uniformes porque las intersecciones se escriben con ecuaciones de grados acotados en un número acotado de variables, imponiendo que todos los puntos sean distintos, y el giro se obtiene por cambio lineal en las órbitas del ordenamiento usando una extensión de grado acotado. En cada fibra del tipo pedido el número de órdenes que sirven es el tamaño del centralizador. Dividir por éste da las proporciones. Una sección no tiene punto racional exactamente cuando la permutación no tiene puntos fijos. Resulta (5), incluso con error $O(p^{-1/2})$, por expansión del producto centrado.

Se ha usado sólo la hipótesis de muchos valores de m con todas sus fibras uniformes. El subconjunto G no tuvo que definirse algebraicamente.

## 4. Comprobaciones

El [lema de interpolación](planos.md) recibió una [revisión](../review-1192-interpolar.md) que pidió descontar los solapamientos, incorporado por Bézout. En la versión presente se revisaron por separado [las reducciones](../review-1192-rectas.md), [la prueba con pesos](../review-1192-cuatro.md) y [el producto de monodromías](../review-1192-duales.md). Para la sección por una sola recta y el recuento de Frobenius véase [Entin](https://arxiv.org/pdf/1805.05454). El [cotejo de antecedentes](frontera.md) explica la diferencia con los problemas de direcciones.

El [programa](../../experiments/1192/rectas.py) verifica las identidades de momentos en un ejemplo de dos traslaciones, las pendientes uniformes de la parábola y de una gráfica sobre dos rectas y la desigualdad de Cauchy para pesos de residuos cuadráticos en seis primos. Se ejecuta con Python 3. No comprueba las conclusiones asintóticas.
