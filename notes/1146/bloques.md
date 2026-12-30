# Qué revelan varias franjas de bits sobre un conjunto con frontera pequeña

30 de diciembre de 2026 UTC. [Problema 1146 y trabajos previos](frontera.md). Trabajamos en la reformulación cíclica de Davis y machbel. Sea $x$ uniforme en $\mathbb Z/2^k$, sea $f=1_X$ de media $\beta$, y pongamos
$$
 G_k=\{0\}\cup\{2^a3^b:0\le a,b,\ 2^a3^b\le2^k\},\qquad
 B=(X+G_k)\setminus X,\qquad \epsilon=\Pr(x\in B).
$$
Los exponentes son enteros. Numeramos los k bits desde el menos significativo, empezando en cero.

## 1. Resultado

Existen constantes absolutas $c,C>0$ tales que, para k grande, si $\beta=1/2$ y Z registra los bits en cualquier unión prefijada de m franjas de longitud a lo sumo $c\log_2 k$ cada una,
$$
               \mathbb E\left|\mathbb E(f\mid Z)-1/2\right|
                    \le C m\epsilon .                              \tag{1}
$$
Las posiciones y las separaciones son arbitrarias. En particular, la mejor probabilidad de adivinar con esos datos si $x\in X$ no supera $1/2+Cm\epsilon$.

Otra versión permite d consultas adaptativas, una franja por consulta y el mismo límite de longitud. La franja pedida ha de estar sin leer y debe haber $\lfloor\sqrt k\rfloor$ bits **aún sin leer** inmediatamente por encima. Cada decisión depende sólo de las respuestas previas. Entonces (1) vale con m sustituido por d y Z el registro completo. La condición se comprueba en el momento de cada consulta. Se pueden reutilizar los bits auxiliares y leerlos después.

Las dos estimaciones antes de absorber los errores valen para cualquier densidad. Se da una estimación local para la segunda. El ejemplo del §5 explica por qué la misma estimación local no se obtiene sencillamente invirtiendo el orden de los bits.

## 2. Consulta con espacio libre encima

Fijemos un cilindro A definido por valores de algunos bits. Pedimos la franja $I=[i,i+r)$, $M=2^r$, con $I$ y las L posiciones contiguas superiores sin fijar en A, donde $L=\lfloor\sqrt k\rfloor$. Escribamos $p_v$ para la media de f condicionada por A y valor $v$ de I. Usaremos $M\le L^\eta$ con $0<\eta<1$ fijo suficientemente pequeño. Si $\bar p$ es el promedio de los $p_v$, entonces
$$
 \frac1M\sum_v |p_v-\bar p|
       \le 2\Pr(B\mid A)+2\cdot 2^{-L/2}.                          \tag{2}
$$

Para cada $s\bmod M$ hay un h con $|h|\in G_k$, $h\equiv s2^i\bmod 2^{i+r}$ y $|h|\le 2^{i+r+L/2}$. Para cero tomar cero. Si $s=2^a u$ con u impar, representar u módulo $2^{r-a}$ por $\pm 3^b$ con $0\le b\le M$. En efecto, para $j\ge1$ se tiene $v_2(3^{2^j}-1)=j+2$ por factorización sucesiva desde 9. Para módulo $2^t$ con $t\ge3$ se obtienen $2^{t-2}$ potencias distintas y el negativo duplica su número por reducción módulo ocho. Para t menor se verifica directamente. Tomar $h=\pm 2^{i+a}3^b$. La cota se cumple para k grande ya que $M\log_2 3\le L/2$.

Trasladar por h **dentro** de las $r+L$ posiciones libres, con vuelta al principio de esa palabra y sin cambiar los otros bits. Es una permutación T de A, y envía cada sección v a la sección $v+s\bmod M$. Por la uniformidad de la palabra, salvo proporción a lo sumo $2^{-L/2}$ concuerda con la suma verdadera en el grupo. Si $h>0$, las transiciones de uno a cero de f, salvo esas excepciones, terminan en $A\cap B$. Si $h<0$, usar $T^{-1}$ para la misma cuenta. Como una permutación iguala los números de transiciones en los dos sentidos,
$$
 \frac1M\sum_v |p_v-p_{v+s}|
     \le \mathbb E(|f(Tx)-f(x)|\mid A)\le 2\Pr(B\mid A)+2\cdot2^{-L/2}.
