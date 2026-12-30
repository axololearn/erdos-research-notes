# Cubos en cualquier lenguaje regular de densidad positiva

30 de diciembre de 2026. [Antecedentes](frontera.md).

**Proposición.** Fijar una base $b≥2$ y un conjunto A de enteros positivos de densidad superior positiva cuyas expansiones usuales sin ceros iniciales forman un lenguaje regular. Para todo $ε>0$ existen enteros positivos
$$
        h_1<h_2<h_3<h_4,\quad h_1^3+h_4^3=h_2^3+h_3^3,
        \quad h_4<(1+ε)h_1
$$
tales que $\{n:h_i n\in A\ (1≤i≤4)\}$ tiene densidad inferior positiva. En particular se obtienen $\gg_A N$ colisiones disjuntas hasta N si se toma $ε=1$, por el argumento final de [celdas §4](celdas.md).

## 1. Palabras y grupo local

Leer de izquierda a derecha. Las palabras w actúan sobre los estados del autómata por transformaciones $φ(w)$, multiplicadas en el orden de lectura, de modo que $φ(vw)=φ(v)φ(w)$. Forman un monoide finito M. Hay una palabra no vacía E cuya acción e tiene rango mínimo y es idempotente. Basta tomar una palabra no vacía de rango mínimo y una potencia suficientemente grande y divisible. Entonces $G=eMe$ es un grupo de neutro e. Cada elemento restringido a la imagen de e es una permutación por minimalidad, y esta restricción determina la transformación.

Poner $[x]_k$ para los k dígitos de $0≤x<b^k$, admitiendo ceros iniciales. Escribir $F_k(x)=eφ([x]_k)e\in G$. La notación $|E|$ indica el número de dígitos.

## 2. Multiplicadores

Usaremos una sucesión de cuaternas h con la identidad y orden requeridos, de máximo H, tales que
$$
  h_i/H→1,\quad h_i≡1\pmod m\ \text{finalmente para cada m fijo},
  \quad |v·h|→∞\quad(0≠v\in\mathbb Z^4).                  \tag{1}
$$
Sirve la familia de [celdas §4](celdas.md), tomando $u=j!$, $L=u^2+1$. Las cuatro formas cúbicas en $(L,u)$ son linealmente independientes, pues la suma extrema recupera $2L^3$, la interior da además $24Lu^2$, la diferencia interior da $4L^2u$ y la exterior permite recuperar $48u^3$. Los cuatro monomios tienen órdenes distintos al crecer j y el menor también diverge.

Para cada cuaterna fijada llamar bloque a un entero $n≥0$ y una longitud k con $Hn<b^k$. Sus salidas son los cuatro $[h_i n]_k$. Los bloques se concatenan sin acarreo en ninguna salida. Para cuaternas suficientemente avanzadas hay un bloque con las cuatro acciones iguales a e. En efecto, para k fijo suficientemente grande respecto de H se puede imponer a todos los productos el prefijo E y el sufijo E. Para el prefijo elegir $Hn/b^k$ en un intervalo cerrado de longitud positiva interior al cilindro de E. Las razones de (1) conservan ese prefijo para todos los i, tomando la cuaterna avanzada antes que k. El sufijo se impone por una clase de n módulo $b^{|E|}$. Las cuatro acciones están en G. Repetir el bloque $|G|$ veces da el bloque prometido.

Sea $Γ_h⊂G^4$ el conjunto de tuplas $(F_k(h_i n))_i$ de todos los bloques. Cada una se realiza como las acciones mismas de un bloque, intercalando el bloque de e a izquierda y derecha. Por concatenación y finitud $Γ_h$ es un subgrupo.

