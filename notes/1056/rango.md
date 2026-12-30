# Cuántas coincidencias explican la reflexión y la multiplicación

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Consideramos una limitación de las pruebas por identidades universales. Aquí no se acota la multiplicidad real de residuos factoriales.

## 1. Modelo

Sean d parámetros reales libres y etiquetas
$$
               x=(a,b)\in\mathbb Q^d\times\mathbb Q/\mathbb Z.
$$
Para un primo p y parámetros $t\in[0,1)^d$ se puede estudiar la clase de
$$
                  \lfloor p\{a\cdot t+b\}\rfloor!\pmod p.
$$
Esto incluye los índices de fracciones fijas del período y, al sustituir $t_i=n_i/p$, los de combinaciones afines de índices variables. Desplazar un índice una cantidad acotada sólo cambia el resultado por un producto o cociente explícito de factores. Se estudia la posibilidad de comparar productos de estas etiquetas sin tener que calcular las partes factoriales.

Escribir los exponentes aditivamente. Se forman combinaciones lineales de símbolos $[x]$, sobre los racionales. Conceder las siguientes relaciones
$$
 [0]=0,\qquad [-x]=-[x],\qquad
              \sum_{my=x}[y]=[x]\quad(m\ge1).                    \tag{1}
$$
En la última suma hay m términos, $y=(a/m,(b+j)/m)$ con $0\le j<m$. Además se permiten r relaciones lineales arbitrarias. Pueden incluir por ejemplo una condición que se imponga eligiendo el primo como divisor de un factorial desplazado. Para este ensayo de rango ignoramos todos los factores explícitos adicionales. En particular pasar de un símbolo a una potencia racional relaja la eliminación de exponentes enteros.

La correspondencia con los factoriales viene de Wilson y de la fórmula siguiente. Para $0\le u<1$, $N=\lfloor pu\rfloor$ y $p\nmid m$,
$$
  \prod_{j=0}^{m-1}
    \frac{\lfloor p(u+j)/m\rfloor!}{\lfloor pj/m\rfloor!}
                   \equiv m^{-N}N!\pmod p .
$$
En el cociente de la posición j cada factor l da $1\le ml-pj\le N$. Cada uno de esos N enteros aparece una sola vez por la congruencia que determina j. Los denominadores se aparean por reflexión salvo cero y el posible punto medio, cuyo cuadrado es explícito. Para la reflexión de una fracción que se haga entera tras multiplicar por p puede aparecer un factor adicional de una unidad de desplazamiento. Por tanto (1) describe la parte formal tras omitir factores explícitos. El modelo pregunta sólo por las consecuencias lineales de (1) y de las r filas adicionales.

**Resultado.** Si para n etiquetas distintas se puede hacer coincidir sus símbolos por estas reglas, entonces
$$
              n\ll (r+1)\log\log(10+r).                          \tag{2}
$$
La constante es absoluta, incluso para d variable. El orden es óptimo para las reglas formales. Esto no excluye otras maneras de forzar coincidencias, resolver congruencias particulares o hacer que distintos factores explícitos se compensen aritméticamente.

## 2. Una prueba de rango

Basta trabajar con cualquier prueba finita, incluyendo todas las etiquetas auxiliares. Elegir un entero D común para que $v=Da$ sea entero y $b\in\frac1D\mathbb Z/\mathbb Z$ para todas. Tomar $\theta$ uniforme en el toro de dimensión d y z uniforme entre las unidades módulo D, independientemente. Al símbolo se le asocia el vector real del espacio $L^2$ de esa medida de probabilidad
$$
             f_x=B(v\cdot\theta+zb),\qquad
 B(t)=\begin{cases}\{t\}-1/2&t\notin\mathbb Z,\\0&t\in\mathbb Z.\end{cases}
$$
Estos vectores anulan (1) por imparidad y por la identidad de distribución del primer Bernoulli. En los m hijos del mismo x los argumentos recorren los m puntos de la fibra, pues al incluir todos los hijos D es múltiplo de m y z es unidad. Así los vectores de las n etiquetas están generados por los r vectores de las filas adicionales y uno de los propios $f_x$. Probaremos que para un conjunto arbitrario de n etiquetas distintas
$$
                    \dim\langle f_x\rangle\gg(n-2)/\log\log(10+n).   \tag{3}
$$

Sea $e_x=\exp(2\pi i(v\cdot\theta+zb))$ y sea P la proyección ortogonal sobre el espacio generado por los $f_x$ en el espacio complejo. Salvo las a lo sumo dos etiquetas con $v=0$ y $2b=0$, se tiene $\|Pe_x\|\ge1/(4\pi)$. En efecto
$$
 -B(t)\sin(2\pi t)\ge \sin^2(2\pi t)/(2\pi).
