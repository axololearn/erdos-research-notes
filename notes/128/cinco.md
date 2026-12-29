# Mitades de Cayley en característica cinco

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Se utilizan los teoremas de dos preprints como resultados externos. Sus demostraciones, incluidas las partes computacionales, no han sido reproducidas aquí.

**Proposición.** En todo grafo simple de Cayley sin triángulos sobre el grupo aditivo de $\mathbb F_5^m$ existe una mitad fraccionaria de coste a lo sumo $n^2/50$, y por tanto $\lfloor n/2\rfloor$ vértices que inducen a lo sumo ese número de aristas. Lo mismo vale para las ampliaciones uniformes y sus subgrafos del mismo orden.

Sea D el conjunto de conexión, simétrico, sin cero. La ausencia de triángulos equivale a $(D+D)\cap D=\varnothing$. Escribir $d=|D|/n$, $n=5^m$. El objetivo es construir $-1\le f\le1$ de media cero con
$$
              d+\langle f,Tf\rangle\le .16, \tag{1}
$$
donde $T$ es la adyacencia dividida por n y el producto escalar es la media de los productos. Por regularidad la carga de $(1+f)/2$ en las aristas dividida por $n^2$ es exactamente el lado izquierdo dividido por ocho. Para redondear disminuir primero el peso total hasta el piso de $n/2$ y ajustar dos entradas fraccionarias a la vez en dirección $(1,-1)$ hasta un extremo de coste no mayor, por concavidad en esa dirección. En ampliaciones se copia antes el valor en cada clase. Los casos vacíos son inmediatos.

## 1. La región densa ya clasificada

