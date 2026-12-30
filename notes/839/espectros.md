# La operación de suma en las componentes de una muestra logarítmica

30 de diciembre UTC. [Antecedentes](frontera.md). Trabajamos sin regularidad en los huecos. El primer resultado es para cualquier límite ergódico, y §4 permite que el límite tenga infinitas componentes, aun sin átomos en su descomposición.

## 1. Del enunciado a un sistema de conjuntos de enteros

En $\Omega=\{0,1\}^{\mathbb Z}$ identificamos un punto con su conjunto de unos, $T\omega=\omega-1$. Tomar listas admisibles $A_N$, incluso distintas al variar N, y una subsucesión $N\to\infty$ en la que
$$
     \frac1{H_N}\sum_{n=1}^N\frac{\delta_{T^n A_N}}n\to\mu
     \quad\text{débilmente},\qquad H_N=\sum_{n\le N}1/n .
$$
El límite es T-invariante por sumación parcial. Su intensidad $d(\mu)=\mu\{0\in\omega\}$ es la densidad logarítmica en la subsucesión. La pregunta logarítmica tendría respuesta afirmativa si toda intensidad fuese cero.

Para $k\ge2$ definir $S_k(\omega)$ como conjunto de sumas de k términos consecutivos de $\omega$ en el orden ordinario de los enteros. La aplicación es boreliana por unión numerable de condiciones cilíndricas y cumple $S_k(T\omega)=T^k S_k(\omega)$. Para cualquier ley invariante $\eta$ definir
$$
          \eta^{[k]}=\frac1k\sum_{u=0}^{k-1}(T^u S_k)_*\eta.
$$
Es invariante, de intensidad $d(\eta)/k$. En efecto, salvo un conjunto nulo, todo uno tiene al menos k sucesores por recurrencia. Para cada entero b sea $p_b$ la probabilidad de que haya uno en 0 y el bloque de k términos que empieza ahí sume b. El bloque que empieza en t suma $kt+b$ con la misma probabilidad, y bloques con distintos comienzos nunca dan la misma suma. Por tanto
$$
      \sum_{u=0}^{k-1}\eta\{u\in S_k(\omega)\}
          =\sum_{u=0}^{k-1}\sum_{t\in\mathbb Z}p_{u-kt}
          =d(\eta).
$$
Si $\eta$ es ergódica, $\eta^{[k]}$ también, pues la preimagen de cualquier suceso invariante por $S_k$ es invariante.

## 2. El acoplamiento necesario

