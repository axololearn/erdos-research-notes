# Segundo momento espectral con coste del certificado observado

31 de diciembre UTC. [Antecedentes](frontera.md). Para la cola en [decaimiento §1](decaimiento.md) se pagaba un factor logarítmico al pasar de certificados de tamaño típico a grado típico. Puede evitarse mediante cuadrados de dos coordenadas, sin cambiar el orden del argumento en el conductor.

## 1. Desigualdad

Sea f el indicador de la unión de una familia finita ordenada de cilindros en un producto finito de espacios de probabilidad finitos. Cada cilindro tiene una lista fija de coordenadas que lo determinan. Dar a la coordenada i un peso $w_i\ge1$ y escribir $w(S)=\sum_{i\in S}w_i$. Para cada x cubierto tomar el primer cilindro que lo cubre y llamar C(x) a su lista y $u(x)$ al presupuesto de ese cilindro. Cada presupuesto es al menos $\max(1,w(C(x)))$ y la ordenación se hace por presupuesto no decreciente. Poner
$$
            B(t)=\mathbb E\big[1_{\{f=1,\ u\le t\}}u^2\big].
$$
Sea $2^m$ una cota de los costes con $m\ge0$ entero. Entonces, para las componentes ortogonales de [espectro](espectro.md),
$$
 \left(\sum_S w(S)^2\|f_S\|_2^2\right)^{1/2}
           \le 5\sum_{j=0}^m\sqrt{B(2^j)}.                         \tag{1}
$$


## 2. Dos sustituciones

Sea $E_i$ el promedio en la coordenada i y $\mathcal L=\sum_i w_i(1-E_i)$. El miembro izquierdo de (1) es $\|\mathcal Lf\|_2$. En puntos positivos $0\le\mathcal Lf(x)\le u(x)$ ya que cambiar coordenadas ajenas al certificado lo mantiene. Su contribución a la norma se acota por $\sqrt{B(2^m)}$.

Para $t=2^j$ y en puntos negativos x, llamar $A_t(x)$ a
$$
           \sum_i w_i\Pr\big(f(x^i)=1,\ t/2<u(x^i)\le t\mid x\big)
$$
donde $x^i$ reemplaza la coordenada i por una muestra independiente. En puntos positivos poner $A_t=0$. Se tiene $-\mathcal Lf=\sum_t A_t$ en puntos negativos. Basta demostrar $\mathbb EA_t^2\le16 B(t)$.

Expandir el cuadrado en parejas ordenadas. La diagonal cuesta a lo sumo $B(t)$, suprimiendo una probabilidad por ser a lo sumo uno. En efecto y=$x^i$ tiene la ley producto, y necesariamente $i\in C(y)$ al perderse el certificado en x. Sumando en i para un mismo y se paga a lo sumo $u(y)^2$.

Para dos índices distintos i,k usar cuatro esquinas $x,y=x^i,z=x^k,v=x^{ik}$, con dos sustituciones independientes. Contamos $x$ negativo, y,z positivos con presupuestos en $(t/2,t]$, y el peso es $w_iw_k$. Las cuatro esquinas tienen la ley producto. Se puede partir de v y recuperar z sustituyendo i, e y sustituyendo k.

* Si $k\in C(y)$, cargar a y. Ya $i\in C(y)$ y al sumar los pesos de los dos índices se paga a lo sumo $B(t)$. Si $i\in C(z)$ se paga lo mismo en z.
* En otro caso v conserva ambos certificados. Así $u(v)\le t$ y $C(v)$ toca al menos uno de los dos índices por la negatividad de x. Si toca ambos se paga $B(t)$ cargando a v.
* Si sólo toca i, el mismo certificado cubre y, luego $u(v)\ge u(y)>t/2$. Fijados v e i, y una sustitución en i para obtener z, los k posibles deben estar en $C(z)$, pues x pierde el certificado de z al sustituir k. El peso sumado en k es por tanto a lo sumo t, tomando cero si z no es del tipo exigido. Integrar sobre esa sustitución y sumar sobre $i\in C(v)$ da a lo sumo $t u(v)\le2u(v)^2$. El coste es a lo sumo $2B(t)$. Lo mismo si sólo toca k.

Estas cotas suman $8B(t)$ y prueban (1).

## 3. Aplicación uniforme a los truncamientos

Sea $f=1_{U_X}$ y supongamos
$$
 \mu(U\setminus U_M)\ll
           (\log M)^{-\gamma}(\log\log M)^{-s}
                  \qquad (M\ge3),\quad 0<\gamma<2,\quad s\in\mathbb R.
$$
Entonces
$$
   \sum_{\log d>T}\sum_{\operatorname{den}\chi=d}|\widehat f(\chi)|^2
              \ll T^{-\gamma}(\log T)^{-s}\qquad(T\ge3).             \tag{2}
$$
Vale también para la cola de soportes de peso mayor que T en los bloques de [decaimiento §1](decaimiento.md), o sólo en una parte de las coordenadas. Se pueden fijar otras coordenadas como parámetros si se integra después sobre sus valores. O se aplica la cota completa al extender la descomposición a todos los bloques.

