# Retornos afines con desplazamiento irracional y entropía de la cola

31 de diciembre UTC. [Frontera anterior](frontera.md), [extremos](extremos.md) y [espectros §5](espectros.md). La dificultad de extremos §5 era que los multiplicadores **crecían** en la cadena de colores. Aquí decrecen, con muchas elecciones en cada nivel. No se fuerza una sola cadena con todos los extremos bien coloreados.

## 1. Enunciado

Sea $f:\mathbb N\to[r]$ una coloración, prolongada arbitrariamente a los demás enteros. Sea μ un límite de la ley de $(f(n+t))_{t\in\mathbb Z}$ para n con pesos $1/n$ normalizados en $[1,N]$. En μ denotar por T el desplazamiento $(TX)_t=X_{t+1}$ y poner
$$
 p_c(X)=\Pr(X_0=c\mid\bigcap_{R\ge1}\sigma(X_t:t\le-R)).
$$
Las álgebras se completan. Suponemos

* μ totalmente ergódica, esto es, cada $T^b$ para b natural positivo es ergódica,
* cada $p_c$ está en el cierre en $L^2$ del span de las autofunciones de T.

Entonces para α real no racional de exponente de irracionalidad finito, $\eta>0$ y K,Q naturales positivos, hay algún k mayor que K, congruente a uno módulo $2Q$, y un entero b con $|b-(k-1)\alpha|<\eta$, tales que
$$
                  x,\ x\pm(k-1)/2,\ kx+b                 \tag{1}
$$
son monocromáticos en un conjunto de x de densidad logarítmica superior positiva, incluso a lo largo de la subsucesión elegida. Enunciado condicional sobre la ley, válido por ejemplo con cola trivial o espectro discreto totalmente ergódico. No exige que f venga de una función continua en un punto de una rotación.

## 2. Una media de imágenes casi uniforme

Tomamos $m\in[L,2L]$, $m\equiv1\bmod 2Q$, con
$\|(m-1)\alpha\|<a$ para $0<a<1/4$ fijo y $b_m$ el entero próximo a $(m-1)\alpha$. Su número es $\sim aL/Q$ por equidistribución. Para m uniforme entre ellos y la aplicación $x\mapsto mx+b_m$, la nueva densidad respecto a los pesos logarítmicos es, salvo error de variación total $o_N(1)$ para L fijo,
$$
                     W(y)=\mathbb E_m m1_{y=b_m\bmod m}.
$$
Basta cambiar variable, con coste sumable por el desplazamiento fijo y coste $O_m(1)$ antes de normalizar por cada extremo. Para la norma cuadrada en el límite se obtiene
$$
              \mathbb E_{m,n} g1_{g\mid b_m-b_n},\qquad g=\gcd(m,n).
$$
La diagonal cuesta $O(1)$ y **no** tiende a cero en esta banda. Se promediarán por ello varias bandas.

Para g fijo y fuera de la diagonal, la contribución tiende a la probabilidad límite de ese máximo común divisor. Para imponerlo basta primero comprobar los divisores primos de $m/g,n/g$ hasta un corte fijo, con error que tiende a cero al subir el corte, por la suma de $L^2/d^2$ sobre d grandes que dividen a ambos. En cada progresión fija de m, condicionado al corte de α, $b_m\bmod g$ tiende al uniforme por equidistribución módulo g. Lo mismo para n de manera independiente.

Fuera de la diagonal, si g contribuye, $d=|m-n|/g$ cumple $\|d\alpha\|\le 1/g$. Por hipótesis $\|d\alpha\|\ge c d^{-\nu}$ para algún $c>0,\nu\ge1$. Así hay $O_\alpha(L/g^{1+1/\nu})$ opciones para d, aplicando lo mismo con 2/g a las diferencias y al primer d. Hay $O(L/g)$ parejas por d, con lo cual la cola para $g>B$ cuesta $O_{\alpha,Q,a}(B^{-1/\nu})$. Por tanto las W tienen norma acotada y convergen **débilmente** a uno contra toda función periódica (media logarítmica límite). Esta última afirmación se sigue directamente, condicionando m en su clase módulo el período y usando la uniformidad de $b_m$.

