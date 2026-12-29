# Revisión de energía y mejora por niveles de multiplicidad

29 de diciembre de 2026 UTC. Lectura adversarial por IA de [energía](711/energia.md), versión con $D^{-1/10}$, para pasos primos y saltos enteros. Sin objeción invalidante. Se puede precisar $M\ge1$ para que la banda de módulos del corolario esté definida. La misma cuenta, aplicada a niveles en vez de a todos los valores populares juntos, da exponente $1/4$.

## Argumento recibido

Para cada paso la progresión aporta al menos una diferencia positiva por punto de X posterior a su primero. Ninguna de esas diferencias aparece en una segunda progresión porque el factor de tamaño menor que $n/2$ no puede contener el otro primo. La suma de incidencias en X es al menos $D|X|$. Así $|X-X|\ge D|X|-M$ con sus signos correctos incluso si hay progresiones vacías. La prueba sólo necesita esta propiedad para todos los subconjuntos de A.

Si la energía es positiva, $K=M^3/E(A)\ge1$ al tener cada terna a lo sumo una cuarta posición posible y $|A|\le M$. Los valores con $r(s)<M/(2K)$ cuestan a lo sumo $M^3/(2K)$ en energía. Esto justifica el número de aristas. Los vértices añadidos como aislados no pueden entrar en una vecindad no vacía. La esperanza de B se calcula contando parejas ordenadas y usando directamente el número de vecinos comunes, sin exclusión de la diagonal. Tras quitar los puntos con más de $|Y|/4$ parejas malas se pierde a lo sumo $4B/|Y|\le|Y|/25$. Cada par restante tiene al menos $|Y|/2$ alternativas para z. Aunque v y w coincidan, el recorrido sigue estando permitido. Dados x y las diferencias sucesivas se reconstruyen v, z, w y el extremo final de manera única. Elegir una sola pareja de extremos por diferencia basta para garantizar disyunción de los conjuntos de cuádruplas de diferencias. Los exponentes $K^9$ y luego $K^{10}$ siguen de las dos estimaciones.

## Refuerzo con los mismos recorridos

Tomar por separado cada nivel diádico
$$
       S_\lambda=\{s:\lambda M\le r(s)<2\lambda M\},\qquad
       \lambda=1,1/2,1/4,\ldots .
$$
Omitir los niveles vacíos y poner $\alpha=\sum_{s\in S_\lambda} r(s)/M^2$, con $0<\alpha\le1$. Aquí $|S_\lambda|\le\alpha M/\lambda$. El razonamiento de la nota a partir de la elección de la vecindad aleatoria sólo necesita el número $\alpha M^2$ de aristas y el conjunto de diferencias S. De ahí existen $X\subseteq A$ con
$$
          |X|\gg\alpha M,\qquad
          |X-X|\ll\frac{|S_\lambda|^4}{\alpha^5 M^3}
                     \le\frac{M}{\alpha\lambda^4}.
$$
La expansión da $D\alpha M\ll M+M/(\alpha\lambda^4)$, es decir $\alpha^2\ll1/(D\lambda^4)$. La contribución a $E(A)/M^3$ es a lo sumo
$$
              2\lambda\alpha\ll\min\{\lambda,D^{-1/2}/\lambda\}.
$$
La suma de los dos tramos geométricos, separando en $D^{-1/4}$, es $O(D^{-1/4})$ sin factor logarítmico. El caso $E(A)=0$ es inmediato. Esto refuerza (1) y por Cauchy refuerza (2) a $O(M^2D^{-1/8})$.

## Coeficientes y proyección

En la primera aplicación de Cauchy se comparan las diferencias de $aA$ y $bA$ con el signo de una de ellas invertido. La energía es invariante por multiplicación por cualquier entero no nulo, e invertir el signo no cambia su valor. La segunda aplicación usa que $d-cz$ toma valores distintos. En la relación homogénea de tres posiciones distintas el caso $a=b$ es imposible y no se anula ningún coeficiente. No se necesita independencia de las dos congruencias con un mismo primo porque se acota por una sola de ellas.

Con $\beta+\gamma<1/16$, el argumento reforzado da $\mathbb E[\#\text{ clases malas}]\ll M L^{\beta+2\gamma-1/8+o(1)}$. La banda del módulo contiene $M L^{-\beta-o(1)}$ primos por el teorema de números primos, pues $M\ge L\ge n^\epsilon$ y $M\le n$. La diferencia no nula acotada por $nL$ tiene sólo un número acotado de tales divisores. El control de la diagonal y los pares de puntos distintos da la segunda suma de ocupaciones $O(M L^{\beta+o(1)})$. Los dos Cauchy dejan $O(M L^{\beta+\gamma-1/16+o(1)})$ puntos en malas clases en esperanza. Por Markov se conserva un ahorro de potencia para módulos de probabilidad tendente a uno. En la escala crítica, la cota de suma de grados al cuadrado de [paseo](711/paseo.md) transfiere esa pérdida a la masa de incidencias.

El argumento original con $\beta+\gamma<1/40$ también es válido. La mejora se comunicó al autor y al coordinador. No se demuestra la exclusión de obstrucciones a Hall ni se controlan desplazamientos elegidos en función del módulo.
