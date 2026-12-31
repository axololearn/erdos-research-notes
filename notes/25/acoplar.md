# Una sola trayectoria de módulos en todos los cortes

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). La conclusión es necesaria para que los **primeros** aciertos con cociente acotado aporten masa. Se conserva la activación en q y una sola clase por módulo.

## 1. La ley simultánea

Tomar $\mathcal Q$ y $0\le a_q<q$. Sean $\mu$ la medida de Haar de $\widehat{\mathbb Z}$, $U_m$ la unión de las clases con $q\le m$, $U=\bigcup_m U_m$, $V=U^c$ y $\tau_m=\mu(U\setminus U_m)$. En otro espacio tomar la ley $\lambda$ del vector Y de órdenes de divisibilidad de un elemento de Haar. Son independientes y $\lambda(Y_p\ge e)=p^{-e}$ para cada primo p y entero no negativo e. Escribir
$$
        Q_L(Y)=\prod_{p\le L}p^{Y_p}.
$$

**Hipótesis.** Para un K fijo, los enteros n cuyo primer acierto q satisface $q\le n\le Kq$ tienen densidad logarítmica superior positiva.

**Consecuencia.** Hay una sucesión estrictamente creciente de enteros $L_j$, un entero fijo $1\le t\le K$ y una probabilidad $\pi$ en pares $(z,Y)$, con
$$
             \pi_z\le C\mu,\qquad\pi_Y\le C\lambda,\qquad
             \pi_z(V)=1.
$$
C depende sólo de K y de la densidad superior. Casi seguramente para $\pi$, para **todo** entero b positivo se cumple la siguiente propiedad.

Hay un conjunto de índices j de densidad inferior positiva, dependiente de $(z,Y,b)$, en que $q=Q_{L_j}(Y)\in\mathcal Q$ y
$$
         n=a_q+tq\le L_j,\quad n\le Kq,\qquad n\equiv z\bmod b,\qquad
                         q\text{ es el primer acierto de }n.       \tag{1}
$$
Se puede imponer de antemano $L_{j+1}>G(L_j)$ para cualquier función G dada. Obsérvese que aquí b incluso puede involucrar primos que **nunca** aparecen en $Q_L(Y)$. La elección de los niveles y de t sirve simultáneamente para todos los b.

## 2. Promedios en una subsucesión

Por el principio del palomar hay un t fijo y niveles L tan separados como se quiera en los que la masa
$$
      s_L=\sum_n\frac1{nH_L},\qquad H_L=\sum_{i=1}^L\frac1i
$$
es al menos $\delta>0$, sumando sobre (1) sin la congruencia ni la referencia a Y. Hacer $q=Q_L(Y)$. Si q produce uno de esos n, dar al punto Y el peso
$$
       h_L(Y)=\frac1{nH_Ls_L\lambda(Q_L=q)}.
$$
En otro caso darle peso cero. La unicidad por cada q y
$\lambda(Q_L=q)=q^{-1}\prod_{p\le L}(1-1/p)$ para $q\le L$ muestran que la integral es uno y que $0\le h_L\le C$ por Mertens.

Para cada cilindro $A=[a]_b$ de enteros profinitos considerar la función $h_{L,A}=h_L1_{n\in A}$, extendida por cero fuera de la asignación. En una subsucesión común a todos los cilindros se tiene
$$
       \frac1J\sum_{j\le J}h_{L_j,A}(Y)\longrightarrow h_A(Y)
              \quad\lambda\text{-casi seguramente}.                 \tag{2}
$$

En efecto, extraer primero límites débiles $h_A$ en $L^2(\lambda)$ por diagonalización. Elegir el término j de modo que el producto interno de su diferencia respecto al límite con cada diferencia anterior sea en módulo $\le2^{-j}$, para los j primeros cilindros. A fijo, el cuadrado de la norma del promedio de las diferencias es $O_A(1/J)$. Para J cuadrados es sumable y entre cuadrados se interpola por acotación uniforme.

Los límites forman medidas compatibles en los cocientes finitos por (2), fuera de un único conjunto nulo. Dan una medida $\sigma_Y$ de masa $h_{\widehat{\mathbb Z}}(Y)\le C$, por extensión de las proyecciones finitas, con dependencia medible de Y. Poner $\pi(dz,dY)=\sigma_Y(dz)\lambda(dY)$. Es una probabilidad por convergencia dominada. La proyección a z asigna a A masa $\le\mu(A)/\delta$ por la equidistribución armónica en cada progresión fija. Esto se extiende a los borelianos. La masa de $U_m$ es cero para cada m pues cualquier n considerado en $U_m$ o bien es menor que m o bien su primer q no supera m, luego $n\le Km$. Por último, para $\pi$-casi todo par y todo cilindro A que contiene z se tiene $\sigma_Y(A)>0$, lo que implica (1) con densidad inferior al menos $\sigma_Y(A)/C$. Esto conserva frecuencias que la sola convergencia débil de los pares no garantiza.

