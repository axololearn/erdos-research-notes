# Predicción con consultas adaptativas

31 diciembre UTC. En el escenario de fallo normalizado y con las variables de [quitar §§1–3](quitar.md), tomar $a/(\log L)^2\to\infty$, $a\le h=o(L)$, $a\le g\le h$ con probabilidad tendente a uno. Escribir $V=(n+I)/X_I$. En particular V es unidad en cada módulo menor que T.

## 1. Enunciado

Se conoce $D=X_I/P$. Después se puede realizar un número finito de consultas en cualquier orden, elegidas en función de las respuestas anteriores y de D.

1. Subdividir el intervalo actual de $I/T$, inicialmente $(0,1]$, en subintervalos y conocer el que contiene a la posición.
2. Conocer los residuos de P y V módulo un entero positivo elegido. Esto da también el de I por $I=DPV-n$.

Al parar, sea J el intervalo restante, $\rho$ su longitud y c el mínimo común múltiplo de los módulos consultados, inicialmente uno. Se requiere en todas las ramas
$$
                      c/\rho\le e^{a/2}.                       \tag{1}
$$
Admitimos aleatoriedad externa independiente. Después de estas consultas también se puede revelar q y $P\bmod q$ como en quitar §3, con q sorteado al terminar según la ley que sólo depende de D.

Para cualquier $G\ge1$ elegido a partir de toda esta información y $0\le\epsilon\le1$ se tiene uniformemente
$$
       \Pr\{G\le g\le (1+\epsilon)G\}\ll\epsilon+o(1).         \tag{2}
$$

Por ejemplo, la primera parte del protocolo permite saber para todos los saltos enteros k qué primos menores que $a/4$ dividen $V+k$, por el teorema de los números primos aplicado al logaritmo del primorial. Aun estas observaciones simultáneas de las divisibilidades de $n+I+kX_I$ no determinan la escala precisa de la brecha. La restricción (1) sí impide averiguar toda la etiqueta a partir del sitio exacto, y no se permite escoger la primera consulta en función de q.

## 2. Dos cribas en una hoja

Trabajar con la subprobabilidad (2) de quitar y fijar la aleatoriedad externa. A $D=d$ fijo y $M=T/d$, en cualquier hoja compatible se conocen J y dos clases reducidas $p_0,v_0$ de P y V módulo c, sin más restricciones. Ignorar por ahora el último sorteo de q.

Para un primo $p\equiv p_0\bmod c$ admisible, $g=\log(M/p)$. Las posiciones de etiqueta dp en J y de cofactor en la clase prescrita corresponden a enteros de un intervalo de longitud $\rho e^g/c\ge e^{g/2}$, en la variable $u=(V-v_0)/c$. Los enteros $v_0+cu$ deben evitar todo factor primo inferior a T. Su cuenta es a lo sumo
$$
                       C\frac{\rho e^g}{\varphi(c)g}.
$$
Si G es la predicción en esta hoja se tiene también, restringiendo p a la banda de (2) de este texto y a los recortes anteriores,
$$
             \sum_{p\equiv p_0\bmod c}\frac{\log p}p
                   \ll\frac{1+\epsilon G}{\varphi(c)}.
$$
En efecto, basta cubrir la banda de logaritmos por intervalos de longitud uno con extremo inferior al menos $8h$ y cribar $p=p_0+cu$ en cada uno. Se tiene $c\le e^{h/2}$.

En ambos casos se usa la prueba de [flujo §7](flujo.md) para la variable u, considerando sólo divisores r coprimos con c. Basta aplicar la transformación afín invertible al sumar sobre residuos primitivos para cada r, ya que las fases nuevas sólo permutan las frecuencias y las multiplican por números de módulo uno. Hasta la raíz U del número de posiciones, reducida a la mitad si hace falta, el denominador de la criba satisface
$$
     \sum_{r\le U,(r,c)=1}\frac{\mu^2(r)}{\varphi(r)}
         \ge \sum_{r\le U,(r,c)=1}\frac1r
         \gg \frac{\varphi(c)}c\log U .
$$
Primero agrupar por radical. Después descomponer cada entero hasta U en la parte coprima y la parte apoyada en c, de suma armónica a lo sumo $c/\varphi(c)$.

Como cada aparición pesa $(\log p)/(TL)$, la masa de aciertos en la hoja es
$$
           \ll \frac{\rho}{\varphi(c)^2}
                   \frac{\epsilon+1/a}{dL},
$$
usando $g\ge G\ge a/2$ en una intersección no vacía.

## 3. Sumar todas las decisiones

La suma de $\rho/\varphi(c)^2$ sobre las hojas para un d fijo no excede uno. En un espacio auxiliar se sortean una variable uniforme continua en $(0,1]$ y dos unidades independientes uniformes módulo el mínimo común múltiplo de todos los c posibles. La reducción a cada c lleva la ley uniforme a la uniforme por el teorema chino del resto. Cada historia terminal tiene exactamente la probabilidad auxiliar indicada y esas historias son disjuntas. Sumando luego en d queda probada (2) antes de revelar q.

Para incorporar q, reforzar si es necesario el recorte superior h al principio para que $h\ge2a$. Por (1) cada hoja compatible tiene probabilidad auxiliar al menos $\rho/c^2\ge e^{-a}$. La numeración de la hoja dentro de d y $\lfloor g\rfloor$ consumen en conjunto a lo sumo $e^a(h+1)\le e^h$ marcas para T grande. Así la sustitución de quitar §3 se aplica y reduce el residuo adicional a aleatoriedad externa. El agrandamiento del intervalo predicho por una unidad en cada extremo al utilizar la marca sólo añade una constante al numerador $1+\epsilon G$ de la segunda criba y permite usar $g\ge G-1$, $G\ge(a-1)/2$. Esto no cambia el orden de la estimación.
