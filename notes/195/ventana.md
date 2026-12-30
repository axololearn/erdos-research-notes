# Coste en ternas de una ventana entre dos cortes

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Esta prueba examina un modo de introducir fases distintas para las dos semirrectas. Dentro de cada residuo se quieren intercalar bloques de intervalos, dejando que el orden de cada bloque sea binario y sus preferencias cambien de bloque en bloque. El siguiente coste es local y no depende de la manera de intercalar las demás clases.

## 1. Patrón discreto

Sea h impar, $h\ge5$, y poner $L=3h-4$. Considerar los índices enteros
$$
   [-4,0),\quad [0,L),\quad [L,L+4).
$$
Ordenarlos con todos los de la primera parte antes de la segunda y los de ésta antes de la tercera. Entonces ocurre alguna de las siguientes posibilidades.

* Hay en el centro una terna aritmética en orden directo o inverso de paso impar o de paso dos.
* Hay una cuaterna en orden directo de paso h, con un término en la parte izquierda, dos en el centro y otro en la derecha.

En efecto, sin la primera alternativa, las comparaciones entre vecinos alternan. Para parejas a distancia impar con una reflexión en el centro se respeta la misma preferencia de paridad por la regla exacta de [Kendall §2](kendall.md#2-la-separación-cualitativa-que-se-usa). En la paridad preferida, la comparación a distancia dos alterna al avanzar dos posiciones. De los cuatro posibles valores $b=h-4,\ldots,h-1$ hay dos de la paridad preferida y uno de ellos satisface $b\prec b+2$. Tomar $c=b+h$. La pareja $b+2,c$ tiene diferencia impar y la reflexión $2(b+2)-c=b+4-h$ pertenece a $[0,4)$. Por tanto $b+2\prec c$. Tomar ahora los extremos $b-h,c+h$, en las otras dos partes. Esto da la segunda alternativa. La reflexión de b y c entre sí quedaba fuera de la parte central en ambas direcciones, de ahí el uso de la comparación intermedia.

## 2. Proporción positiva y valoración fijada

Fijar $0<\alpha\le1$ y un entero $j\ge0$. En las tres franjas de índices
$$
 [-\lfloor\alpha N\rfloor,0),\quad [0,N),\quad
 [N,N+\lfloor\alpha N\rfloor)
$$
con el mismo requisito de precedencia, hay $\Omega_{\alpha,j}(N^2)$ entre las ternas centrales de paso con valoración dos-ádica j o $j+1$ y las cuaternas que cruzan de la primera a la tercera con paso de valoración j. Vale con $o(N^2)$ comparaciones incorrectas entre franjas.

Elegir h fijo impar suficientemente grande para $6/(L-1)<\alpha$. Aplicar §1 a la progresión de índices $s+t i$ con
$$
    \frac{N}{L}\le t\le \frac{N}{L-1/4},
    \quad \nu_2(t)=j,
    \qquad 0\le s<t/2 .
$$
Son $\gg_{\alpha,j}N^2$ elecciones. En efecto ambos intervalos tienen longitud lineal en N y t recorre una clase módulo $2^{j+1}$. Los índices centrales quedan en el centro pues $s+t(L-1)<(L-1/2)t<N$, y los laterales en sus franjas pues $Lt\ge N$, $4t<\alpha N$ y $(L+7/2)t<(1+\alpha)N$. Al ser enteros estas inclusiones con el piso se cumplen para N grande, con margen lineal. Cada pareja concreta de índices distintos determina $s,t$ una vez fijados sus dos papeles discretos, de los que hay una cantidad acotada. Por eso los errores cuestan $o(N^2)$ y cada testigo se cuenta a lo sumo una cantidad acotada de veces. Se concluye por §1.

En particular, en una enumeración sin cuaternas no hay bloques crecientes de este tipo con ternas subcuadráticas, ni siquiera en una sola clase afín. Los demás residuos, el signo opuesto y la orientación de las preferencias de cada bloque pueden cambiar sin restricciones. Un bloque automático con muchas ternas internas elude esta obstrucción.
