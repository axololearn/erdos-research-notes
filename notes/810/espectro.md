# Autovalores negativos y estabilidad en densidad un medio

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 810](fuentes.md). Se usan matrices cuadradas cero-uno de orden n con a lo sumo n colores y todo rectángulo lleno de cuatro colores distintos. Aceptamos filas y columnas nulas. Escribir A para el soporte después de retirar $o(n^2)$ entradas de modo que la coloración sea propia según [mitad, §1](mitad.md#1-quitar-repeticiones-incidentes). Sea e su número de entradas presentes y sean $P_i$ las matrices binarias de los colores, todas emparejamientos parciales.

## Condición espectral para densidad positiva

Sobre las matrices reales del mismo tamaño y con el producto de Frobenius definir
$$
                     K(X)=\sum_i P_i X^\top P_i .
$$
Para cada $\delta>0$ existe $c_\delta>0$ tal que si $e\ge\delta n^2$ y n es suficientemente grande entonces $\lambda_{\min}(K)\le-c_\delta n$.

En la base de las celdas, el coeficiente entre $(x,y)$ y $(u,v)$ es uno si las entradas $(x,v)$ y $(u,y)$ existen y tienen el mismo color y cero en otro caso. En particular K es simétrico. Por la coloración propia y la condición sobre los rectángulos la restricción de sus coeficientes a las e celdas presentes es la identidad. Escribir J para la matriz de unos y $U_i,V_i$ para las filas y columnas del color i, ambas de tamaño $m_i$. Se tiene
$$
 \langle A,K(A)\rangle=e,\qquad
 D=\langle J,K(J)\rangle=\sum_i m_i^2\le n^3,\qquad
 T=\langle A,K(J)\rangle=\sum_i\sum_{U_i\times V_i}A_{xy}.
$$
Formar el grafo tripartito de filas, columnas y colores con las tres aristas correspondientes a cada entrada presente. Hay exactamente T triángulos y entre ellos e triángulos disjuntos en aristas, por la propiedad de coloración propia. El [lema de eliminación de triángulos](https://arxiv.org/abs/1006.1300) da $T\ge b_\delta n^3$ para alguna constante positiva que podemos tomar a lo sumo uno. Con $\beta=T/D\in[0,1]$ se tiene
$$
 \langle A-\beta J,K(A-\beta J)\rangle=e-T^2/D\le n^2-b_\delta^2 n^3.
$$
Para n grande esto es negativo y $\|A-\beta J\|_F^2\le n^2$. El principio de Rayleigh prueba la afirmación con $c_\delta=b_\delta^2/2$.

## Cerca del límite

Si $e=(1/2+o(1))n^2$, entonces
$$
              \sup_{X,Y}\left|\sum_{X\times Y}(A_{xy}-1/2)\right|=o(n^2).
$$
La parte superior es [la cota local](mitad.md). Para la inferior se aplica la superior a los otros tres rectángulos de la partición inducida por X e Y y se resta de e. Por tanto para **todo** i el número de pares de entradas del color i sin ninguna cruzada presente es
$$
                   \binom{m_i+1}2-\sum_{U_i\times V_i}A_{xy}=o(n^2),        \tag{1}
$$
uniformemente, pues el término lineal es $O(n)$. Al sumar se obtiene $T=D/2+o(n^3)$.

Se puede medir la cercanía a la bipartición en el grafo de celdas de K. Para $H=2A-J$,
$$
           \langle H,K(H)\rangle=4e-4T+D=-D+o(n^3).
$$
En particular $\lambda_{\min}(K)\le-(1/4-o(1))n$, porque $D\ge e^2/n$ y $\|H\|_F^2=n^2$. En el grafo de celdas se cuentan $o(n^3)$ incidencias entre celdas con igual valor de H, incluyendo lazos, de un total D de incidencias orientadas.

Para el grafo simple original puede conservarse simetría al suprimir repeticiones. En su doble cubierta se suprimen también las transpuestas de las entradas retiradas, a coste aún $o(n^2)$. Si se aproxima a $n^2/4$ aristas, las aristas de cada color forman ahora un emparejamiento y vale (1). Fijar dos de sus aristas disjuntas. Entre las cuatro conexiones posibles de sus extremos sólo se admite una de cada pareja de conexiones disjuntas por la condición del ciclo. Si existen dos conexiones, necesariamente comparten extremo. Si hay menos de dos, una pareja de conexiones disjuntas falta por completo, y las dos aristas originales se pueden orientar para que esa pareja corresponda a las dos cruzadas de (1). Cada par de aristas así contado genera su propio par de entradas. En consecuencia, para cada color todas salvo $o(n^2)$ parejas de sus aristas presentan exactamente dos conexiones que comparten extremo.

La hipótesis de densidad un medio se usa sólo en la segunda parte. Las obstrucciones espectrales se refieren al operador de los emparejamientos efectivos. Completar celdas con un cuadrado latino y usar el operador del cuadrado completo podría crear nuevos coeficientes entre celdas presentes.

## Control de las identidades

[energy.py](../../experiments/810/energy.py) comprueba con aritmética entera y racional las cuentas de la forma cuadrática y el promedio de la sección 3 de [mitad](mitad.md). Agota 1282 matrices admisibles propias de orden tres salvo renombrar los colores, con 19230 muestras en grupos de filas, y añade el [testigo de orden catorce](seis.md). En este último, e vale 84, D vale 1176, T vale 504 y la forma sobre H vale −504. El ensayo no verifica el uso asintótico del lema de eliminación.