Para precisar la media usada en lo sucesivo, en vez de una banda tomar M bandas con el mismo a, promediadas con peso $1/M$, una tras otra suficientemente lejanas. Las W anteriores son periódicas, de modo que los productos cruzados de W−1 en la norma cuadrada pueden hacerse menores que $1/M$. La norma cuadrada de la media menos uno es $O_{\alpha,Q,a}(1/M)$. Esto prueba la afirmación de transferencia para la mezcla de bandas con precisión arbitraria (no se requiere transferencia para una sola banda).

**Transferencia con frecuencias adicionales, sin pérdida.** Sean $\beta_l$ reales, en número finito. Se puede conservar la transferencia anterior imponiendo también $\|(m-1)\beta_l/2\|<\epsilon$ para cada l. En efecto completar $1,\alpha$ a una base racional $1,\alpha,\gamma_1,\ldots,\gamma_s$ del espacio generado añadiendo esas frecuencias. Tomar B múltiplo par de Q y del doble de los denominadores de todas las expresiones de $\beta_l$. Escribir $m=1+Bn$ e imponer que $n\alpha,n\gamma_i$ disten de enteros menos de una tolerancia fija suficientemente pequeña. Se cumplen todas las condiciones, incluida la de a, y $b_m=B\lfloor n\alpha\rceil$.

La proporción retenida en cada banda tiene límite positivo por equidistribución, aunque sin uniformidad en las tolerancias. La norma cuadrada sigue acotada en función de estos datos por mayoración con el caso sin restricciones adicionales. Para la convergencia débil contra clases módulo d, fijar n en una clase módulo d y poner $g=\gcd(m,d)$. Al promediar sobre x la clase de $mx+b_m$ recorre uniformemente los residuos congruentes a $b_m$ módulo g. Pero $n\alpha/g,n\gamma_i$ son conjuntamente equidistribuidos en el toro en esa progresión de n. Condicionado a los recortes, $\lfloor n\alpha\rceil$ recorre uniformemente los restos módulo g, y $B$ es coprimo a g pues $m=1+Bn$. De aquí la convergencia débil a uno y el mismo argumento de mezcla. Todas las bandas pueden empezar más allá de cualquier corte fijo.

## 3. Información de dos escalas

Sea una ley de X,Y con marginales μ invariante por $(T,T^P)$, P entero positivo. Sea I un conjunto de posiciones en Y con distancia entre distintas al menos D y con $\max I-\min I\le P-D$. Si
$$
 h_D=H(Y_0\mid Y_t,\ t\le-D),\qquad h_*=\mathbb E H(p),
$$
entonces $h_D\uparrow h_*$ por convergencia de martingalas inversas y
$$
               H(Y_I\mid X)\ \ge\ |I|h_D-\log r.            \tag{2}
$$
Usamos entropías en nats. Definir
$$
 \Delta_t=H(Y_t\mid Y_{<t})-H(Y_t\mid Y_{<t},X).
$$
Son no negativas, P-periódicas y su suma sobre un período es a lo sumo $\log r$. En efecto es la pérdida de tasa de entropía del proceso de bloques de P símbolos de Y al condicionar en todo X. Directamente, si se condiciona en k bloques anteriores y en las posiciones $[-k,k]$ de X, esta entropía condicional del bloque 0 mayora el límite con pasado y X completos. La regla de la cadena acota la entropía de n bloques por $(n+2k)\log r$ más n veces esa entropía condicional más el coste acotado de las fronteras para k fijo. Dividir por n y luego hacer crecer k da la afirmación, pues la tasa sin condicionar es la entropía dado el pasado de bloques.

