# Un límite uniforme para construir por frecuencias de símbolos

29 de diciembre de 2026 UTC. Resultado parcial sobre una tentativa de construcción en [Erdős 810](fuentes.md). Puede usarse una sola órbita como en [órbitas](orbitas.md), a partir de muchas coordenadas pequeñas. Si la ausencia de dos cruzadas se garantiza por una suma estricta de pesos, una palabra de cada composición es tan buena como las demás. La primera parte impone una pérdida fija por coordenada en esa estrategia. La segunda trata clases de composición completas sin presuponer los pesos.

## 1. Un lema de cuadrados latinos

Sea M un cuadrado latino sobre un alfabeto de n símbolos, $n\ge2$. Para un subconjunto D escoger celdas $(x_d,y_d)$ con entrada d para todos los $d\in D$, sin repetir filas ni columnas. Para $d,e\in D$ poner $u_{de}=M(x_d,y_e)$. Suponer que hay pesos reales w sobre D tales que
$$
 w(u_{de})+w(u_{ed})<w(d)+w(e)                                             \tag{1}
$$
siempre que $d\ne e$ y ambos símbolos cruzados estén en D. Para una desigualdad estricta en el otro sentido basta cambiar el signo de w.

**Lema.** En esas condiciones
$$
                    |D|\le (4\sqrt5-8)n=0.9442719\ldots n .
$$

Escribir $r=n-|D|$ y suponer $r<(9-4\sqrt5)n$. Restar el mínimo de los pesos para que sean no negativos y alguno sea cero. Tomar
$$
                   k=(3-\sqrt5)n.
$$
Se tiene $2r+1<k<|D|$ incluso para $n=2$. Elegir números $0\le\rho_d\le1$ de suma k sobre los k símbolos más ligeros, fraccionando el último si hace falta. Precisamente, ordenar D por peso, dar masa uno a los primeros $\lfloor k\rfloor$, la fracción restante al siguiente y cero a los demás. Escribir W para el mayor peso con masa positiva y $B=\sum_d \rho_d w(d)$.

Sea i un símbolo de peso cero. En su fila las entradas $u_{ie}$ son distintas al variar e. También son distintas las $u_{ei}$ en su columna. A lo sumo $2r$ índices e fallan en que ambas estén en D. Por la desigualdad estricta no puede haber más de $2r+1$ símbolos de peso cero. Así $W>0$.

Dar a cada símbolo de D puntuación $z_d=\min(w(d),W)$ y a los ausentes puntuación W. La suma mínima de puntuaciones para masas en $[0,1]$ que suman k es B. Aplicando esto en la fila y la columna de i y usando (1), con igualdad para $e=i$, resulta
$$
  2B\le\sum_{e\in D}\rho_e(z_{u_{ie}}+z_{u_{ei}})\le B+4rW .
$$
Por tanto $B\le4rW$.

En el resto del argumento dar a los ausentes puntuación cero, conservando las puntuaciones $z_d$ en D. Para cada símbolo d, la masa $\sum_{u_{ij}=d}\rho_i\rho_j$ es al menos $2k-n$. En efecto, extender las masas a las n filas y n columnas asignando cero fuera de las elegidas. Las posiciones de d emparejan todas las filas y columnas, y $\rho_i\rho_j\ge\rho_i+\rho_j-1$. De ahí
$$
 \begin{aligned}
 (2k-n)(B+(n-r-k)W)
 &\le\sum_{i,j\in D}\rho_i\rho_j z_{u_{ij}}\\
 &\le kB+krW .
 \end{aligned}                                                              \tag{2}
$$
En la cota inferior se usa que $\sum_{d\in D}z_d=B+(n-r-k)W$. En la superior, para los pares con ambas cruzadas en D, sumar (1) en los dos órdenes e incluir la diagonal con igualdad antes de truncar da a lo sumo kB. Esto usa la no negatividad de w. Si la cruzada contada está en D pero la otra falta, para cada i hay a lo sumo r valores de j y la pérdida adicional es a lo sumo $krW$.

