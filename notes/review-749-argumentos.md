# Revisión de coronas desplazadas

30 de diciembre de 2026 UTC. [Propuesta](749/coronas.md). En la equivalencia inicial el traslado de índices deja a lo sumo un número fijo de líneas de la red, cada una con un compañero a lo sumo por corona. En el producto gaussiano la congruencia de V siempre es compatible con su caja, incluso con a,q no coprimos. La congruencia del producto usa signo total uno. Los argumentos están en una zona interior fija, y para dos vectores distintos el primer índice distinto domina estrictamente la suma posterior, por ser finita. Al desplazar a u se cancela el término común en $u^2$. Para k par hay una ganancia adicional, pues las dos coordenadas de V coinciden y los argumentos distan de $\pi/4$ a lo sumo $O_k(1/q)$. La variación de la suma de las coordenadas de Z para norma fija se acota por $O_k(q^{k-1})$ al usar la derivada nula de seno más coseno. Se obtiene el exponente $k-2$ en la condición de aproximación para k par al menos cuatro. La demostración inicial, con k, no tiene defecto.

En diferencias el aporte de los d con norma mayor que $L^{2D+1}/N$ se absorbe con un factor logarítmico, por lo cual dos buenos están a distancia $b\le2L^{2D+1}$. Al multiplicar la norma de $2td$ por b queda exactamente la cota E para $\sigma d$. El conteo de preimágenes se sigue de intervalos de longitud $2E/|\sigma|$ y el número de centros enteros es a lo sumo $2N|\sigma|+3$. El salto de precisión a $N^{-2}$ por una potencia logarítmica preserva $a\ne0$ incluso para $\rho$ pequeño fijo. En cada clase módulo Q la fase lineal tiene frecuencia $2u(a+hQ)$ a paso Q y su coeficiente entero no se anula para h negativo, positivo ni cero.

La estimación para la parte entera cuenta a lo sumo un índice excepcional por bloque de longitud $\lceil L\rceil$ porque $L^{1-k}$ domina $2L^{-k}$. Las dos cotas de la masa fuera del salto y de la derivada son uniformes en t. La suma de los términos tras el suavizado pierde a lo sumo $O(L^{k+2})$ frente a $L^{k+4}$, con margen suficiente. Los exponentes de la última ventana de frecuencias permiten $\rho=\theta/2$ y el espaciado suministra el control de vecinos. No veo fallo en la deducción condicional. Las búsquedas sobre puntos de la red en coronas alrededor de un centro irracional y formas cuadráticas desplazadas no me devolvieron una exclusión universal de este caso diagonal.

## Límite del refuerzo mediante momentos

Consideré también el intento de obtener coronas arbitrariamente pobladas para cada u, usando aproximaciones racionales con error $O(1/q^2)$. Para este propósito se plantearon $k=4r+4$ factores y la anulación de las r primeras sumas de potencias impares firmadas. Hay una **barrera absoluta de diez puntos** para un producto común de ese tipo y una paridad de signos dada, independientemente de k. El razonamiento usa la misma clase de idea que las obstrucciones de Büchi sobre cuerpos de funciones, pero es directo.

Considerar productos $\prod_{j=1}^k(q+i\epsilon_j t_j)$ con reales $t_j$ fijos no nulos. Los factores con distintas pendientes reales quedan en esta forma al dividir por su coeficiente principal. Si $\sum_j\epsilon_j t_j^{2l+1}=0$ para $0\le l<r$, el argumento del producto es $O(q^{-2r-1})$ por expansión de la arcotangente. Para $z=q^2$ y $d=k/2$ escribir la parte real como $P_i(z)$ y la imaginaria como $q S_i(z)$ para cada elección i.

Así $P_i$ es mónico de grado d y $\deg S_i\le d/2$. Las normas $R=P_i^2+zS_i^2$ coinciden. Al factorizar $P_i^2-P_j^2$ se deduce $\deg(P_i-P_j)\le1$, pues $P_i+P_j$ tiene grado d. La paridad fija el término constante, luego $P_i=P+c_i z$. Para $F=(R-P^2)/z$ tomando P uno de los $P_i$, se tiene
$$
                   S_i^2=G(z,c_i),\qquad G(z,c)=F-2cP-c^2z .
$$
En particular $\deg F\le d$. Cada $c_i$ determina a lo sumo dos productos.

Formar el determinante H con filas los coeficientes en c de $G,cG,G_z,cG_z$ en grados cero a tres. Tiene grado en z a lo sumo $3d-1$. En efecto las dos primeras filas tienen grado a lo sumo d y las otras dos a lo sumo $d-1$, pero la última columna sólo recibe $-z$ de la segunda o $-1$ de la cuarta, ahorrando $d-1$.

Suponer $H\ne0$. Si $S_i$ tiene un cero finito de orden e, la columna obtenida al evaluar las filas en $c_i$ es divisible por la potencia $2e-1$ de la coordenada local. Los aportes para índices con $c_i$ distintos **se suman** en un mismo sitio, pues $G(z,\cdot)$ allí es un polinomio de grado a lo sumo dos no nulo (en cero se usa $P(0)\ne0$). Así se puede efectuar simultáneamente esa sustitución de columnas, completando los vectores $(1,c_i,c_i^2,c_i^3)$ a una base constante.

A lo sumo un $c_i$ tiene $s=\deg S_i<d/2$ por el coeficiente principal de G en z. En ese caso cambiar la primera columna por la de evaluación en ese $c_i$, sin alterar el determinante. La columna tiene formas $S_i^2,c_iS_i^2,(S_i^2)',c_i(S_i^2)'$, de modo que se ahorran además $d-2s$ grados en cada término del determinante, conservando el ahorro de la última columna. Cada índice aporta por tanto al menos $d/2$ al presupuesto $3d-1$, contando cada $c_i$ una sola vez. Hay a lo sumo cinco valores.

Si H es nulo idénticamente, hay una raíz común de $G,G_z$ sobre el cierre algebraico de $\mathbb C(z)$. La derivada total de la identidad para esa raíz da que la raíz es constante, pues el discriminante $4R$ no se anula idénticamente. También se puede derivar en una rama local analítica fuera de cero y del discriminante. Para esa constante $c_*$ resulta $R=(P+c_*z)^2$. Para cualquier otra constante admisible $c_i$,
$$
       S_i^2/(c_*-c_i)=2P+(c_i+c_*)z .
$$
Dos de ellas darían cuadrados sobre $\mathbb C[z]$ cuya diferencia tiene grado uno. Esto es imposible si $d>2$, por factorización de la diferencia (ambas raíces tendrían grado a lo sumo uno). Para $d=2$ ya hay a lo sumo ocho patrones de signos con esa paridad. Con ello se concluye la barrera. El argumento no trata elecciones de factores o centros que cambien con q.