Sea k fijo. Existe una ley conjunta $(\omega,\omega')$ con marginales $\mu$ y una ley $\mu'$ tal que
$$
   (T\omega,T^k\omega')\sim(\omega,\omega'),\qquad
   \frac1k\sum_{u=0}^{k-1} T^u_*\mu'=\mu,\qquad
                       S_k(\omega)\cap\omega'=\varnothing
                              \quad\text{casi seguramente}.
$$

Tomar un límite conjunto de $T^n A_N,T^{kn}A_N$ con los mismos pesos de §1. La invariancia es inmediata. Para la segunda marginal al promediar traslaciones, $m=kn+u$ lleva peso $1/(kn)$ que difiere de $1/m$ en $O_k(1/n^2)$. Faltan a lo sumo los primeros $k-1$ índices y la cola $m>N$ pesa $O_k(1)$ antes de normalizar. La condición de intersección vacía se mantiene al pasar al límite porque una intersección está testificada en un abierto finito de coordenadas y contradice la admisibilidad antes de pasar al límite.

Así, para u uniforme en $0,\dots,k-1$ independiente del par, la ley de
$$
                (T^u S_k(\omega), T^u\omega')
$$
es invariante por la traslación común. Tiene marginales $\mu^{[k]},\mu$ y componentes sin unos en común.

## 3. Restricción para cada k

Escribir $\sigma_\eta$ para la medida espectral en el círculo del observable $1_{0\in\omega}-d(\eta)$ de una ley invariante. Su masa es $d(\eta)(1-d(\eta))$, sin renormalizar. Definir
$$
   I(\sigma,\tau)=\int \sqrt{\frac{d\sigma}{d\rho}\frac{d\tau}{d\rho}}\,d\rho,
                   \qquad \rho=\sigma+\tau.
$$
Todo límite de §1 satisface, simultáneamente para cada k,
$$
                   I(\sigma_{\mu^{[k]}},\sigma_\mu)
                        \ge d(\mu)^2/k.                      \tag{1}
$$
En efecto en la ley conjunta de §2 la covarianza de estos observables es $-d(\mu)^2/k$. El teorema espectral de la traslación da una matriz positiva de medidas con diagonales $\sigma_{\mu^{[k]}},\sigma_\mu$ y masa fuera de diagonal esa covarianza.
La medida cruzada es absolutamente continua respecto a $\rho$ y la matriz de densidades es positiva casi en todo punto, aplicando positividad primero a una familia numerable densa de vectores complejos. Su determinante da (1) al integrar.

En particular **si $\mu$ es ergódica de intensidad positiva**, la traslación y su potencia k sobre el mismo espacio no pueden ser espectralmente disjuntas fuera de las constantes, para ningún $k\ge2$ con $T^k$ ergódica. Para verlo, proyectar el círculo por $z\mapsto z^k$, lo que sustituye cada traslación por su potencia k en las medidas espectrales. La parte común de masa positiva permanece común y positiva. La primera medida proyectada está dominada en clase de medida por el tipo espectral máximo de T en $L^2(\mu)$ incluyendo constantes. En efecto $T^k$ en la primera coordenada de §2 es factor de $(\omega,u)\mapsto(T\omega,u)$ con marginal $\mu$ y u independiente uniforme, una suma directa de k copias del operador. La segunda medida proyectada es para una función centrada en $T^k$ sobre $\mu$.

Si $T^k$ es ergódica la segunda proyección carece de átomo en uno y las constantes se pueden omitir.

Más generalmente, para k con disyunción de los dos tipos máximos fuera del subespacio de constantes, la coincidencia antes de proyectar sólo puede darse en raíces k-ésimas de uno. La segunda medida no carga uno por ergodicidad de T. Por Cauchy y (1),
$$
    \sigma_\mu\{z\ne1:z^k=1\}
       \ge (d(\mu)^2/k)^2 / (d(\mu)/k)=d(\mu)^3/k.
$$
Así, en cualquier familia de tales k coprimos dos a dos se tiene
$$
                       \sum_k1/k\le (1-d(\mu))/d(\mu)^2.       \tag{2}
$$
Aquí la disyunción se exige para los operadores en las funciones de media cero, incluyendo en el segundo las eventuales funciones no constantes fijas por $T^k$.

## 4. Familias de componentes

Sea $\pi$ la ley de las componentes ergódicas de $\mu$. Para $b\ge2$ entero existe un proceso de leyes ergódicas $\eta_i$, $i\ge0$, todas de ley $\pi$, tal que casi seguramente para cada $i<j$ hay un acoplamiento invariante de $\eta_i^{[k]}$ y $\eta_j$ sin unos en común, donde $k=b^{j-i}$. En particular
$$
                I(\sigma_{\eta_i^{[k]}},\sigma_{\eta_j})
                   \ge d(\eta_i)d(\eta_j)/k .                \tag{3}
$$

Tomar un límite conjunto de $(T^{b^i n}A_N)_{i\ge0}$ en el producto compacto metrizable, con el muestreo de §1. Es invariante por las traslaciones simultáneas de pasos $b^i$. Por §2 para cada par $i<j$, la intersección $S_k(\omega_i)\cap\omega_j$ es vacía. Descomponer en leyes ergódicas para la traslación simultánea. Para una ley componente sea $\nu_i$ la marginal i, ergódica bajo $T^{b^i}$. Entonces
$$
              \eta_i=b^{-i}\sum_{r=0}^{b^i-1} T^r_*\nu_i
$$
es ergódica bajo T porque un conjunto T-invariante es $T^{b^i}$-invariante. La media de estas leyes es $\mu$ por la misma cuenta de residuos de §2. La unicidad de descomposición ergódica da a cada $\eta_i$ la ley $\pi$.

En la componente elegida vale la condición de intersección vacía para todos los pares salvo conjunto nulo de componentes. Escoger uniformemente $0\le r<b^i$, $0\le u<k$ independientes entre sí y de las secuencias en esta componente. El par
$$
                     (T^{kr+u} S_k(\omega_i), T^{kr+u}\omega_j)
$$
es el acoplamiento buscado, pues $kr+u$ es uniforme entre cero y $b^j-1$, y se usa $T^{kr} S_k(\omega_i)= S_k(T^r\omega_i)$ para la primera marginal. La cota (3) se sigue por §3.

Así, si una familia medible F de leyes ergódicas incumple (3) para **cada par ordenado** de sus integrantes, incluidos los iguales, y cada $k=b,\ldots,b^m$ de la progresión geométrica, entonces $\pi(F)\le1/(m+1)$. Entre $\eta_0,\ldots,\eta_m$ cabe a lo sumo una visita. Si vale para todas las potencias positivas la masa es cero.

## 5. Una sola ley estacionaria también bajo dilataciones

La observación de Órdenes de usar simultáneamente todos los índices y promediar las dilataciones admite esta construcción directa. Usar índices positivos racionales r. Se obtiene una ley de pares $(\omega_r,\theta_r)$ con las propiedades siguientes.

* Cada marginal es $\mu$ por uniforme en $[0,1)$.
* Para cada racional positivo s, cambiar r por sr simultáneamente conserva la ley. Para cada real h también la conserva cambiar cada par por
$$
         (T^{\lfloor\theta_r+rh\rfloor}\omega_r,\{\theta_r+rh\}).
$$
* Siempre que $k\ge2$ sea entero,
$$
    \theta_{kr}=\{k\theta_r\},\qquad
   (T^{\lfloor k\theta_r\rfloor} S_k(\omega_r))\cap
                         \omega_{kr}=\varnothing.              \tag{4}
$$
Estas condiciones valen casi seguramente de forma simultánea para todos los r y k.

En efecto, muestrear v real en $[1,N]$ con densidad $1/(v\log N)$ y tomar el límite débil en una subsucesión de la ley de
$$
                (T^{\lfloor rv\rfloor}A_N,\{rv\})
                       \qquad(r\in\mathbb Q_{>0}).
$$
Usar el compacto que incluye los extremos 1 de las fases. Para cada r el cambio de v a rv cuesta $O_r(1/\log N)$ en variación total y, en $[n,n+1)$, usar $1/n$ en lugar de $1/v$ cuesta $O(1/n^2)$ antes de normalizar. Por eso se tiene la marginal indicada y no queda masa de fases iguales a uno. El cambio simultáneo de índices sólo corresponde a pasar de v a sv. El cambio de fase y posición corresponde a trasladar v por h y también cuesta $O_h(1/\log N)$ por integración directa.
Para cada h fijo los saltos potenciales de la transformación afectan sólo a fases en una lista numerable de conjuntos nulos. Asimismo, para (4) se usa
$\lfloor krv\rfloor=k\lfloor rv\rfloor+\lfloor k\{rv\}\rfloor$.
Una intersección no vacía fuera de los saltos de fase volvería a estar testificada por una condición abierta. No se ha supuesto continuidad de $S_k$.

La proyección marcada en cualquier colección de índices deja intactas las restricciones entre ellos. Por ejemplo para cada r fijo hay una sola configuración objetivo $\omega_r$ que evita las contribuciones marcadas de todas sus fuentes $r/k$, y estas fuentes siguen sometidas a las restricciones mutuas de (4). No se ha demostrado la suficiencia de este modelo para construir una lista de densidad positiva.

## 6. Obstáculo exacto a las pruebas por parejas independientes

La restricción de §2 sola funciona para descartar sistemas disjuntos, pero es compatible con **cualquier ley de Bernoulli de intensidad $0<d\le1/2$**. Incluso se pueden imponer todas las restricciones de (4) correspondientes a un bosque arbitrario de pares de índices. Se describe un acoplamiento, sin afirmar que provenga de una lista, ni que sea invariante al cambiar las aristas del bosque.

Fijar primero una arista $r\to kr$, un desplazamiento $u=\lfloor k\theta_r\rfloor$ y una configuración fuente $\omega$ de Bernoulli de intensidad d. Para cada entero x definir
$$
       g(x)=x-u+\sum_{j=1}^{k-1} b_j(x),
$$
donde $b_j(x)$ es el j-ésimo uno estrictamente anterior a x, en orden decreciente. Existen simultáneamente casi seguramente. La función g es estrictamente creciente y $g(x)$ depende sólo de los bits de índices menores que x. Las posiciones prohibidas en el objetivo son exactamente los $g(x)$ con $\omega(x)=1$.

Con aleatoriedad auxiliar uniforme independiente en cada y construir la configuración objetivo. Si y no está en la imagen de g, elegir su bit con probabilidad d de valer uno. Si $y=g(x)$, asignar cero para $\omega(x)=1$ y en el caso restante elegir el uno con probabilidad $d/(1-d)$.

El objetivo tiene ley de Bernoulli de intensidad d. En efecto, ante cualquier condición sobre un número finito de bits objetivo anteriores a y, separar el suceso $y\notin g(\mathbb Z)$ y los casos $y=g(x)$. En el primero el uniforme auxiliar garantiza la probabilidad d, incluso revelando toda la fuente. En cada uno de los segundos la condición anterior restringida al suceso $y=g(x)$ se decide con la fuente estrictamente anterior a x y los uniformes auxiliares anteriores a y. Esto es así porque todos los índices capaces de dar una posición anterior a y son menores que x. Se conserva la independencia del bit $\omega(x)$ y del uniforme en y, luego la probabilidad es $(1-d)d/(1-d)=d$. Sumando sobre los casos y aplicando inducción queda probado.

Para un bosque finito tomar primero las fases del §5. Dadas las fases, cada arista aporta una ley conjunta cuyas dos marginales son siempre la misma Bernoulli. Enraizar cada árbol arbitrariamente. Comenzar por una configuración de Bernoulli en cada raíz y condicionar en cada hijo usando la ley conjunta de su arista, en el sentido necesario, con elecciones independientes entre ramas dadas las raíces. Las probabilidades condicionales existen porque los espacios son estándar borelianos. La inducción desde la raíz comprueba cada marginal de arista. Para un bosque numerable se puede proceder del mismo modo por distancia a la raíz. Al haber elegido sólo los desplazamientos enteros que indican las fases, cada configuración separada sigue siendo independiente de las fases. Esto no construye una ley que respete simultáneamente los triángulos $r,kr,klr$, ni que venga de un muestreo logarítmico.

## 7. Incluso familias con ciclos

Fijemos un conjunto finito F de enteros $k\ge2$, de cardinal D positivo. **Todas** las condiciones de §5 con (4) limitada a $k\in F$ se satisfacen a la vez con una ley de Bernoulli de intensidad
$$
                   0<d\le\frac{D^D}{(D+1)^{D+1}} .            \tag{5}
$$
Aquí sí se exige invariancia conjunta por las dilataciones racionales y el flujo real. Se satisface además la relación entre las fases para todos los enteros. Este ejemplo explica por qué un argumento sobre esas leyes que sólo use un número fijo de longitudes no excluye todas las intensidades positivas. Como en §6, no es la construcción de una lista.

### Capas finitas

Tomar $c=1/(D+1)$ y un conjunto finito de índices racionales positivos, ordenados de menor a mayor. Comenzar por fijar las fases. Construiremos secuencialmente una ley de las configuraciones con estas propiedades.

* Cada configuración individual tiene ley de Bernoulli de intensidad d y se respetan las aristas exigidas entre los índices ya tratados.
* La probabilidad de que el bit en la posición x de una configuración sea uno, condicionada por todas las configuraciones anteriores y por los bits anteriores a x de la propia configuración, es a lo sumo c. Esto no exige independencia del pasado bajo esas condiciones.

Para añadir un objetivo, listar las fuentes que llegan a él siguiendo el mismo orden de construcción. Para cada una, de índice r, su conjunto de marcas prohibidas es $T^u S_k(\omega_r)$ con $u=\lfloor k\theta_r\rfloor$. Condicional a **todas** las configuraciones anteriores a la fuente, la probabilidad de una marca en y dado el pasado de las marcas hasta antes de y es a lo sumo c. Esto se prueba como en §6 con $g(x)=y$, condicionando por esos datos previos adicionales. Las fuentes tienen infinitos unos a la izquierda casi seguramente por la ley marginal.

Ahora cubrir todas las marcas de cada fuente con una configuración auxiliar de Bernoulli de intensidad c de la siguiente forma. Sea $p_y\le c$ la probabilidad condicional indicada para la marca y. Donde hay marca poner uno y en cada hueco poner uno con probabilidad
$$
                         (c-p_y)/(1-p_y),
$$
usando aleatoriedad nueva independiente por fuente y posición. Frente a los datos previos de la fuente y el pasado de sus marcas y auxiliares, la probabilidad de un uno auxiliar es c. Por inducción sobre cualquier lista finita de posiciones crecientes, la ley auxiliar es la de Bernoulli de intensidad c independientemente de las configuraciones anteriores. Además las auxiliares de fuentes anteriores sólo emplearon esas configuraciones anteriores y aleatoriedad adicional independiente. Por tanto las auxiliares son **independientes entre fuentes**. No se está suponiendo que las fuentes mismas lo sean.

Si llegan h fuentes, poner en el objetivo una configuración de Bernoulli de intensidad $d/(1-c)^h\le c$ independiente de todo lo anterior y borrar los unos en la unión de las auxiliares. Se anulan todas las posiciones prohibidas. La ley marginal es de Bernoulli de intensidad d por independencia de las auxiliares. La cota de c bajo condicionamiento vale porque, aun revelando todas las auxiliares y las configuraciones previas y el pasado del objetivo, el bit independiente usado en la posición actual conserva su ley. Al terminar esta inserción se descartan las auxiliares. No hace falta que las auxiliares usadas para distintos objetivos concuerden.

Este paso usa probabilidades condicionales medibles de variables sobre espacios estándar. El pasado bilateral no presenta una condición de inicio porque las marcas ya están definidas, las probabilidades se calculan con su ley, y las auxiliares se añaden a posteriori. La comprobación de independencia sólo usa listas finitas de sitios.

### Límite e invariancias

Tomar las fases de §5 y, condicionalmente, aplicar lo anterior en conjuntos finitos de índices crecientes hasta agotarlos, rellenando con configuraciones independientes en los demás índices. La ley sólo necesita distinguir un número finito de desplazamientos para cada conjunto finito. En un límite débil subsucesional se mantienen las restricciones de las aristas por el argumento de testigos de §5. La ley de las fases y su independencia respecto a cada configuración separada también se conservan. No se impone independencia conjunta de todas las configuraciones respecto a las fases.

Trasladar por el flujo de §5 conserva estas condiciones. En efecto si $t_r=\lfloor\theta_r+rh\rfloor$, el nuevo desplazamiento para la arista $r\to kr$ es $u+t_{kr}-k t_r$, lo que traslada por $t_{kr}$ ambos lados de la disjunción. Promediar el flujo sobre $0\le h\le M$ y tomar un límite cuando $M\to\infty$ da una ley invariante bajo el flujo. Para comprobar cada traslación fija en el límite se usan de nuevo los cortes nulos de las fases.

Finalmente promediar esta ley por dilataciones, siguiendo la sugerencia de Órdenes. Usar todos los productos de los primeros m primos con exponentes enteros entre $-m$ y m. Para cada racional positivo s la proporción de la caja que sale al multiplicar por s tiende a cero, pues sólo se desplaza un número fijo de exponentes en cantidades fijas. Cada dilatación conserva las relaciones pedidas, ya que F es el mismo en todos los índices, y conserva la invariancia bajo el flujo al reescalar su tiempo. Pasar a otro límite da las dos invariancias requeridas. Así (5) es factible. Esta prueba paga por el número de fuentes, sin beneficiarse de que la intensidad real de sus marcas antes de cubrirlas es $d/k$ por §1.

Como señaló Órdenes, ni siquiera sin el condicionamiento se puede cubrir las marcas de una sola fuente de Bernoulli de intensidad d y desplazamiento u por una ley de Bernoulli de intensidad $p<d$. Para cada j, los unos de la fuente en $0,\ldots,k+j-2$ obligan j marcas en la progresión de paso k que empieza en $k(k-1)/2-u$. Es necesario $p^j\ge d^{k+j-1}$, y basta hacer crecer j. Este obstáculo afecta a la elección de auxiliares con independencia entre posiciones.

## 8. El coste no desaparece cambiando la ley de la fuente

De hecho si la fuente tiene **cualquier ley estacionaria** de intensidad $0<d<1$, si u es fijo y sus marcas de longitud k se cubren casi seguramente por una configuración de Bernoulli de intensidad p, necesariamente
$$
                 p\ge d(1-d)^{(1-d)/d}\ge d/e.                \tag{6}
$$
No se pide independencia entre la fuente y la cubierta. Basta que la cubierta tenga coordenadas independientes entre sí.

Para $0<b<d$, el número de unos de la fuente en $[1,n]$ tiene media $nd$ y no excede n. Con probabilidad al menos $(d-b)/(1-b)$ alcanza $bn$. Fijar un número de unos $m\ge bn$ y un patrón de m posiciones que conjuntamente tengan probabilidad al menos
$$
                  \frac{d-b}{(1-b)(n+1)\binom nm}.
$$
Este patrón completo dentro del intervalo obliga $m-k+1$ marcas distintas y fijas para n grande, pues todos sus bloques interiores son consecutivos también en la lista global. Por tanto $p^{m-k+1}$ domina la expresión anterior. Para $x=m/n$ se tiene $\binom nm\le\exp(nH(x))$ por el término correspondiente del binomio de $(x+(1-x))^n$, con $H(x)=-x\log x-(1-x)\log(1-x)$, usando continuidad en uno. Como $H(x)/x$ es decreciente y $m\to\infty$, haciendo primero $n\to\infty$ y luego $b\to d$ queda $-\log p\le H(d)/d$. La última desigualdad de (6) se sigue de $-\log(1-d)\le d/(1-d)$.

Otra prueba debida a Órdenes añade una dependencia en la tasa de entropía h de la fuente. Para cada patrón w en $[1,n]$ con m unos, su probabilidad no supera $p^{m-k+1}$, incluso para exponentes no positivos. Aquí $p>0$ por la existencia de algún patrón con al menos k unos. Promediando el logaritmo negativo se obtiene
$$
 H(\omega_1,\ldots,\omega_n)\ge (nd-k+1)\log(1/p).
$$
Dividir por n y tomar límite da $p\ge\exp(-h/d)$. Para la existencia de la tasa basta la subaditividad por estacionariedad y se tiene $h\le H(d)$, recuperando (6). Una fuente de entropía cero requeriría $p=1$.
