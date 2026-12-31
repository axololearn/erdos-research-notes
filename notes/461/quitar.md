# Retirar un primo de la etiqueta

31 de diciembre UTC. En una sucesión de fallos normalizados del problema 461, tomar una posición I uniforme y poner $x=X_I$, $g=\log(T/x)$, $L=\log T$. Se tiene $g\to+\infty$ y $g/L\to0$ en probabilidad por [McKenna](frontera.md). Sea B el diámetro de todas las posiciones de etiqueta x más x, como en [flujo §7](flujo.md). Escribir $m_x$ para el número de posiciones con esa etiqueta.

## 1. Predicción por el resto de la factorización

Escoger un primo P que divide x con pesos $v_p(x)\log p/\log x$. Se observa $D=x/P$. Las convenciones si $x=1$ pueden ser arbitrarias, por ejemplo $D=P=1$. Para todo predictor $G(D)\ge1$ y todo $0\le\epsilon\le1$,
$$
      \Pr\{G(D)\le g\le(1+\epsilon)G(D),\ B\le bT\}
             \ll \epsilon\sqrt b + o(1)                  \tag{1}
$$
uniformemente para $0<b\le2$. En particular,

* incluso conociendo el resto de la factorización no se puede estimar la brecha con precisión relativa $o(1)$ en un conjunto de probabilidad positiva fija,
* si el diámetro dividido por T tiende a cero en probabilidad, tampoco se puede adivinar una banda de razón dos con probabilidad positiva fija.

Ambas conclusiones se mantienen en §3 al revelar también, salvo $o(L)$ bits, el primo retirado.

Escoger determinísticamente $h=o(L)$, $h/(\log L)\to\infty$, y $a\to\infty$ con $a\le g\le h$ salvo probabilidad $o(1)$. Con ese recorte, usar la subprobabilidad
$$
              w_{dp}=\frac{m_{dp}\log p}{TL},\qquad
              p\ \text{primo},\quad p>e^{8h},\quad
              a\le\log(T/(dp))\le h                       \tag{2}
$$
sobre pares $(d,p)$, con la posición uniforme entre las $m_{dp}$ compatibles si éstas existen. El error en variación es $o(1)$. En efecto, reemplazar $\log x$ por L cuesta a lo sumo $h/L$. Eliminar los factores repetidos cuesta $O(1/L)$ porque para $p^k\le T$ hay a lo sumo $2T/p^k$ posiciones divisibles por $p^k$, y la suma de $(\log p)/p^k$ para $k\ge2$ converge. Eliminar los primos bajos cuesta $O(h/L)$ por la suma de Mertens. Así también es válido tomar D retirando toda la potencia de P. La primera elección es la del reloj de [flujo §4](flujo.md), pero aquí observamos el divisor complementario al primer primo y omitimos la muerte inicial y los saltos de exponente mayor, del mismo error total.

La estimación de flujo §7 para cada etiqueta da
$$
             \frac{m_x}T\sqrt{T/B}\ll\frac{1}{xg}.
$$

Con $M=T/d$, a d fijo los p admisibles para el suceso de (1) tienen logaritmos en un intervalo de longitud $\epsilon G(d)$ y $G(d)\ge a/2$ si la intersección no es vacía. Sumando la cota para $x=dp$ y usando otra vez Mertens, la masa de (2) para el suceso en ese d es a lo sumo
$$
        \frac{C\sqrt b}{dL G(d)}
                \sum_p\frac{\log p}p
                \ll\frac{\sqrt b}{dL}(\epsilon+1/a),
$$
donde la suma se restringe a esos primos. La suma armónica en d prueba (1).

## 2. Tamaño del espacio de observación

A d fijo la masa total de (2) es $O(1/(dL))$ aunque no se acote la brecha por una sola banda. Más precisamente, para $J\subset[0,1]$ intervalo de longitud $\rho\ge M^{-1/2}$,
$$
            \Pr_{(2)}\{D=d,\ I/T\in J\}
                       \ll \frac{\rho}{dL}.               \tag{3}
$$
Pues $y=(n+I)/d$ varía en un intervalo de longitud $\rho M$, y carece de primos menores que $\sqrt M$. Los inferiores a T se reducen al primo $p\ge M e^{-h}>\sqrt M$ ya que $M>e^{8h}$. La criba de flujo §7 da $O(\rho M/\log M)$ enteros, y cada uno tiene un solo p posible y pesa a lo sumo $(\log M)/(TL)$. Para usar la criba basta redondear a $\lfloor\rho M\rfloor+1$ y tomar divisores hasta la mitad de la raíz cuadrada de esa longitud.

## 3. Casi todos los bits de la etiqueta