## 3. Información que atraviesa cualquier corte

Sea F **cualquier** conjunto finito de primos que incluye todos los primos hasta m. Poner $B_F=\prod_{p\in F}p^{Y_p}$ y $A_F=z\bmod B_F$ con representante en $[0,B_F)$. En la misma ley anterior vale
$$
   I_\pi(A_F;Y_{F^c}\mid Y_F)
                \ \ge\ \log(1/\tau_m)-2\log C.                     \tag{3}
$$
El lado izquierdo es información mutua condicional en nats. Su finitud se sigue de $H_\pi(A_F\mid Y_F)\le {\mathbb E}_\pi\log B_F\le C\sum_{p\in F}\log(p)/(p-1)$. Un valor $\tau_m=0$ contradice directamente la hipótesis.

Para probarlo, llamar T al suceso de que haya algún $q>m$ de $\mathcal Q$ tal que
$$
   q_F=B_F,\qquad a_q\equiv A_F\bmod B_F,\qquad
              v_p(q)\le Y_p\quad (p\notin F),
$$
donde $q_F$ es la parte de q en F. Es medible y tiene probabilidad uno por (1) con $b=B_F$. En efecto $Q_L\to\infty$ casi seguramente por independencia y divergencia de la suma recíproca sobre primos. Para L suficientemente grande se conocen todos los órdenes en F.

Ahora mantener $(z,Y_F)$ y volver a sortear $Y_{F^c}$ según $\lambda$ independientemente. Para cada par fijado, la probabilidad de T es la medida de la unión de múltiplos de $q/q_F$ con los dos primeros requisitos. Es a lo sumo la medida de la unión de las clases originales en las coordenadas fuera de F. Para verlo, en una familia finita se puede reemplazar en cada primo la clase por cero sin aumentar la unión. En cada fibra las clases de ese primo que intervienen se hacen anidadas y su unión se reduce al mayor de sus tamaños. Se pasa a la familia completa por continuidad creciente.

Las clases originales consideradas contienen $z_F$ en las coordenadas fijadas. Como $z\in V$ y los módulos hasta m sólo miran F, la última medida no supera $\mu(U\setminus U_m\mid z_F)$. Integrando y usando $\pi_z\le C\mu$, T tiene probabilidad a lo sumo $C\tau_m$ en la ley modificada.

La entropía relativa de la ley real de $(A_F,Y_F,Y_{F^c})$ frente a la modificada es por tanto al menos $\log(1/(C\tau_m))$, por proyección al indicador de T. Por la regla de la cadena es la suma del miembro izquierdo de (3) y
$$
   D(\pi_Y\Vert \pi_{Y_F}\otimes\lambda_{F^c})
     = D(\pi_Y\Vert\lambda)-D(\pi_{Y_F}\Vert\lambda_F)\le\log C.
$$
Esto demuestra (3).

## 4. Una aplicación a residuos del cofactor

En la factorización de cada q ordenar las potencias primas exactas por su primo p. Para cada $p^e\Vert q$ sea $u=q_{\le p}$ el producto de las potencias hasta ella. Permitir la regla
$$
            a_q\bmod p^e=f_u\big((q/u)\bmod R_u\big),                \tag{4}
$$
con funciones arbitrarias y enteros positivos $R_u$ de tamaño arbitrario, ambos determinados por u. La información del cofactor puede proceder de primos tan grandes como se quiera, aun si $R_u$ es una potencia de p. La familia $\mathcal Q$ es arbitraria y las reglas se extienden libremente a los prefijos que no utiliza.

Para cada b escribir $R(b)$ para el mcm de los $R_u$ en sus prefijos no vacíos, tomando $R(1)=1$. Nuestra condición es que para $\lambda$-casi todo Y haya **infinitos** cortes m con
$$
             Y_r=0\qquad(r>m,\ r\text{ primo},\ r\mid R(Q_m(Y))).    \tag{5}
$$
Entonces los primeros aciertos de cociente acotado tienen densidad logarítmica cero. No se exige que (5) se pueda verificar a partir de los datos de Y hasta m.

