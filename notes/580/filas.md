# Dispersión sólo entre los altos

29 de diciembre de 2026. Combina el [injerto](injerto.md), los recuentos de [irregular](irregular.md) y la [urna sin reposición](urna.md). [Fuentes](frontera.md). Se eliminan las comparaciones entre ordinarios y el límite del número de puntos con pérdidas. Se toleran además filas muy próximas de los altos.

## 1. Condición

Sean H y O disjuntos, con k puntos cada uno. En H el grado total es al menos k. Se exigen grados cruzados en ambos sentidos al menos d, donde $1\le d\le k/2$, y grado mínimo interno en H al menos $k-d-e$, donde $e\ge1$. Llamar deficientes a los altos x con $h_x=|N_H(x)|<k-d$.

Fijar $t\ge1$ y $u\ge0$ enteros. Para cada deficiente x, exigir que haya **a lo sumo u** altos y diferentes de x con
\[
                  |N_H(y)\setminus N_H(x)|<t.                      \tag{1}
\]
Son los padres que no se usarán al estimar la dispersión hacia x.

Definir los enteros
\[
 R=\min\{k-2d-2e+3,\;\max(\lceil k/2\rceil-d-1,k-3d+4)\}-2u,
 \qquad h=k-d-e.                                                  \tag{2}
\]
Suponer $h\ge1$, $1\le R\le h+t$. Basta la desigualdad
\[
             k\sum_{j=0}^e\binom{t}{j}\binom h{R-j}
                   < \binom{t+h}{R}                              \tag{3}
\]
para garantizar todos los árboles de k vértices. Un coeficiente imposible vale cero. El criterio también funciona si a cada x deficiente se le da un t y un u propios y se suman sobre los deficientes los cocientes de las sumas de (3) entre los coeficientes de la derecha, pidiendo un total menor que uno. Puede usarse $h_x$ en lugar de h en el cociente si se reemplaza e en el límite de la suma por $k-d-h_x$.

## 2. Crecimiento

Sea T el árbol, $a\le b$ los tamaños de sus clases A y B, $\ell$ las hojas y N el árbol de no hojas. Podemos suponer $k\ge3$. Si $\ell\ge d+e-1$ basta colocar N dentro de H por grado mínimo y añadir las hojas al final.

Si $\ell\ge d-1$, fijar una primera no hoja en H. Se usarán $m=k-\ell\le k-d+1$ puntos en H incluyendo esa primera posición. Si $\ell<d-1$, insertar el prefijo de [injerto §§2–3](injerto.md). Sus n posiciones de H y s posiciones de O se pueden fijar sin azar porque ambas cantidades son a lo sumo d. Ahora se usarán $m=k-d+1$ posiciones en H, incluidas las n ya ocupadas.

En los dos casos se continúa dentro de H, poniendo los hijos pendientes de cada padre de una vez mediante una lista uniforme sin reposición de vecinos aún libres. Al comenzar un lote se comprueba su tamaño y se detiene todo el proceso si faltan plazas. Una vez hecha esta continuación las hojas no insertadas aún tienen padre de grado total al menos k y se añaden directamente.

## 3. Extracciones anteriores al primer fallo

El primer fallo sólo puede ocurrir en un deficiente x. Descontar los hijos del mismo x y de los u altos de (1). Cada uno es padre en un único lugar del árbol. Los demás hijos de la continuación se llaman contables para x. Se necesita una cota sobre cuántas extracciones contables se habrían visto antes del fallo, que puede no ser el último lote.

Si L es el tamaño de la continuación, sea W la cota que se dará para el número de hijos descontados **en los lotes ya atendidos y en el que falla**, con tamaño del último incluido. Para el cálculo de probabilidad se prolongará la urna hasta un horizonte de $L-W$ extracciones aun si el fallo ocurrió antes. En particular no se afirma que el fallo deba ocurrir después de ese número de pasos.

