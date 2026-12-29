# Dos pérdidas con etiquetas de diferencia y sin repeticiones de traslaciones

Corolario complementario a la [cota del término constante](constante.md), 29 de diciembre de 2026 UTC. Construimos ejemplos en los que $r=q/2$, $m=r/2+1$, $L=1$ y se pierden dos columnas, aunque $\lfloor r/m\rfloor=1$. Funcionan con etiquetas que permiten desarrollar un diseño. Es una delimitación del resultado parcial, no una solución de Erdős 734.

Sea $F$ un cuerpo de orden $r=8^e$ con e impar. Identificamos su subcuerpo de ocho elementos con $\mathbb F_2[\theta]/(\theta^3+\theta+1)$. Para una etiqueta $[j]$ con $0\le j\le7$, leer sus bits desde el menos significativo como coeficientes en $1,\theta,\theta^2$. Por ejemplo $[3]=\theta+1$. Escribiremos 0 y 1 sin corchetes.

El grupo de columnas es $\mathbb F_2\times F$ y el de etiquetas es el aditivo de F. Las filas serán ciertos $i\in F$ con coeficientes $c_i$. Definimos
$$
 a_i(b,x)=ix+bc_i,\qquad t_{ij}=(1,(c_i+c_j)/(i+j)).
$$
Para $i\ne j$ las fibras de la diferencia de etiquetas tienen exactamente dos elementos, y el otro elemento de la fibra de h es $h+t_{ij}$. La condición $L=1$ equivale a que no haya tres puntos alineados entre los $(i,c_i)$, puesto que la segunda coordenada de $t_{ij}$ es la pendiente.

## Elección de las filas

En el subcuerpo usamos las cinco filas siguientes, con los valores expresados por los índices binarios.
 
| i | 0 | 1 | 2 | 3 | 5 |
| --- | --- | --- | --- | --- | --- |
| $c_i$ | 0 | 0 | 4 | 5 | 6 |

Las filas ordinarias se sitúan en $C(x)=[3]x(x+1)$, con las únicas excepciones $i=[2],[3]$, que usan $c_i=i^2$. Para completar la elección fuera del subcuerpo, en la recta proyectiva sobre F consideramos las involuciones
$$
 S(x)=x+[7],\qquad T(x)=[2]+\frac{[3]}{x+[2]},\qquad U(x)=[3]+\frac{[5]}{x+[3]}.
$$
En la ordenación de los puntos del subcuerpo dada por
$$
 (0,[7],[2],1,[3],\infty,[4],[6],[5])
$$
actúan sobre el índice $a\in\mathbb Z/9$, empezando en cero, por $1-a$, $7-a$ y $-a$, respectivamente. Esto se comprueba sustituyendo los nueve valores. Una transformación fraccionaria lineal queda determinada por tres imágenes, luego las mismas relaciones de grupo valen sobre todo F. El grupo es diedral de orden 18, con rotación $R=S\circ U$. Cada reflexión tiene un único punto fijo del subcuerpo y ninguno fuera de él. En efecto, todas las reflexiones son conjugadas a S por potencias de R, y S fija sólo el infinito.

En cada órbita exterior elegimos una de las dos órbitas bajo R. Son distintas, pues si $Sx=R^a x$ la reflexión $R^{-a}S$ fijaría x. Cada reflexión intercambia las dos mitades. Tomamos las filas de la mitad elegida con coeficientes $C(i)$. En total hay $5+(r-8)/2=r/2+1$ filas.

## Verificación de pendientes

La tabla de cinco puntos no tiene triples alineados, como se comprueba directamente. En la parábola tampoco los hay. Una secante de la parábola por x e y pasa por una excepción $(u,u^2)$, con $u=[2]$ o $[3]$, exactamente cuando
$$
 (x+u)(y+u)=u^2+u+u^2/[3].
$$
El segundo miembro vale $[3]$ y $[5]$, respectivamente, de modo que $y=T(x)$ o $y=U(x)$. Si x está fuera del subcuerpo, y también lo está y no fue elegida junto a x. La recta de las dos excepciones corta a la parábola donde $x^2+[7]x+[2]=0$. Este polinomio no tiene raíces entre los ocho elementos del subcuerpo por sustitución, por lo que sus raíces de grado dos no están en una extensión de grado impar. Esto verifica $L=1$.

## Verificación de los soportes

En la mitad $b=0$ todas las filas están activas salvo que la fila 0 falta en $x=0$ y la fila 1 en $x=1$. En la mitad $b=1$ se activa sólo la pareja $\{0,1\}$ en los sitios 0 y 1. Por cada fila $i\ne0,1$ se activa la pareja $\{0,i\}$ en el sitio $c_i/i$ y $\{1,i\}$ en el sitio $1+c_i/(i+1)$. Son precisamente las imágenes de las pérdidas de cada pareja.

Para las filas $[2],[3],[5]$ estas parejas de sitios son $([2],[4])$, $([3],[6])$ y $([7],[5])$. Para las filas elegidas fuera del subcuerpo son $a=[3]\,(i+1)$ y $a+[2]$. El cambio $i\mapsto S(i)$ intercambia estos dos valores porque $[3][7]=[2]$. Se eligió exactamente una fila por pareja de S en el exterior, y el mapa $i\mapsto[3]\,(i+1)$ permuta el exterior. Así se agotan los sitios de la segunda mitad sin colisiones y se cumple la identidad de [rigidez](rigidez.md) para cada pareja. Ninguna columna de la segunda mitad está completa, luego hay exactamente $r-2$ completas.

El [programa](../../experiments/734/etiquetas.py) comprueba la acción de las involuciones, las pendientes y la identidad de soportes para r igual a 8 y a 512. Para ejecutarlo desde la raíz de la investigación usar `python3 -B experiments/734/etiquetas.py`.