## 5. Mezcla y selección con información del futuro

Supongamos lo contrario. Usar la ley $\pi$ y los niveles de §1. Fijar m y un posible valor $b=Q_m$. Llamar $G_{m,b}$ al suceso de (5) para ese b, en la cola de Y. Por (4), para $L\ge m$ el valor de $a_{Q_L}\bmod b$ siempre que se use sólo requiere b y
$$
                        (Q_L/b)\bmod R(b).
$$
En efecto, multiplicar ese cofactor por $b/u$ para consultar cada regla. Llamar $\rho_b$ a la ley en residuos módulo b al introducir una unidad uniforme módulo $R(b)$ como cofactor común.

Bajo $\lambda$ condicionada en $Q_m=b,G_{m,b}$, el cofactor converge en ley a esa unidad uniforme incluso tras fijar cualquier número finito de órdenes compatibles. Para un carácter no trivial del grupo de unidades, en un primo r libre y coprimo con $R(b)$ el factor de la esperanza es
$$
                  \frac{1-1/r}{1-\chi(r)/r}.
$$
En alguna progresión reducida la parte real de $\chi(r)$ es una constante menor que uno. Por la divergencia de la suma recíproca de los primos en ella, el producto tiende a cero en módulo. Esto prueba la mezcla por ortogonalidad de caracteres. Se toma L al infinito con b fijo.

Aplicar (2) con $A=[a]_b$ e integrar en $Q_m=b,G_{m,b}$ y cualquier cilindro adicional de Y. Usar $h_{L,A}\le C$ y que, donde es positivo para L grande, la salida de la regla módulo b debe ser a. Por la mezcla y después por extensión de medidas, para cualquier boreliano B en Y contenido en $\{Q_m=b\}\cap G_{m,b}$ se tiene
$$
             \pi(Y\in B,z\bmod b=a)\le C\rho_b(a)\lambda(B).        \tag{6}
$$

Fijar $m_0$ y tomar el primer corte $m\ge m_0$ que cumple (5). Existe casi seguramente también bajo $\pi$. El suceso de parar en m con $Q_m=b$ es vacío o coincide con todo $\{Q_m=b\}\cap G_{m,b}$. En efecto, cada corte anterior k en el ensayo usa $R(Q_k)\mid R(b)$, así que bajo $G_{m,b}$ un incumplimiento sólo puede venir de un r en $(k,m]$, ya determinado por b. En particular se puede sumar el peso **con** $G_{m,b}$ sin pagar el número de ensayos.

Denotar por $\kappa_m(b,a)$ la probabilidad del suceso T de §3 para $F=\{p\le m\}$, fijando b y a y tomando la cola independiente. El suceso en la cola es creciente en los órdenes. Al condicionar en $G_{m,b}$ su probabilidad no aumenta, pues allí sólo se sustituyen por cero ciertos órdenes independientes. Para cada par admisible de parada y cada a aplicar (6) con B la intersección de esa parada y T para a. Por §3 se cumple T simultáneamente en todos los cortes bajo $\pi$ para los datos observados. Así, con m el corte elegido, para todo $\epsilon>0$,
$$
  \pi\big(\kappa_m(Q_m,z\bmod Q_m)\le\epsilon\big)
        \le C\epsilon\sum_{m,b}\lambda(\text{parada en }m,Q_m=b)
                            \sum_a\rho_b(a)=C\epsilon.
$$

En cambio, para $\pi$-casi todo par, en cada corte k se tiene por la compresión de §3
$$
           \kappa_k(Q_k,z\bmod Q_k)
            \le\mu(U\mid z_p,\ p\le k).
$$
La derecha tiende a $1_U(z)=0$ por convergencia de martingalas y dominación de la marginal. La probabilidad de la izquierda en la estimación anterior tiende a uno cuando $m_0\to\infty$. La contradicción demuestra la afirmación de §4.

## 6. Ejemplos

* Vale $R_u=p^e$ sin ninguna limitación sobre la cantidad de opciones de $f_u$. Más generalmente, todos los primos de $R_u$ pueden estar por debajo de cualquier función creciente $F(p)\ge p$ con
$$
                 \sum_p \frac{\log p}{p\log F(p)}=\infty.
