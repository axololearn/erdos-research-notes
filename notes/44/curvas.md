# Rigidez en una curva con las dos proyecciones libres

30 de diciembre UTC. [Frontera](frontera.md), [costas](costas.md) y [representantes](representantes.md).

## 1. Enunciado

Sea p primo tendiendo a infinito, $L=p(p-1)$ y g una raíz primitiva. Sea C una curva proyectiva lisa geométricamente irreducible sobre $\mathbf F_p$, de género acotado, con dos funciones racionales $u,v$ sobre ese cuerpo de grados acotados. Todo puede variar con p. Tomemos $D\subset C(\mathbf F_p)$, $|D|=p-o(p)$, donde u es finita no nula y v finita. Para cada $x\in D$ elegir una marca entera $a_x$ con
$$
                      g^{a_x}=u(x),\qquad a_x=v(x)\pmod p.
$$
Supongamos que las marcas son distintas, están en un intervalo de longitud $\le L+o(L)$ y forman un conjunto Sidon de enteros.

**Teorema.** Para p suficientemente grande, u induce una biyección de $C(\mathbf F_p)$ a $\mathbf P^1(\mathbf F_p)$. En todos los puntos racionales con u finita no nula se cumple
$$
                   v(x)=b+c\,u(x)^s,\qquad c\ne0,\quad (s,p-1)=1.
$$
Esto incluye elegir libremente dos funciones racionales de grado acotado en la recta. También se aplica si las parejas de residuos yacen en una sola curva plana geométricamente irreducible de grado acotado. Basta pasar a la normalización de su clausura proyectiva, descartando los $O(1)$ puntos singulares y como máximo una marca cuya pareja de residuos se repita. Tal repetición exigiría una diferencia L, única por Sidon. El género y los grados de ambas proyecciones están acotados por el grado de la curva.

## 2. Dos familias de productos fibrados

Ambas funciones son no constantes. De lo contrario las $|D|(|D|-1)$ diferencias enteras distintas estarían en $O(p)$ residuos módulo L, con a lo sumo cuatro representantes por residuo. En lo que sigue todas las funciones no constantes de grado acotado son separables para p grande.

Usar las dos familias de curvas de pares $(x,y)$ de C
$$
 \begin{array}{c|c|c}
 &\text{producto fibrado en }C^2& \text{función restante }w\\ \hline
 \lambda\in\mathbf F_p^\times & u(y)=\lambda u(x) & v(y)-v(x)\\
 \mu\in\mathbf F_p & v(y)=v(x)+\mu & u(y)/u(x).
 \end{array}                                                      \tag{1}
$$
La igualdad se toma en la recta proyectiva. Retirar la componente diagonal cuando $\lambda=1$ o $\mu=0$, y considerar las normalizaciones de las componentes geométricas definidas sobre $\mathbf F_p$ que quedan. La función w se toma en el punto genérico y se extiende a la normalización.

**Afirmación.** Para cada fila y cada valor del parámetro hay a lo sumo una de estas componentes. Cuando existe, w induce una biyección entre los puntos racionales de la normalización y $\mathbf P^1(\mathbf F_p)$.

Todos los grados y géneros que aparecen en esta afirmación y en los segundos productos usados para demostrarla están acotados. Las proyecciones son finitas de grados acotados. Para el género de cada componente normalizada basta Castelnuovo–Severi, pues las dos proyecciones juntas son birracionales sobre su imagen. El grado de w, si no es constante, se acota sumando los grados de las dos funciones que lo forman. Se itera una vez este razonamiento. Se pueden omitir $O(1)$ puntos sobre polos, ceros requeridos y excepciones a la representación única en las normalizaciones. Para estas últimas basta quitar los valores de ramificación de los dos morfismos del producto, acotados por Riemann–Hurwitz. Fuera de ellos ambas cubiertas son étales.

Por Hasse–Weil hay $p+O(\sqrt p)$ puntos racionales por componente de las consideradas. Sólo $o(p)$ tienen x o y fuera de D por los grados acotados y Hasse–Weil en C. Por ello w no puede ser constante, pues habría $p-o(p)$ parejas ordenadas distintas fuera de la diagonal con una misma diferencia módulo L.