Para $d>28/125=.224$, los teoremas [1.1 y 1.3 de Reiher y Zotova](https://arxiv.org/pdf/2604.02894#page=2) dan que D está contenido en dos hiperplanos paralelos en dimensión al menos dos. En dimensión dos una excepción tendría a lo sumo cinco puntos y $d>28/125$ exige seis. En dimensión uno se obtiene el mismo enunciado porque dos elementos opuestos impiden los otros dos por la condición de suma. La simetría y $d>1/5$ obligan a que las dos clases ocupadas sean opuestas y no nulas. El grafo está contenido en una ampliación equilibrada del pentágono. Tomando dos clases no adyacentes completas y media clase adyacente a sólo una de ellas se obtiene el límite pedido.

## 2. El redondeo de un carácter

Suponer ahora $d\le.224$. Por el [teorema 1 de Cai y colaboradores](https://arxiv.org/pdf/2610.14503#page=2), el menor autovalor de la laplaciana sin signo dividido por n es a lo sumo .14. Por regularidad esto equivale a
$$
                        d+\lambda_{\min}(T)\le.14.
$$
Los caracteres aditivos forman una base de autovectores de T por traslación. Si $D\ne\varnothing$, el autovalor mínimo es negativo por la traza nula y el autovalor d en las constantes. Elegir un carácter mínimo, necesariamente de orden cinco, y escribirlo como $\exp(2\pi i\,\phi/5)$ con $\phi$ una forma lineal no nula.

Sean $C,B,A$ las densidades de D dentro de las fibras de $\phi$ de índice $0,\pm1,\pm2$, respectivamente, relativas al tamaño de **una** fibra. Así $5d=C+2B+2A$. Escribiendo $r=\sqrt5$ se tiene
$$
 5\lambda_{\min}= C+(r-1)B/2-(r+1)A/2 .
$$
Al sustituir B y usar la cota espectral resulta
$$
 A\ \ge\ \frac{5(3+r)d-2.8+(5-r)C}{4r}
 \ \ge\ .3426+.309C-3\delta,\qquad \delta=.224-d\ge0. \tag{2}
$$
En efecto al poner $d=.224$ el término fijo es $.28+.14/r$, el de C es $(r-1)/4$ y el coeficiente de d no supera tres.

Como primer reparto tomar f constante con valores $(1,1,0,-1,-1)$ en las cinco fibras en orden cíclico. Las autocorrelaciones medias de esta lista para los desplazamientos $0,\pm1,\pm2$ son $4/5,1/5,-3/5$. Tenemos margen para cambiar la fibra de valor cero. En ella el grafo inducido es una copia de la conexión $D\cap\ker\phi$ en el núcleo, de densidad regular C. Hay un conjunto independiente relativo de masa A en esta copia, pues la fibra de índice dos de D, de masa relativa A, no contiene dos elementos con diferencia en D. Si $C>0$, necesariamente $A\le1/2$ por regularidad y recuento de las aristas que salen del independiente.

Cuando $C>0$, poner 1 en ese independiente y $-A/(1-A)$ en el resto de la fibra. Su media nula conserva las contribuciones con todas las otras fibras porque cada vértice tiene el mismo número de vecinos en cada fibra dada. Dentro de esa fibra la forma cuadrática con adyacencia normalizada por su tamaño pasa de cero a $-CA^2/(1-A)^2$. Se ve al escribir la función como el indicador del independiente menos A, dividido por $1-A$. En el grafo total el cambio se divide por 25. Dejar cero si $C=0$, caso en que $A\le5d/2\le.56$. Por tanto el lado izquierdo de (1) multiplicado por cinco se reduce a
$$
 1.8C+2.4B+.8A-.2C\frac{A^2}{(1-A)^2}
 =6d-1.6A+\left(.6-.2\frac{A^2}{(1-A)^2}\right) C . \tag{3}
$$

## 3. Cierre racional

Para $0\le A\le.56$ escribir $L=.6-.2A^2/(1-A)^2$. Entonces $0\le L\le.6$. Multiplicar (3) menos .8 por .309 y usar (2). Se obtiene a lo sumo
$$
 .309(.544-1.6A)+L(A-.3426)+(3L-6\cdot.309)\delta .
$$
El coeficiente de $\delta$ es negativo. Los dos primeros términos suman $-P(A)/(1-A)^2$, donde
$$
 P(A)=.309(1.6A-.544)(1-A)^2-
    \bigl(.6(1-A)^2-.2A^2\bigr)(A-.3426).
$$
Para $z=A-.384$ se tiene exactamente
$$
 P(A)=.0000497826816-.0004178688z+(.2526432+.0944A)z^2>0.
$$
Basta el discriminante negativo tras omitir $.0944A z^2$. Esto demuestra (1).

El argumento de §§2–3 se aplica también a un grafo simple de Cayley sin triángulos sobre cualquier grupo finito cuando $d\le.224$ y el menor autovalor lo realiza un carácter lineal de orden cinco. Identificando las fibras por traslación se conserva la independencia de las clases de vecinos y la regularidad de los pares de clases. La clasificación de §1 sólo se invoca sobre el espacio vectorial indicado.

## 4. La condición de grafo que realmente se usa

En el tramo $d\le.224$ basta un grafo regular sin triángulos con cinco clases de igual cardinal, indexadas por $\mathbb Z/5$. Exigir que cada vértice vea en su propia clase una proporción C de los puntos, en cada clase a distancia uno una proporción B y en cada una a distancia dos una proporción A. El carácter del índice es entonces un autovector. Basta que su autovalor L cumpla $d+L\le.14$, como ocurre si es mínimo. En la clase que recibe el ajuste se obtiene el independiente relativo de masa A tomando los vecinos de cualquier vértice de una clase a distancia dos. No hace falta una acción de grupo en las clases. Esta formulación incluye la extensión anterior si las fibras del carácter son las clases y se usa traslación izquierda con vecindades gD.

Sobre $\mathbb F_5^m$ la conexión de densidad estrictamente superior a .224 no cumple necesariamente esta hipótesis de autovalor para un carácter prefijado, pero está ya cubierta por §1. En el tramo bajo (1) es incluso estricta. Véanse [la revisión](../review-128-cinco.md) y [el alcance formal](lean.md).