Tras observar D se da también un primo q elegido uniformemente en $[Q,2Q]$, con $Q=M e^{-3h}$, y el residuo $P\bmod q$. La elección de q es independiente del resto dado D, y la definición fuera del soporte de (2) es arbitraria. Afirmo que (1) sigue valiendo para todo predictor basado en estos tres datos. El número de opciones para P se ha reducido a $1+e^{3h}$ en el soporte de (2).

En efecto, marcar cada par y posición con una etiqueta C arbitraria entre $\lfloor e^h\rfloor$ posibilidades antes de elegir q. En variación total, la ley de
$$
                   (D,C,q,P\bmod q)
$$
difiere en $o(1)$ de la misma ley sustituyendo sólo la última coordenada por un residuo uniforme independiente dado q. Se trabaja con (2). A d y marca fijos, tomar los pesos $a_p$ de (2) correspondientes a esa marca, extendidos por cero a los enteros hasta M. Sea $A=\sum a_p$. Cada peso vale a lo sumo $2 e^h/T$ pues la etiqueta $dp$ fuerza una progresión de paso $dp$. Con $\widehat a(t)=\sum_p a_p e^{2\pi i p t}$, Cauchy y Parseval dan
$$
 \left(\mathbb E_q \sum_{r\bmod q}
    \left|\sum_{p\equiv r\bmod q} a_p-\frac A q\right|\right)^2
       \le \mathbb E_q\sum_{k=1}^{q-1}|\widehat a(k/q)|^2.
$$

Las frecuencias son distintas y separadas por $1/(4Q^2)$. La criba grande de [repetir §3](repetir.md), con la estimación del número de primos en $[Q,2Q]$, acota la derecha por
$$
        \ll \frac{L(M+Q^2)}{Q}\frac{e^h A}{T}
              \ll e^{-2h}\frac{LA}{d},
$$
pues $Q^2\ge M$. Tras raíz y suma en d y en la marca, Cauchy da $O(L e^{-h/2})=o(1)$, como se quería.

Para (1) tomar como marca $\lfloor g\rfloor$ y el indicador de $B\le bT$. Con la última coordenada reemplazada, el predictor es aleatorio dado D, sin información adicional sobre la marca. La condición basada en g se mayoriza admitiendo las casillas enteras que toquen el intervalo predicho. Al volver a g, esto sólo añade dos unidades de longitud y reemplaza la condición de no vacuidad por $2G+1\ge a$. La prueba de §1 se aplica sin otro cambio.

La dispersión en (1) tiene así que persistir a pesar de una reducción sustancial del número de etiquetas candidatas. El argumento no permite observar la posición I completa ni escoger el módulo q de acuerdo con el primo retirado. Tampoco excluye que los últimos $o(L)$ bits contengan la información decisiva.

## 4. Una proyección de la posición y el primo

También es posible retener una expresión de ambos sin aleatorizar el módulo. Aquí se usa que $a$ en §1 puede tomarse con $a/(\log L)^2\to\infty$ por McKenna. Para cada d del soporte de (2) fijar **cualquier** primo
$$
             M/L^6\le q\le 2M/L^6 .
$$
Escribir $r_d\in[1,d]$ para el representante de $-n\bmod d$ y $Z=(I-r_d)/d$. Sortear ahora t uniforme módulo q dado d e independiente de lo demás. Para cualquier predictor en función de
$$
               d,\ t,\ (Z+tP)\bmod q                    \tag{4}
$$
sigue valiendo (1).

En efecto, con d fijo, el par $(Z,P)$ módulo q distingue todas las posiciones de (2). Se tiene $P<M e^{-a/2}<q$. Para el mismo P, dos valores distintos de Z tienen diferencia múltiplo de P y el multiplicador no nulo tiene módulo a lo sumo $e^h<q$. Así dos posiciones distintas tienen la misma proyección en (4) con probabilidad a lo sumo $1/q$. Como en §3, marcar cada posición antes de la elección de t, ahora con a lo sumo $L^2$ valores. Para d y marca fijos, sea A su masa, $A_r(t)$ la masa proyectada en r. Cada posición pesa a lo sumo $1/T$ y de ahí
$$
 \mathbb E_t\sum_r (A_r(t)-A/q)^2
     = \mathbb E_t\sum_r A_r(t)^2-A^2/q\le A/T .
$$

El recuento usa parejas ordenadas para el segundo momento. Cauchy da un coste en norma uno, promediado en t, de $\sqrt{q A/T}$ como máximo. Sumando por otro Cauchy en d y marca, el coste total no supera
$$
       \left(L^2 \sum_d\frac{2}{dL^6}\right)^{1/2}=o(1).
$$
Así se puede reemplazar la última coordenada por una uniforme y terminar por las mismas marcas de §3. El argumento es el de las proyecciones universales por pares. También funciona con la última coordenada $(Z+t)/P\bmod q$, por la misma cuenta de colisiones. En ese caso el valor concreto $t=(n+r_d)/d$ revela el cofactor $(n+I)/X_I$ módulo q. La estimación promediada no da información para ese único t.