Tomar ahora el producto fibrado de cualesquiera dos de estas normalizaciones para un parámetro fijo, sobre la función w, permitiendo dos copias de la misma normalización. Ninguna componente geométrica definida sobre el cuerpo de partida puede aparecer, salvo la diagonal de cada producto de una curva consigo misma. En efecto, sobre otra componente normalizada T se tienen dos parejas ordenadas $(x,y),(x',y')$ genéricamente distintas y fuera de las diagonales, con ambas coordenadas de la diferencia iguales módulo L. En $p-o(p)$ puntos racionales de T todas las entradas están en D. Se aplica la prueba de [representantes §§2–3](representantes.md) como sigue.

Si B es el comienzo del intervalo, las fases de la primera salida y su diferencia son
$$
 A=\frac{\log_g u(x)}{p-1}-\frac{v(x)}p-\frac BL,\qquad
 R=\frac{\log_g(u(y)/u(x))}{p-1}-\frac{v(y)-v(x)}p \pmod1.
$$
En la primera fila de (1) la parte multiplicativa de R es constante. Para frecuencia $(a,b)$ con $a\ne0$ se tiene entonces el carácter de Kummer de $u(x)^a$, geométricamente no trivial por el grado acotado y la existencia de un cero. Si $a=0$ y $b\ne0$, se tiene el carácter aditivo de $-bw$, no trivial por el polo de orden inferior a p. En la segunda fila, la parte aditiva de R es constante. Para $a\ne0$ se usa el carácter aditivo de $-av(x)$, y para $a=0,b\ne0$ el multiplicativo de $w^b$. Las fases se evalúan en T, donde las proyecciones y w son no constantes. En ambos casos los factores de órdenes coprimos no se cancelan.

Se obtiene equidistribución bidimensional para la primera salida y la diferencia y también para la segunda salida y esa misma diferencia. La unión de los dos errores de signo de cada semiperiodo deja al menos $(1/2-o(1))p$ coincidencias de diferencias en enteros. Esto es imposible. La uniformidad se entiende por sucesiones, porque para cualquier elección de parámetros y componente las cotas para frecuencias fijas son $O_{a,b}(\sqrt p)$ bajo las mismas cotas de grados y género.

Sea l el número de curvas racionalmente definidas de la afirmación. Si $l>0$, aplicar la [media sobre la clase de Frobenius](costas.md) a la unión de sus fibras genéricas para w. La media del número de puntos fijos es l. La media del cuadrado también es l por el resultado de productos, pues sólo se permite una diagonal por curva. Así $l^2\le l$, luego $l=1$ y la varianza es cero. La misma media sobre una clase de inercia en cada valor racional da la biyección anunciada.

## 3. Puntos de borde

Hay al menos un parámetro distinto del neutro con componente en cada fila. En efecto, para un parámetro dado las componentes no definidas sobre $\mathbf F_p$ sólo pueden aportar puntos racionales sobre los valores de ramificación, pues por un punto liso racional pasa una única componente geométrica y es estable por Frobenius. Son $O(1)$ parejas. La fibra del neutro tiene $O(p)$ parejas racionales por las proyecciones. Sin ningún otro parámetro con componente definida sobre $\mathbf F_p$ habría sólo $O(p)$ parejas entre las dos copias de D.

Sea $E$ el conjunto de puntos racionales con $u=0$ o $u=\infty$. Todo polo racional c de v está en $E$. Si no, cada y racional ordinario, distinto de los polos de v, fuera de $E$, con $u(y)\ne u(c)$ y no ramificado para u, da las dos parejas $(c,y),(y,c)$ en la primera fila. Son puntos lisos por la condición sobre y. En ambos el valor de w es infinito. Esto daría $2p-O(\sqrt p)$ parejas lisas sobre no más de $p-2$ parámetros distintos de 1, contra §2.

Hay al menos un polo racional de v, pues en la primera fila con componente, sobre el infinito de w hay un punto racional, y una de sus dos proyecciones es tal polo.

