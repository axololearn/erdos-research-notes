# Un color menos en Kneser cerca del borde de dos veces k

29 de diciembre de 2026 UTC. Segundo cambio de estrategia del 761. [Fuentes y ámbito](frontera.md). En esta nota $\log$ es binario. Sea $G=KG(2k+s,k)$, con vértices los k-subconjuntos de $[2k+s]$ y adyacencia por disjunción. Tomamos $k\ge1$ y $s\ge0$. La cromaticidad ordinaria es $s+2$. El parámetro $\delta$ es el máximo número dicromático sobre todas las orientaciones y $\operatorname{va}$ es el mínimo de clases que inducen bosques.

**Proposición.** Para cada $\epsilon>0$, si k es suficientemente grande y
$$
      0\le s\le \log k-\log\log k-\log\log\log k-\epsilon ,
$$
entonces
$$
                 \delta(G)=\operatorname{va}(G)=s+1.             \tag{1}
$$
En particular esto vale para todo s fijo al crecer k. Para la cota superior, usar s estrellas sucesivas, asignando cada conjunto que contiene algún símbolo de $[s]$ al primero de ellos. Los demás conjuntos inducen un emparejamiento sobre las k-partes de los $2k$ símbolos restantes. Esto prueba $\delta\le\operatorname{va}\le s+1$ y resuelve $s=0$.

## 1. Aristas de un testigo de cromaticidad alta

Usamos el subgrafo $XG(2k+t,k)$ de [Kaiser y Stehlík, teorema 1.1](https://home.zcu.cz/~kaisert/papers/XG.pdf), de cromaticidad $t+2$. Poner $u=2k+t$. El número e de sus aristas cumple
$$
 \binom ut\le e\le
 \sum_{m=0}^{\lfloor t/2\rfloor}\binom{k-1}{m}\binom{u-m}{t-2m}
 \le\binom ut\exp(t^2/(4k)).                                    \tag{2}
$$
En efecto, por la definición de los autores, para cada arista no ordenada AB hay controles
$$
       1\le c_1<\cdots<c_m\le k-1,\qquad
       k+1\le d_m<\cdots<d_1\le u
$$
todos fuera de $A\cup B$. Cada intervalo circular $[d_i,c_i]$, pasando por u y luego uno, contiene $2c_i$ símbolos de $A\cup B$. Tras intercambiar A y B en cada intervalo los símbolos ocupados alternan cíclicamente entre A y B. Una lista vacía da cada una de las $\binom ut$ aristas estrictamente alternantes, una por cada elección de las t ausencias.

Codificar una arista con controles mediante el conjunto de los m extremos pequeños y el conjunto F de las $t-2m$ ausencias que no son controles. Cada $d_i$ queda determinado. En efecto entre uno y $c_i$ están ausentes i controles pequeños y las ausencias de F en ese tramo. Desde $d_i$ hasta u aparecen i controles grandes y las ausencias de F del tramo. Por tanto
$$
             |[d_i,u]\setminus F|=c_i+|[1,c_i]\cap F|+2i .
$$
Como $d_i\notin F$, ese rango desde la derecha determina el símbolo. Se recuperan así las ausencias y se invierten los intercambios partiendo de la partición alternante, única como par no ordenado. Una arista podría tener varios códigos, pero un código da a lo sumo una arista. Esto prueba la suma. Al dividir por $\binom ut$ el cociente de los segundos binomiales es como máximo $(t/(2k))^{2m}$, usando $u-t=2k$. El primero es a lo sumo $k^m/m!$. Sumar la serie exponencial da (2).

## 2. Una cota de coste para transposición de aristas

Sea ahora G un grafo finito simple de v vértices, grado medio $\Delta>0$ y grupo de automorfismos transitivo en aristas. Si contiene un subgrafo H con cromaticidad mayor que q y e aristas, toda asignación de q colores tiene al menos $v\Delta/(2e)$ aristas monocromáticas. En efecto, aplicar un automorfismo uniforme a H. Siempre queda al menos una y su cantidad esperada es e veces la fracción de aristas monocromáticas de G.

Como en el [registro de Davis y Codex](orientaciones.md), para una asignación fija con $xv$ aristas monocromáticas la probabilidad de que todas las clases sean acíclicas al orientar independientemente es a lo sumo
$$
                    ((1+2x)2^{-x})^v .
$$
Una orientación acíclica de esas aristas está determinada por sus grados de entrada y se usa media aritmético-geométrica. La expresión decrece para $x\ge2$. Por unión sobre $q^v$ asignaciones resulta $\delta(G)>q$ si
$$
       x_0=\Delta/(2e)\ge2,\qquad q(1+2x_0)2^{-x_0}<1.           \tag{3}
$$
En particular basta $x_0\ge(1+\eta)\log q$ cuando $\eta>0$ es fijo y q suficientemente grande. También se puede usar una cota inferior de $x_0$ en (3) por la monotonía.

## 3. Aplicación

El grupo simétrico es transitivo en las aristas de G, de grado $\Delta=\binom{k+s}s$. Para $s\ge1$ tomar $q=s$ y como H una copia de $XG(2k+s-1,k)$, con cromaticidad $s+1$. Por (2) con $t=s-1$,
$$
 x_0\ge\frac{\binom{k+s}s}{2\binom{2k+s-1}{s-1}}
             \exp(-(s-1)^2/(4k))
      =(1+o(1))\frac{k}{s\,2^s}                                 \tag{4}
$$
uniformemente en $1\le s\le\log k$, por los productos de los binomiales y $s^2/k=o(1)$. Para s acotado esto tiende a infinito. Para s en el rango de (1) se tiene
$$
         \frac{k}{s\,2^s}\ \ge\ 2^\epsilon\log\log k
                               \ \ge\ 2^\epsilon\log s .
$$
Así (3) se aplica también para s grande, con cualquier $\eta$ entre cero y $2^\epsilon-1$ una vez crece k. Esto prueba (1). El rango no incluye todos los k variables ni aporta por sí solo una cota para grafos generales.
