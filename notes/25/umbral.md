# Umbral en la familia de perfiles compartidos

30 de diciembre UTC. Usamos la notación de [perfiles](perfiles.md) y la definición de admisibilidad de [capacidad §1](capacidad.md). El parámetro $\beta=R+O(1)$ mide la suma de recíprocos de los primos con dos opciones.

## 1. Enunciado

Para cada constante $\delta>0$ y con probabilidad tendiente a uno en las listas aleatorias de una época, se cumplen simultáneamente las dos propiedades siguientes.

* Con a lo sumo $\exp((2\log 2+\delta)R)$ clases admisibles por módulo se puede excluir proporción logarítmica $1-o(1)$ hasta X, usando sólo los módulos e intervalos de [perfiles §4](perfiles.md) y pagando una masa periódica $o(1)$.
* Con a lo sumo $\exp((2\log 2-\delta)R)$ clases admisibles por módulo se excluye sólo proporción logarítmica $o(1)$ hasta X, incluso si se usan todos los módulos hasta X y todos los cocientes. No se restringe la masa periódica.

En ambos casos se permite ver todas las listas antes de elegir clases. Se obtiene el mismo resultado con las dos convenciones de activación en q. Aquí y en lo sucesivo basta tomar $0<\delta<1/4$.

## 2. Estructura de un entero que alcanza el umbral l

Para una lista de un perfil y un entero n, poner $B=|S\cap P'|$ y $A=|S\setminus P'|$, de modo que $K=A+B$. Para n fijo al elegir las listas, A y B son independientes de medias $\lambda-\beta$ y $2\beta$. Fijar $\eta=\delta/10$. Para cada n, con probabilidad $1-o(1)$, **todo** perfil con $K\ge l$ tiene
$$
                      (2-\eta)R\le B\le(2+\eta)R.                    \tag{1}
$$
En efecto, Stirling y la cota superior exponencial de perfiles §3 dan
$$
                 l=m+(\sqrt{2}+o(1))\sqrt{LR}.
$$
Para comprobarlo se prueban en ese razonamiento los dos coeficientes constantes $\sqrt{2}\pm\varepsilon$ con $\varepsilon$ positivo arbitrariamente pequeño y se resta $D=o(\sqrt{LR})$.

Tomar $s=\sqrt{2R/L}$. Para $t$ fijo y real, por el producto de las funciones generadoras,
$$
 \mathbb E\exp\{s(K-l)+t(B-2R)\}
 \le \exp\{m(e^s-1)-sl + 2\beta e^s(e^t-1)-2Rt\}
 =\exp\{[-1+2(e^t-1-t)+o(1)]R\}.
$$
Para la desviación positiva en (1) elegir t positivo tan pequeño que $2(e^t-1-t)<\eta t/2$. Para la negativa elegir t negativo con $2(e^t-1-t)<\eta|t|/2$. La cota tras Markov es $o(e^{-R})$ por perfil. Esto permite la unión sobre H perfiles. Por esperanza de la masa y Markov, con probabilidad tendiente a uno, salvo masa armónica $o(\log X)$, (1) vale para todos los perfiles pertinentes, el máximo alcanza l y ninguno alcanza $u+1$. Para las dos últimas afirmaciones usamos perfiles §3.

## 3. Cota constructiva