Para $c$ en $E$, sea $e_c$ el orden de su cero o polo de u. En la curva $u(y)=\lambda u(x)$ las ramas sobre $(c,c)$ tienen pendientes
$$
              \rho^{e_c}=\lambda^{\pm1}
$$
en el mismo parámetro local de c en ambas copias, con signo negativo en el polo. Esto se ve dividiendo los términos iniciales y aplicando Hensel en las pendientes sencillas, o haciendo localmente el cambio formal que extrae la raíz $e_c$-ésima de la unidad de término constante uno. Las pendientes racionales dan puntos racionales de la normalización.

Elegir $\lambda\ne1$ que sea potencia $e_c$-ésima para todos los c y de orden suficientemente grande. Es posible tomando una potencia de g con exponente múltiplo común acotado. En cada c de $E$ hay entonces $(e_c,p-1)$ ramas racionales. Para c ordinario respecto de v todas dan $w=0$. Para un polo de v de orden f todas dan $w=\infty$, pues en el término principal aparece $\rho^{-f}-1\ne0$ por la elección del orden. Cada rama racional queda en una componente definida sobre el cuerpo de partida por su unicidad en la normalización. Por §2 resulta
$$
  (e_c,p-1)=1,\qquad
  \#\{\text{polos racionales de }v\}=1,\qquad
  \#\{\text{otros puntos de $E$}\}\le1.
$$

Hay al menos un punto de $E$ donde v es regular. Si no, $E$ se reduce al único polo c. En la segunda fila para un parámetro no nulo con componente, tomar el punto racional de la normalización con $w=0$. Una de sus proyecciones debe estar en $E$, y la igualdad $v(y)=v(x)+\mu$ obliga entonces a que ambas sean c. Pero las valuaciones de los dos parámetros locales de c en la rama son iguales por la igualdad de los órdenes polares de v. El cociente $u(y)/u(x)$ tiene allí orden cero, contradicción.

## 4. Forzar la primera coordenada

Los dos puntos de $E$, el polo c de v y otro punto b, tienen valores de u distintos. Si coincidieran, para $\lambda\ne1$ de orden grande habría una rama racional sobre $(c,b)$, además de la ya hallada sobre $(c,c)$. Ambas darían $w=\infty$, imposible. Para justificar la existencia de la primera rama, sean z y t parámetros locales de c y b. Tras extraer raíces de las unidades con término inicial uno, la ecuación es
$$
                         z^{e_c}=\alpha t^{e_b},\qquad
                \alpha\in\mathbf F_p^\times.
$$
Como $e_c$ es coprimo con $p-1$, se obtiene un arco formal sobre $\mathbf F_p$ por $z=\alpha^{1/e_c}T^{e_b},\ t=T^{e_c}$. Su punto sobre la normalización es racional por el criterio valuativo, ya que el arco no es constante y la normalización es propia.