Cada proyección individual de $Γ_h$ es todo G para h suficientemente avanzada. Para comprobarlo fijar dos palabras distintas U y V de igual longitud con $eφ(U)e=eφ(V)e$, por palomar. La diferencia no nula de sus valores numéricos es coprima a cada $h_i$ por (1), lo mismo que b. Elegir como prefijo fijo una palabra que empiece por dos ceros y termine en E. Tras el sándwich por e, su efecto es un elemento de G. Añadir una palabra $EwE$ que multiplique por el elemento oportuno de G para obtener cualquier efecto deseado. Finalmente poner tantos bloques $EUE$ de igual longitud como se quiera, en número múltiplo de $|G|$ para que su efecto sea neutro. Se puede cambiar U por V en cualquier subconjunto sin modificar el efecto. Con suficientes posiciones hay al menos $h_i$ en las que el cambio numérico tiene el mismo valor invertible módulo $h_i$, por la periodicidad de las potencias de b. Así se fuerza un múltiplo $h_i n$ con la acción prescrita tras el sándwich. Los dos ceros iniciales aseguran $Hn<b^k$ en la longitud k usada, pues $H/h_i<2$.

Tomar una subsucesión en que $Γ_h=Γ$ sea fijo. Denotar por $N_i≤G$ el subgrupo cuyas tuplas con ese componente en i y neutros en los otros tres están en Γ. Es normal en G por la sobreyectividad recién probada. En lo que sigue $\bar g$ indica la imagen de un elemento de G en $G/N_i$ para un i fijado.

## 3. Cuatro bloques para separar una coordenada

Para longitud k y $0≤a≤b^k-2$ definir la diferencia izquierda
$$
                 D_k(a)=F_k(a+1)F_k(a)^{-1}.
$$
Si $D_k(a)=D_k(a+s)$ para algún a y $s>0$ en ese dominio, entonces para **todo** t con t y $t+s$ en el dominio
$$
                 \overline{D_k(t)}=\overline{D_k(t+s)}.       \tag{2}
$$
Fijar k, s, a, t. En las coordenadas l distintas de i poner $a_l=a$ y en i poner $a_i=t$.

Escribir $r=k+|E|$ y $w_l$ para el valor de la concatenación $E[a_l]_k$. Elegir una cuaterna h suficientemente avanzada de la subsucesión. Hay un $y\in(1/4,1/2)$ con
$$
 \lfloor h_l y\rfloor≡w_l\pmod{b^r},\qquad
 \{h_l y\}\in I\quad(1≤l≤4),
$$
siendo I un intervalo abierto de longitud positiva con clausura en el interior del cilindro de E en $[0,1)$. En efecto los puntos de coordenadas $h_l y/b^r$ módulo uno, con y uniforme en ese intervalo de elección, se equidistribuyen en el toro de dimensión cuatro cuando h avanza. La integral de cada carácter no trivial tiende a cero por (1). Al sustituir y por $y+s/H$ las partes enteras aumentan exactamente s y las partes fraccionarias siguen en el cilindro de E, pues $s(h_l/H-1)→0$. Ambas elecciones siguen entre cero y uno.

Escoger enteros $m_0,m_1$ y una longitud u grande común de modo que $m_0/b^u,m_1/b^u$ aproximen esas dos elecciones manteniendo todas las partes enteras y el prefijo E de las partes fraccionarias en los productos. Para $x,z\in\{0,1\}$ formar cuatro bloques con entradas
$$
                         xb^u+m_z,
$$
y longitud $u+v$ donde $v>r$ y $b^v>2H$. En la salida l los u últimos dígitos sólo dependen de z y empiezan por E. Los v primeros dan el entero
$$
          xh_l+\lfloor h_l m_z/b^u\rfloor .
$$
Como $h_l≡1\pmod{b^r}$, sus r últimos dígitos son $E[a_l+x+zs]_k$. Para x fijo, los $v-r$ dígitos previos no dependen de z, puesto que el incremento s no produce acarreo fuera de los k dígitos.

Los cuatro elementos $g_{xz}∈Γ$ obtenidos tienen así en la coordenada l la forma
$$
         P_{x,l} F_k(a_l+x+zs) S_{z,l},\qquad P_{x,l},S_{z,l}∈G .
$$
Los dos separadores E proporcionan los e necesarios. En las coordenadas distintas de i se cumple $g_{00}^{-1}g_{01}=g_{10}^{-1}g_{11}$ porque
$$
 F_k(a)^{-1}F_k(a+s)= F_k(a+1)^{-1}F_k(a+1+s)
$$
equivale a la igualdad de diferencias izquierdas. Por definición de $N_i$ la misma igualdad entre los dos productos de g vale módulo $N_i$ en i. Cancelar los factores de extremos en el cociente da (2). No se ha conmutado ningún factor.

