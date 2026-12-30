# Toda lista automática de densidad superior positiva contiene sumas

30 diciembre 2026 UTC. Generalización de [permutaciones](permutaciones.md). [Antecedentes](frontera.md).

**Propuesta.** Sea B un conjunto de enteros positivos reconocido por un autómata finito determinista en base $b\ge2$, con densidad natural superior positiva. Dados $Q,K\ge1$, hay un $k>K$, $k\equiv1\pmod Q$, para el cual los comienzos de bloques de k términos consecutivos de B que suman un elemento de B tienen densidad natural **inferior** positiva en los enteros. En particular todo conjunto automático admisible del 839 tiene densidad natural cero, y hay una constante positiva dependiente de B que acota inferiormente la densidad inferior de $A\triangle B$ para cualquier A admisible.

## 1. Una cifra común

Leer de izquierda a derecha y admitir ceros iniciales, añadiendo si hace falta un estado al comienzo. Un autómata para las cifras en orden contrario se invierte primero por la construcción habitual de subconjuntos. Los estados tienen acción por la derecha de las palabras.

Hay una componente terminal accesible C que contiene un estado de aceptación. En efecto, desde todo estado se alcanza alguna componente terminal por una palabra de longitud uniformemente acotada, por lo que tras m cifras independientes uniformes la probabilidad de seguir fuera de ellas decrece exponencialmente. Si no hubiera aceptación allí la densidad hasta $b^m$ tendería a cero y por comparación entre potencias también la superior.

Sea r el menor tamaño de la imagen de C por una palabra. Cada imagen de ese tamaño se envía biyectivamente sobre otra del mismo tamaño por cualquier palabra. Tomar una palabra U de valor positivo que lleve el estado inicial a C y termine en una palabra de rango r sobre C. Escribir $I=CU$, de tamaño r. Desde cualquier imagen mínima, U tiene como imagen I.

Elegir una potencia idempotente E de la transición por cero, de modo que todas las potencias de exponente múltiplo positivo de cierto a sean E. Sobre I la acción de EU es una permutación, de orden h. Formar la palabra $Z=U(0^aU)^{h-1}$. Para poder agrupar en su longitud, **antes** de esta construcción ajustar con ceros a la izquierda la longitud de U a un múltiplo de a. Esta modificación no cambia I, pues U debe entenderse como el acceso a C seguido del sufijo de rango r, y el sufijo ya tiene imagen I. Suponer hecho el ajuste al definir h.

Agrupar ahora en base $q=b^{|Z|}$ y denotar por z la cifra de expansión Z, no nula. La acción de una cifra cero es E, y
$$
           Cz=I,\qquad 0^j z\text{ actúa como identidad en }I
                         \quad (j\ge1).
$$
El estado $s$ alcanzado desde el inicio al leer z está en I por la elección del acceso seguido del sufijo. Fijar una palabra W en **base b**, posiblemente vacía, que lleve s a aceptación. Su longitud no necesita ser múltiplo de la agrupación. Denotar por $w$ su longitud y por $v_W$ su valor.

## 2. Fibras de los acarreos

Poner $e=r!$. Se emplearán multiplicadores $k>qe+1$ de forma
$$
                k=1+q^{j_1}+\cdots+q^{j_m},                    \tag{1}
$$
con $2\le j_1<\cdots<j_m$ y saltos al menos dos. Los enteros z y kz se leen ambos hasta s. En el segundo aparecen copias de z separadas por al menos un cero, sin acarreos.