Asignar sólo esos enteros, por el procedimiento de perfiles §4. En el cociente de objetivos por módulo, al conservar los factores de fallo de los primos de $P'\setminus S$ aparece
$$
  \prod_{p\in P'\setminus S}\frac{1-2/p}{1-1/p}
                 =\exp(-\beta+o(1)).
$$
En efecto, $\sum_{p\in S}1/p=o(1)$ y la suma de cuadrados de los recíprocos es $o(1)$. El número de clases por módulo se acota así por
$$
             H\left\lceil (2+o(1)) 2^{(2+\eta)R}e^{-\beta}
                          \right\rceil
           \le \exp((2\log2+\delta)R).
$$
Las cuentas de peso logarítmico y periódico de perfiles §§4–5 permanecen válidas.

## 4. Cota inversa

Un entero fuera de las excepciones de §2, eliminado por una clase admisible de módulo q, tiene al menos l éxitos en los divisores de q del perfil testigo y como máximo $2D=o(R)$ éxitos externos a q en ese mismo perfil. Por tanto q tiene al menos
$$
       a=l-(2+\eta)R\quad\text{divisores primos en }P\setminus P',
  \qquad b=(2-2\eta)R\quad\text{en }P'.
$$
Llamemos E a los módulos con esos mínimos. Como en capacidad §2, usando ahora pesos exponenciales con parámetros s y $\log 2$ para las dos cuentas,
$$
 \sum_{q\in E,\ q\le X}\frac{1}{q}
 \le(1+\log X)\exp\{(\lambda-\beta)(e^s-1)-sa+
                                      \beta-b\log 2\}
 \le (1+\log X)\exp\{[-2\log 2+2\eta\log2+o(1)]R\}.              \tag{2}
$$
La primera desigualdad usa sólo coeficientes no negativos en los productos de indicadores de divisibilidad. La segunda usa $a=\lambda-\beta+(\sqrt2+o(1))\sqrt{LR}$.

Utilizamos ahora $T_*=\exp(e^{\delta R/3})$. Para $t\le2T_*$ en $n=a_q+qt$, por clase el coste armónico es a lo sumo $(1+\log(2T_*))/q$. La suma normalizada tiende a cero al aplicar (2) y el presupuesto de clases. Para la cola diádica más allá de ese tramo se mantiene íntegro el cálculo probabilístico uniforme de [capacidad §3](capacidad.md), ya que $e^{\delta R/3}/L\to\infty$. Por clase, sumando las escalas y normalizando, el coste es $O(e^{-L-R/2}/q)$. Con (2) la conclusión vuelve a ser $o(1)$. Las excepciones de §2 tienen ya coste despreciable. Esto termina la prueba.

## 5. Precio de usar más de dos residuos en las pruebas locales

La misma cuenta admite cualquier tamaño de lista local acotado por una constante J. Para $2\le j\le J$, tomar grupos disjuntos $P_j\subset P$ con
$$
          \sum_{p\in P_j}1/p=c_jR+O(1),
$$
usando grupos vacíos si $c_j=0$. Fijar $c_j\ge0$ con $b_0=\sum(j-1)c_j>0$. Fuera de estos grupos usar una opción y dentro, j. En esta extensión
$$
         m=\lambda+b_0 R+O(1),\qquad
         D=\left\lfloor \min(1,b_0)\frac{R}{10\log L}\right\rfloor .
$$
El número $2\log 2$ en §1 se reemplaza por
$$
                      1+\sum_{j\ge2} c_j(j\log j-j+1).             \tag{3}
$$

En efecto, en §2 se obtiene simultáneamente $(jc_j+O(\eta))R$ éxitos de cada grupo al reemplazar la contribución $2(e^t-1-t)$ por $jc_j(e^t-1-t)$ en el momento mixto, con $\eta$ tan pequeño como se necesite según J y $\delta$. El cociente de §3 es ahora
$$
    (2+o(1))\exp\left(-b_0R+
                      \sum_{j\ge2}(jc_j+O(\eta))R\log j+O(1)\right).
$$
Los truncamientos de Bonferroni siguen siendo válidos con $J+1$ en lugar de 3 en la cuenta de redondeo. La cota de pago por las clases en el período y en las progresiones largas tiene $b_0 R/2$ en lugar de $R/2$ junto a L en el exponente negativo. Para la segunda se reemplaza también $7R/10$ por $7b_0 R/10$ en el umbral usado en el momento exponencial, y cada prueba en un primo grande sigue siendo una muestra sin reposición. En §4 se usa $\log j$ por grupo y el parámetro s para el resto. Cada grupo aporta al exponente de (2) la cantidad $[-c_j(j\log j-j+1)+O(\eta\log j)]R$ y el resto aporta $(-1+o(1))R$. Se concluye (3) con las dos mismas cotas de §1.

A aumento de media fijo $b_0 R+O(1)$, las listas dobles son las de menor coste asintótico en (3). El cociente $(j\log j-j+1)/(j-1)$ es estrictamente creciente para $j>1$ pues su derivada tiene numerador $j-1-\log j$. La evaluación incluye sólo el coste exponencial en R para $c_j$ fijos.