Ordenar I, condicionar en cada t además en $Y_{\le t-D}$. El coste de X para el último símbolo, dado ese pasado, no supera el coste para la ventana $[t-D+1,t]$, que por la cadena es la suma de sus Δ. Las ventanas son disjuntas y su unión cabe en un período.

Para todo conjunto de posiciones J separado en X al menos D,
$$
              H(X_J,Y_I)\ge (|I|+|J|)h_D-\log r.            \tag{3}
$$
Basta la regla de la cadena para X, sin separación circular.

Para los usos en colores, tomar el límite conjunto de las configuraciones en $x,Px+b$ con x elegido logarítmicamente. Vale la invariancia y ambas marginales son μ. Para la segunda, promediar P desplazamientos recupera μ por el cálculo con pesos. Al ser μ ergódica para $T^P$ y cada sumando invariante bajo $T^P$, todos coinciden.

## 4. La cadena y el orden de elecciones

Fijar su longitud J. Sean $m_1,\ldots,m_J$ elegidos independientemente por §2 con las restricciones de frecuencias, $x_0=x$ logarítmico y $x_i=m_i x_{i-1}+b_{m_i}$. Para $i<j$ escribimos $R_{ij}=m_{i+1}\cdots m_j$. El objetivo es usar
$$
              C_i=f(x_i),\qquad
       E_{ij}=(f(x_i-(R_{ij}-1)/2), f(x_i+(R_{ij}-1)/2)).
$$
Pasar a límites logarítmicos conjuntos para cada cadena fija, y para las subcadenas necesarias. Todas las configuraciones X de colores centradas en $x_i$ tienen ley μ por ergodicidad total. Se pueden considerar sus p mediante funciones medibles. Las elecciones de parámetros son externas a esos límites.

Sea τ arbitrariamente pequeña. Elegir una función $u(X)$ de la cola con valores en **finitos** vectores de probabilidad estrictamente positivos y
$$
  \mathbb E[-\sum p_c(X)\log u_c(X)]<h_*+\tau .
$$
Se obtiene mezclando p con una pequeña masa uniforme y redondeando finamente. Se puede exigir $\mathbb E\|p-u\|_1<\tau$. Escribir $U_i=u(X_i)$ y $B_i=(C_i,U_i)$.

Tomar una lista finita de autofrecuencias $\beta_l$ y precisión de modo que al cumplirse
$\|d\beta_l\|<\xi_0$ para todas ellas se tenga
$$
                  \mathbb E[-\log u_{X_{\pm d}}(X)]
                    \le h_*+2\tau .                         \tag{4}
$$
En efecto al condicionar en la cola la ley del símbolo desplazado es $p(T^{\pm d} X)$ por invariancia de esa álgebra. Aproximar p en $L^2$ por autofunciones y usar que $\log u_c$ está acotado. Esto se impone para $d=(R_{ij}-1)/2$ con las elecciones siguientes.

Elegir las leyes de los multiplicadores **del último hacia el primero**. Con el soporte de los posteriores ya fijo, imponer en $m_i$ los márgenes de §2 tan pequeños que para todo producto posterior consecutivo R (incluido el vacío)
$$
   R|(m_i-1)\alpha-b_{m_i}|<\eta/J,\qquad
   R\|(m_i-1)\beta_l/2\|<\xi_0/J .
$$
Se puede además pedir $m_i>K$. Por suma telescópica se obtienen (4) y la aproximación estricta de (1) para cada salto $x_i\to x_j$. Para cada i, la proporción de multiplicadores retenida puede ser muy pequeña y depender de las elecciones posteriores. A continuación se precisa cómo evitar un coste circular.

## 5. Los pares anteriores al último vértice

