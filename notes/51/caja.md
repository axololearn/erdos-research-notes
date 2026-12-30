# Una barrera cuantitativa por predecesores lisos

30 de diciembre de 2026 UTC. [Pregunta y fuentes](frontera.md). Resultado intermedio para el 51. El [informe de octubre](https://erdosproblemaday.com/day/51-a-no-answer-needs-smooth-shifted-primes), [Leshner, teorema 2](https://github.com/rleshner/erdos-51/blob/a6155bd82ab5d4d46d11de7491a669e23c6eae6c/Erdos51Progress.pdf) y [Haytoumi, teorema 2.4](https://github.com/ahaytoumi97/formal-conjectures/blob/ee7c261d68ce07395fdeed9521b50d1052386726/erdos51_preprint.pdf) dan antecedentes para las obstrucciones por lisura y el presupuesto de dos. Aquí se varía cada exponente de forma independiente y se cuentan sumas separadas de vectores. La conclusión condicional exige crecimiento al menos logarítmico del número de primos en una familia fija, e información a todas las resoluciones.

## 1. Enunciado

Sea P un conjunto no vacío de s primos congruentes con 3 módulo 4. Escribir
$$
 A=\prod_{p\in P}(p-1),\quad M=\prod_{p\in P}p,\quad
 \rho(P)=\prod_{p\in P}p/(p-1).
$$
Para T entero positivo considerar las $T^s$ preimágenes candidatas
$$
 n(t)=M\prod_{p\in P}p^{t_p},\qquad T\le t_p<2T,\qquad
 a(t)=\varphi(n(t))=A\prod_{p\in P}p^{t_p}.
$$
Sea $\alpha_T$ la fracción de la caja con $R(a(t))<\rho(P)$.

Tomamos los primos $q\notin P$ con $q-1\mid AM^{2T}$ y cuyo predecesor contiene algún primo de P. Son impares. Llamamos $h(q)=v_2(q-1)$ a su coste, entre 1 y s. Fijar una resolución entera $1\le D\le T$ tal que $s(D-1)<T$. Para cada coste h formar el conjunto
$$
 \mathcal U_h=\left\{\big(\lfloor v_p(q-1)/D\rfloor\big)_{p\in P}:h(q)=h\right\}\setminus\{0\}.
$$
Sólo cuentan vectores distintos y se ha retirado el nulo. Poner $U_h=|\mathcal U_h|$.

**Proposición.** Con $W=\sum_{h=1}^s U_h(D/T)^h$ vale
$$
                \alpha_T\le s(1+s)^s W.                           \tag{1}
$$
Si el miembro derecho es menor que uno, queda al menos una preimagen mínima con cociente $\rho(P)$ en la caja. De hecho, la prueba acota la fracción de valores que admiten alguna preimagen que omite un primo de P, sea o no más económica que $n(t)$.

## 2. Contar lo que determina una sustitución

Fijar una preimagen m de $a(t)$ y sea J el conjunto de primos de P que no dividen m. Si $R(a(t))<\rho(P)$, el mínimo m necesariamente tiene $j=|J|\ge1$, por la fórmula de $m/\varphi(m)$. Cada primo retenido gasta exactamente una unidad de la valoración de dos de $a(t)$, que vale s. Toda base impar nueva q de m gasta $h(q)$ unidades, así que la suma de estos costes es a lo sumo j. El factor 2 de m no perjudica esta desigualdad.

Para cada $p\in J$ comparar en $\varphi(m)=a(t)$ las valoraciones de p. Se cancelan los predecesores de las bases retenidas y la potencia adicional de cada base de m no interviene porque p está ausente. Se obtiene
$$
                 t_p+v_p\left(\prod_{u\in J}(u-1)\right)
                    =\sum_{q\mid m,\ q\notin P}v_p(q-1),           \tag{2}
$$
con la suma sobre primos. El de dos, si aparece, aporta cero. Cada primo impar de la suma tiene $q-1\mid AM^{2T}$. Los que no llevan ningún factor de P tampoco aportan nada.

Guardar de los primos impares nuevos sólo los vectores no nulos a resolución D y sus costes. Su lista, que puede tener repeticiones, tiene longitud $\ell\le j$ y coste total a lo sumo j. No es vacía porque $t_p\ge T>s(D-1)$. Dada la lista y J, el lado derecho de (2) se conoce salvo un entero de 0 a $j(D-1)$ inclusive. En efecto cada primo impar nuevo, incluso uno con vector nulo, aporta un resto en $[0,D-1]$. Por tanto quedan a lo sumo
$$
              T^{s-j}(1+j(D-1))^j
$$
elecciones de t. Esto explica la ventaja de contar en j coordenadas a la vez.

Basta el caso $W\le1$. Al dividir por $T^s$, la contribución anterior por lista es a lo sumo $s^j(D/T)^j$. Si sus costes son $h_1,\ldots,h_\ell$, podemos reemplazar el último factor por $(D/T)^{\sum h_i}$, mayor o igual. Al sumar sobre listas de longitud $\ell$, dejando ahora libres los costes entre 1 y s, resulta $s^j W^\ell$. Sumar desde 1 hasta j cuesta a lo sumo $s^j s W$. Sumar sobre los subconjuntos J no vacíos da (1).

## 3. Dependencia lineal en el número de bases

Sea $U=\max_{1\le h\le s} U_h^{1/h}$. Tenemos la cota más útil
$$
                  \frac{DU}{T}\ \ge\
                  \frac{\alpha_T}{2e\,s(1+\alpha_T)} .            \tag{3}
$$
Si $U=0$ es inmediata por (1). En otro caso $U\ge1$. Cada sucesión de costes positivos con suma a lo sumo j describe a lo sumo $U^j$ listas. Hay $2^j-1$ sucesiones no vacías, por sus sumas parciales que forman un subconjunto no vacío de $[1,j]$. Conservar ahora el factor $1+j(D-1)\le jD$. Resulta
$$
 \alpha_T\le\sum_{j=1}^s\binom sj(2jDU/T)^j
              \le\sum_{j=1}^s(2esDU/T)^j,
$$
por la cota elemental $\binom sj\le(es/j)^j$. Si la razón es al menos uno no hay nada que probar y en otro caso sumar la serie infinita da (3).

En particular, cuando todas las semillas se pueden abaratar, hay h entre 1 y s con
$$
                      U_h\ge\left(\frac{T}{4esD}\right)^h .       \tag{4}
$$
Cada vector exige un primo q distinto del mismo coste, $q\ge 1+(\min P)^D$. Cuando se quiere evitar cualquier cuestión de redondeo, para $D=1$ hay además
$$
       \alpha_T\le(1+2U/T)^s-1
$$
porque $1+j(D-1)=1$.

## 4. Consecuencia para un posible límite universal

Si $R(a)\le C$ para todo valor a, tomar **cualquier** P como arriba con $\rho(P)>C$. Entonces (4) vale para cada T y cada D permitido. Para cada $0\le\delta<1$ y x real suficientemente grande se obtiene
$$
 \max_{1\le h\le s}
  \#\left\{q\le x\ \text{primo},\ q\notin P:
       q=1+b\prod_{p\in P}p^{u_p},\quad b\mid A,\quad
       v_2(b)=h,\quad u_p\ge0,\quad\max_p u_p\ge(\log x)^\delta
  \right\}^{1/h}
      \gg_{P,\delta}(\log x)^{1-\delta}.                          \tag{5}
