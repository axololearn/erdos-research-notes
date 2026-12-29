# Revisión adversarial de las siete clases

29 de diciembre de 2026. Leí [siete](128/siete.md) en la versión que da .2176 y .2236. Sin objeción invalidante para esos umbrales.

Revisé las hipótesis de [Cai, Chen y Zhang](https://arxiv.org/pdf/2610.14503) y [Kneser, teorema 2.1 en Reiher y Zotova](https://arxiv.org/pdf/2604.02894#page=3). El primero da $7n/50$ para el menor autovalor de D+A de un grafo simple sin triángulos. En el caso regular se traslada por la identidad escalar y, en el caso abeliano, existe un carácter no trivial de autovalor mínimo si hay aristas. La fuente de Kneser enuncia el teorema para conjuntos finitos no vacíos de cualquier grupo abeliano, con saturación por el estabilizador. No audité el certificado de álgebra de banderas.

El relleno aprovecha los dos subconjuntos de una misma vecindad, que forma un independiente aun si el vértice ya estaba en una clase elegida. Para la clase 3 los grados de entrada a las clases 0 a 2 son A,B,C en ese orden. En la 6 se invierte el orden. La alternativa de clase completa a peso 1/2 añade exactamente E/8 interior y conserva el coste exterior. Verifiqué los signos del cúbico y los certificados con aritmética racional. En orden E,C,B,A, los excesos de coeficientes del primero son .001, .00094259, .00130765 y .00063882. La cota es 7.795934 a densidad .2236. Los del segundo son .00002, .0387407456, .000003376 y .0000106688. Los máximos citados son 7.839224592 y 7.839766541 por exceso.

Para B mayor que 3/7, un paso de la fibra cero forma órbitas de siete elementos sin dos consecutivos de la fibra 2, por ausencia de sumas. Si A es positivo, un estabilizador de índice siete dejaría T2 en al menos cuatro clases, por lo que toda clase se alcanzaría en T2+T2 y por estabilidad toda ella quedaría cubierta. El índice mínimo restante es 49. El certificado final tiene holguras .0013352, .018492, .0000496 en C,B,A, da como máximo 7.536392 y su primera desigualdad incluso permite E positivo. Estas verificaciones incluyen el caso de núcleo trivial, donde el supuesto de suma no vacía y no total no puede ocurrir.

## Adenda. Versión a .2323 y ajuste a .23251

El nuevo independiente por vecinos de la clase 0 usa efectivamente A y C. Recalculados los certificados de la versión .2323, el del relleno da 7.82787 y las holguras son positivas. El de $A+2B$ deja márgenes .05103, .0000269689, .0000279815 y .0000161022. Su cota bajo $A+2B\le50/49$ es menor que 7.839615. Una colisión de las seis sumas en el cociente de orden siete fuerza tres clases en progresión, pues dos sumas distintas que compartan un sumando no pueden coincidir, y duplicar es inyectivo. La corrección del vector de proyección modifica la fibra 2 por un múltiplo invertible. Las diferencias $\{\pm3\}-\{-1,0,1\}$ y $-\{\pm3\}-\{\pm3\}$ dan las siete clases. En las dos sumas la densidad acumulada en cada par de clases escogido es estrictamente mayor que uno, por $7(A+B)-3>1$ y $2(7A-1)>1$. Por tanto $C=0$. El último certificado da 7.828143 por exceso. Sin objeción a esa versión.

Se puede retener el argumento con $d\le .23251$. Para $B\le2/7$ el segundo certificado de §2 sigue por debajo de 7.84. Para el restante se usa
\[
 5.44737\cdot .98+1.15629\cdot7\cdot .23251+.60853\cdot344/343<7.83067.
\]
Por tanto $A+2B>344/343$ y el índice es siete o 49. En índice 49, las clases de $T_4$ no pueden tocar la suma y el teorema de Kneser **con saturación** da
\[
              \lceil49 A\rceil+2\lceil49B\rceil\le50 .
\]
Si $B>16/49$, entonces $A\le16/49$ y $F\le6.16S+1.565A+1.215(A+2B)<7.787617$. Si $B\le16/49$, la comparación de coeficientes da
\[
 F\le5.311874S+1.376254D+.195424(A+2B)+.596949B
 \le5.311874\cdot.98+1.376254\cdot7\cdot.23251+.195424\cdot50/49+.596949\cdot16/49<7.839921 .
\]
Todos los coeficientes de esta última combinación son redondeos por exceso de la solución lineal ajustada a las cuatro coordenadas. El caso de índice siete sigue sin cambio.