En efecto usar $g=1_{U_{\min(X,e^T)}}$ y los bloques de dígitos ponderados de esa nota, con peso aumentado a uno si fuera menor que uno. Dar a q el presupuesto $1+8\log q$, en orden creciente. Domina la suma de pesos leídos, incluso con el redondeo a uno. La masa de $u>t$ en g positivo es a lo sumo $\mu(U\setminus U_{\lfloor \exp((t-1)/8)\rfloor})$ para t grande.

Sumando sobre presupuestos diádicos hasta $2^j$ se obtiene
$$
                   B(2^j)\ll 2^{(2-\gamma)j}(1+j)^{-s}.
$$
La suma de las raíces en (1) con $2^m\asymp T$ es $O(T^{1-\gamma/2}(\log T)^{-s/2})$. Al pasar al cuadrado y dividir por $T^2$ sale la cota de energía para g. Como $\|f-g\|_2^2\ll T^{-\gamma}(\log T)^{-s}$, queda el resultado en bloques. Cada término de peso a lo sumo T tiene período no mayor que $e^T$, de donde también la versión en caracteres. En ningún momento se pide que un carácter esté concentrado en un solo soporte.

## 4. Refuerzo con la etiqueta completa

De la [lectura de graphs600](../review-25-segundo-momento.md) se obtiene una comparación sin la suma de raíces en (1). Dar a cada punto x el rango exacto $R(x)$ de su primer certificado en la lista, con infinito si no tiene ninguno. Dar presupuesto cero a los negativos y poner $B=\mathbb E u^2$ y
$$
         A(x)=\sum_i w_i \Pr(R(x^i)<R(x)\mid x).
$$
Aquí A se cuenta **también en positivos**. No se necesita que los presupuestos sean crecientes. En la expansión de $\mathbb E A^2$, exigir $R(y),R(z)<R(x)$. Siguen siendo necesarios $i\in C(y), k\in C(z)$ porque de no cumplirse un certificado anterior seguiría presente. La diagonal y los dos primeros cargos a y,z suman a lo sumo $3B$.

En el caso restante $R(v)\le\min(R(y),R(z))<R(x)$. Si el certificado de v toca ambos índices se paga B. Si sólo toca i entonces $R(v)<R(z)$, pues $i\notin C(z)$ y los certificados tienen rangos distintos. En la suma sobre k fijados v, i y la sustitución que da z, antes se cobraba t. Ahora cobrar $u(z)$ y conservar la condición $R(v)<R(z)$. Invirtiendo el papel de v y z para sumar después en i se paga a lo sumo $\mathbb E u(z)A(z)$. Igual para el otro índice.

En consecuencia, por Cauchy
$$
    \|A\|_2^2\le 4B+2\sqrt B\|A\|_2,\qquad
    \|\mathcal Lf\|_2^2\le B+\|A\|_2^2\le (7+2\sqrt5)B.               \tag{3}
$$
Para el segundo paso se usa el coste u en los positivos y A en los negativos. Las mismas conclusiones de §3 se obtienen directamente de (3).

## 5. Una constante cuatro

Una forma de simplificar el cargo del cuadrado surgida tras las lecturas de §4 da
$$
                 \|\mathcal Lf\|_2^2\le 4 B.                      \tag{4}
$$
Trabajar primero con coordenadas finitas uniformes, identificadas con grupos cíclicos. Escribir i,k ahora para **desplazamientos** en una sola coordenada, incluyendo el cero de cada una. Dar a cada desplazamiento el peso de su coordenada dividido por el tamaño de ésta. Sea $e_i(x)$ ese peso cuando $R(x+i)<R(x)$ y cero en otro caso. Sea $c_i(x)$ el peso cuando la coordenada de i está en $C(x)$ y cero en otro caso, incluido x negativo. Escribir $C_0(x)=\sum_i c_i(x)\le u(x)$ y $A(x)=\sum_i e_i(x)$, la misma función A de §4.

Con $y=x+i,z=x+k,v=x+i+k$ se tiene
$$
    e_i(x)e_k(x)\le
       c_i(y)(c_k(y)+e_k(y))+c_k(z)(c_i(z)+e_i(z)).              \tag{5}
$$

En efecto, para producto positivo i toca el certificado de y y k el de z. Si alguno toca además el otro certificado basta uno de los productos de dos c. Si ninguno lo hace, y,z tienen rangos distintos por identificar el rango el certificado, y v conserva ambos. Luego desde el de mayor rango se desciende estrictamente hacia v y sirve uno de los términos mixtos. Esto incluye el caso de que ambos desplazamientos sean en la misma coordenada.

Sumando y cambiando el origen a y o z en cada término respectivo, obtenemos
$$
       \mathbb E A^2\le2\mathbb E(C_0^2+C_0 A),\qquad
       \mathbb E(C_0-A)^2\le3\mathbb E C_0^2 .
$$
Ahora el segundo cuadrado incluye toda la contribución de $\mathcal L f$ en puntos negativos. En positivos se usa $|\mathcal L f|\le C_0$. Esto prueba (4). Para probabilidades racionales basta duplicar átomos hasta tener coordenadas uniformes, llevando cada certificado a su preimagen sin cambiar las coordenadas que usa. Se pasa a probabilidades arbitrarias por continuidad de las esperanzas y sumas condicionales sobre coordenadas independientes. El cargo del cuadrado y las dos desigualdades finales de sumas se comprueban en [Lean](lean.md).