Reordenando (2) y usando $B/W\le4r$ obtenemos
$$
                  (2k-n)(n-k)\le (3n-k)r .
$$
Al sustituir k se deduce $r\ge(9-4\sqrt5)n$, contradicción.

## 2. Consecuencia para productos sin pesos dados

Sea G un grupo finito de orden n al menos dos. En cada coordenada usar el cuadrado latino $M(x,y)=x^{-1}y$. Para cada d fijar representantes $x_d,y_d=x_d d$. Para una palabra a de longitud t usar como representantes las palabras $X_a,Y_a$ que se obtienen coordenada a coordenada. Elegir un conjunto $D_t\subset G^t$ invariante por todas las permutaciones de las coordenadas. Exigir la condición de [una sola órbita](orbitas.md): la lista $(X_a,Y_a)$ es un emparejamiento y para $a\ne b$ de $D_t$ al menos una palabra de diferencias cruzadas $X_a^{-1}Y_b,X_b^{-1}Y_a$ queda fuera de $D_t$. El soporte resultante tiene densidad $|D_t|/n^t$.

**Proposición.** Para cada n fijo,
$$
               \limsup_{t\to\infty} |D_t|^{1/t}
                    \le \lfloor(4\sqrt5-8)n\rfloor .                        \tag{3}
$$
El límite superior se entiende con n fijo aunque los representantes y los grupos de orden n puedan cambiar con t. El método no da esa fórmula para subconjuntos arbitrarios de palabras ni una estimación uniforme del error si crece n.

**Prueba.** Una clase de composición contiene todas las palabras con unas multiplicidades prefijadas de los n símbolos. En cada clase elegida para $D_t$, los representantes de los símbolos presentes son inyectivos en cada lado. Si dos símbolos tuviesen una misma fila o columna, intercambiarlos en dos posiciones daría dos palabras distintas con la misma fila o columna.

Para un conjunto E de símbolos con esas inyecciones, formar los vectores enteros en $\mathbb R^E$
$$
           v_{ij}=\mathbf e_i+\mathbf e_j-\mathbf e_{u_{ij}}-\mathbf e_{u_{ji}}
$$
para $i\ne j$ en E con las dos cruzadas en E. Si $|E|>(4\sqrt5-8)n$, el lema excluye un vector w con $w\cdot v_{ij}>0$ para todos esos pares. Luego el origen pertenece a su envolvente convexa. Si no, el punto de ésta más cercano al origen serviría de w. Se puede tomar una combinación convexa racional. En efecto una representación mínima usa puntos afínmente independientes y el sistema que determina sus coeficientes tiene datos enteros. Tras limpiar denominadores, hay una lista no vacía de parejas $(i,j)$, posiblemente repetidas, cuya suma de vectores es cero.

Por cada pareja añadir dos posiciones con símbolos $(i,j)$ en la primera palabra y $(j,i)$ en la segunda. Las dos palabras así obtenidas son distintas, y las dos palabras cruzadas tienen **la misma composición** que ellas por la igualdad de vectores. Hay sólo un número finito de posibilidades para el cuadrado, las celdas y E a orden fijo. Sea C una cota entera para las longitudes de todos los testigos que acabamos de elegir, uno por posibilidad con $|E|>(4\sqrt5-8)n$.

Si en una composición elegida hubiera más de $(4\sqrt5-8)n$ símbolos con al menos C apariciones cada uno, tomar éstos como E. Completar las dos palabras del testigo con las mismas letras en las demás posiciones hasta dar las multiplicidades requeridas. Esas letras extra producen las mismas letras en las dos cruzadas, así que las cuatro palabras pertenecerían a $D_t$. Es imposible.

En consecuencia toda palabra elegida, salvo a lo sumo $nC$ posiciones, se escribe sobre un subconjunto de a lo sumo $\lfloor(4\sqrt5-8)n\rfloor$ símbolos. Hay a lo sumo $2^n$ maneras de escoger el subconjunto y un número polinómico en t, para n fijo, de maneras de seleccionar y llenar las posiciones excepcionales. Tomar raíces de orden t da (3).
