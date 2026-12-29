# Grado ocho y el límite del levantamiento con dos signos

29 de diciembre de 2026 UTC. Resultado para la [variante perfecta de Erdős 810](perfectas.md). En ella $f(d)$ es el mínimo número de vértices por lado de un grafo bipartito d-regular con una coloración propia de d colores y todos sus ciclos de cuatro multicolores. El [resumen de Gyárfás, Sárközy y Wagner](https://eurekamag.com/research/102/778/102778796.php) da $f(4)=8$ y valores o cotas hasta siete. Las búsquedas por título, grado ocho y construcciones con signos no localizaron un valor para ocho. No se tuvo acceso al texto íntegro y no se certifica prioridad.

**Teorema.** Se tiene $f(8)=16$.

## 1. Construcción

Sea $G=\mathbb F_2^3$. Usar números de 0 a 7 para sus vectores de tres bits, suma bit a bit módulo dos y producto escalar en $\mathbb F_2$. A cada color $c\in G$ asignar el vector $v_c$ por orden
$$
                  (v_0,\ldots,v_7)=(0,1,3,6,7,4,5,2).
$$
Cumplen
$$
                (c+d)\cdot(v_c+v_d)=1\qquad(c\ne d).                   \tag{1}
$$
Para comprobar (1), para cada diferencia $h=c+d\ne0$ en las filas siguientes se leen los ocho bits $h\cdot v_c$ por orden de c. Basta ver que cambiar c por $c+h$ invierte el bit.

| h | Bits |
|---:|---|
| 1 | 01101010 |
| 2 | 00111001 |
| 3 | 01010011 |
| 4 | 00011110 |
| 5 | 01110100 |
| 6 | 00100111 |
| 7 | 01001101 |

A ambos lados tomar $G\times\mathbb F_2$. Desde la fila $(r,e)$ trazar la arista de color c hasta
$$
                       (r+c,\ e+v_c\cdot r).                           \tag{2}
$$
Cada color define una biyección y colores distintos dan columnas distintas en una misma fila. Las aristas de color c en dos filas $(r,e),(s,f)$ con $r=s$ no pueden tener cruzadas presentes, porque en el bloque de destino $r+c$ sólo se permite el color c. Para $r\ne s$ el único color posible en cualquiera de las dos cruzadas es $d=c+r+s$. Si ambas estuvieran presentes,
$$
             e+v_d\cdot r=f+v_c\cdot s,\qquad
             f+v_d\cdot s=e+v_c\cdot r .
$$
Sumando, $(v_c+v_d)\cdot(r+s)=0$, contradiciendo (1). Por tanto (2) es admisible y $f(8)\le16$. La [cota general por paridad de ciclos](perfectas.md) da $f(8)\ge16$.

El [verificador](../../experiments/810/order16.py) comprueba adicionalmente la coloración sin usar (1) para decidir si los rectángulos son válidos. Desde la raíz ejecutar

~~~sh
python3 -B experiments/810/order16.py
~~~

Se examinan las 14400 elecciones de dos filas y dos columnas. Las 672 que están llenas tienen cuatro colores. Hay ocho parejas de filas con cero columnas comunes y las otras 112 tienen cuatro. El programa recorre también las permutaciones de G que fijan cero. Ocho verifican (1).

## 2. Por qué no basta aumentar el número de bits

Considerar d bloques de dos filas y d bloques de dos columnas. Cada color c da una permutación $\pi_c$ de los bloques y una biyección de las dos filas de cada bloque i sobre las dos columnas de $\pi_c(i)$. Exigir que cada posición de la matriz de bloques reciba exactamente un color. Las biyecciones entre dos elementos se escriben como sumas de un bit $\epsilon_c(i)$. El esquema incluye (2) y admite bits arbitrarios que dependan de i y c.

**Proposición.** Si para toda pareja de colores distintos la permutación $\pi_b^{-1}\pi_c$ es una involución, una coloración B de esta forma requiere $d\le8$. En particular no funciona con las traslaciones de $\mathbb F_2^t$ en los bloques para $t>3$, aun permitiendo funciones no lineales para los bits.

**Prueba.** Escribir $U_c$ para la matriz con entradas $(-1)^{\epsilon_c(i)}$ en las posiciones $(i,\pi_c(i))$ y cero en las demás. Es ortogonal. Para $b\ne c$ el soporte de $U_c U_b^\top$ es un emparejamiento sin puntos fijos en los bloques. Si intercambia i y j, hay en las dos filas de bloques i y j dos posiciones opuestas de color c y las cruzadas de color b. Las dos aristas de c, una desde cada bloque, admitirían ambas cruzadas para alguna elección de los bits iniciales si la suma de los cuatro bits de las biyecciones fuese cero. En efecto las dos ecuaciones para la suma de los bits iniciales coincidirían, igual que en (2). Por tanto esa suma es uno, o equivalentemente
$$
                   U_c U_b^\top+U_b U_c^\top=0.                       \tag{3}
$$
Multiplicar todas las matrices por la derecha por la transpuesta de la primera. Se conserva (3) y una matriz pasa a ser I. Las $d-1$ restantes son ortogonales antisimétricas, cuadran a $-I$ y anticonmutan dos a dos.

Si $d\ge2$ ha de ser par por la existencia de una antisimétrica invertible. Escoger las primeras $d-2$ de las restantes y tomar los $2^{d-2}$ productos de subconjuntos en orden fijo, incluido I. Todo producto no vacío tiene traza cero. Para longitud par, conjugar por un factor del producto cambia el signo. Para longitud impar, usar una de las $d-1$ matrices que no está en el producto. El producto de la transpuesta de uno de los productos con otro distinto es, salvo signo, un producto no vacío por las relaciones obtenidas. De aquí la ortogonalidad mutua para el producto de Frobenius. Por dimensión,
$$
                           2^{d-2}\le d^2.
$$
Para d par mayor que ocho ya falla, empezando en diez, pues la izquierda se cuadruplica al sumar dos y la derecha crece menos. Esto demuestra la proposición.

La prueba es un argumento de dimensión para matrices que anticonmutan, emparentado con las familias de Hurwitz y Radon. No supone que todas las coloraciones cuyo orden sea $2d$ lleven bloques de dos ni que sus permutaciones relativas sean involuciones.
