# Dos partes no bipartitas en el umbral cerrado

30 de diciembre de 2026 UTC. [Fuentes](frontera-dual.md). En una partición como en [lados](lados.md), todos los mínimos se calculan **relativamente a la parte de destino**, y todos los pesos de vértices son positivos.

## 1. Enunciado

Supongamos que **ambas** partes U,V inducen subgrafos no bipartitos y
$$
                   a_U+4b_U\ge2,\qquad a_V+4b_V\ge2.                \tag{1}
$$
Entonces para cierto $k=2r+1\ge5$ ambas partes se dividen cada una en k clases de igual masa relativa. Dentro de cada parte se enlazan exactamente las clases a distancia cíclica r. Tras elegir los rótulos módulo k en cada parte, las aristas de U a V son exactamente las parejas de clases $i,j$ con $j-i\in\{0,1,\ldots,r-1\}$ módulo k. Cada enlace es completo. Ambas desigualdades de (1) son igualdades. La estructura satisface el 128 con masas arbitrarias de las partes.

## 2. Los ciclos mínimos

Sean k y l las longitudes de los ciclos impares más cortos en U y V. Cada vértice de U tiene como máximo dos vecinos en el ciclo de k. De tener al menos tres, algún tramo entre vecinos consecutivos en el ciclo tendría longitud impar y a lo sumo $k-4$, al tener que reservar al menos dos aristas para cada otro tramo. Cerrándolo por el vértice se contradice la minimalidad. Para vértices del propio ciclo basta notar que es inducido. Cada vértice de V tiene como máximo $(k-1)/2$ vecinos en dicho ciclo, por independencia. Para acotar $b_V$ se promedian los grados hacia V de los k vértices del ciclo de U. Haciendo lo mismo desde el otro ciclo se obtiene
$$
          a_U\le2/k,\qquad 1-2b_U\ge1/l,\qquad
          a_V\le2/l,\qquad 1-2b_V\ge1/k .
$$
Por (1), $1/l\le a_U/2\le1/k$ y simétricamente. Luego $k=l$ y hay igualdad en todo.

Cada vértice de U tiene exactamente dos vecinos en su ciclo por saturación de la media y positividad de los pesos. Esos vecinos están a distancia dos, pues el tramo impar entre ellos tiene que medir al menos $k-2$. Asignar la clase i al vértice cuyos vecinos son $i-1,i+1$, numerando el ciclo por pasos unitarios. Las aristas sólo pueden ir de una clase a otra consecutiva. En efecto, si dos vértices fuera del ciclo de clases i y j estuvieran enlazados, sus vecinos del ciclo no podrían coincidir. Para $k\ge7$, si la distancia corta de clases $h$ satisface $3\le h\le(k-1)/2$, usar el arco entre $i+1,j-1$ de longitud $h-2$ cuando h es par y el arco entre $i-1,j+1$ de longitud $k-h-2$ cuando h es impar, tomando $j=i+h$. En ambos casos se cierra con tres aristas en un ciclo impar más corto. Si uno está en el ciclo se usa directamente la definición de clase. Para $k=5$ no queda el intervalo de h.

El grado de cada vértice del ciclo es $2/k$. Las masas relativas de clases cumplen $w_{i-1}+w_{i+1}=2/k$. Dan período cuatro y por imparidad son todas $1/k$. Ahora el grado mínimo obliga a todos los enlaces entre clases consecutivas. Lo mismo vale en V.

## 3. Identificar todos los enlaces cruzados

Una vecindad cruzada está contenida en una unión de clases independientes del otro ciclo. Como tiene masa relativa al menos $r/k$, ha de tomar exactamente r clases completas. Reetiquetar cada ciclo de forma que los antiguos índices avancen de dos en dos. Las clases internas enlazadas están a distancia r y los independientes máximos son los r índices consecutivos, pues en el ciclo antiguo se alternaba dejando un solo hueco de longitud tres.

Llamar $s(x)$ al inicio de la ventana de V alcanzada por $x\in U$. Dos ventanas de longitud r son disjuntas sólo si sus inicios difieren en $\pm r$. Así s envía cada arista de U a una arista del ciclo de V. En toda elección de un representante por clase de U se tiene un paseo cerrado de longitud k en ese ciclo. Los k signos de los pasos deben ser iguales, pues su suma es impar y múltiplo de k. En particular s es constante en cada clase, al fijar los representantes en las otras y cambiar sólo el elegido en ella. Tras reetiquetar U por rotación y, si hace falta, reflexión, los inicios son i en la clase i.

## 4. La selección

Sean $u\ge v$ las masas de U,V, intercambiando y reetiquetando si hace falta. Tomar las clases de U de índices $0,\ldots,r$ y las de V en un intervalo cíclico de r posiciones. En V se eligen los r índices que menos aristas reciben de las clases indicadas de U. En orden de índices de $0$ a $2r$ esas cantidades de clases vecinas son
$$
              1,2,\ldots,r-1,r,r,r-1,\ldots,2,1,0.
$$
Puede tomarse un intervalo centrado en el cero de la tabla, resolviendo los empates para incluir el índice 0. La suma es $C=\lfloor r^2/4\rfloor$. En particular se usa el enlace entre las dos clases de índice 0. No hay aristas internas seleccionadas de V y en U sólo está el enlace de los extremos 0 y r.

Reducir la clase 0 de U a la proporción $1/(2u)$ para tener masa exactamente media. El coste multiplicado por $k^2$ es a lo sumo
$$
               u/2 + Cuv -(u-1/2)v
                  =1/2+(C-1)uv\le(1+C)/4.
$$
Finalmente $25(1+C)\le2(2r+1)^2$ para todo $r\ge2$, por sustitución de $C\le r^2/4$ y comparación en $r=2$. Se alcanza así el coste $1/50$.
