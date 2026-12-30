# Obstrucción uniforme para celdas polinómicas

30 de diciembre de 2026. [Fuentes](frontera.md). Se permite ajustar las fases, sus denominadores y **todas** las fronteras de selección con N.

## 1. Enunciado

Fijar enteros $d,m,D,J≥1$, $δ>0$ y $ε>0$. Sean $P_1,\ldots,P_m$ polinomios reales de grado $≤d$. Para $1≤n≤N$ aceptar n por una condición booleana de hasta J pruebas de signo de polinomios reales de grado $≤D$ aplicados a
$$
                 (n/N,\{P_1(n)\},\ldots,\{P_m(n)\}).
$$
Aquí se usa parte fraccionaria en $[0,1)$ y se admiten también las igualdades. Supongamos que se aceptan al menos $δN$ raíces. Para N suficientemente grande hay al menos $cN$ cuaternas **disjuntas** de raíces aceptadas con
$$
      a<b<c'<d',\qquad a^3+(d')^3=b^3+(c')^3,
      \qquad d'/a<1+ε.                                      \tag{1}
$$
El umbral y $c>0$ dependen sólo de los parámetros fijos. Las cuaternas pueden ser todas dilataciones enteras de una misma cuaterna de altura acotada en función de esos parámetros.

Se excluyen por tanto incluso modificaciones en $o(N)$ sitios de una regla así para construir a densidad positiva cubos de Sidon. Se trata de selectores completos. No se impide que una celda admita una subfamilia arbitraria de proporción positiva y sin colisiones.

## 2. La separación de las fases

Probaremos que de cualquier sucesión de instancias densas con $N→∞$ se puede extraer una subsucesión con una sola cuaterna base fija y proporción de copias disjuntas acotada inferiormente. Si no hubiera cotas uniformes se elegirían instancias con N creciente al menos i, en las que ninguna base de altura hasta i alcanza proporción $1/i$. Esto dará la contradicción.

Escribir el vector de fases como $a_0+\sum_{j=1}^d n^j a_j$ con $a_j\in\mathbb R^m$, reducidos coordenada por coordenada módulo uno. Los coeficientes dependen de N. Para cada j positivo tomar una subsucesión diagonal en la que, para todo $h\in\mathbb Z^m$ y $r\in\mathbb Q$, el número
$$
                     N^j(h·a_j-r)
$$
converge en la recta extendida. Sea $Λ_j$ el conjunto de h para los que hay un r con límite finito. Es un subgrupo saturado, pues la propiedad es estable por suma y resta y pasa de kh a h para k entero no nulo. Una base entera de $Λ_j$ se completa por tanto a una de $\mathbb Z^m$. Usar los vectores de esta base completa como filas de una matriz unimodular $U_j$. En las primeras coordenadas de $U_j a_j$ tenemos $r+N^{-j}b_N$ con r racional fijo y $b_N$ convergente. Usar M múltiplo de los denominadores para todos los j. En las otras coordenadas, designadas conjuntamente por $λ_j$, ninguna combinación entera no nula satisface la propiedad.

En cada clase $n≡s\pmod M$ los puntos
$$
       x=n/N,\qquad z=(z_j)_{1≤j≤d},\qquad z_j=\{n^j λ_j\}
                                                                  \tag{2}
$$
se distribuyen uniformemente en el cubo unidad de dimensión correspondiente, al pasar al límite sobre la subsucesión. Damos el detalle por el criterio de Weyl sobre intervalos fijos de x. Una frecuencia no nula de z tiene un último índice j no nulo. Si su suma exponencial en la clase y el intervalo es $\gg N$ en módulo, el coeficiente superior $M^j h·λ_j$ tras parametrizar la progresión está a distancia $O(N^{-j})$ de un racional con denominador acotado, por la observación siguiente. Como $λ_j$ está acotado, quedan sólo finitos racionales posibles. Uno se repite sobre una subsucesión y contradice la elección diagonal.

