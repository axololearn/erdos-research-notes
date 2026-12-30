# Control de la parte impar mediante la suma de una base par

30 diciembre UTC. [Antecedentes, segunda vía](frontera.md). El objetivo es la recurrencia en los tamaños concretos, utilizando los desplazamientos afines de Davis y el presupuesto de Kraft de L212 en bloques completos. La condición suficiente que resulta depende de los pares.

## 1. Un intervalo con huecos

Sea $d\ge4$, $u=2^{d-4}$ y $m=8u=2^{d-1}$. Sea O un conjunto de impares positivos, con $|O|\ge m+1$. Denotar por H el número de impares ausentes entre el menor y el mayor elemento de O. Si
$$
                            3H\le u,                                     \tag{1}
$$
entonces O tiene d+1 disociados.

Poner $a=\max O$, así $a\ge16u+2H+1$. Para $0\le s<u$ buscar los cinco puntos
$$
           a-2s-2ju,\qquad j\in J=\{0,1,2,4,7\}.
$$
Todos están en el intervalo pertinente. Estos grupos son disjuntos, por lo que se pierden a lo sumo H valores de s. Los cinco índices J son afínmente disociados porque las diez sumas de parejas son distintas.

Para el pivote $b=a-2s-2u$ buscamos además un punto $a-2s'-2u$ por cada nivel $j=0,\ldots,\log_2 u-1$, con $v_2(s'-s)=j$ y $0\le s'<u$. Llamar V a los índices s del bloque del pivote que están disponibles en O. Para $s\in V$ y $1\le l\le\log_2 u$, sea $D_l(s)$ el número de niveles j menores que l ausentes dentro del bloque de $2^l$ posiciones que contiene s, en la partición consecutiva desde cero. Entonces
$$
                      \sum_{s\in V} D_l(s)\le H .                         \tag{2}
$$
En cada bloque, leer los l bits del índice desde el menos significativo, sobre los índices disponibles. La profundidad de s tras suprimir las bifurcaciones con un solo hijo es $l-D_l(s)$. Por Kraft la suma de $2^{D_l(s)}$ es el tamaño del bloque si éste contiene un índice disponible, y cero en otro caso. Usar $D_l(s)\le 2^{D_l(s)}-1$ y sumar en todos los bloques.

Así entre los s con cinco puntos hay al menos $u-2H$ con todos los niveles disponibles, aplicando (2) en la raíz. Si $u=1$ la búsqueda de acompañantes es vacía y vale la misma estimación. En cada nivel tomar un acompañante de mínima distancia al pivote. La suma de distancias en índices es a lo sumo
$$
        u-1+R(s),\qquad R(s)=\sum_{l=1}^{\log_2u-1}2^l D_l(s).
$$
En efecto, un nivel j presente por primera vez en el bloque de longitud $2^r$ cuesta a lo sumo $2^r-2^j$ por divisibilidad. Este número es $2^j$ más la suma de $2^l$ desde $l=j+1$ hasta $r-1$. Por (2) la suma de R sobre todos los s buenos es a lo sumo $uH$.

Entre los s buenos existe uno con
$$
                   R(s)< 2u-2s+2H+2 .
$$
En efecto la suma de los lados derechos es al menos la de los últimos $u-2H$ índices, o sea $(u-2H)(u+3)>uH$. En esa elección la suma de las distancias **en los impares** de los $5+\log_2 u=d+1$ puntos a b es
$$
  \le 2(11u+u-1+R(s)) <2(14u+2H+1-2s)\le2b .
$$
Aquí $11=\sum_{j\in J}|j-1|$. Toda relación ternaria entre los puntos tiene suma de coeficientes par por ser impares. La desigualdad anterior obliga a que sea cero. Restando b se elimina cada acompañante por su valoración distinta e inferior a la del paso $2u$ del patrón. Finalmente los cinco originales eran afínmente disociados.

## 2. Consecuencia para la recurrencia

Sea P un fallo positivo mínimo en dimensión d tal que $|P|=2^d$, con alguna entrada impar, y escribir P como disjunción de O y $2E$. Los pares admiten la incorporación de cualquier impar, así que $d(E)\le d-1$ y $|E|\le m-1$. Poner $r=m-|E|\ge1$. Tenemos $|O|=m+r$.

Para cualquier conjunto disociado T de tamaño $d-1$ en E y cualesquiera dos impares distintos x e y en O, una relación en $2T\cup\{x,y\}$ obliga a que una de las cantidades $|x-y|/2,(x+y)/2$ sea suma ternaria en T. En particular la distancia en índices entre los dos impares extremos es a lo sumo $\sum T$. Por el primer apartado,
$$
                 \sum T\ge m+r+\lfloor u/3\rfloor .                      \tag{3}
$$
En efecto la distancia es $m+r-1+H$ y $H>u/3$.

## 3. Refuerzo finito a un octavo de m

Para $d\ge6$ se puede reemplazar (1) por
$$
                  H\le m/8 .
$$
En particular (3) se refuerza a $\sum T\ge m+r+m/8$. Usaremos $v=m/32=2^{d-6}$ en lugar de u para el tamaño de los bloques.

Hacer una tabla de 32 filas p y v columnas s, numeradas desde cero. Cada sitio es el impar $a-2pv-2s$. Para la fila p, definir como en §1 los índices disponibles, el indicador de fallo por falta de algún nivel $j<\log_2 v$ en esa fila, y el exceso $R_p(s)$. Si el sitio falta, definir ambos como cero. Escribiendo $B_p(s)$ para el indicador, (2) en cada fila y suma dan
$$
             \sum B_p(s)\le H,\qquad \sum R_p(s)\le vH.
