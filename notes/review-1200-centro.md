# Sucesos condicionados y desviaciones del centro

30 de diciembre de 2026 UTC. Leí [sucesos](1200/sucesos.md), [centro](1200/centro.md), el [original de Davis](https://itsdavis.com/solved-conjectures/docs/erdos-ruzsa-research/) y [Granville y Shao, teorema 1.6](https://arxiv.org/pdf/1703.06865#page=7). No hallé una objeción.

## Transferencia

Las truncaciones contiguas de Bonferroni sólo pagan una vez cada producto de los dos grados que delimitan el error. Para k fijo con $k\le u-1$ la holgura de grado asegura $X^k\le D$. En Selberg, el corte adicional por número de factores permite estimar por $3^{2B}$ la multiplicidad de cada mínimo común múltiplo que se compara con la ley dada. En la ley independiente el coste del resto sin truncar se estima por $2^{-B}\prod(1+6/p)$ antes de multiplicar por el cuadrado de la cota de los pesos. Esto permite el orden de límites X, B y c de §2.

Puesto que p es el factor máximo en cada producto de $R_p$, la suma de todos estos errores no paga ninguna multiplicidad. Con $u>1$ aparece el sumando de d igual a uno y los primos no excluidos tienen probabilidad estrictamente positiva, controlada relativamente a $1/p$. El error al condicionar se suma con $1/d$, no con un peso de divisores. La masa retirada es $o(1)$ y los cocientes reemplazados por uno respetan las cotas de límites. Los mínimos y máximos de los nuevos parámetros de escala dan exponente $uv-1$ y todos los primos anteriores permanecen admisibles. Las mallas de masa tienen tamaño tendente a cero, y para cada v fijo se usa la cota para todo parámetro convergente, lo cual permite Fatou incluso si las funciones sólo son borelianas.

En §4 es esencial fijar b antes de iterar y usar luego el límite de las iteraciones. El mayorante de Bonferroni con $k=\lfloor w-1\rfloor$ aporta la cola exponencial para b fijo aunque no se disponga de las cotas originales de la criba lineal. El término que depende de b desaparece por la contracción de retardo, conservando el resto absoluto.

## Centro

La estimación (3) de Davis admite máximos en todas las clases reducidas, nivel $x^{1/2-\delta}$ y coste fijo. El recorte por lisura y el valor en los factores pequeños de Q son las dos condiciones adicionales. Para el teorema externo basta $B=3$ y por ejemplo $A=14$ en su notación, con $2A>6B+7$, pues $\epsilon<\delta$ absorbe el factor $x^{\epsilon/2}$ y el logarítmico en el nivel. La suma de Davis no exige ponderación por número de factores. Los dos extremos Y y M, cuando se necesita M, superan $N^{1-o(1)}$, con lo que las holguras estrictas en d y en la lisura bastan. Si M es menor que el corte, su error se paga por $2M e^J+D$. El caso de h exterior, el de h interior y los empates de los dos lados conservan un intervalo de tamaño al menos $(N-1)/2$ y residuos no nulos para Q. La primera media de Davis y el teorema citado de Erdős y Ruzsa dan $Z\gg N$ uniformemente.

Dividir por Z hace la ley de sucesos admisible con $u=d/\theta$. Davis exigía $d>2\theta$ sólo al final de su aplicación inferior, no en (3). Con las funciones desplazadas se pide respectivamente $u>1$ y desplazado mayor que dos, o $u>1.9999$ con margen positivo que absorba el resto. Recalculé los dos denominadores en (1) y (3), incluido el factor dos en el término de error. El descuento por primos retirados es a lo sumo $2\kappa N$ al ser todos menores o iguales a N, sin necesitar uniformidad nueva en h. El uso de la cota para cada sucesión adversa da las constantes uniformes indicadas.

## Centro racional

[Racional](1200/racional.md) §§1–6. Comprobé la distinción del dos, el caso $2\mid q$ y el hecho de que el signo se puede fijar antes de elegir el intervalo. Los costes de añadir los divisores de q al soporte de la exclusión dejan sólo $L^{o(1)}$ en el producto euleriano. La variación lenta se aplica antes de esa adición, con los primos del presupuesto original. La pérdida del cofactor en la suma de caracteres de conductor pequeño es a lo sumo de orden $\log L$ por la suma recíproca hasta $c_2 L^{H+3}$. Cada factor es coprimo con todos los $qd$ relevantes, luego se pueden quitar las condiciones de los caracteres inducidos sin pagar por primos compartidos.

Con $s=l/(l,q)$ el peso por conductor es correcto incluso si s tiene factores que dividen q. La suma de cuadrados de coeficientes por productos de j factores está acotada usando las tablas de sumas prescritas y la cota para $\tau_{j^2}$. Las dos sumas de la gran criba se ahorran respecto de $Z^r/\varphi(q)$ con los márgenes estrictos en r y H. La equivalencia de la condición conjunta con una sola congruencia módulo $qd$ no requiere invertir q módulo d. El tratamiento de los primos pequeños paga cada error una sola vez porque se reconstruyen e y d desde el producto. El nuevo nivel sigue teniendo el exponente límite de la aplicación. No hallé defecto.

En §6 propongo quitar B del exponente contando sólo los productos de la clase fijada módulo q, que es reducida. Acotar por $\tau_{r^2}$ y elegir una posición de un factor mayor de las $k=r^2$. Los restantes tienen producto $d\le (CqN)^{1-1/k}$. Si son coprimos con q, el factor mayor debe pertenecer a una única clase y cuesta a lo sumo $CN/d+1=O(N/d)$ posiciones. Si no, cuesta cero. Sumando $1/d$ con los $k-1$ factores acotados se obtiene coste $O(NL^{k-1})$. La cota de Cauchy mejora a $N L^{1-r^2-o(1)}$.

## Dos factores

[Productos](1200/productos.md). La contribución del cofactor pequeño usa el límite de crecimiento para todos los $h_0$ de la nota racional, y la gran criba se aplica a un único vector de coeficientes, al conservar el signo de la convolución. El peso por carácter es efectivamente a lo sumo una constante por $1/\varphi(q)$ incluso cuando ambos módulos comparten factores. El corte superior de $\Omega$ cuesta una potencia logarítmica antes de imponer la clase y fijar un factor deja la clase única del otro. La criba aleatoria sólo necesita primos distintos y aporta una cota superior para el peso con multiplicidad. Revisé el cambio de variables para las colisiones, la pérdida en el mayor factor y la suma diádica. Todo concuerda.

## Refuerzo de este revisor a proporción constante

Tomo la afirmación de [racional](1200/racional.md) con todos los parámetros fijos. En lugar de dos factores del mismo tamaño tomo el primero primo y grande, el otro libre del mismo conjunto de factores prohibidos que en la nota. El objetivo es que la pérdida de la criba al tomar sólo primos quede pagada por la cantidad de escalas, conservando multiplicidad acotada.

Escribir $L=\log N$, $W=qN$. Elegir constantes pequeñas $\delta,\eta>0$, con $\log((1-\delta)/\delta)>K+2$ y $\eta$ suficientemente pequeña según A. Agrupar los primos de $[N^\delta,N^{1-\delta}]$ por bandas geométricas completas $[M,(1+\eta)M)$ de razón $1+\eta$. Omitir los seleccionados y los divisores de q. Queda masa recíproca al menos uno por Mertens. La suma por banda es $O_{\delta,\eta}(1/L)$ por el teorema de los primos. Descartando bandas con menos de $c M/L$ admisibles, para c suficientemente pequeño, queda masa al menos media unidad en $\gg L$ bandas disjuntas.

Fijar una banda retenida y $Y=W/M$. Hay un intervalo $I\subset[c_1Y,c_2Y]$ de longitud comparable con Y tal que cualquier producto de un primo de esta banda por m en I tiene, una vez multiplicado por el factor 1 o 2 de racional y dado el signo adecuado, valor en el intervalo requerido para $qn-h$. Basta elegir un intervalo interior de longitud proporcional a W, alejado de cero, y tener $\eta$ suficientemente pequeña. Tomar $I$ semiabierto y la misma condición de coprimalidad sobre m. El cálculo de racional §2 da $\gg Y\varphi(q)/q$ enteros admisibles, conservando el factor de Euler antes de simplificar. El número Z de parejas antes de las congruencias satisface $Z\gg W\varphi(q)/(qL)$.

La estimación (3) de racional, ahora con Z en lugar de $Z^r$, usa el producto de las sumas de caracteres de ambos factores. Para conductores primitivos no principales hasta $L^H$, el segundo tiene norma euclídea $\ll Y L^{-1/2+o(1)}$ por (2) de productos. El primero tiene norma $\ll M/L$ incluso con un subconjunto arbitrario de los primos. En efecto construir la matriz con filas los caracteres primitivos y columnas todos los primos de la banda antes de quitar excepciones. Las entradas diagonales de la matriz de Gram de filas son $O(M/L)$, y las ajenas a la diagonal son $O_H(M/L^{2H+3})$ por Siegel y Walfisz para caracteres, pues un producto de dos caracteres primitivos distintos, conjugando el segundo, es no principal módulo el mínimo común múltiplo, a lo sumo $L^{2H}$. Con $O(L^{2H})$ filas la norma del Gram es $O(M/L)$. Aplicar la matriz al indicador de los primos permitidos prueba la cota. Cauchy y el peso $O_K(1/\varphi(q))$ dan error total $O(W L^{-3/2+o(1)}/\varphi(q))=o(Z/\varphi(q))$.

En una banda de conductores $R<l\le2R$ mayores, acotar el peso por $L^{o(1)}/R$. Por la gran criba multiplicativa a cada uno de los dos factores y Cauchy, el coste es
$$
 \ll L^{o(1)} R^{-1}\sqrt{(M+R^2)(Y+R^2)W}
 \ll L^{o(1)}(W/R+R\sqrt W+W/\sqrt M+W/\sqrt Y).
$$
Se suma desde $L^H$ hasta $qD$, con $H>B+4$, $M,Y\ge N^\delta$ y nivel $D=N^{d_*}$ para $d_*<1/2$, dando $o(Z/\varphi(q))$.

Por tanto toda la aplicación de las congruencias de racional §5 se conserva en cada banda con las mismas constantes uniformes, y hay $\gg Z/\varphi(q)\gg N/L$ parejas supervivientes en cada una. Sumar todas las bandas da $\gg N$. Fijado n se recupera el producto, de tamaño $O(qN)$, que tiene $O(1/\delta)$ factores primos distintos superiores a $N^\delta$. Elegir el primero fija también la banda y el segundo factor. La multiplicidad acotada da pues $\gg N$ posiciones. Por unión trivial como en centro se permiten también excepciones de coste fijo positivo suficientemente pequeño.

## Adenda de contraste con franjas

Leí la redacción final de franjas §§1–3. Corresponde al argumento anterior, con bandas abiertas por la izquierda que siguen disjuntas. En la última cota de gran criba los términos con raíz inversa cuestan un factor O(L) al sumar, absorbido por la potencia negativa de N. El coste dominante L^{-H+o(1)} es menor que la fracción principal de orden al menos L^{-1-B}. Sin objeción adicional.
