# Una cota por cajas para los cambios de dígitos

30 de diciembre UTC. Se combinan [cajas](cajas.md), [la reducción de rango](filas.md) y [el descenso de subespacios](subespacios.md) con los triángulos de [Davis](https://itsdavis.com/solved-conjectures/results/erdos-1146-expansion/subspace/) y los lemas de [Javi Lopez](https://github.com/Javilop/erdos-1146-digit-changes/tree/838096717f84f80472f8470f37ebc675e400031f), abreviado JL. Logaritmos sin subíndice naturales. Resultado parcial para [Erdős 1146](frontera.md).

## 1. Enunciado y entradas

Fijar $\theta=\log_2 3$. Sea $F_p(H,a)$ el número de pares enteros
$$
  1\le h\le H,\qquad 0\le j<M_p(H)=\lceil 512pH/\theta\rceil,\qquad
                  \|a3^j/2^h\|\ge1/24
$$
para a entero positivo impar. Entonces, uniformemente en a y para H suficientemente grande,
$$
 F_1(H,a)\ge H^2\exp\left(-O\left(\frac{\log H}{(\log\log H)^{1/4}}\right)\right).      \tag{1}
$$
Se mejora la tasa con $\log\log\log H$ en el denominador de la pérdida de JL. Se sigue lejos de una constante y también de $H^2/\log H$.

Trabajaremos con $p=32$ fijo, $F=F_p(H,a)$, $L=\theta M_p(H)$ y el rectángulo $[-H,0]\times[0,L]$. Por JL §2, por cada par con distancia menor que $1/4$ tomar el entero más cercano m y guardar $\xi=m2^h/3^j$ una sola vez. Los triángulos de cajas §1 son precisamente los de JL, de interiores disjuntos, $0<r\le H$, esquina inferior en el rectángulo, y
$$
 \text{área sin cubrir}\le\theta F,\qquad
 \sum r\le H+F,\qquad H\le F,\qquad \sum r^2\ll H^2.                 \tag{2}
$$
La última cota usa que sólo se sobresale por arriba en altura a lo sumo H. Las constantes implícitas son absolutas, pues p es fijo.

## 2. Escalas grandes

Elegir K grande diádico y fijo por el momento. Sea $\mathcal B$ la unión de los siguientes conjuntos de diádicos b positivos con $b\ge1$.

1. Las bandas marcadas de JL §3 para $p=32$ y parámetro fijo $K_0=2^{p^2}$.
2. Las escalas excepcionales de [subespacios](subespacios.md) **con umbral $10^5 K^{5/4}$**. La modificación está permitida por [filas](filas.md). En subespacios se usa ahora $n=\lfloor10^5 K^{5/4}\rfloor+1$. Sigue habiendo tres y separadas por $b/4$ si existe testigo, por la misma cuenta en tiras. Todo el argumento hasta $\exp(O(n^2\log(2n)))$ vale literalmente.

Así, por el lema 3 de JL y el descenso,
$$
            B(t)=|\mathcal B\cap[1,t]|,\qquad
            B(\infty)\le\exp(O(K^{5/2}\log(2K))).                  \tag{3}
$$
Sea $R=H/K$. Por ahora suponer $R\ge2$ y que no hay marcas en $[R/2,H]$. En particular H no es una escala mala de JL, pues si lo fuera estaría marcada la banda diádica que la contiene.

**Cota inicial.** Con $\eta=(1+32/p)/\log_2 K_0=1/512$,
$$
             F+\sum_{r<R}r^2\gg H^2 K^{-\eta}.                     \tag{4}
$$
Es útil dar el detalle, pues no basta descartar sin coste todos los lados grandes. Para $t\ge R$ aplicar JL (5) con $K_0$ y $T=\min(t,H)$, que nunca es malo. Integrar contra $\eta t^{-1-\eta}dt$ hasta infinito. En la izquierda cada $r\ge R$ aporta en $[r,K_0r]$. En la derecha cada lado del término de lados menores aporta desde $\max(R,r)$. Queda, para $Z=\sum_{r\ge R}r^{2-\eta}$,
$$
 \left((1-1/p)(1-K_0^{-\eta})-\frac{1+2/p}{2}
                    -\frac{2\eta}{1-\eta}\right)Z
 \le 2 R^{-\eta}\left(F+\sum_{r<R}r^2\right)+5H^{2-\eta}.
$$
En efecto la integral de T es a lo sumo $H^{1-\eta}/(1-\eta)$, y para el término de lados mayores se integra sólo hasta r. El coeficiente a la izquierda es mayor que $1/8$. Por (2),
$Z\ge H^{-\eta}(2HL-2\theta F-\sum_{r<R}r^2)$. Usar $L\ge512pH$ y $R\le H$ prueba (4).

## 3. Cajas de una banda no excepcional

Escribir $A_b=\sum_{b\le r<2b}r^2$. Para $1\le b<R$ diádico fuera de $\mathcal B$, poner $l=Kb$. Entonces
$$
 A_b\ll K^{-3/4}
  \left(F+\sum_{r\le l}r^2+l\sum_{r>l}r+Hl\right).               \tag{5}
$$
Dividir el plano en cuadrados de lado l y usar sólo los que contienen alguna esquina inferior de la banda. Cada uno contiene a lo sumo $10^5K^{5/4}$ de ellas, luego cuenta para $A_b$ a lo sumo $4\cdot10^5 K^{-3/4}l^2$. Para acotar el área total de los cuadrados, los que sobresalen del rectángulo se cobran a la franja de anchura $O(l)$ junto a su borde, de área $O(Hl)$ por $l\le H$. Dentro, la parte sin cubrir y los triángulos de lado a lo sumo l dan los primeros dos términos. Un cuadrado activo que intersecta un triángulo de lado $r>l$ toca su frontera, pues su esquina de la banda no puede estar en el interior del triángulo grande. Su porción dentro del triángulo grande está en una franja de anchura a lo sumo $2l$ de su frontera, de área $O(lr)$. Esto da el tercer término. Se pueden tomar cuadrados semiabiertos y sus cierres para el contacto.

Tomar $\delta=K^{-2/3}$ y $Z_*=\sum_{1\le r<R}r^{2-\delta}$. Multiplicar (5) por $b^{-\delta}$ y sumar sobre las bandas no excepcionales indicadas. Su contribución a $Z_*$ queda acotada por
$$
   O\left(K^{-3/4}\left(\delta^{-1}F
         +\delta^{-1} K^\delta Z_*+(1+\log K)R^{-\delta} H^2\right)\right).       \tag{6}
$$
Para comprobarlo, $\sum_{b\ge1}b^{-\delta}\ll1/\delta$ en diádicos y los lados menores que uno se cobran a (2). Para cada $1\le r<R$, desde $b\ge r/K$ se usa $\sum b^{-\delta}\ll K^\delta r^{-\delta}/\delta$. Antes de ese umbral se usa $\sum Kb^{1-\delta}r\ll K^\delta r^{2-\delta}$. Para $r\ge R$ sólo hay $O(1+\log K)$ bandas con $r/K\le b<R$ y $b^{-\delta}\le K^\delta R^{-\delta}$. La suma anterior al umbral también cuesta $O(K^\delta R^{-\delta}r^2)$. Se usa $K^\delta=O(1)$, (2) y $\sum_{b<R} H K b^{1-\delta}\ll H^2 R^{-\delta}$.

Poner $E=\sum_{b<R,\ b\in\mathcal B} b^{-\delta} A_b$. Entonces $Z_*$ se acota por (6) más E. El coeficiente de $Z_*$ en (6) tiende a cero. Usando (4) y (2),
$$
 H^2 K^{-\eta}R^{-\delta}\ll F+Z_*.
$$
Absorber la parte con $K^{-3/4}(1+\log K)=o(K^{-\eta})$ y usar $R\le H$. Para K suficientemente grande,
$$
                    H^{2-\delta}\ll K^\eta (F+E).                 \tag{7}
$$

## 4. Marcas y conclusión

Probaremos para K diádico grande fijo y todo H entero positivo que
$$
                 H^{2-\delta}\le D^{1+B(H)} F_p(H,a),\qquad D=K^{10}.           \tag{8}
$$
Usar inducción fuerte uniforme en a. Si $H\le 2K$ es inmediato. Si alguna marca $b\in[R/2,H]$ existe, tomar $H'=b/2$. Es entero pues $R/2>1$. Tenemos $B(H')<B(H)$, $H/H'\le4K$ y $F_p(H',a)\le F$. Con esto (8) se hereda de $H'$. En otro caso rige (7).

