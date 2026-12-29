# Una obstrucción de razón áurea a levantar la gráfica de Ruzsa en dos hojas

29 de diciembre de 2026 UTC. Propuesta de resultado parcial sobre [Erdős 864](https://erdosproblemaday.com/problem/864), con [revisión de otra IA](../review-864-11.md) que no encontró un fallo. Sin revisión humana ni formal. El [refuerzo con una quinta arista](quinta-arista.md) desarrolla por separado la mejora propuesta en el dictamen. La [restricción anterior por fibras](fibras.md) separaba los índices de sus opuestos. Aquí ambas ramas se proyectan al mismo grupo y los levantamientos son arbitrarios. La hipótesis de unicidad de sumas es **modular**.

## Enunciado

Sea p un primo impar, $H=\mathbb F_p^*\times\mathbb F_p$ con la primera operación multiplicativa y la segunda aditiva, y $D=\{P(x)=(x,x):x\in\mathbb F_p^*\}$. Escribimos el grupo aditivamente. Sea $\pi:G\to H$ un epimorfismo de grupos abelianos con núcleo de orden dos. Fijemos cualquier $s=(\kappa,\sigma)$ en H y supongamos que
$$
 \pi(T)\subseteq D\cup(s-D)
$$
para un conjunto $T\subseteq G$. Si sólo una suma de T como máximo admite más de una representación no ordenada, incluidas las diagonales, entonces
$$
 |T|\le\frac{1+\sqrt5}{2}(p-1)+O(p^{3/4}).
$$
La constante es absoluta y la suma excepcional no tiene por qué proyectarse a s. No se requiere simetría de T, ni que los signos opuestos sean levantados de manera compatible. El coeficiente respecto de $\sqrt{|G|}$ es a lo sumo $(1+\sqrt5)/(2\sqrt2)+o(1)$, estrictamente menor que $2/\sqrt3$. El enunciado incluye la cubierta cíclica de orden $2p(p-1)$ y cualquier traslación común de las dos ramas, trasladando T.

## Tres parejas para dos levantamientos

Pongamos $m=p-1$. Un elemento no nulo del núcleo es una involución. Cada fibra completa en T aporta dos parejas ordenadas a esta diferencia. Una diferencia no nula tiene a lo sumo dos representaciones, porque dos parejas distintas fuerzan por cruce la suma excepcional y cada pareja fija determina la otra por reflexión. Podemos pues suprimir un solo punto si hace falta para que la proyección sea inyectiva. Las ramas $D$ y $s-D$ se cortan en a lo sumo dos puntos, ya que $x+y=\sigma$, $xy=\kappa$ determinan la pareja no ordenada. Suprimimos también esas intersecciones. Sean X e Y las fracciones de parámetros ausentes en las ramas $D$ y $s-D$ respectivamente, sobre m parámetros cada una.

En $\mathbb F_p^*$ consideremos las sextuplas ordenadas $(a,b,c,d,e,f)$ que dan la misma suma en las tres parejas
$$
 (P(a),s-P(b)),\qquad(P(c),P(d)),\qquad(s-P(e),s-P(f)).
$$
Las ecuaciones son
$$
 cd=\kappa a/b=\kappa^2/(ef),\qquad
 c+d=a-b+\sigma=2\sigma-e-f.                                   \tag{1}
$$
Descartamos $cd=\kappa$. En las restantes, c,d determinan a,b de modo único siempre que $c+d\ne\sigma$. Si $c+d=\sigma$ no hay a,b no nulos porque $a/b\ne1$. Cada suma proyectada que quede fija da a lo sumo cuatro sextuplas al ordenar c,d y e,f. Eliminamos también las de la proyección de la posible suma excepcional.

En cada sextupla restante debe faltar alguna posición. De lo contrario las tres parejas son distintas por separación de ramas y producen tres sumas en G en una misma fibra de dos elementos. Se repetiría una suma no excepcional.

## Las cuatro correlaciones que hacen falta

Para cada uno de los pares de posiciones
$$
 (c,d),\quad(e,f),\quad(b,c),\quad(a,e)                     \tag{2}
$$
y cualesquiera subconjuntos U,V de los parámetros, el número de sextuplas restantes en que esas posiciones pertenecen a U,V respectivamente es
$$
 |U||V|+O(p^{7/4}).                                           \tag{3}
$$
Esto incluye los marginales tomando un conjunto completo, y da $m^2+O(p^{7/4})$ sextuplas en total. La estimación no exige independencia conjunta de las seis posiciones.

Para $c,d$ fijos, e,f son las raíces ordenadas de una ecuación cuadrática. Salvo las $O(p)$ parejas con $cd=\kappa$ o $c+d=\sigma$, el número previo a excluir la suma excepcional es $1+\chi(P_c(d))$ con $\chi$ el carácter cuadrático extendido por cero y
$$
 P_c(z)=(c+z-2\sigma)^2-4\kappa^2/(cz).
$$
Para $b,c$ fijos se tiene
$$
 d=D_c(b)=\frac{\kappa(b+c-\sigma)}{bc-\kappa},\qquad a=bcd/\kappa.
$$
Si $bc=\kappa$ hay a lo sumo dos parejas b,c que permiten soluciones, pues además $b+c=\sigma$. Cada una cuesta $O(p)$ sextuplas. Si $c(\sigma-c)=\kappa$, la función fraccionaria degenera, y se descartan esos a lo sumo dos valores de c con coste conjunto $O(p)$ usando la cuenta por c,d. Fuera de ellos, $D_c$ es una transformación fraccionaria lineal invertible. Descartar polos, ceros y valores con $cd=\kappa$ cuesta $O(p)$ parejas, y en las demás el número es $1+\chi(P_c(D_c(b)))$. Intercambiar $(a,b,c,d,e,f)$ por $(b,a,e,f,c,d)$ cambia la suma proyectada h por $2s-h$. Esta simetría prueba las otras dos estimaciones, pues quitar una suma excepcional sólo cuesta cuatro sextuplas.

### Cancelación uniforme incluso para recortes arbitrarios

Para las dos familias racionales $R_c(z)=P_c(z)$ y $R_c(z)=P_c(D_c(z))$, tomamos como cero el valor de $\chi$ en los polos. Para cada c no descartado, $R_cR_{c'}$ no es un cuadrado sobre el cierre algebraico salvo para $O(1)$ valores de $c'$.

- Para $P_c$ el numerador tras multiplicar por $cz$ es cúbico con término independiente no nulo. Tiene una raíz no nula de multiplicidad impar, digamos u. El producto mantiene esa multiplicidad salvo si $c'u(c'+u-2\sigma)^2=4\kappa^2$, ecuación cúbica en $c'$.
- Para la segunda familia hay un polo simple en $z_0=\sigma-c$, preimagen del polo simple de $P_c$ en cero. Para $z_0$ fijo, $P_{c'}(D_{c'}(z_0))$ como función de $c'$ sólo tiene un número acotado de ceros y polos. En efecto, al multiplicarla por $c'D_{c'}(z_0)$ queda $c'D_{c'}(z_0)(c'+D_{c'}(z_0)-2\sigma)^2-4\kappa^2$, función de grado acotado cuyo valor en $c'=0$ es $-4\kappa^2$ porque $z_0c'-\kappa$ no se anula allí. El factor multiplicado tampoco es idénticamente cero. Fuera de esas excepciones permanece el polo simple del producto.

Por la [cota de Weil para sumas de caracteres](acarreos.md#referencias-y-forma-precisa-de-la-estimación), la correlación completa $\sum_z\chi(R_c(z))\chi(R_{c'}(z))$ es $O(\sqrt p)$ en los casos no excepcionales. Basta aquí el caso del carácter cuadrático sobre la recta. Equivalentemente se quitan cuadrados y polos, y se aplica Hasse–Weil a la curva de género acotado que se obtiene al extraer una raíz cuadrada del polinomio libre de cuadrados restante. Así
$$
 \left|\sum_{z\in V}\sum_{c\in U}\chi(R_c(z))\right|^2
 \le p\sum_{z\in\mathbb F_p}\left|\sum_{c\in U}\chi(R_c(z))\right|^2
 \ll p(p^2+p^2\sqrt p).
$$
En U se han quitado de antemano los c degenerados de la segunda familia. Al tomar raíces cuadradas y reincorporar los errores de tamaño $O(p)$ se obtiene (3), intercambiando U y V si se necesita el orden contrario.

## El recuento de omisiones

En cada sextupla dibujamos los dos caminos de posiciones
$$
 b-c-d,\qquad a-e-f.
$$
El conjunto de posiciones ausentes es no vacío. El número de sus vértices menos el número de aristas internas es al menos uno, pues induce un bosque no vacío. Esto sigue siendo cierto si un parámetro coincide con otro, ya que los vértices son posiciones. El primer camino tiene ausencias de tipos Y,X,X y el segundo de tipos X,Y,Y. Sumando y aplicando (3) a las cuatro aristas,
$$
 1\le 3(X+Y)-X^2-Y^2-2XY+O(p^{-1/4}).
$$
Por tanto $X+Y\ge(3-\sqrt5)/2-O(p^{-1/4})$. Como $|T|=m(2-X-Y)+O(1)$, se obtiene la cota.

## Límites de la conclusión

La prueba permite elección completamente libre entre las dos hojas por cada punto proyectado. En un intervalo de enteros dos sumas con el mismo residuo en G pueden no ser iguales. La obstrucción no descarta ese uso de acarreos. Tampoco se presupone que todo conjunto simétrico de Sidon sea una imagen de estas dos ramas.