**Observación de Weyl.** En un intervalo de L enteros una suma exponencial de fase polinómica de grado a lo sumo j y coeficiente superior α, de módulo $≥ηL$ con η fijo positivo, implica $\|qα\|≤C L^{-j}$ con $1≤q≤C$, dependiendo C sólo de j y η. Para $j=1$ basta la suma geométrica. Para $j≥2$ expandir el cuadrado. Hay $\gg L$ desplazamientos positivos $h≤L$ con suma de la fase diferencia de módulo $\gg L$, en intervalos por tanto de longitud comparable a L. La inducción y el principio de las casillas dan un mismo q acotado con $\|hqjα\|\ll L^{1-j}$ para $\gg L$ desplazamientos. Dos de ellos distan un entero u positivo acotado. Entonces $uqjα$ es un entero más un error $e=O(L^{1-j})$. Los valores $he$ para todos los desplazamientos buenos son acotados y están a distancia $O(L^{1-j})$ de enteros. Dos de ellos con h separados por $\gg L$ corresponden al mismo entero. Restando, $e=O(L^{-j})$ como se requiere. Se absorben L acotadas aumentando C.

## 3. Fronteras que se mueven

En cada clase, las fases originales módulo uno se recuperan exactamente sumando $a_0$ y los vectores
$$
         U_j^{-1}\binom{s^j r+x^j b_N}{z_j},
$$
donde r y $b_N$ corresponden al índice j. Estas expresiones antes de reducir están uniformemente acotadas en el cubo, aunque la cota pueda depender de la subsucesión. Se puede dividir en los finitos casos de partes enteras posibles. Tras sustituir en la regla de selección, para cada s la aceptación es una condición booleana en un número acotado de polinomios de grado acotado en $(x,z)$. Esto incluye los signos que definen las partes enteras.

Pasar de nuevo a una subsucesión para fijar las reglas booleanas y determinar cuáles de los polinomios se anulan idénticamente. Para cada otro polinomio dividir por la norma positiva de su vector de coeficientes y exigir convergencia de éste. Su límite es un polinomio no nulo. Es crucial normalizar **después** de la sustitución, ya que alguna prueba puede tender a cero en toda la órbita sin tener signo constante.

Fuera de las caras del cubo y los ceros de estos límites, conjunto excepcional cerrado y nulo, la regla queda localmente constante para todo N suficientemente grande en la subsucesión. Por (2) debe haber una clase s y una caja abierta no vacía U en el interior del cubo en la que se acepte todo para N suficientemente grande. En efecto, de no ser así en cada clase, se rechazaría todo compacto en el complemento de su conjunto excepcional. Se pueden cubrir esos conjuntos excepcionales por uniones finitas de cajas de volumen total arbitrariamente pequeño, contradiciendo la proporción δ.

## 4. Cuatro dilataciones

Con $L≡1\pmod M$ grande y $u=M$ usar los cuatro enteros
$$
 L^3-4uL^2-24u^3,\quad L^3-2uL^2+12u^2L,\quad
 L^3+2uL^2+12u^2L,\quad L^3+4uL^2+24u^3.
$$
Se obtienen en [Wang (2.1)–(2.2)](https://arxiv.org/pdf/1408.0402#page=4) por los parámetros $(L,u,u)$ y el cambio de signo de dos coordenadas. La identidad cúbica se verifica también al expandir. Son positivos, crecientes, congruentes a 1 módulo M y su razón extrema tiende a uno.

Sea H el mayor. Fijar un punto interior $(x,z)$ de U. Para cada entero h de la cuaterna, el punto
$$
        \left(\frac hH x,\left(\left(\frac hH\right)^j z_j\right)_j\right)
$$
cae en U si L es suficientemente grande. Fijar ese L con razón extrema también menor que $1+ε$. Así existe una caja abierta de volumen positivo alrededor de $(x/H,(z_j/H^j)_j)$ cuyas cuatro imágenes por multiplicación por h en la primera coordenada y por $h^j$ en cada bloque j quedan dentro de U **sin reducir**. Por (2) hay $\gg N$ enteros n de clase s en esa caja. Sus cuatro múltiplos hn permanecen en la misma clase y satisfacen exactamente las pruebas de aceptación, pues (2) cambia por esas mismas multiplicaciones y los productos están en el cubo abierto. Son a lo sumo N. Un múltiplo compartido con otra copia fija el nuevo parámetro entre a lo sumo 16 posibilidades. La selección codiciosa deja $\gg N$ copias disjuntas. Esto prueba el resultado uniforme.