En cualquier caso la suma de grados de $u+1$ puntos del árbol es a lo sumo $2u+\ell$ por el exceso sobre dos. Sin prefijo se puede tomar entonces
\[
 L-W\ge k-\ell-1-2u-\ell\ge k-2d-2e+3-2u.
\]
Con prefijo se tiene $L=m-n\ge k-2d+2$, de modo que $L-W\ge k-3d+4-2u$. Además, con J como en [irregular §5](irregular.md), de las L posiciones pendientes son de A exactamente $L_A=b-d+1+J$. Para ocupar una de ellas hay que ser hijo de un punto de B que no esté en el prefijo S. Esos padres tienen exceso total de grado sobre dos a lo sumo J. Por tanto se pueden descontar a lo sumo $2(u+1)+J$ hijos de A, y aun descontando todos los de B,
\[
                 L-W\ge b-d-1-2u.
\]
Tomamos la mejor cota en cada caso, que alcanza R.

## 4. El horizonte

Vigilar un deficiente x. Se cuentan como marcas las posiciones de H usadas fuera de $N_H(x)$. Si van i extracciones contables y j marcas **en total**, en otra extracción contable quedan al menos $t-j$ posiciones posibles fuera y a lo sumo $h_x-i+j$ dentro. Es una cota conservadora porque entre las posiciones ya ocupadas se contaron sólo i en la segunda resta. La urna de t marcas y $h_x$ fichas sin marcar va dominada por la cuenta real de marcas al avanzar un paso por extracción contable. Los pasos no contables pueden aumentar, pero nunca disminuir, la cuenta real. La comparación se aplica hasta el comienzo del lote de x o hasta que se complete R, lo que ocurra antes, y se puede completar la urna posteriormente.

Sea $i$ el número de extracciones contables al fallar x y $l$ el tamaño del lote. Sea $n_0=m-L$ el número preasignado en H. Si $i<R$, hay a lo sumo $n_0+i+W-l$ posiciones ya usadas, así que de fallar el lote se obtiene
\[
              j<n_0+i+W-h_x\le m-h_x-(R-i).
\]
Las $R-i$ extracciones adicionales en la urna aún dejarían menos de $m-h_x$ marcas. Si $i\ge R$, la cuenta real antes del fallo ya satisface $j<m-h_x$ y domina a la de las primeras R extracciones de la urna. En ambos casos la urna completa tiene a lo sumo $m-h_x-1\le k-d-h_x$ marcas. Así la suma de riesgos de §1 basta por unión de sucesos. Usar h y e en todos ellos es válido por la monotonía explicada en [urna §4](urna.md).

## 5. Una aplicación con pérdidas de orden lineal

Para $k\ge4096$ múltiplo de 800 tomar
\[
            d=k/4,\quad e=k/100,\quad u=k/32,\quad t=k/8.
\]
En realidad la misma aplicación vale usando partes enteras de e y u y techo de t, siempre que k sea múltiplo de cuatro. La última versión evita el requisito de divisibilidad por 800. El menor término de (2) se alcanza por $k-3d+4$ antes de restar $2u$, luego $R\ge3k/16$. La fracción de marcas es al menos $1/7$ porque $h\le3k/4$, y $e/R\le4/75$. Por [Hoeffding](https://www.cs.rpi.edu/academics/courses/spring06/random/hoefding.pdf) para muestreo sin reposición, la suma de riesgos es a lo sumo
\[
             k\exp\big(-2R(1/7-4/75)^2\big)
                 \le k\exp(-.003 k)<1.
\]
La última función decrece en el rango y $e^{12}>4096$, usando aquí la base de la exponencial. Queda permitida una pérdida de hasta el uno por ciento de k en **cada** uno de los puntos de H y hasta $k/32$ fallos de dispersión por fila deficiente. No se pide dispersión en el cruce con O. En un d mucho menor conviene aplicar antes los resultados conocidos de [empaquetamiento de bosques](frontera.md).