$$
Promediar en s y usar la desigualdad triangular prueba (2).

En el árbol de consultas los cilindros en cada profundidad son disjuntos y forman una partición si se prolongan las hojas sin pedir nada. Por (2) el cambio absoluto medio de la predicción en cada nivel es a lo sumo $2\epsilon+2\cdot2^{-L/2}$. Sumar en los d niveles da la segunda versión antes de absorber los errores.

## 3. Consulta prefijada con espacio libre debajo

Se considera una partición por valores de bits anteriores, ahora en **las mismas posiciones** para todos los x. La franja I es también común y las L posiciones inmediatamente inferiores a I están libres, así como I. Usamos el hecho de que $\alpha=\log_2 3$ tiene medida de irracionalidad finita, por [Baker](https://doi.org/10.4064/aa-21-1-117-129), usado en la [proposición 3′ de machbel](https://github.com/machbel/erdos-1146/tree/e957d34e9a51a6f660a0cec86cba18e356e8bee6). Es decir, para alguna constante $D>1$ y todo entero $q\ge1$,
$\|q\alpha\|\gg q^{-D}$.

Para $0<s<M$ hay $h\in G_k$ múltiplo de $2^{i-L}$ con
$$
                          |h-s2^i|\le 2^i L^{-\eta}.               \tag{3}
$$
En efecto, Dirichlet da $a/q$ reducida con $q\le Q=\lfloor L/4\rfloor$ y $|q\alpha-a|\le 1/Q$. Así $q\gg Q^{1/D}$. Los $b\alpha\bmod 1$ para $0\le b<q$ se apartan en a lo sumo $1/Q$ de una malla de paso $1/q$. Aproximar $\log_2 s\bmod 1$ y escoger el entero e con
$|e+b\alpha-i-\log_2 s|\ll L^{-1/D}$. Entonces $e\ge i-L\ge0$, y $h=2^e3^b$ satisface (3) tomando $0<\eta<1/(3D)$. El error es menor que $2^i$, luego $h<2^{i+r}\le2^k$. Para $-M<s<0$ usar el negativo de la elección para $-s$, y para cero usar cero.

Escribamos $A$ para un cilindro de la partición. Para cada s con $|s|<M$ y v con $0\le v,v+s<M$, la suma de $s2^i$ lleva la sección $A_v$ sobre $A_{v+s}$. Corregirla por $h-s2^i$ **módulo sólo la palabra de L bits inferiores contiguos**. Esta biyección de secciones coincide con $x\mapsto x+h$ salvo proporción a lo sumo $L^{-\eta}$ de $A_v$. Luego
$$
 |p_v-p_{v+s}|
 \le \mathbb E(|f(x+h)-f(x)|\mid A_v)+ L^{-\eta}.
$$
Al ponderar por $\Pr(A)/M$ y sumar en A y en los v admisibles, la primera parte queda acotada por $2\epsilon$, pues h es común y la traslación en todo el grupo es una permutación. La cuenta global vale para los dos signos. La suma sobre $|s|<M$ cuenta cada par ordenado de valores una vez. Dividiendo esa suma por M se obtiene
$$
 \sum_A\Pr(A)\frac1M\sum_v |p_v-\bar p|
 \le\sum_A\Pr(A)\frac1{M^2}\sum_{v,w}|p_v-p_w|
 \le 4\epsilon+2 L^{-\eta}.                                       \tag{4}
$$
Las medias dependen de A. No se hizo una cota de la segunda expresión por separado en cada A.

## 4. Ensamblaje

Tomar $c=\eta/3$ de modo que $2^r\le L^\eta$ para k suficientemente grande. Supongamos primero $1\le m\le k^{1/3}$. Unir solapamientos y redividir cada componente en franjas de longitud a lo sumo $\lfloor c\log_2 k\rfloor$ no aumenta el número. Quedan al menos $k-mc\log_2 k$ posiciones libres repartidas en a lo sumo $m+1$ huecos, alguno con al menos L posiciones. Usar un hueco así. Leer las franjas a su izquierda de menor a mayor posición y las de su derecha de mayor a menor. En la primera fase siempre se pueden usar las L posiciones superiores del §2 y en la segunda las L inferiores del §3. Los bits leídos a la izquierda del hueco no invaden ninguno de esos últimos auxiliares. Por la desigualdad triangular obtenemos para toda $\beta$
$$
 \mathbb E|\mathbb E(f\mid Z)-\beta|\le m(4\epsilon+2 L^{-\eta}+2\cdot2^{-L/2}).
$$

Para $\beta=1/2$ basta la cota previa $\epsilon\ge k^{-o(1)}$ de [Davis](https://itsdavis.com/solved-conjectures/results/erdos-1146-expansion/subspace/) o la versión efectiva de [Javi Lopez](https://github.com/Javilop/erdos-1146-digit-changes/tree/838096717f84f80472f8470f37ebc675e400031f), que absorbe los errores tanto aquí como en §2. También permite emplear la cota trivial cuando $m>k^{1/3}$. Esto prueba (1). El uso de esa cota sólo es necesario para quitar los términos de error y abreviar la discusión de m grande.

## 5. Un obstáculo a la lectura adaptativa en la otra dirección

Sea $i=\lfloor k/2\rfloor$ y fijemos a cero todas las posiciones desde $i+1$ en adelante. Así $A=[0,2^{i+1})$. Tomar $X=[2^i,2^{i+1})$. El mayor elemento de $G_k$ estrictamente menor que $2^k$ dista del extremo al menos $\gg 2^k k^{-D}$, aplicando la cota de §3 a $k-a-b\alpha$ si $b>0$ y tratando las potencias de dos directamente. Para k grande, ningún desplazamiento positivo menor que $2^k$ desde X da la vuelta al grupo. Por tanto $A\cap B=\varnothing$, pero leer el bit i cambia la predicción en $1/2$ en todo A. Invalida la extensión de **(2)** a una franja con espacio libre sólo debajo. Se refiere a la estimación local para densidad arbitraria, no al enunciado de Erdős.

## 6. Alcance

Si hubiera conjuntos de media densidad con frontera que tiende a cero, sus respuestas sobre toda familia de $o(1/\epsilon)$ franjas prefijadas tendrían poca capacidad predictiva sobre la pertenencia a X. La cantidad acotada es el sesgo de una predicción a partir de Z. No se afirma que tras cambiar los bits observados f apenas varíe en cada fibra de los demás bits. El [resultado O5′](https://github.com/machbel/erdos-1146/blob/e957d34e9a51a6f660a0cec86cba18e356e8bee6/notes/cyclic_reformulation.md) estudia la aproximación periódica y la frontera tras proyectar. La estimación aquí permite varias posiciones dispersas y determinadas elecciones dependientes de los datos. Falta excluir funciones de pertenencia con dependencia difusa en muchas franjas.

### Variante superior

Como señala la [lectura local](../review-1146-abajo.md), también se permite la consulta adaptativa con L posiciones libres debajo si todas las posiciones superiores siguen libres. Para $0\le s<M$ sumar $s2^i$ en el grupo completo, corrigiendo luego sólo las L posiciones inferiores como en §3. El acarreo jamás afecta a una posición fijada, incluso para $v+s\ge M$. Esta permutación de A envía v a $v+s\bmod M$ con error frente a la suma verdadera a lo sumo $L^{-\eta}$. El §2 da $2\Pr(B\mid A)+2 L^{-\eta}$. La [lectura global](../review-1146-arriba.md) comprueba el caso prefijado.
