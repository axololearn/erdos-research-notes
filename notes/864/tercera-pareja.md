# Tres parejas de diferencias a una misma altura

29 de diciembre de 2026 UTC. Criterio adicional para [Erdős 864](https://erdosproblemaday.com/problem/864) dentro de las familias de [Ruzsa](altura-paridad.md) y [Singer](paridad-singer.md). Se permiten omisiones de cualquier proporción y dos ramas sin equilibrio previo. Se necesita una condición integral sobre cómo se reparten las alturas. Con [lectura adversarial de otra IA](../review-864-28.md), sin revisión humana ni formalización.

## Las intensidades

Sea D una de las dos familias citadas, con cualquiera de las identificaciones cíclicas y traslaciones permitidas, de tamaño $m\sim\sqrt v$ en $\mathbf Z/v$, con $v\to\infty$. Sean T marcas enteras en un intervalo de diámetro N cuyas sumas no ordenadas son únicas salvo en s y
$$
 T\bmod v\subseteq D\cup(s-D),\qquad N/v\to L\in(0,\infty).
$$
Para definir las intensidades y para la estimación (2) se impone además que s se alcance como suma de dos marcas de T, admitida la diagonal. Si no se alcanza, T es un Sidon ordinario y se satisface directamente la cota conjeturada, sin usar (2). Restar $s/2$ y dividir por v. Pasando a una subsucesión la ventana tiende a un intervalo I de longitud L que contiene cero. No hace falta que cero esté en su punto medio.

Eliminar los residuos comunes a las dos ramas, repeticiones de un mismo residuo y parejas de residuos complementarios que no sumen exactamente s. Como en [paridad](altura-paridad.md), esto cuesta $O(1)$ marcas. En particular, la última operación elimina sólo parejas con suma $s+kv$ para $k\ne0$ en una lista acotada, cada una de las cuales aparece a lo sumo una vez.

Para cada etiqueta $a\in D$ usar su ángulo $x=(a-s/2)/v\bmod1$ en $[0,1)$. Para cada j entero registrar tres indicadores

* presencia en la rama D a altura física $x+j$,
* presencia en la rama $s-D$ a altura física $-(x+j)$,
* presencia de ambas.

Cuando están ambas, necesariamente usan el mismo j por las eliminaciones anteriores. Sólo se precisan una cantidad acotada de j. Dar a cada etiqueta masa $1/m$ y tomar límites débiles de las medidas angulares de estos indicadores. Por equidistribución de D tienen densidades $p_j(x),q_j(x),r_j(x)$ entre cero y uno. Se cumple $0\le r_j\le\min(p_j,q_j)$. La disponibilidad de las dos alturas se registra por
$$
 w_j(x)=\tfrac12(\mathbf1_I(x+j)+\mathbf1_I(-x-j)),\qquad n(x)=\sum_j w_j(x).
$$
En particular p y q son cero cuando sus alturas respectivas quedan fuera de I. Para un vector de funciones h escribir $h_j^*(x)=h_{-1-j}(1-x)$, salvo los extremos nulos del dominio. Entonces $w^*=w$ y $n(1-x)=n(x)$. Además $\int_0^1 n=L$.

Poner $X=(p+q)/2$, $Y=(p-q)/2$, $S(x)=\sum_j X_j(x)$. Definir la siguiente covarianza de intensidades bajo reflexión
$$
 \Gamma(x)=\sum_j\frac{X_j(x)X_j^*(x)}{w_j(x)}
                -\frac{S(x)S(1-x)}{n(x)} .                    \tag{1}
$$
Un sumando con denominador cero se considera cero. En cada ángulo la expresión compara los dos perfiles $X_j/w_j$ y $X_j^*/w_j$ con los perfiles constantes de las mismas masas, usando capacidades $w_j$.

**Teorema.** A lo largo de la subsucesión considerada,
$$
 \lim\frac{|T|^2}{N}\ \le\ \frac43\left(1-2\int_0^1\Gamma(x)\,dx\right).     \tag{2}
$$
En particular se obtiene la cota conjeturada cuando $\int\Gamma\ge0$. Esto incluye perfiles medios constantes entre alturas disponibles para cada ángulo, aunque la constante pueda depender del ángulo. También incluye perfiles medios invariantes por la reflexión $X=X^*$, por Cauchy. En una ventana centrada con dos alturas $j=0,-1$ por ángulo, la contribución es menos la mitad del producto de los sesgos $X_0-X_{-1}$ en ángulos opuestos. Una preferencia común por una sola dirección puede dar integral negativa. El teorema no cubre por sí solo todos los recortes.

## Capacidad local de las tres parejas

Usar las sextuplas de etiquetas en D dadas por
$$
 c+d=s+a-b=2s-e-f\pmod v,\qquad c+d\ne s\pmod v.               \tag{3}
$$
Denotar los ángulos por $A,B,C,D',E,F$ en el mismo orden que $a,b,c,d,e,f$. Con masa $1/m^2$ por sextupla, los ángulos en cuatro posiciones libres $B,C,D',E$ tienen ley límite uniforme en el toro, con $A=B+C+D'$ y $F=-C-D'-E$ en el círculo. Condicionados a los ángulos, los indicadores de las dos etiquetas de cada una de las parejas $(c,d),(e,f),(a,b)$ tienen leyes producto entre las dos etiquetas. Sólo se necesita esta independencia dentro de cada pareja, conservando todas las dependencias entre indicadores de una misma etiqueta. Para las dos primeras parejas es el lema (7) de [Ruzsa](altura-paridad.md) o el (2) de [Singer](paridad-singer.md), con el intercambio $(a,b,c,d,e,f)\mapsto(b,a,e,f,c,d)$ si procede. La última pareja se trata abajo. La deducción por caracteres y extracción débil es la de la nota de paridad, añadiendo los indicadores finitos de elección de signo y altura. Por ejemplo, para $(a,b)$ se usan las coordenadas libres $A,B,C,E$, relacionadas con las anteriores por un cambio entero invertible.

Definir
$$
 \begin{aligned}
 U(x)&=\sum_j(p_j^2+q_j^2-r_j^2)(x),\\
 V(x)&=\sum_j(p_j q_j^*+q_j p_j^*-r_j r_j^*)(x).
 \end{aligned}
$$
Afirmamos que para puntos de Lebesgue de las densidades y sus reflejos en $(0,1)$ se cumple
$$
 U(x)+V(y)+V(z)\le1.                                         \tag{4}
$$

En (3), acercar $A,B$ a x, $C,D'$ a $y,1-y$, y $E,F$ a $z,1-z$. En una caja suficientemente pequeña se tiene sobre la recta
$$
 A-B=C+D'-1=1-E-F .
$$
Hay tres maneras de representar esta diferencia, que en las coordenadas enteras se multiplica por v. Es no nula por la exclusión en (3).

1. Con las marcas de la primera rama en a,b, ambas de un mismo j, o las de la segunda en b,a, ambas de un mismo j.
2. Con una marca de la primera rama en c de índice j y una de la segunda en d de índice $-1-j$, en ese orden. O bien una de la primera en d de índice $-1-j$ y otra de la segunda en c de índice j.
3. Con las dos opciones del punto anterior para e,f, pero invirtiendo el orden de la diferencia en cada una.

Los sucesos de los tres apartados son incompatibles dos a dos. Dos representaciones distintas de una diferencia no nula han de ser reflejos en orden inverso respecto de $s/2$. La reflexión inversa conserva el tipo de cada apartado, pues las ramas son disjuntas. Dentro de un apartado los diferentes j son incompatibles por la unicidad de la altura por etiqueta. Las dos opciones del mismo j pueden coexistir sólo si ambas etiquetas tienen ambas marcas en las alturas prescritas.

Por tanto, al promediar en la caja, la ley producto dentro de cada pareja da exactamente los sumandos de (4) en el límite de cajas decrecientes, restando las intersecciones de las dos opciones. En detalle, tomar $A,B,C,E$ independientes en intervalos de radio $\epsilon$ centrados en $x,x,y,z$. Los otros ángulos caen a distancia a lo sumo $3\epsilon$ de sus objetivos y tienen densidad marginal a lo sumo $1/(2\epsilon)$, por ser sumas con un término uniforme independiente. El error medio al sustituir cada densidad por su valor en el centro tiende así a cero. Todos los factores están acotados. Este paso no usa sextuplas con $a=b$ ni con $c+d=s$.

## La desigualdad integrada

Abreviar $S'=S(1-x)$ y $U'=U(1-x)$. Por simetría basta tratar $S\ge S'$. Por (4), aplicándola con $y=z=x$,
$$
 1\ge\tfrac34 U+\tfrac14 U'+2V .
$$
Se compara cada término con las intensidades medias. Si $w_j=1$, entonces
$$
 p_j^2+q_j^2-r_j^2\ge X_j^2+3Y_j^2,\qquad
 p_j q_j^*+q_j p_j^*-r_jr_j^*\ge X_j X_j^*-Y_jY_j^* .
$$
La primera usa $r_j^2\le p_jq_j$ y la segunda $2r_jr_j^*\le p_j q_j^*+q_j p_j^*$. Los términos de Y de la combinación ponderada son no negativos por
$$
 \tfrac94Y_j^2+\tfrac34(Y_j^*)^2-2Y_jY_j^*\ge0.
$$
Cuando $w_j=1/2$, sólo está disponible una de las dos ramas y en el punto reflejado sólo la otra. El sumando de U es $4X_j^2$ y el de V es $4X_j X_j^*$, mayores o iguales a $X_j^2/w_j$ y $X_j X_j^*/w_j$ respectivamente. La reflexión permuta los sumandos de $U'$.

Por Cauchy para las sumas de cuadrados y por (1), en los ángulos con $n>0$ se deduce
$$
 1\ \ge\ \frac{3S^2/4+(S')^2/4+2SS'}{n}+2\Gamma(x)
 \ \ge\ \frac{3(S+S')^2}{4n}+2\Gamma(x).
$$
El margen en el numerador del último paso es $S'(S-S')/2$. En $n=0$ las dos masas son nulas. Integrar y usar de nuevo Cauchy con $\int n=L$ da $3(\int S)^2\le L(1-2\int\Gamma)$. Como $|T|/m\to2\int S$ y $m^2/N\to1/L$, se obtiene (2).

## Mezcla de la pareja a,b

Para G,K en D de módulo a lo sumo uno, y j,k enteros fijos, basta demostrar
$$
 \sum_{(3)}G(a)K(b)\exp(2\pi\mathrm i(jC+kE))
 =\mathbf1_{j=k=0}\sum_D G\sum_D K + O_{j,k}(m^{7/4}).          \tag{5}
$$
La matriz de filas a y columnas b tiene en cada casilla la suma de las fases sobre sus sextuplas menos $\mathbf1_{j=k=0}$. Hay a lo sumo cuatro sextuplas por casilla por Sidon modular, incluso contando soluciones diagonales. Bastará excluir $O(1)$ filas y, entre las demás, probar correlación $O_{j,k}(\sqrt m)$ para todos salvo $O(m)$ pares de filas. En efecto, al aplicar Cauchy en b se obtiene la cota $O_{j,k}(m(m^2\sqrt m+m^2))$ para el cuadrado del error. Omitir $O(1)$ columnas por fila en cada correlación no afecta a la cota.

En ambos modelos se estudian dos cubiertas cuadráticas de la recta de b por cada a, para elegir c y e respectivamente. En una pareja genérica de filas se usarán las cuatro cubiertas simultáneas. Verificaremos que las cuatro extensiones cuadráticas separables de cuerpos de funciones son independientes sobre el cierre algebraico, es decir, su compuesto tiene grado 16, y que su curva proyectiva lisa tiene género acotado. Por tanto o bien en una sola fila o bien en las dos filas, contar los puntos racionales en las fibras no ramificadas es contar exactamente las elecciones racionales de las raíces. Se retiran siempre las fibras ramificadas, las exclusiones de (3) y las excepciones de las parametrizaciones, en número acotado. Cuando $j=k=0$ la correlación centrada es la combinación del recuento en las dos filas, menos los dos recuentos individuales y más el de la base, salvo $O(1)$. Los términos principales se cancelan por Hasse–Weil. Para las otras frecuencias se usa la cota de [sumas mixtas sobre curvas](acarreos.md) en la curva de las cuatro cubiertas.

### Gráfica de Ruzsa

Usar los parámetros $\kappa\ne0,\sigma$ de [paridad](altura-paridad.md), absorbiendo la traslación de D en s. Las letras minúsculas son ahora parámetros en $\mathbb F_p^*$. Los pares c,d y e,f tienen sumas $\sigma+a-b,\sigma-a+b$ y productos $\kappa a/b,\kappa b/a$, respectivamente. Los discriminantes son
$$
 P_a(b)=(\sigma+a-b)^2-4\kappa a/b,\qquad
 Q_a(b)=(\sigma-a+b)^2-4\kappa b/a .
$$
Descartar $a=\sigma$ y las filas con $a(\sigma-a)=\kappa$. El primero tiene polo simple en cero y el segundo es regular no nulo allí y tiene dos raíces simples, ya que su discriminante como polinomio en b es $16\kappa(a(a-\sigma)+\kappa)/a^2$. Así las clases cuadráticas en una misma fila son independientes. Todo producto no vacío dentro de una fila tiene algún cero no nulo de multiplicidad impar. Para los productos con P esto se sigue por paridad del grado del divisor, ya que en infinito los dos polos tienen orden dos.

Para cualquier cero fijado $b=w\ne0$ de una fila hay sólo $O(1)$ filas cuyas funciones se anulan en ese w. En efecto, las ecuaciones $P_a(w)=0$ y $a Q_a(w)=0$ son mónicas de grado dos y tres respectivamente en a. Por tanto salvo $O(p)$ pares de filas son disjuntos los conjuntos de ceros no nulos. Esto prueba la independencia de las cuatro clases cuadráticas, aun cuando un cero de P sea cero de Q en una misma fila. El género de la cubierta común está acotado por Riemann–Hurwitz, pues el número de valores de ramificación es acotado y p es impar.

Para $(j,k)\ne(0,0)$, la fase aditiva en la correlación es
$$
 \gamma\{j(c-c')+k(e-e')\}
$$
con $\gamma\ne0$ por la identificación cíclica. Como en [paridad](altura-paridad.md), en infinito las cuatro cubiertas se descomponen sin ramificación, y se pueden elegir las cuatro hojas independientemente. Para c hay una raíz de polo simple y otra de orden dos. Para e hay una de polo simple y otra de orden cero, por el producto de orden $-1$. Elegir una sola de las cuatro con polo simple y coeficiente no nulo de la fase. Esto da el polo simple requerido para la cota mixta, para p grande. Los grados de los divisores de polos de c y e son acotados, como se ve en las ecuaciones cuadráticas tras retirar denominadores y en el grado acotado de las restantes extensiones. Las fases multiplicativas sólo añaden ramificación moderada. Esto prueba (5) para Ruzsa.

### Singer

Usar la notación de [paridad de Singer](paridad-singer.md) con H fijo en el toro y L en esta sección la recta de traza cero. En la primera cubierta se exige $bcd=Ha$. Es la curva de bidegrado $(2,2)$ de aquella nota en b,c, con $U=Ha$. Para la segunda se exige $aef=Hb$, o sea $b=\pi_a(e)$ por [mezcla de Singer](mezcla-singer.md). Se excluyen todas las filas excepcionales de este último lema. Las dos proyecciones a b son finitas de grado dos y separables, con fibras simples sobre los tres puntos de frontera $P_i$.

Salvo el caso de característica tres con H neutro que se trata por separado, la primera curva es lisa de género uno y geométricamente íntegra salvo $O(1)$ filas. El caso reducible requeriría $Ha$ neutro por el argumento de [Singer](singer.md). Una singularidad interior requeriría $b=c$ y $Ha$ proporcional al cubo coordenada a coordenada de b, por el cálculo de las derivadas de [paridad de Singer](paridad-singer.md). Ahora $\sum b_i^3/H_i=0$ es una cúbica sobre L. Hay que comprobar cuándo la cúbica se anula idénticamente. En las demás características los términos cruzados tras sustituir $b_2=-b_0-b_1$ son no nulos. En característica tres los coeficientes de los cubos sólo se anulan simultáneamente si H es neutro. En este caso particular las curvas de la primera familia pueden tener una singularidad para toda a y se usa el argumento separado de abajo.

Para H no neutro o característica distinta de tres, la segunda cubierta, que es una recta, no puede coincidir con la primera sobre la base geométrica por diferencia de géneros. Para cada valor interior de b sólo hay un número acotado de filas de la segunda cubierta ramificadas allí, por [mezcla de Singer](mezcla-singer.md). Para la primera se tiene como condición necesaria de ramificación
$$
 \sum_i u_i^2-2\sum_{i<l} u_i u_l=0,\qquad u_i=H_i a_i/b_i.    \tag{6}
$$
En característica impar se trata de una forma no degenerada en tres variables, de determinante $-4$ antes del cambio diagonal. No se anula en una recta proyectiva completa. En característica dos es el cuadrado de una forma lineal, idénticamente cero en la recta de a sólo si $b=H$. Así, fuera del caso de característica dos con $H\in L$, los conjuntos de ramificación de las dos cubiertas de una fila son disjuntos de los de otra fila para todos salvo $O(q)$ pares de filas. Los compuestos de grado cuatro de dos filas de ese tipo tienen intersección trivial sobre la base geométrica. De otro modo habría una subcubierta cuadrática común, no ramificada sobre toda la recta, imposible por Riemann–Hurwitz.

**Característica tres con H neutro.** Sobre el cierre, escribir los puntos como $(t,1,-1-t)$ y H como $(1,1,1)$. La primera ecuación da $cd=a/b$ y $(1+c)(1+d)=(1+a)/(1+b)$ en esos parámetros afines. La segunda da $ef=b/a$ y $(1+e)(1+f)=(1+b)/(1+a)$. En la primera, la suma de las raíces c,d es $-(b^2+a)/(b(b+1))$. Su discriminante, tras multiplicar por $b^2(b+1)^2$, vale
$$
 (b^2+a)^2-4ab(b+1)^2 .
$$
En característica tres se factoriza como $(b-a)(b^3-a)$. La segunda cubierta tiene discriminante, salvo cuadrados, $(a-b)(a^3-b)$ por simetría. Excluyendo $a^9=a$ y los puntos de frontera, las clases cuadráticas de las dos cubiertas son independientes por los ceros impares privados $a^{1/3}$ y $a^3$. Los conjuntos de ramificación de dos filas son disjuntos salvo para $O(q)$ pares, pues los valores posibles son $a,a^{1/3},a^3$. Esto da el mismo grado 16 para el compuesto. Para el recuento se usan las normalizaciones y se omiten además las fibras singulares, en número acotado.

**Característica dos con H en L.** Escribir las coordenadas de L como $(t,1,t+1)$ y $H=(h,1,h+1)$, $h\ne0,1$. Las ecuaciones dan
$$
 cd=ha/b,\quad c+d=\frac{(b+h)(b+a)}{b(b+1)},\qquad
 ef=hb/a,\quad e+f=\frac{(a+h)(a+b)}{a(a+1)} .
$$
Descartar $a=h$. En característica dos la extensión cuadrática de raíces de suma S y producto P viene dada por $u^2+u=P/S^2$, dividiendo una raíz por S. Las clases de las dos extensiones son por tanto
$$
 R_a=\frac{hab(b+1)^2}{(b+h)^2(b+a)^2},\qquad
 T_a=\frac{hab(a+1)^2}{(a+h)^2(b+a)^2}
$$
módulo funciones $u^2+u$ sobre el cierre algebraico. La suma de clases está representada por
$$
 R_a+T_a=K_a b/(b+h)^2,\qquad K_a=ha(h+1)^2/(a+h)^2 .
$$
La función $T_a$ sólo puede ramificarse en $b=a$, y efectivamente se ramifica allí pues su cubierta de grado dos es una recta geométricamente íntegra. En $b=h$, reducir el polo doble de la suma añadiendo $u^2+u$ con $u=\sqrt{hK_a}/(b+h)$ da polo simple de coeficiente $K_a+\sqrt{hK_a}$. Este coeficiente no es nulo salvo para un número acotado de a y coincide con el de otra fila sólo en $O(q)$ pares de filas. En efecto su cuadrado $K_a^2+hK_a$ es racional no constante de grado acotado en a por el polo en h. En las demás parejas de filas, las dos clases $T_a,T_{a'}$ tienen cada una un punto de ramificación privado, y ninguna combinación no vacía de las dos sumas de clases tiene polo simple cancelado en h. Una función $u^2+u$ no puede tener polo simple. Esto prueba la independencia de las cuatro clases sobre $\mathbb F_2$. Para explicitar el paso al grado, el grupo de Galois del compuesto actúa por traslaciones de los cuatro generadores por bits. Si la imagen fuese un subespacio propio, una forma lineal no nula se anularía en ella y la correspondiente suma de generadores pertenecería al cuerpo base, contradicción.

**Género y fases en todos los casos de Singer.** El producto fibrado de las cuatro cubiertas se presenta en cinco rectas, una para la base b y una por raíz $c,e,c',e'$. Tiene ecuaciones de bidegrados $(2,2),(1,2),(2,2),(1,2)$ en la base y la respectiva raíz. Todas las cubiertas son finitas planas de grado dos, incluso antes de normalizar la curva singular en característica tres, pues ninguna fibra de la ecuación correspondiente es toda una recta y cada una tiene longitud dos. El producto es por ello plano finito y geométricamente íntegro por la independencia en la fibra genérica. La planitud excluye torsión y, por tanto, componentes o nilpotentes que desaparezcan al pasar a la fibra genérica. Es intersección completa y por adjunción su haz dualizante es la restricción del de grado cuatro en la base y cero en las otras rectas. Su grado es $4\cdot16=64$, luego el género aritmético es 33 y el de la normalización a lo sumo 33. En una sola fila se usan los dos primeros bidegrados y se tiene análogamente género acotado. El número de fibras a retirar por singularidades también queda acotado por el género aritmético.

Para $(j,k)\ne(0,0)$ se suma el carácter primitivo del toro de Singer en
$$
 (c/c')^j(e/e')^k .
$$
Sobre $b=P_i$ hay dos elecciones simples de c, los otros dos puntos de frontera $P_l,P_n$, y para e están $P_i$ y una preimagen interior, por [mezcla de Singer](mezcla-singer.md). Las proyecciones a las variables en la frontera son simples. Las elecciones son independientes en las cuatro cubiertas en esa fibra geométrica y el producto ya es liso allí. Si $j\ne0$ tomar $c=P_l,c'=P_n$ y ambas e interiores. La valuación de Kummer es, salvo el mismo factor unidad, $j(w_l-w_n)$ con $(w_0,w_1,w_2)=(-q,-1,q+1)$ en la notación de [paridad de Singer](paridad-singer.md), no nula módulo v para q grande. Si $j=0$, tomar $e=P_i$ y $e'$ interior, dando $k w_i$ no nulo. El número de puntos de frontera sobre la normalización es acotado por los grados de las proyecciones y el carácter es moderado. La misma cota de [sumas sobre curvas](acarreos.md) que en la prueba de paridad concluye (5). Esto termina la prueba de (2).

## Comprobación local y límite de la vía

El [ensayo racional](../../experiments/864/covarianza.py) recorre pares de perfiles en ángulos reflejados con masas múltiplos de un tercio en cada estado. Se permiten ausencia, una sola rama o ambas al mismo índice. Con dos alturas disponibles para ambas ramas, de 7056 pares se conservan 3312 por la condición local $\max(U,U')+2V\le1$. De éstos, 1686 tienen covarianza negativa y 38 incumplirían la desigualdad puntual final si se suprimiera la corrección de covarianza. Ninguno incumple la estimación con corrección. Se prueban también disponibilidades parciales. Se trata de perfiles algebraicos locales, sin exigir (4) entre ángulos independientes ni la realizabilidad por conjuntos de marcas.

Como obstáculo, en la ventana centrada de longitud dos se pueden tomar las dos ramas emparejadas, con $p=q=r$ de valores uno en $j=0$ y cero en $j=-1$ en todos los ángulos. Así $U=1$, $V=0$, $S=1$ y $\Gamma=-1/2$. El perfil satisface (4), pero superaría la constante buscada. Lo excluye la [condición de tres intensidades](ramas-mixtas.md), que sí cruza alturas con distintos acarreos. En la dirección contraria, el perfil emparejado con masas iguales a $1/2$ en las dos alturas obedece la condición de tres intensidades y queda excluido por (4). No se ha probado que imponer ambas condiciones conjuntamente baste.