Poner $P=\operatorname{mcm}(1,\ldots,|G|)·|G|$. Para todo k,
$$
          u≡v\pmod P\quad\Longrightarrow\quad
          \overline{F_k(u)}=\overline{F_k(v)}
               \qquad (0≤u,v<b^k).                               \tag{3}
$$
Cuando hay al menos $|G|+1$ diferencias, entre las primeras $|G|+1$ dos coinciden y (2) da un período $s≤|G|$ de todas las diferencias en el cociente. Cada s pasos se multiplica a izquierda por un mismo elemento, cuya potencia $|G|$ es el neutro. Esto da (3). Cuando hay menos diferencias y $|G|>1$ sólo hay que comprobar $u=v$. Si G es trivial la conclusión es directa, incluso con $k=1$, $b=2$.

## 4. Volver a la aceptación

Por densidad superior positiva hay una palabra aceptada de la forma
$$
                  U E W_1 E E W_2 E V
$$
con U no vacía. Basta encontrar una ocurrencia de cuatro E seguidas después del primer dígito y tomar $W_1,W_2$ vacías. Las palabras sin esa ocurrencia son $o(b^k)$ entre las de longitud k, como se ve probando en tramos disjuntos. La suma sobre las longitudes anteriores también es $o(b^k)$.

Para h suficientemente avanzada construir dos bloques. Las salidas del superior son de la forma $U E W_{1,l}' E$ y las del inferior de la forma $E W_{2,l}' E V$. Se requiere en cada caso
$$
        eφ(W_{j,l}')e≡eφ(W_j)e\pmod{N_l}.
$$
Para ello elegir una longitud total k grande para cada bloque, tal que el largo de la palabra intermedia crezca en un múltiplo de $|E|$ respecto del modelo aceptado. Como objetivo de igual longitud, anteponer a $W_j$ ese número de dígitos en copias de E, que no alteran el efecto entre dos e.

Si q es el número de dígitos del sufijo prescrito (E o EV), exigir a la entrada del bloque ser congruente al objetivo completo módulo $P b^q$. Las salidas conservan esa congruencia por (1). El prefijo prescrito (UE o E) se fuerza como en §2 al exigir que H veces la entrada, dividido por $b^k$, caiga en un intervalo cerrado de longitud positiva interior a su cilindro. Se elige h antes que k, pues tanto el prefijo como el módulo son fijos. Al tomar k grande el intervalo contiene una entrada en la clase exigida. Las salidas tienen el mismo prefijo y sufijo que el objetivo, de manera que sus palabras intermedias tienen el mismo valor módulo P que la intermedia del objetivo. Esto da lo requerido por (3). La primera cifra de las salidas superiores no es cero.

Intercalar entre estos dos bloques un bloque de acciones $g=(g_l)∈Γ$. Si $a_l=eφ(W_{1,l}')e$ y $b_l=eφ(W_{2,l}')e$, la acción total en l es
$$
                 φ(U) a_l g_l b_l φ(V).
$$
Para conseguir la misma acción que en la palabra aceptada se puede tomar
$$
              g_l=a_l^{-1}(eφ(W_1)e)(eφ(W_2)e)b_l^{-1}∈N_l.
$$
Por tanto $g∈Γ$ y este bloque existe simultáneamente en las cuatro coordenadas.

Finalmente hay abundancia de bloques intermedios, con h ya fija. Para longitud libre k se tienen $\gg_h b^k$ entradas válidas de bloque. Por palomar, una misma tupla de acciones entre dos e en Γ aparece en al menos una proporción $1/|Γ|$ de ellos. Añadir a ambos lados el bloque de e y concatenar a la derecha un bloque que corrija esa tupla hasta g. Se pueden fijar correctores de antemano para todas las posibilidades, de longitud uniformemente acotada. Para cada k se obtienen $\gg b^k$ enteros n distintos con las cuatro salidas aceptadas y longitud de n a lo sumo $k+C$ para C fija. Tomando $k=\lfloor\log_b N\rfloor-C$ se obtiene densidad inferior positiva, como se afirmó.
