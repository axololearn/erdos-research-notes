# Las dos ramas completas de Ruzsa necesitan tres periodos, aun con alturas oscilantes

29 de diciembre de 2026 UTC. Propuesta para [Erdős 864](https://erdosproblemaday.com/problem/864). Se usa una versión angular de las [sextuplas de la cubierta doble](doble.md), pero la unicidad que se exige es únicamente en enteros. Con [lectura adversarial de otra IA](../review-864-27.md), sin revisión humana ni formalización.

## Resultado

Sea p un primo impar tendiendo a infinito, $m=p-1$, $v=pm$ y
$$
 P(x)=(x,x)\in\mathbb F_p^*\times\mathbb F_p,\qquad x\in\mathbb F_p^*.
$$
La primera operación es multiplicativa y la segunda aditiva. Sea $\varphi$ cualquier isomorfismo de ese grupo con $\mathbf Z/v$. Escribir $D=\{\varphi(P(x))\}$. Si T es un conjunto de enteros de diámetro N con sumas no ordenadas únicas salvo en s y
$$
 T\pmod v\subseteq D\cup(s-D),\qquad |T|\ge(2-o(1))m,
$$
entonces
$$
 N\ge(3-o(1))v.                                               \tag{1}
$$
Las dos ramas pueden trasladarse conjuntamente trasladando en consecuencia la suma excepcional. No se exige que los recortes respeten la reflexión. En el rango $N=O(v)$ se tiene $|T|\le2m+O(1)$ por el recuento de diferencias múltiplos de v. Así (1) descarta mejorar la constante de los tercios mediante un levantamiento de casi todas las etiquetas en las dos ramas. El caso de omitir una proporción positiva fija no se deduce de este teorema.

## Reducción a dos alturas en una banda

Supongamos por contradicción que $N\le 2Rv$ con $1<R<3/2$ fijo a lo largo de una subsucesión. Cada diferencia no nula de T tiene a lo sumo dos representaciones ordenadas, pues dos de ellas se determinan mutuamente por reflexión en $s/2$. Sólo $O(1)$ parejas pueden diferir en un múltiplo de v. Los residuos comunes a las dos ramas son a lo sumo dos por Sidon modular. Tras quitar esos residuos y dejar un solo representante en los demás, en cada rama se utilizan $m-o(m)$ etiquetas. En casi todas las posiciones x están las dos marcas de residuos $\varphi(P(x))$ y $s-\varphi(P(x))$. Su suma ha de ser s salvo $O(1)$ excepciones, pues los otros valores posibles son s más un múltiplo de v en un intervalo de longitud $2N$. Podemos, pues, conservar sólo estas parejas exactas. Se suprimen $o(m)$ marcas y la familia restante, todavía de tamaño $(2-o(1))m$, es simétrica.

Para cada etiqueta x escribir $\theta_x\in[0,1)$ para el representante de
$$
 (\varphi(P(x))-s/2)/v\pmod1.
$$
La marca retenida de la primera rama, menos $s/2$ y dividida por v, es $y_x\in[-R,R]$ con $y_x\equiv\theta_x\pmod1$. La otra es $-y_x$. Fijar
$$
 J=(1/2-\tau,1/2+\tau),\qquad 0<\tau<\min(3/2-R,1/12).
$$
Para $\theta_x\in J$ sólo existen dos posibilidades, $y_x=\theta_x-H_x$ con $H_x\in\{0,1\}$. Asignar un bit arbitrario a las etiquetas ausentes o con ángulo fuera de J. Por equidistribución modular y extracción, los ángulos con bit uno, con masa $1/m$ por etiqueta, convergen débilmente a una medida de densidad $u\in[0,1]$ en el círculo. Poner $d=2u-1$.

## Las cuaternas centrales fuerzan paridad

Sea $(\kappa,\sigma)=\varphi^{-1}(s\bmod v)$. Considerar las cuaternas ordenadas $(a,b,c,d_0)$ dadas por
$$
 P(c)+P(d_0)+P(b)=P(a)+(\kappa,\sigma).                     \tag{2}
$$
Usaremos C,D',B,A para los ángulos de esas cuatro etiquetas en el orden $c,d_0,b,a$. Así $A=C+D'+B$ en el círculo. A cada cuaterna dar masa $m^{-2}$, conservando los cuatro bits junto con los ángulos. Por la mezcla de dos posiciones de [ramas mixtas](ramas-mixtas.md), en todo límite la ley angular es uniforme en las tres coordenadas libres y **cada pareja de bits**, condicionada a los ángulos, tiene ley producto con parámetros dados por u en sus respectivas posiciones. En detalle, se ponen los dos indicadores de bit en las posiciones elegidas con cualquier fase angular fija y se prueba contra una fase fija de una tercera posición. La cuarta se obtiene por la ecuación del círculo. El término principal da el producto de las dos medidas de bit elegidas y la uniforme de la tercera posición. Por densidad de los caracteres eso identifica la medida conjunta de las tres coordenadas y los dos bits. Los ángulos trasladados por $s/(2v)$ sólo cambian las fases por constantes de módulo uno. En particular se pueden descartar cuaternas con etiquetas ausentes, de masa $o(1)$, por la misma mezcla con los indicadores de ausencia. No se presupone independencia conjunta de más de dos bits.

Cuando los cuatro ángulos están en J se cumple en la recta $C+D'+B-A=1$. En una cuaterna retenida es imposible que
$$
 H_c+H_{d_0}+H_b-H_a=1.
$$
Ello daría $y_c+y_{d_0}=y_a-y_b$ en las coordenadas centradas. Sería una coincidencia entre una pareja de la primera rama y otra mixta. No puede ser trivial ni dar la suma excepcional tras quitar la intersección de ramas.

En particular son incompatibles los sucesos $H_c=H_a$ y $H_{d_0}\ne H_b$. En la medida límite sobre esa caja, sus probabilidades condicionales suman por tanto a lo sumo uno. Se obtiene
$$
 d(C)d(A)\le d(D')d(B).                                      \tag{3}
$$
Esta desigualdad vale casi por doquier en las tres coordenadas libres y también en toda cuaterna angular dentro de J cuyos cuatro argumentos sean puntos de Lebesgue de d. Para esta extensión promediar en cajas de radio $\epsilon$ de las tres coordenadas libres. El ángulo dependiente tiene densidad a lo sumo $1/(2\epsilon)$ en un intervalo de radio $3\epsilon$ alrededor del valor indicado. Al ser $|d|\le1$ la diferenciación en las cuatro posiciones justifica el paso al límite.

Tomar ahora $C=A=w$ y $D'=z$, $B=1-z$ en (3). Para casi todo w,z de J,
$$
 d(w)^2\le d(z)d(1-z).
$$
Si $D_*=\operatorname*{ess\,sup}_J|d|$, se deduce $d(z)d(1-z)=D_*^2$ casi por doquier. Por tanto $|d|=D_*$ y $d(z)=d(1-z)$ casi por doquier en J.

Elegir una parte medible $U\subseteq J$ de medida positiva, invariante por $z\mapsto1-z$, en que d sea constante. Se puede quitar el conjunto nulo de excepciones y su reflejo. Para las cuaternas cuyos cuatro ángulos están en U, las probabilidades de los dos sucesos incompatibles anteriores suman **uno**, por igualdad en (3). Exactamente uno de los dos sucesos ocurre casi seguramente en la medida límite restringida a esa región. En ambos casos se tiene
$$
 H_c+H_{d_0}+H_b+H_a=0\pmod2.                                \tag{4}
$$

## Dos cuaternas en la misma sextupla

Considerar las sextuplas de la [cubierta doble](doble.md), escribiendo ahora $d_0$ en vez de d y f sin relación con las densidades de otras notas. Sus ecuaciones son
$$
 cd_0=\kappa a/b=\kappa^2/(ef),\qquad
 c+d_0=a-b+\sigma=2\sigma-e-f.                                \tag{5}
$$
Se descarta $cd_0=\kappa$. Son dos cuaternas (2), con las posiciones intercambiadas en la segunda. Sus ángulos satisfacen además
$$
 E+F=-C-D'\pmod1,                                             \tag{6}
$$
donde E,F pertenecen a e,f.

Usaremos el lema de la sección siguiente. Con masa $m^{-2}$ por sextupla, en el límite los ángulos $C,D',B,E$ son independientes uniformes en el círculo y, condicionados a ellos, los dos bits en $c,d_0$ son independientes con las probabilidades dadas por u. Pasar simultáneamente a un límite débil de todas las medidas con todos los bits. Los espacios son compactos usando ángulos en el círculo. Cada proyección de una sextupla a su primera o segunda cuaterna tiene multiplicidad a lo sumo dos, porque la pareja restante tiene suma y producto dados. Por tanto su medida límite está dominada por dos veces la medida límite de cuaternas, como se ve probando contra funciones continuas no negativas. La dominación vale para todos los borelianos, aunque la frontera de U tenga medida positiva. Se toma U boreliano modificando en nulos si hace falta. Esto justifica aplicar (4) a las dos cuaternas dentro de U y descartar las sextuplas con alguna etiqueta ausente.

La región donde **los seis** ángulos están en U tiene medida positiva. En efecto, para $w=C+D'\pmod1$ próximo a cero, la densidad de las elecciones $C,D'\in U$ es $|U\cap(U+w)|$ por reflexión. Las medidas de las elecciones de B y de E con sus respectivos ángulos dependientes A,F en U son también $|U\cap(U+w)|$. Esta cantidad tiende a $|U|>0$ por continuidad de las traslaciones en $L^1$.

En esa región, (4) para ambas cuaternas implica
$$
 H_c+H_{d_0}+H_e+H_f=0\pmod2.
$$
Pero el valor entero dos está prohibido. Los cuatro ángulos suman exactamente dos en la recta por (6) y el tamaño de J. Si los bits también sumasen dos, $y_c+y_{d_0}=-y_e-y_f$ sería una suma repetida entre una pareja de cada rama. De nuevo no es trivial ni excepcional. Esta exclusión vale en el límite al tratar la caja abierta $J^4$ y el suceso discreto de bits. Queda sólo el valor cero o cuatro. En particular $H_c=H_{d_0}$ casi seguramente en la región.

Si $D_*<1$, la ley producto de los dos bits en $c,d_0$ da probabilidad $(1-D_*^2)/2>0$ de que difieran en esa misma región, contradicción. Por tanto $D_*=1$. En el conjunto U de medida positiva hay selección asintóticamente determinista de una de las dos alturas. Esto da supremo esencial uno de la densidad de la primera rama en el intervalo físico $[-R,R]$. En efecto, en cada una de las ventanas J y $J-1$ las densidades de marcas retenidas son respectivamente $1-u(x)$ y $u(x+1)$ por la definición de los bits. Aplicar (1) de [ramas mixtas](ramas-mixtas.md) en la ventana de diámetro $2Rv$ y ambas ramas. Se obtiene $2\le2\sqrt{2R/3}$, imposible. Esto prueba (1) una vez establecido el lema.

## Mezcla angular de las sextuplas

Para funciones $G,K$ en $\mathbb F_p^*$ de módulo a lo sumo uno y enteros j,k fijos afirmamos
$$
 \sum_{(5),\ cd_0\ne\kappa}
 G(c)K(d_0)\exp(2\pi\mathrm i(jB+kE))
 =\mathbf1_{j=k=0}\sum G\sum K+O_{j,k}(p^{7/4}).                \tag{7}
$$
Los pesos pueden incorporar fases de C y D', así que la prueba por caracteres del círculo da exactamente la convergencia usada. Las constantes son uniformes en las traslaciones y las identificaciones del grupo.

Escribir z por $d_0$. Dados c,z con $cz\ne\kappa$,
$$
 b_c(z)=\frac{\kappa(c+z-\sigma)}{cz-\kappa},\qquad
 a=cz b_c(z)/\kappa,
$$
y e,f son las raíces de
$$
 X^2-(2\sigma-c-z)X+\kappa^2/(cz)=0,
 \qquad P_c(z)=(c+z-2\sigma)^2-4\kappa^2/(cz)
$$
siendo $P_c$ el discriminante. Si $c+z=\sigma$ no hay solución. Para cualquier entero fijo h, la fase de frecuencia h de una etiqueta x se escribe, salvo una constante independiente de x,
$$
 \chi_h(x)\exp(2\pi\mathrm i h\gamma x/p)
$$
con $\chi_h$ carácter multiplicativo y $\gamma\ne0$ porque la identificación es inyectiva en la coordenada aditiva.

Salvo $O(1)$ filas c, $b_c$ es fraccionaria lineal con polo simple en $z=\kappa/c$. Se excluyen también las filas con $P_c(\kappa/c)=0$, en número acotado ya que $(c+\kappa/c-2\sigma)^2-4\kappa$ no se anula idénticamente. Para c dado, $P_c$ tiene un polo simple en cero y un numerador cúbico con término independiente no nulo tras multiplicar por cz. En particular hay un cero no nulo de multiplicidad impar. Para todos salvo $O(p)$ pares c,c' de filas, las dos funciones no comparten ningún cero no nulo, pues un cero fijado w requiere $c'w(c'+w-2\sigma)^2=4\kappa^2$. También se excluyen $c=c'$ y los pares para los que el polo de una de las fracciones es cero del discriminante de la otra. Son $O(p)$ por la misma ecuación y el intercambio de filas.

Por cada c,z sumar la fase de (7) sobre las posibles e racionales, una vez por raíz distinta, y restar $\mathbf1_{j=k=0}$, obteniendo una matriz $V_c(z)$. Tiene entradas de módulo a lo sumo tres. Probaremos que en las parejas de filas restantes
$$
 \sum_z V_c(z)\overline{V_{c'}(z)}=O_{j,k}(\sqrt p).          \tag{8}
$$
Se pueden omitir en esta suma $O(1)$ valores de z por ceros o polos de las funciones o discriminantes utilizados, o por las casillas descartadas. Para $j=k=0$ el producto restante es el carácter cuadrático de $P_cP_{c'}$. No es un cuadrado geométrico por el cero impar no compartido. Para $k=0$, $j\ne0$, se multiplica la fase de $b_c$ por $1+\chi_2'(P_c)$, donde $\chi_2'$ denota el carácter cuadrático, y análogamente en la otra fila. Al expandir, las cuatro sumas tienen fase aditiva $j\gamma(b_c-b_{c'})$ con polo simple en $\kappa/c$. Se aplica en la recta la cota de [sumas mixtas sobre curvas](acarreos.md).

Si $k\ne0$, las dos raíces e y $e'$ sobre z se parametrizan conjuntamente en la curva lisa proyectiva con cuerpo de funciones
$$
 \mathbb F_p(z)(\sqrt{P_c(z)},\sqrt{P_{c'}(z)}).
$$
Las dos clases cuadráticas son independientes incluso sobre el cierre algebraico por sus ceros impares privados. Se tiene así una curva geométricamente conexa de grado cuatro sobre la recta, de género acotado por Riemann–Hurwitz. Fuera de las $O(1)$ fibras omitidas las parejas de elecciones racionales corresponden exactamente a sus puntos racionales, por la fórmula cuadrática. La fase aditiva en la curva es
$$
 \gamma\{j(b_c-b_{c'})+k(e-e')\}.
$$
En infinito cada discriminante tiene polo doble con coeficiente inicial uno. Las dos extensiones se descomponen geométricamente sin ramificación y se pueden elegir independientemente las dos hojas. Una raíz e tiene polo simple porque la suma de raíces lo tiene, y la otra es pequeña, de orden dos por el producto $\kappa^2/(cz)$. Escoger e con polo y $e'$ pequeña. Ambas fracciones b son regulares allí. Se obtiene un polo simple, suficiente para aplicar la [cota de sumas mixtas](acarreos.md) en esa curva. Los caracteres multiplicativos de productos y cocientes de b y e se pueden reunir usando un generador de los caracteres del cuerpo. El número de ceros y polos es acotado y la posible ramificación moderada no cancela el polo simple de la fase aditiva. Los grados de los divisores de polos de e están acotados porque su ecuación, al quitar denominadores, tiene grado a lo sumo dos en z y la segunda extensión añade un factor de grado a lo sumo dos. Esto prueba (8) en todos los casos para p suficientemente grande.

Las filas descartadas cuestan $O(p)$ en (7). En las demás Cauchy en z, (8) y la cota trivial $O(p)$ para los $O(p)$ pares de filas excepcionales acotan el cuadrado de la diferencia por $O_{j,k}(p(p^2\sqrt p+p^2))$. Tomar la raíz demuestra (7).