Para cada j y cada $i<i'<j-1$ queremos que los cuatro símbolos de $E_{ij},E_{i'j}$, dados $B_0,\ldots,B_{j-1}$, se acerquen en promedio a la ley producto
$$
                             U_i^{\otimes 2}\otimes U_{i'}^{\otimes 2}.
                                                               \tag{5}
$$
También pedimos la versión de dos símbolos para cualquier $i<j-1$. La omisión del predecesor inmediato es deliberada.

Fijar todos los multiplicadores anteriores al j y considerar para cada m candidato del nivel j los desplazamientos
$$
    \pm (R_{i,j-1}m-1)/2,\qquad \pm (R_{i',j-1}m-1)/2
$$
respecto de los respectivos centros. Sean S todas las elecciones de m en una sola banda. En cada centro las $2|S|$ posiciones son distintas y tienen separación al menos D si todos los multiplicadores son suficientemente grandes frente a D. En el segundo centro la anchura más D no excede $P=R_{ii'}$ si todas las elecciones para el paso $i+1$ son suficientemente grandes respecto de **todos** los parámetros posteriores. Esto es posible porque la lista de bandas de un nivel es finita antes de pasar al anterior.

Promediar ahora los multiplicadores hasta el i, manteniendo fijos $m_{i+1},\ldots,m_{j-1}$. La ley de $x_i$ a efectos de cualquier test acotado en $[0,1]$ está a distancia a lo sumo $\rho$ en el límite de la de un x logarítmico. Basta exigir en cada paso de §2 una precisión $\rho/J$ y usar contracción de la variación total, pues cada nueva elección es independiente de las anteriores. Esto incluye los tests sobre la lista completa de símbolos de los dos centros en S. El segundo centro es una aplicación afín del primero de pendiente P fijada.

Luego por (3) la entropía de esa lista es al menos
$$
       4|S| h_D-\log r-\log 2-4\rho |S|\log r.
$$
En efecto dos leyes a distancia de variación total ρ admiten acoplamiento con error a lo sumo ρ, y basta codificar el bit de error y, en caso de error, la lista. Condicionar en todos los $B_l$ anteriores cuesta a lo sumo $J\log|\mathcal B|$, siendo $\mathcal B$ el alfabeto de B, no importa su dependencia con la lista. Cada símbolo tiene entropía cruzada frente al pronóstico de (5) a lo sumo $h_*+2\tau$ por (4), ya que para **cada** elección fija el centro tiene ley μ. Por subaditividad condicional, el promedio sobre S de las divergencias relativas condicionales frente a (5), promediadas también en los B, no excede
$$
 4(h_*-h_D+2\tau+\rho\log r)
       +(\log r+\log 2+J\log|\mathcal B|)/|S|.                 \tag{6}
$$
Para un solo centro basta la separación de las posiciones y la regla de la cadena. No condicionamos en los multiplicadores hasta el i. Los multiplicadores posteriores a i y anteriores a j que se mantuvieron fijos se pueden promediar de nuevo, por convexidad de divergencia dado el vector B. Lo mismo vale para la banda y el m uniforme en ella, pues B no depende de m. Así la ley bajo todas las elecciones satisface la estimación, con el peor tamaño de banda en el último término.

Primero τ y ρ se toman pequeñas, después D grande, luego se preparan las bandas en el orden de §4 con cada tamaño retenido suficientemente grande. Por Pinsker el error de variación total esperado frente a (5) y sus versiones individuales se hace menor que cualquier $\epsilon>0$ fijado antes, con J fijo. No hay división por la densidad de las bandas en (6).

## 6. Por qué bastan los pares

Llamar bueno a i si $U_i(C_i)\ge t$, para t positivo pequeño. La probabilidad de no serlo es a lo sumo $rt+\tau$, porque $C_i$ tiene ley condicional p respecto a la cola y $U_i$ es medible en ella. Para cada color c, dados los B anteriores al paso j, seleccionar los primeros M índices buenos de ese color con $i<j-1$ si existen. Contar entre ellos cuántos cumplen $E_{ij}=(c,c)$. La referencia independiente con probabilidades $U_i(c)^2$ tiene media $a\ge Mt^2$ y varianza a lo sumo M. Por tanto para la ley real, la probabilidad de tener la selección pero contar cero es a lo sumo
$$
                 \frac{1}{Mt^4}+\frac{4J^2\epsilon}{M^2t^4}.   \tag{7}
$$
Basta mayorar la indicadora de cero por el cuadrado de la desviación respecto a a dividido por $M^2t^4$. El coste integrado de los términos de primero y segundo orden se estima por §5, usando las indicadoras de selección, que sólo dependen de B.

Si ninguna pareja atestigua la conclusión, cada vez que aparece $C_j=c$ con una selección existente el recuento vale cero. Para cada c hay a lo sumo $M+1$ apariciones **buenas** sin selección, por la omisión de $j-1$. La esperanza del número de vértices buenos entre $0,\ldots,J$ satisface entonces
$$
 (J+1)(1-rt-\tau)\le r(M+1)+(J+1)r
                  \left(\frac1{Mt^4}+\frac{4J^2\epsilon}{M^2t^4}\right).
$$
Es imposible tomando sucesivamente $rt<1/8$, M con $r/(Mt^4)<1/8$, J con $r(M+1)/(J+1)<1/8$ y ε suficientemente pequeño, y $\tau<1/8$. Hay pues una cadena fija y dos índices con probabilidad límite positiva de $E_{ij}=(C_i,C_i)$ y $C_j=C_i$. La aplicación inicial $x\mapsto x_i$ tiene pendiente entera fija y es inyectiva. Un conjunto de densidad logarítmica positiva de x se transfiere a un conjunto de densidad logarítmica superior positiva de $x_i$, perdiendo a lo sumo el factor de pendiente, y el corte final cambia sólo en un factor constante. La identidad (1) se sigue de §4.

## 7. Consecuencia para listados crecientes

Tomar $s>0$, $c\in\mathbb R$, $\alpha=c/s$, y exigir (3) de [extremos](extremos.md) con B uniforme. Colorear los índices por las celdas de los dos errores acumulados de esa nota, de diámetros menores que $1/8$ módulo $4B+2$. Si esta coloración admite un límite logarítmico de §1, entonces para cualquier K,Q hay colisión de longitud $k>K$ congruente a uno módulo $2Q$, con densidad logarítmica superior positiva de comienzos.

En efecto para α racional o de Liouville la misma conclusión se sigue de la cota inferior natural sobre una unión finita de extremos §3. En los demás casos aplicar (1) con $s\eta<1/4$. Las excepciones de discrepancia para la longitud k y el objetivo tienen densidad logarítmica nula, por sumación parcial e inyectividad afín. Con $u=x-(k-1)/2$, $v=x+(k-1)/2$, $y=kx+b$, la parte lineal de la diferencia entre la suma de u a v y el término y es $s((k-1)\alpha-b)$. La otra parte dista menos de $1/4$ de un múltiplo de $4B+2$ y no supera $2B$ en módulo. La diferencia total es entera de módulo menor que uno.

El límite se exige sólo para la paleta, no para las configuraciones de todas las dilataciones. La separación en (3) y el supuesto sobre la cola siguen siendo restricciones. No se deduce la densidad cero para listas arbitrarias.

## 8. Quitar la ergodicidad total

Se puede prescindir de la primera hipótesis de §1. Basta mantener la hipótesis sobre p. En particular sirven también factores discretos finitos y profinitos, y hay que cuidar que las subprogresiones de los centros no sean individualmente uniformes.

Usamos tres precisiones sobre el mismo argumento.

1. Para cualquier imagen afín $y=P x+b$ de x logarítmico, la ley límite ν de su configuración es $T^P$-invariante y satisface $\nu\le P\mu$ porque la media de sus P trasladadas es μ. La densidad de ν respecto de μ es $T^P$-invariante. Por aproximación por cilindros en $L^1(\mu)$ y traslación hacia el pasado en múltiplos de P, dicha densidad es medible en la cola. En particular las funciones condicionales $p_c$ se mantienen y lo mismo sucede con la ley de $Y_t$ dado $Y_{\le t-D}$ para cualquier t. Al promediar ν en los multiplicadores de una subcadena según §2, la ley media es próxima en variación total a μ con error $\rho$: esto vale primero para cilindros y pasa a la σ-álgebra por aproximación. Vale con **cualquier** subcadena, pues la precisión por paso es $\rho/J$. En consecuencia el fallo de bondad en §6 cuesta ahora $rt+\tau+\rho$.

2. Se puede exigir que (4) valga con $2\tau$ de error para la ley media de $X_i$, aun cuando d dependa de los multiplicadores posteriores. En efecto $X_i$ sólo usa elecciones hasta i. Tomar $\rho\max_{u,c}|\log u_c|<\tau/2$ y comenzar las dos aproximaciones anteriores con errores menores que $\tau/2$ cada una. Para la entropía cruzada de cada término frente a su pronóstico en §5 se necesita la ley promediada sobre **todas** las elecciones anteriores al centro correspondiente. Por eso en este ajuste se promedia la cota inferior de entropía antes de restarla de la cota superior de entropía cruzada.

3. En (2) con marginal ν en Y se reemplaza $|I| h_D$ por
$$
    \sum_{t\in I}\int H\big(\Pr_\mu(Y_t=\cdot\mid Y_{\le t-D})\big)\,d\nu .
$$
La prueba por bloques sólo requiere la invariancia bajo $T^P$ en Y y usa la identidad de leyes condicionales del punto 1. Para aplicarla en §5, después de transferir hasta i seguimos con x logarítmico en el primer centro y por tanto con ley μ para X, y con ν en el segundo, por la imagen afín entre ambos. Las posiciones en I del segundo centro sólo dependen de los multiplicadores posteriores a $i'$ y de la banda. Por concavidad de entropía se puede promediar la cota inferior, fijados estos datos, sobre $m_{i+1},\ldots,m_{i'}$ y aplicar el punto 1 al tramo entre centros. Se recupera $|I| h_D$ con coste a lo sumo $|I|\rho\log r$. Las posiciones del primer centro pueden cambiar en este promedio, pues su cota $|S|2h_D$ es uniforme. Promediar también las demás elecciones hasta $j-1$ y condicionar al final en los B con el mismo coste finito. Los símbolos se ordenan en listas por m y signo, aunque sus desplazamientos efectivos cambien con la elección de la cadena.

Así basta en (6) un sumando adicional $2\rho\log r$. El argumento de §6 no cambia con este error arbitrariamente pequeño. En §7 queda sólo el requisito espectral sobre la cola de la paleta.

## 9. Bandas para irracionales arbitrarios

La misma prueba cubre incluso α de Liouville. Esto no mejora la conclusión para tales α, ya cubierta por [extremos §3](extremos.md) sin condición de cola. Sí permite aplicar §2 a cualquier irracional.

En vez de tomar bandas cualesquiera, usar $L=q^2$ con $\gcd(p,q)=1$, $|\alpha-p/q|<q^{-2}$ y $q\to\infty$. Sólo hay que recuperar la cota de norma en §2. Si $1\le d\le L/g$ y $\|d\alpha\|\le1/g$, entonces $\|dp/q\|\le2/g$. Para $g>2q$ esto exige que q divida a d y a la vez $d<q$, imposible. En el resto hay a lo sumo
$$
                 (q/g+1)(4q/g+1)\ll L/g^2
$$
opciones, separando en bloques de q enteros y contando restos. Es la misma cota de §2 con exponente uno. Como la convergencia débil se conserva a lo largo de la subsucesión, se pueden formar las mezclas requeridas.