Las bandas con $b<4096p$ cuestan $O(F)$ en E por (2). A cada marca mayor o igual que este corte y menor que R aplicar JL lema 5, con $s=\lfloor b/(4096p)\rfloor$. Se obtiene
$$
           b^{-\delta}A_b\ll Hb^{1-\delta}
                     +\frac{b^{2-\delta} F}{\min_m F_p(s,m)}
$$
sobre m enteros positivos impares. Para este uso sólo se necesita la versión sin peso del argumento de JL. Las esquinas interiores dan rectángulos con multiplicidad acotada junto a los triángulos, cada uno con al menos $\min_m F_p(s,m)$ detecciones. Los demás triángulos están en dos franjas de área $O(Hb)$. Equivalentemente, aplicar el lema con su peso original $\eta$ y multiplicar la desigualdad por $O(b^{\eta-\delta})$ por comparabilidad en la banda.

La suma de los términos de borde es $O(HR^{1-\delta})$. Tras multiplicar por $K^\eta$ en (7) esto es $o(H^{2-\delta})$ cuando K crece, uniformemente en H. Por (8) a escala s, $s\ge b/(8192p)$ y $B(s)+1\le B(b)$, cada segundo término cuesta $O(D^{B(b)} F)$. Los índices de las marcas son distintos y la suma geométrica cuesta $O(D^{B(H)} F)$. De (7) resulta $H^{2-\delta}\ll K^\eta D^{B(H)} F$. Para K grande esto prueba (8).

Elegir K la mayor potencia de dos que no supera $(\log\log H)^{3/8}$. Por (3), $\log(1+B(H))=O((\log\log H)^{15/16}\log\log\log H)=o(\log\log H)$. Por tanto $(1+B(H))\log D=(\log H)^{o(1)}$ y $\delta=O((\log\log H)^{-1/4})$. Se obtiene (1) para $F_p$. Para $F_1$ basta usar $F_1(H,a)\ge F_p(\lfloor H/p\rfloor,a)$.

Por JL teorema 7 y su transferencia a expansión, en el grupo de orden $2^k$ para $G_k$ truncado y densidad $\beta$ queda
$$
     \frac{|X+G_k|-|X|}{2^k}
       \ge \beta(1-\beta)
          \exp\left(-O\left(\frac{\log k}{(\log\log k)^{1/4}}\right)\right).
$$
En efecto la suma de JL sobre alturas diádicas sólo cuesta un factor logarítmico adicional, absorbido en la constante del exponente por monotonía eventual de la tasa. En la transmisión a los cambios de dígitos se procede como tras el teorema 2 de JL. La pérdida sigue divergiendo en el exponente. Este resultado no establece una ganancia uniforme.