$$
La media del seno al cuadrado vale $1/2$ si $v\ne0$. Si $v=0$, con h el orden de $2b$, vale $(1-\mu(h)/\varphi(h))/2\ge1/4$ para $h>1$ por la suma de Ramanujan sobre unidades. Usar $\|f_x\|\le1/2$.

Sea $G_{xy}=\langle e_x,e_y\rangle$. Por Cauchy–Schwarz de Hilbert–Schmidt aplicado a P y a la suma de los proyectores sobre cada $e_x$,
$$
 \left(\frac{n-2}{16\pi^2}\right)^2
   \le \left(\sum_x\|Pe_x\|^2\right)^2
   \le \operatorname{rank}(P)\sum_{x,y}|G_{xy}|^2                \tag{4}
$$
para $n\ge2$. Queda demostrar que la última suma es $O(n\log\log(10+n))$ uniformemente en D.

## 3. La matriz de cuadrados

Entre vectores con distinta v la entrada es cero. Para la parte b se factoriza por los primos l que dividen D. Si la componente primaria de la diferencia tiene orden superior a l, el factor es cero. Si es nula, el factor es uno. Para orden exactamente l el factor es $1/(l-1)^2$ por Ramanujan. Es decir, localmente se tiene una suma directa de bloques de tamaño l con diagonal uno y entradas restantes $1/(l-1)^2$. Todos son semidefinidos positivos, incluso para dos.

Poner $\epsilon=1/\log(10+n)$, $q=2/(1+\epsilon)$. Para vectores no negativos w en un bloque, el producto cuadrático local satisface
$$
 w^t K_l w\le C_l\|w\|_q^2,\qquad
 C_l=\begin{cases}
 1+1/(l-1)&l\le 16/\epsilon,\\
 1+32/(\epsilon l^3)&l>16/\epsilon.
 \end{cases}                                                      \tag{5}
$$
En el primer rango basta la suma por fila. En el segundo normalizar $\sum w_i^2=1$, escribir $H=\max w_i$ y $s=1-H^2$. Entonces
$$
 \|w\|_q^2\ge H^{-2\epsilon}\ge 1+\epsilon s,\qquad
 w^tK_lw\le1+\frac{2\sqrt{ls}+ls}{(l-1)^2}
              \le1+\epsilon s+\frac{32}{\epsilon l^3}.
$$
La primera usa $\sum w_i^q\ge H^{q-2}$ y la segunda separa la entrada máxima antes de aplicar Cauchy. Al final $ls/(l-1)^2\le\epsilon s/2$ y $8\sqrt{s}/l^{3/2}\le \epsilon s/2+32/(\epsilon l^3)$.

La cota se transmite a sumas directas sin coste por $q\le2$ y a productos tensoriales multiplicando constantes. En efecto, en un producto $K\otimes K'$ separar por el primer índice y llamar $w_i$ a los vectores restantes. Por positividad semidefinida y la estimación para $K'$ se tiene $w_i^t K'w_j\le C'\|w_i\|_q\|w_j\|_q$. Sumar con las entradas no negativas de K y usar su cota sobre el vector de normas.

Aplicar al indicador de las n etiquetas. La suma en (4) queda acotada por
$$
 n^{1+\epsilon}\prod_{l\mid D} C_l \ll n\log(16/\epsilon)
                         \ll n\log\log(10+n),
$$
por Mertens y la cola convergente $\epsilon^{-1}\sum_{l>16/\epsilon} l^{-3}=O(1)$. Esto da (3), y (2) por inversión (primero $n=O((r+1)^2)$ y luego reinserción).

## 4. Ajuste del orden de magnitud formal

Tomar d cero y las D etiquetas de $\frac1D\mathbb Z/\mathbb Z$ con D producto de los primos hasta y. En cada componente primaria marcar uno de los valores no nulos. Bastan las $\varphi(D)$ etiquetas sin valores marcados para generar todas por (1). En efecto si x tiene un valor marcado en la componente l, despejar su símbolo de $\sum_{lu=lx}[u]=[lx]$. El término $[lx]$ usa estrictamente menos componentes no nulas. Los demás hijos tienen idénticas las otras componentes que x y en l o bien cero o bien un valor no marcado. Se concluye por inducción lexicográfica sobre el número de componentes no nulas y el de marcadas.

Al imponer como filas adicionales la anulación de todos esos generadores se han identificado las D etiquetas. Por Mertens y el teorema de los números primos $D\asymp\varphi(D)\log\log D$. Esto acredita el orden de (2) en el modelo. Imponer la anulación de un símbolo no equivale a poder encontrar un primo en que se cumpla la condición aritmética correspondiente.