Volver a la primera fila con $\lambda=1$. No puede existir componente geométrica definida sobre el cuerpo de partida fuera de la diagonal. Si existiera, w alcanzaría el infinito en un punto racional de su normalización. Una proyección sería c, y la otra también por la distinción de los dos puntos de $E$. Pero en $(c,c)$ la única pendiente racional es uno, la de la diagonal. Se ha probado que u es excepcional. Por [Guralnick, Tucker y Zieve, teorema 1](https://arxiv.org/pdf/math/0511276), es biyectiva en puntos racionales.

Además en **cada** punto racional x de C el índice $e_x$ de ramificación de u es coprimo con $p-1$. En efecto, aplicar el mismo examen de pendientes a $u(y)=u(x)$ alrededor de $(x,x)$ usando una coordenada local en la recta de llegada que se anule en $u(x)$. Una raíz racional no trivial de la unidad de orden divisor de $e_x$ daría una rama racional no diagonal, que acaba de excluirse.

## 5. Compleción

Para todo $\lambda\ne1$ no nulo, cada pareja de puntos racionales con $u(y)=\lambda u(x)$ finitos no nulos se levanta a un punto racional de la normalización. Usar el arco formal de §4 con $e_x,e_y$ y coordenadas de llegada centradas en los valores apropiados. Las parejas correspondientes a distintos $u(x)$ son distintas. Por §2 sólo hay una componente racionalmente definida y en ella w separa esas parejas.

Poniendo $f=v\circ u^{-1}$ sobre $\mathbf F_p^\times$ se obtiene la inyectividad de $f(\lambda a)-f(a)$ al variar a. El polo c no interviene porque está en $E$. Como en [Costas §3](costas.md), se omite precisamente cero y f es una aplicación de Costas circular. La clasificación en el caso primo da la forma anunciada.

**Economía de hipótesis.** La segunda fila de (1) sólo sirve para ver de antemano que los puntos de $E$ son dos. Se puede omitir toda esa fila y el último párrafo de §3. Si sólo se hubiese hallado c, la única preimagen racional del valor $u(c)$ seguiría siendo c, que es lo que se necesita en §4. Una vez demostrada la excepcionalidad, el segundo punto resulta directamente de la biyección.

## 6. Grados crecientes

Se conserva el teorema suponiendo para un entero $d\ge1$ y un $\eta>0$ fijo
$$
 \deg u,\deg v\le d,\qquad g(C)\le d^2,\qquad
 d=o(p^{1/10}),\qquad |D|\ge p-(1/16-\eta)p/d^3.      \tag{2}
$$
Los cambios necesarios son los siguientes.

* Basta la primera fila como se indicó en §5. El primer producto tiene grados de proyección a C a lo sumo d y cada normalización tiene género a lo sumo $2d^3+(d-1)^2$. El grado de w es a lo sumo $2d^2$. Las segundas normalizaciones tienen género $O(d^5)$ por Castelnuovo–Severi. Las proyecciones compuestas a C tienen grado a lo sumo $2d^3$. En particular todos los usos de Hasse–Weil conservan un error $o(p)$, y en C el error es $O(1+d^2\sqrt p)=o(p/d^3)$.
* En el primer producto hay $O(d^2)$ valores de ramificación en la recta de llegada de los dos morfismos. Sobre cada uno hay a lo sumo $d^2$ puntos tras normalizar las componentes, por los grados al punto genérico. Su retirada cuesta $O(d^4)$ puntos y en cada segunda curva cuesta $O(d^6)$ por composición. Para el segundo producto los números correspondientes son $O(d^3)$ valores y $O(d^4)$ puntos por valor. Se omiten así $O(d^7)=o(p)$ puntos y fuera de éstos los pares de las dos componentes o de dos hojas de la misma componente se distinguen. Polos, ceros de proyecciones a la recta y polos de las dos coordenadas se controlan también por sus grados. Las funciones de las fases en la segunda curva tienen grado $O(d^4)$, así que para cada frecuencia fija la cota de caracteres es $O(d^5\sqrt p)=o(p)$.
* Las exclusiones del dominio cuestan en la primera curva a lo sumo $(1/8-2\eta)p/d^2+o(p)$, por dos posiciones de grado a lo sumo d. Sigue habiendo muchas más de cuatro parejas para descartar w constante. En la segunda curva cuestan a lo sumo
$$
              4\cdot2d^3 |C(\mathbf F_p)\setminus D|
                 \le(1/2-8\eta)p+o(p).
$$
La equidistribución anterior se aplica **antes** de estas exclusiones, y al retirarlas siguen quedando colisiones. El argumento de Frobenius no necesita cota del tamaño del grupo.
* En §3 la ausencia de componentes en todos los parámetros no neutros dejaría $O(pd^4+pd)=o(p^2)$ parejas. El recuento de parejas lisas con un polo c fuera de E aún es $2p-o(p)$ por Riemann–Hurwitz y Hasse–Weil en C. Para elegir $\lambda$ en el argumento local basta examinar uno o dos puntos de E cada vez. La potencia de g con exponente producto de los dos índices tiene orden al menos $(p-1)/d^2>d$. La ecuación de pendientes es separable y no se cancela ningún término polar. Lo demás no cambia.

## 7. Forma algebraica de la imagen

Bajo (2) también la **imagen geométrica** de C es de tipo binomial. En efecto, poner $V=(v-b)/c$. Por el principio del palomar entre los primeros $\lceil\sqrt p\rceil+1$ múltiplos de s módulo $p-1$ hay dos en un mismo intervalo de longitud a lo sumo $\lceil\sqrt p\rceil$ al dividir en $\lceil\sqrt p\rceil$ partes. Obtenemos enteros $A>0,B\ne0$ de tamaño $\le\lceil\sqrt p\rceil$ con $As\equiv B$ módulo $p-1$. La función $V^A/u^B$ vale uno en los $p-1$ puntos ordinarios de §5. Su grado es a lo sumo $d(A+|B|)<p-1$. Luego es idénticamente uno en C.

Dividir A y B por su máximo común divisor mantiene la identidad. El cociente con exponentes reducidos es constante por irreducibilidad geométrica y vale uno en el punto racional con $u=1$. Suprimidos los factores comunes, elegir enteros i,j con $Ai+Bj=1$. Entonces $z=u^iV^j$ verifica
$$
                           u=z^A,\qquad v=b+c z^B.
$$
Las potencias A y B deben ser coprimas con $p-1$ porque u y V recorren todos los valores no nulos y z es racional sobre el cuerpo de partida. Además $1\le\deg z$ implica $|A|,|B|\le d$. Como z no es constante, la clausura de la imagen es exactamente la curva racional descrita por esa parametrización. En particular no se está clasificando sólo una tabla de puntos de esa curva.

## 8. Aplicación al prefijo 1, 2, 4, 8

Sea M tendiendo a infinito, p un primo cualquiera con $p\sim\sqrt M$, g cualquier raíz primitiva, $d=o(p^{1/10})$ entero positivo y $\eta>0$ fijo. Para todo conjunto Sidon de enteros en $[1,M]$ que contenga $1,2,4,8$, **ninguna** curva plana geométricamente irreducible de grado d sobre $\mathbf F_p$ contiene las parejas
$$
                        (g^a,a\bmod p)
$$
de $p-(1/16-\eta)p/d^3$ o más de sus marcas, para M suficientemente grande.

Si existiera tal curva, retirar sus puntos singulares cuesta $O(d^2)$ marcas por Bézout. Para ello se usa que tras eliminar como máximo una marca todas las parejas son distintas. En efecto una repetición exige dos marcas cuya diferencia sea L, única por Sidon y $M<2L$. En la normalización quedan hipótesis (2), sustituyendo $\eta$ por $\eta/2$ y usando el género aritmético plano. Así se tienen todas salvo a lo sumo $(1/16+o(1))p$ de las clases de una gráfica de Welch
$$
                  a=b+c\,\gamma^a\pmod p
$$
con $\gamma=g^s$ raíz primitiva. Se ha elegido un representante para cada una de las clases conservadas.

Al menos una marca e de $1,2,4,8$ queda fuera de esta fórmula. Si estuviesen las cuatro, las dos primeras restas darían $\gamma(\gamma+1)=2$, o sea $\gamma=-2$ por primitividad. Se sigue $c=1/6$. La resta de las dos últimas daría $4=(256-16)/6=40$, imposible para p grande.

Recordemos en estas coordenadas la obstrucción de [Davis](https://itsdavis.com/solved-conjectures/docs/erdos-kruckeberg-research/) para esa marca exterior. Indexar la gráfica completa por $x=\gamma^a$, con representante canónico $a(x)\in[0,L)$. Poner $\alpha=\gamma^e$ y $\beta=(e-b)/c$, distintos. Para
$$
                y=\frac{\beta-x}{1-x/\alpha},\qquad z=xy/\alpha
$$
se tiene $a(x)+a(y)-a(z)\equiv e\bmod L$. Se omiten los $O(1)$ ceros y polos. La función y es de grado uno y z de grado dos. Las dos fases $a(x)/L,a(y)/L$ son equidistribuidas conjuntamente por la misma cuenta de [representantes §2](representantes.md). En la parte multiplicativa $x^i y^j$ de frecuencia fija no nula, el polo de y en $\alpha$ basta si $j\ne0$, y el cero de x basta en el otro caso.

Con proporción $1/2-o(1)$ se tiene $0\le a(x)+a(y)-e<L$ y las tres posiciones quedan a distancia mayor que $|M-L|+10$ de los extremos de ese periodo. Para la tercera posición se usa que es la suma de las dos fases menos $e/L$ módulo uno. Así la igualdad es exacta, y en las clases conservadas las marcas elegidas deben ser las canónicas. Por la posición exterior de e, esta igualdad de sumas es no trivial. Cada clase no conservada elimina a lo sumo cuatro pruebas por los grados 1,1,2. Se necesitarían por tanto al menos $(1/8-o(1))p$ clases ausentes. Contradicción.

Esta conclusión restringe sólo la concentración en una curva irreducible. Ni las nubes dispersas en muchas componentes ni las parejas arbitrarias se cubren con el argumento. Para cualquier sucesión de M puede elegirse el primo indicado por el teorema de los números primos.

## 9. Todo prefijo con cuatro marcas y toda configuración afín corta

La misma exclusión de §8 vale si en lugar de 1, 2, 4, 8 se exige **cualquier** cuaterna
$$
            e_0,\quad e_0+Tu,\quad e_0+Tv,\quad e_0+Tw
$$
con $T>0$ entero, $0<u<v<w$ enteros de máximo común divisor uno y
$$
                 2w\log(2w)<\log p .
$$
Se permiten $e_0$ y T variables, sin cota adicional a la inclusión de las marcas en el intervalo. El límite es uniforme. En particular cubre cualquier prefijo fijo de tamaño al menos cuatro.

Primero, para $j=v,w$ formar los dos polinomios
$$
           P_j(X)=u(X^j-1)-j(X^u-1).
$$
Su única raíz común compleja es uno y es doble en ambos, por las dos primeras derivadas. En efecto el cero queda excluido. Para una raíz común z no nula, poner $h=(z^u-1)/u$. Los cuatro valores $t=0,u,v,w$ satisfacen
$$
         \exp(t\log|z|^2)=1+2\Re(h)t+|h|^2t^2 .
$$
Si $|z|\ne1$ ello contradice Rolle tres veces, pues la tercera derivada de la izquierda no se anula. En el caso restante el polinomio da $h=0$ y las tres potencias de z valen uno, luego $z=1$.

Para reducir módulo p tomar como filas los coeficientes de
$$
       X^iP_v,\quad 0\le i<w-2,\qquad
       X^iP_w,\quad 0\le i<v-2 .
$$
En característica cero son independientes por coprimalidad de $P_v/(X-1)^2$ y $P_w/(X-1)^2$, ya que los multiplicadores de una relación tendrían grado menor que el del cociente opuesto. Un menor máximo no nulo tiene por Hadamard valor absoluto a lo sumo $(2w)^{v+w-4}<p$. Por ello las filas siguen siendo independientes módulo p, y generan todos los múltiplos de $(X-1)^2$ de grado a lo sumo $v+w-3$, por dimensión. En particular su única raíz común en el cuerpo es uno.

Si las cuatro marcas estuvieran en la fórmula de Welch de §8, al restar la primera se obtendría
$$
           Tj=c\gamma^{e_0}((\gamma^T)^j-1)\pmod p,\quad j=u,v,w .
$$
Por eliminación, $\gamma^T$ es raíz común de los dos polinomios, así que vale uno. Se sigue $p-1\mid T$ y también $p\mid T$ porque $p>w$. Esto contradice $Tw\le M-1<2L$.

Para aplicar el último argumento de §8 con una marca exterior e variable, extraer en cualquier sucesión una subsucesión con $e/L\to\rho\in[0,1]$. La fracción correspondiente a $0\le a(x)+a(y)-e<L$ tiende al área de la banda de sumas $[\rho,1+\rho]$ en el cuadrado unidad, igual a $1/2+\rho(1-\rho)\ge1/2$. Los extremos de las tres posiciones siguen costando $o(p)$ por equidistribución de las dos primeras y de su suma módulo uno. Basta nuevamente la pérdida de §8.