Formar un grafo auxiliar con vértices $(h,J,J')$, donde $0\le h<k$ y J y J' son imágenes mínimas de C. Por cada cifra d de salida dividir
$$
              qh+d=ka+c,\qquad 0\le c<k.
$$
La cifra a es válida y se pasa al vértice $(c,Ja,J'd)$. El significado es que si las dos lecturas parciales tienen valores n y $kn+h$, tras este paso valen $qn+a$ y $k(qn+a)+c$. Para bloques de t cifras se tiene la misma regla con $q^t$ y las dos palabras de valores a,d.

Conservar sólo los vértices accesibles desde $P=(0,I,I)$. Desde cada uno se vuelve a P. En efecto, para t grande se puede escoger $0\le a<q^t$ terminado en z con $hq^t\le ka<(h+1)q^t$, pues el intervalo tiene longitud $q^t/k$. Entonces $d=ka-hq^t$ también termina en z por (1), y el nuevo acarreo es cero.

Levantar el grafo a pares de estados en $J\times J'$, actuando mediante las dos palabras, y partir de $(s,s)$ sobre P. Éste es un comienzo legítimo leyendo z y kz, con ceros iniciales permitidos. Llamar fibra sobre cada vértice al conjunto de pares alcanzados. Cada camino induce una biyección de las fibras. En efecto hay inyección por minimalidad de los tamaños, e igualdad de cardinales por el camino de vuelta en la base. También en el grafo levantado hay caminos de vuelta desde cualquier par alcanzado. Basta seguir una vuelta en la base y luego repetir el circuito completo, ida y vuelta, hasta que su permutación de la fibra de P sea identidad.

Todo par de la fibra de P se realiza como estados de n y kn para una proporción inferior positiva de n. Desde el comienzo tomar todas las $q^t$ continuaciones de t cifras de salida y luego un camino al par buscado de longitud acotada por una constante L del grafo. Para cada longitud final las salidas son distintas por sus primeros t dígitos añadidos. Hay por lo menos $q^t/(L+1)$ enteros n distintos menores que $q^{t+L+1}$, pues la salida final vale kn. Comparar entre potencias sucesivas.

## 3. Cambiar la última cifra antes de z

Para cada $0\le l\le e$ se alcanza $(lq,I,I)$ desde P. Basta elegir una palabra a terminada en z con $ka+lq$ dentro del rango de las palabras de la misma longitud, haciendo esa longitud suficientemente grande. Sea $R_l$ la fibra correspondiente. Sobre estas relaciones, la acción escrita de una permutación de I se entiende en la **segunda** coordenada.

Fijar $t\ge1$. Para $0\le j<q^t$, denotar por $B_j$ la permutación de I obtenida leyendo j con t cifras, seguido de z. Así $B_0$ es identidad. Para $0\le l<e$ y $j+1<q^t$ se tiene
$$
                      R_{l+1}=R_l B_j^{-1}B_{j+1}.                \tag{2}
$$
Para verlo, tomar como salida de longitud t+2 las cifras z, j (en t posiciones), z. Sea d su valor. Hay una única entrada a de esa longitud con $ka+lq\equiv d\pmod{q^{t+2}}$. Termina en z. Sea h el cociente de la división. Existe un vértice accesible de acarreo h, pues desde P basta poner una entrada larga de valor cero y salida de valor h.

Desde ese vértice, las salidas d y $d+q$ dan la misma entrada a y llevan respectivamente a los dos vértices de (2). Las primeras coordenadas finales son idénticas y las segundas, tras la z inicial, pertenecen a I y sufren respectivamente $B_j$ y $B_{j+1}$. Las biyecciones de fibras demuestran (2).

Por el caso $j=0$ resulta $R_l=R_0 B_1^l$, y $R_e=R_0$. Por (2) también $R_{l+1} B_{j+1}^{-1}=R_l B_j^{-1}$. Recorriendo e pasos desde l cero se obtiene
$$
         R_0 B_j^{-1}=R_0 B_{j'}^{-1}
             \quad\text{si }j\equiv j'\pmod e.                \tag{3}
$$
En particular si $B_j$ es identidad, entonces $R_0 B_{j'}=R_0$ para todo $j'$ de ese residuo, y algún par en la fibra de P tiene la forma $(s,s')$ con $s'B_{j'}=s$.

## 4. Elegir el multiplicador y los sumandos

Para t grande, poner $M=q^{t+1}b^w$. La lista local contiene en orden creciente los $0\le u<M$ cuyas $|Z|(t+1)+w$ cifras en base b llevan de s a aceptación. Entre ellas llamar especiales a todos los
$$
              u=(qj+z)b^w+v_W,\qquad B_j=\mathrm{id}.
$$
Estos puntos tienen una densidad uniforme incluso en intervalos iniciales proporcionales, en el sentido siguiente. Para cualquier entero H fijo, hay al menos $\delta M/q^H$ especiales menores que $M/q^H$ si t es suficientemente grande. La constante $\delta>0$ no depende de H.

En efecto, fijar en j un prefijo arbitrario de longitud $t-D$ y después poner z. La acción del prefijo seguido de z es una permutación de I. Su inversa se puede realizar mediante una palabra sobre I, pues basta repetir la misma palabra $e-1$ veces. Para cada permutación posible fijar una realización de su inversa de longitud mínima. Sólo hay un número finito de permutaciones, por lo que D puede elegirse fijo, mayor en al menos dos que esas longitudes. Completar j con la realización elegida y rellenar con al menos un cero. La última z que sigue a j da identidad junto con los ceros de relleno. Exigiendo H ceros iniciales en el prefijo se obtienen $q^{t-D-H}$ especiales, lo que prueba la afirmación con $\delta=1/(q^{D+1}b^w)$.

En la lista local escribir $u_i$ para la entrada de índice i, desde 1. En los índices de especiales menores que $M/q^H$ colorear por
$$
          \left(i\bmod Q,\qquad
                    \sum_{j\le i} u_j\bmod eqb^w\right).
$$
Elegir entero J tan grande que $J\delta>2Qeqb^w$. Tomar J desplazamientos $d_1=0,d_2,\ldots,d_J$ cuyas diferencias sucesivas sean potencias de q con exponentes crecientes separados al menos dos, empezando en exponente al menos dos y tan alto que la primera diferencia exceda $K+qe+1$. Elegir H con $q^H>d_J+1$ y por último t suficientemente grande.

Trasladar los índices coloreados por cada desplazamiento. Entre las parejas índice trasladado y color hay coincidencia, pues los índices trasladados a lo sumo llegan a $M/q^H+d_J<2M/q^H$. Se obtienen índices $i<i+k-1$ del mismo color, con $k-1$ diferencia de dos desplazamientos. Así k cumple (1), $k>K$ y $k\equiv1\pmod Q$.

Los k términos consecutivos desde i suman menos de M por la elección de H. Por el color, la suma es congruente a $u_i$ módulo $eqb^w$. Es por tanto de la forma $(qj'+z)b^w+v_W$ con $0\le j'<q^t$ y $j'\equiv j\pmod e$ para el j de $u_i$. Éste satisface $B_j=\mathrm{id}$. Usar (3) y §2 para obtener una proporción inferior positiva de n con estados s y $s'$ en n y kn, tales que $s'B_{j'}=s$.

Para tales n positivos los k números $nM+u_i,\ldots,nM+u_{i+k-1}$ son consecutivos en B. Su suma, con prefijo kn, se acepta porque su sufijo lleva de $s'$ a s y luego lee W. Por tanto los comienzos tienen densidad inferior positiva. Cada testigo exige en A cambiar al menos un punto del tramo de sumandos o la suma. Los tramos son disjuntos y las sumas distintas, luego cada cambio cubre como máximo dos testigos. Para el recuento hasta N basta tomar $1\le n<N/(kM)-1$. Esto concluye la prueba.
