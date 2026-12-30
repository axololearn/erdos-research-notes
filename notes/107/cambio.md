# La saturación para heptágonos cambia sin cambiar el tipo de orden

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Prueba asistida por ordenador, fuera de Lean. El problema general de 33 puntos sigue abierto.

Para una configuración P en posición general sin heptágonos convexos, denotar por m(P) el mínimo número de heptágonos convexos tras añadir un punto arbitrario conservando la posición general. Se admiten puntos en el interior de los polígonos. La saturación de [Damásdi, Dong, Scheucher y Zeng](https://arxiv.org/abs/2312.01223) equivale aquí a $m(P)>0$.

**Teorema.** Hay una familia afín en el parámetro real t de configuraciones de 30 puntos con simetría rotacional de orden tres. En todo un entorno de cero se conserva la posición general, el tipo de orden etiquetado y la ausencia de heptágonos convexos. Sin embargo
$$
 m(P_t)=\begin{cases}
 0 & t<0,\\
 9 & t\ge0.
 \end{cases}
$$
Para t negativo en ese entorno, el centro da 31 puntos sin heptágonos. Para t no negativo cada punto que se añada fuerza nueve o más heptágonos con los otros seis vértices antiguos. Al añadir r puntos se fuerzan por tanto al menos $9r$ heptágonos.

La variación de alguna extensión de un tipo de orden al deformarlo es conocida, como en [Aichholzer, fig. 1.5](https://ddd.uab.cat/pub/llibres/2010/hdl_2072_199974/Documents05_vol2.pdf#page=16). Lo que se comprueba es que cambia la existencia de **alguna** extensión sin heptágonos, aun bajo simetría y con una sola órbita en movimiento. No se afirma prioridad general.

## 1. Las coordenadas

Usar una base de dos vectores unitarios con ángulo orientado de 120 grados. La rotación positiva de 120 grados se escribe $R(x,y)=(-y,x-y)$. Con cada punto de esta tabla tomar también sus dos rotados, en ese orden, numerando desde cero.

```text
    4197    228364
 -142109    -31271
  -33942   -350488
-16810548  6899740
 -208525    -34799
  230867    -12499
  106685    -12813
 -117246   -105859
  108970    140949
 6643693  -3897679
```

Se llama A a esta tabla y B a la que sustituye sólo la octava fila por $(-117171,-105991)$. Las realizaciones A y B ya tienen m igual a cero y nueve, respectivamente. Para acercarlas interpolar con A más $u(B-A)$. La recta por los puntos 21 y 7 pasa por el origen para $u=N/D=5721562/35002683$, al anularse su determinante. Poner
$$
                 P_t=DA+(N+t)(B-A)
$$
con las órbitas correspondientes. El factor D es un cambio de escala. La colinealidad al pasar por el origen no es una colinealidad de tres puntos de la base.

## 2. Verificación de m

[seam.py](../../experiments/107/seam.py) usa enteros y fracciones exactas. Calcula la tabla de signos de las ternas de $P_0$, rechazando cualquier cero. La compara con las de A, B y las dos muestras pequeñas del apartado siguiente. Para construir los subconjuntos convexos añade los índices sucesivamente en orden creciente. Cada nueva cuaterna debe tener producto positivo de las cuatro orientaciones, por [la dependencia afín](reemplazo.md). Es suficiente por Carathéodory. Obtiene 9935 hexágonos convexos y ningún heptágono. Identifica las seis aristas de cada hexágono por estar sus otros cuatro vértices estrictamente de un mismo lado. Para A y la muestra negativa comprueba además todas las cuaternas pertinentes al añadir el origen, que ninguna terna se alinea y que ningún hexágono se prolonga.

Se sigue el [barrido de celdas](celdas.md) con una implementación diferente. Un punto nuevo prolonga un hexágono si y sólo si está en el lado exterior de exactamente una de sus aristas. En efecto las aristas visibles desde el exterior son consecutivas y su cadena se sustituye en la nueva envolvente por dos aristas con el nuevo punto, perdiendo todos los vértices interiores de la cadena. Cada celda abierta de las rectas por parejas antiguas está junto a un intervalo abierto de al menos una de esas rectas. Es suficiente recorrer ambas orillas de cada recta h entre intersecciones sucesivas con las demás, incluidos los dos intervalos infinitos.

En h se parametriza desde su primer punto con dirección hacia el segundo. Para otra recta e el signo en cuestión es el de $a+b\lambda$, con a y b determinantes de diferencias. Se comienza con el signo de $-b$, o el de a si b es cero. Se ordenan las intersecciones por $-a/b$ y se actualizan simultáneamente todos los empates. Para cada orilla de h se fija su propio signo, sin variar los otros en el mismo intervalo. El signo negativo de e hace visibles los hexágonos cuyo interior queda a su izquierda y viceversa.

Se mantiene un contador binario por hexágono, con los tres bits repartidos en tres enteros grandes, en la misma posición para cada hexágono. La suma de una unidad en las posiciones de una máscara acarrea al segundo bit si el primero valía uno y al tercero si los dos valían uno. La resta pide préstamos cuando los bits valían cero. Las cuentas permanecen entre cero y seis. La intersección de las posiciones cuyo primer bit es uno y cuyos otros dos son cero da el número de heptágonos en ese intervalo.

## 3. Por qué bastan dos muestras pequeñas

En cada coordenada de $P_t$ los coeficientes enteros constante y lineal son menores en módulo que $2^{80}$, comprobado en el programa. Un determinante de dos diferencias tiene grado a lo sumo dos y coeficientes de módulo menor que $2^{165}$. Para comparar dos intersecciones, conocidos los signos de sus denominadores, basta el signo de una diferencia de productos de tales determinantes. El grado es a lo sumo cuatro y el módulo de cada coeficiente es menor que $2^{334}$. Esto abarca las ternas antiguas y los determinantes con el origen.

Para $0<|t|\le 2^{-400}$ todo polinomio no nulo de esos tipos conserva en cada semieje el signo de su término no nulo de menor grado. Tras extraer esa potencia de t el coeficiente entero inicial tiene módulo al menos uno y los términos restantes suman en módulo menos de $4\cdot2^{334-400}$. Los polinomios idénticamente nulos conservan sus empates. En consecuencia se conservan todos los resultados del barrido y de la extensión por el origen dentro de cada semientorno. Los signos de las ternas antiguas son comunes a ambos y al propio cero. Se evalúa en $t=\pm2^{-400}$ multiplicando todas las coordenadas por $2^{400}$, y en cero directamente.

## 4. Reproducción

Desde la raíz, con Python 3.11 o posterior y las aserciones activas, ejecutar

```sh
python3 experiments/107/seam.py
```

Las últimas cinco filas corresponden en orden a A, B, muestra negativa, muestra positiva y cero. Los conteos de intervalos incluyen ambas orillas y repeticiones de celdas.

```text
seam 5721562/35002683
hex 9935
intervals 330660 best 0
intervals 330660 best 9
intervals 330660 best 0
intervals 330660 best 9
intervals 330642 best 9
```