$$

En cada columna sea L el conjunto de filas ausentes. Una opción para un pivote p consiste en siete índices $J\subseteq [0,31]\setminus L$ con $p\in J$ y 35 sumas de ternas distintas. Esta última condición equivale a la disociación afín. Poner
$$
            G(p,J)=2p+\sum_{i\in J}|i-p|.
$$
Si $B_p(s)=0$, se pueden tomar en la misma fila sus acompañantes de todos los niveles. Como antes, basta que
$$
  vG(p,J)+v-1+R_p(s)< a-2s .
$$
En efecto el presupuesto de las distancias dividido por dos es menor que el valor del pivote. Aquí $a-2s\ge 62v+2H+3$, porque el conteo parte de $32v+1$ impares presentes.

Sea $g_p(L)$ el mínimo de G entre las opciones para p, o infinito si no hay ninguna. Para $t\le61+2H/v$ entero positivo y $b>0$ la falta de toda extracción obliga para cada sitio a
$$
    b B_p(s)+R_p(s)/v\ge \min(b,\max(0,t-g_p(L))).
$$
Para las filas ausentes la derecha es cero. El [comprobador](../../experiments/963/tables.cpp) obtiene los siguientes mínimos exactos para las tres filas de parámetros, donde
$$
   D=\min_L\left(c|L|+\sum_{p=0}^{31}\min(b,\max(0,t-g_p(L)))\right).
$$

|t|b|c|D|
|---|---|---|---|
|61|4|10|44|
|65|6|13|75|
|68|8|18|108|

Se generan los septetos en orden creciente, eliminando sólo costes por encima de 84, irrelevantes para la tabla, y los que repiten alguna suma. Para cada p se ordenan por coste, de modo que basta la primera opción que no usa ninguna fila de L. Las máscaras de tamaño fijo se recorren por orden numérico, transfiriendo el bit más bajo al primer cero superior y compactando a la derecha los unos inferiores restantes. En cuanto al coste, detener una suma parcial cuando ya alcanza la mejor conocida, o un tamaño si sólo con $c|L|$ la alcanza, es seguro.

Sumando en las columnas se exigiría $vD\le(c+b+1)H$. Usar la primera fila para $H/v<2$, la segunda entre 2 y $7/2$, y la tercera desde $7/2$. En esta última la única posibilidad hasta cuatro sería igualdad con $H/v=4$, imposible pues para H positivo $\sum R_p(s)<vH$ por la suma geométrica de §1.

```sh
c++ -std=c++20 -O3 experiments/963/tables.cpp -o ./tables963
printf '61 4 10\n65 6 13\n68 8 18\n' | ./tables963 32
```

El criterio sigue siendo condicional. Si no hay base de tamaño d−1 entre los pares o si todas tienen suma suficiente, falta un argumento adicional.

## 4. División por el máximo común divisor de E

Normalizar P en §2 como primitivo, con máximo común divisor uno. Si existe T como allí, poner $g=\gcd(E)$. Si $g\ge2$, se obtiene para $d\ge6$
$$
             \sum_{t\in T} t/g \ \ge\  m+r+\lfloor m/24\rfloor .          \tag{4}
$$
La ganancia se aplica después de dividir la base. Fijando un impar y comparando con todos los demás como en §2, se pueden elegir signos en O para que todos estén en una misma clase módulo $q=2g$. Su residuo a es coprimo con q por primitividad. Para dos puntos orientados sólo sirve la diferencia en §2, pues $2a$ no es cero módulo q. Así, las distancias en pasos de q tienen cota superior $\sum T/g$. H cuenta ahora las ausencias entre los extremos orientados en esta clase.

Supongamos $H\le m/24=4v/3$. Invertir todos los signos si hace falta para que el máximo A sea al menos la mitad de la longitud del intervalo. Tenemos $A\ge q(32v+H)/2$. Usamos los sitios $A-q(pv+s)$ del §3. Una relación no equilibrada debe tener suma de coeficientes de magnitud al menos q. Con pivote $A-q(pv+s)$ basta por tanto
$$
     v\sum_{j\in J}|j-p|+v-1+R_p(s)< A-q(pv+s).
$$
Esta condición garantiza también que el pivote es positivo. El lado derecho es al menos $q(16v+H/2-pv-s)$. Si la expresión entre paréntesis es positiva se puede minorar con $q=4$.

Se repite la cuenta sustituyendo $2p$ en G por $4p$ y usando $t\le59+2H/v$. Si $t>g_p(L)$ y $R_p(s)/v<t-g_p(L)$, la desigualdad con 4 ya fuerza estrictamente positivo el paréntesis. Con $b=4,c=10$ en los tres casos se obtienen D iguales a 12, 16 y 20 para t igual a 59, 60 y 61. Aplicar la primera fila hasta $H/v<1/2$, la segunda desde aquí hasta $H/v<1$ y la tercera en lo restante. La desigualdad $vD\le 15H$ de nuevo es imposible, teniendo en cuenta que es estricta para H positivo. Como en §2 la distancia es $m+r-1+H$ y se deduce (4).

```sh
printf '59 4 10\n60 4 10\n61 4 10\n' | ./tables963 32 4
```

En (4) es equivalente tomar $g=\gcd(T)$ para cualquier T en cuestión, pues por maximalidad cada elemento de E es suma ternaria en T. Si P no se normalizó como primitivo pero contiene impares, basta quitar el máximo común divisor de P, que es impar y divide a g. El cociente de la suma por g queda inalterado y si tras la división el nuevo g es uno se tiene incluso la ganancia de §3. Observación motivada por la [revisión](../review-963-huecos.md).