$$
Los exponentes en el conjunto son enteros. Para verlo tomar $T=\lfloor\log((x-1)/A)/(2\log M)\rfloor$ y
$D=\lceil(\log x)^\delta\rceil+\max_{p\in P}v_p(A)$. Todo q contado en (4) es a lo sumo x. Separar de $q-1$ las potencias con base en P, que dejan un divisor impar o par de A, necesariamente par aquí. El vector no nulo garantiza el requisito en algún exponente, incluso si se deja en b toda la parte común con A.

Para $\delta=0$ en particular, hay al menos una constante por $\log x$ primos distintos de esta clase hasta x. Se pueden excluir de $q-1$ todos los primos impares por debajo de cualquier corte fijo Y eligiendo P por encima de Y en la progresión que es $-1$ módulo cuatro y $-1$ módulo cada primo impar hasta Y. Dirichlet en la forma de divergencia de la suma recíproca permite alcanzar $\rho(P)>C$. Una vez elegido P, el mayor factor primo de $q-1$ se acota por $\max P$ independientemente de x.

También se obtiene divergencia ponderada. Si $\mathcal Q$ es la unión de las clases de (5) para $\delta=0$ sin el límite x, sigue de (5) que
$$
                \sum_{q\in\mathcal Q,\ q\le x}
                   \frac{1}{(\log q)^{v_2(q-1)}}\gg_P \log\log x .
$$
En efecto, con $N_h(t)$ el recuento de coste h hasta t, para todo t suficientemente grande la suma de $N_h(t)/(\log t)^h$ sobre h está acotada inferiormente por una constante positiva. Integrar contra $dt/(t\log t)$ y usar $\int_q^\infty dt/(t(\log t)^{h+1})=1/(h(\log q)^h)$.

La alternativa afirmativa seguiría si para conjuntos P con $\rho(P)$ arbitrariamente grande se encontraran T y D con $4esDU<T$. Esto da un criterio finito para cada etapa, sin demostrar que las etapas existan. En particular no sabemos descartar (5).