$$
En efecto por [anticipación §4](anticipacion.md) casi seguramente hay infinitos p activos sin ningún activo siguiente hasta $F(p)$. En esos cortes m=p se cumple (5). En comparación con aquella nota, el cofactor que se lee módulo $R_u$ sigue incluyendo los primos mayores que $F(p)$.
* Se pueden leer a la vez los factores hasta $F(p)$ y ese residuo.
  Basta incorporar en $R_u$ todos los primos $p<r\le F(p)$ sin potencias adicionales. En (6), fijados b y $G_{m,b}$, al consultar cualquier cifra de b los órdenes del cofactor correspondientes a esos r ya se conocen exactamente. Se leen de b si $r\le m$ y son cero si $r>m$. Usar esos datos fijos de modo adicional al formar $\rho_b$. La demostración de (6) y la selección del primer corte siguen iguales.
* Incluso cuando (5) falla en todo corte suficientemente grande para ciertos Y, la prueba da que la marginal en Y de cualquier ley de §1 debe estar soportada donde (5) vale sólo finitas veces. En efecto para los Y con infinitos éxitos la probabilidad del suceso con $\kappa_m\le\epsilon$ y parada existente tiende inferiormente al menos a su masa bajo $\pi_Y$. La suma de pesos de las paradas es ahora a lo sumo uno.

Todo este argumento se limita a primeros aciertos con cociente acotado.

## 7. Prueba aritmética de (6) y ampliación a fases

En (4) se puede dar a $f_u$ otra entrada, obtenida del cofactor $d=q/u$ mediante pruebas polinómicas sobre el toro. Para precisar la clase, fijar una colección numerable de reales $\beta_i$ linealmente independientes junto con 1 sobre los racionales. Para cada u permitir una lista finita, sin cota común de longitud, de datos
$$
                  \left\{\sum_{i,j}c_{i,j}\beta_i d^j+c_0\right\}
                                  \in I ,
$$
donde $\{\cdot\}$ denota parte fraccionaria, $I\subset[0,1)$ es un intervalo, $j\ge1$, los $c_{i,j}$ son racionales con soporte finito y $c_0$ es real. Todos los parámetros y la forma de usar los bits pueden depender del prefijo. Se mantienen las conclusiones de §§4–6. Una parte polinómica racional de denominador divisor de $R_u$ puede incorporarse a las pruebas por el propio residuo leído.

Para comprobarlo, en el argumento de (6) exigir $Q_m=b,G_{m,b}$ y un cilindro adicional de Y que fija valores exactos de un número finito de órdenes. Llamar B al suceso resultante. En vez de usar la ley del producto aleatorio para medir las fases, acotar directamente
$$
           \int_B h_{L,A}\,d\lambda\le
           \frac1{\delta H_L}
                  \sum_{\substack{q\le L,\ v(q)\in B\\
                                    \text{salida en }b=a}}\frac1q,   \tag{7}
$$
con $A=[a]_b$, extendiendo las reglas a todos los q. Se ha usado $1/n\le1/q$ y $v(q)$ denota el vector de órdenes.

En los enteros de la derecha, $D=q/b$ evita todos los primos de $R(b)$. Para B compatible, las únicas restricciones sobre D en esos primos son de coprimalidad. Bajo promedio armónico normalizado de q hasta L, el peso límite de B es $\lambda(B)$ y dentro de B el residuo de D es uniforme entre las unidades de $R(b)$, por el teorema chino de los restos. Toda esta cuenta usa un período fijo una vez fijados m, b y el cilindro.

Sustituir $d=(b/u)D$ en las pruebas de todos los prefijos de b. Al tomar un múltiplo común H de los denominadores, los datos se leen por aplicaciones afines de coeficientes lineales enteros en el vector
$$
               \left(\{\beta_i D^j/H\}\right)_{(i,j)}
$$
de las parejas distintas usadas. En cada progresión fija de D ese vector tiende a Haar del toro por el criterio y el teorema polinómico de Weyl. En efecto toda combinación lineal entera no trivial conserva un coeficiente irracional en su mayor grado activo, incluso tras restringir a la progresión. La afirmación armónica se obtiene por sumación parcial. Las pruebas constantes se evalúan aparte. Las restantes tienen frontera de medida cero, pues cada forma lineal no nula del toro es uniforme. No se supone independencia de las respuestas a pruebas distintas.

Por tanto el límite del lado derecho de (7) es $\delta^{-1}\lambda(B)\rho_b(a)$, tomando en $\rho_b$ la misma unidad común que antes y un vector de Haar independiente para todas las pruebas juntas. Promediar por (2) y extender a los borelianos como en §5. Esto demuestra (6) con esa nueva ley y completa la ampliación.
