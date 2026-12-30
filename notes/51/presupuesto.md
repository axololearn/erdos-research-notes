# El coste de acotar las multiplicidades impares de un totiente

30 de diciembre de 2026 UTC. [Problema y fuentes](frontera.md). El caso de parte impar libre de cuadrados se trata ya en [Leshner, §8](https://github.com/rleshner/erdos-51/blob/a6155bd82ab5d4d46d11de7491a669e23c6eae6c/Erdos51Progress.pdf), con constante explícita. Se ensaya aquí la vía de controlar **todas** las preimágenes mediante los exponentes del valor de φ. Obtenemos un criterio para cualquier tope creciente y una fórmula de dos términos para un tope constante. Al aplicarlo al problema de Erdős sólo se transfiere directamente la dirección superior. Elegir una preimagen cara no impide que exista otra barata del mismo valor.

## 1. Resultados

Escribir $\rho(m)=m/\varphi(m)$. Para una función no decreciente F de los primos impares en los enteros no negativos, sea
$$
 B_F(X)=\max\{\rho(m): p\mid m\Longrightarrow p\le X,\quad
                   v_r(\varphi(m))\le F(r)\ \ (r>2)\},
$$
con p y r primos. El máximo existe porque basta considerar m libre de cuadrados. Reemplazar m por su radical conserva el cociente y disminuye débilmente todas las valoraciones de φ. No hay restricción en dos. Poner
$$
 H(t)=\min\{r>2\ {\rm primo}: F(r)\ge t\},\qquad
 V(z)=\prod_{2<r<z}(1-1/(r-1)),
$$
con mínimo vacío infinito y $V(\infty)=0$.

**Teorema 1.** Uniformemente en F y $X\ge3$,
$$
                 \log B_F(X)=\int_3^X V(H(t))\,\frac{dt}{t\log t}+O(1).          \tag{1}
$$
Por tanto $B_F$ está acotada exactamente cuando converge la integral con extremo superior infinito.

**Teorema 2.** Para $D\ge1$, $a=\varphi(m)$ y $E=\{r>2\ {\rm primo}:v_r(a)>r^D\}$,
$$
                   \rho(m)\ll (1+D)\prod_{r\in E}\frac{r}{r-1}.                \tag{2}
$$
La constante es absoluta. Así $\sum_{r\in E}1/r\ge\log R(a)-\log(1+D)-O(1)$, donde $R(a)$ es la razón de la preimagen mínima. El factor de dos no interviene en el conjunto E.

**Teorema 3.** Si $F(r)=K$ para todo r, sea $G(K)=\sup_X B_F(X)$. Cuando K tiende a infinito,
$$
        G(K)=e^\gamma\log K+(e^\gamma+2C_2)\log\log K+O(1),                  \tag{3}
$$
donde $\gamma$ es la constante de Euler y $C_2=\prod_{r>2}(1-(r-1)^{-2})$ es la constante de los primos gemelos en la convención sin el factor dos.

## 2. Estimación común

Para x grande, un subintervalo $I\subset(x,2x]$ y $z\ge 2$, sea $T(I,z)$ la suma de $1/p$ sobre los primos de I para los que ningún primo impar menor que z divide $p-1$. Vale uniformemente
$$
            T(I,z)=V(z)\int_I \frac{dt}{t\log t}+O(1/\log^2 x).              \tag{4}
$$
Para $z\le x^{1/10}$ usamos el [lema fundamental, Ford, teorema 3.6](https://ford126.web.illinois.edu/sieve2023.pdf), sobre los $p-1$, a nivel $\lfloor x^{1/3}\rfloor$. En los enteros sin cuadrados formados con los primos de criba la densidad es $1/\varphi(d)$. Se excluye el primo dos de la criba. La condición de dimensión uno resulta de Mertens con error relativo $O(1/\log z)$ y de
$$
 V(z)=\frac{2 e^{-\gamma}C_2}{\log z}
                         + O\left(\frac{1}{(\log z)^2}\right).                 \tag{5}
$$

En efecto, dividir cada factor por $1-1/r$ deja $1-1/(r-1)^2$. Tomar como extremo de la criba el mayor entre dos y el último entero menor que z, pues dos no se criba. La estimación relativa del lema fundamental es $O(\log z/\log x)$, pues el error en función de $\log\lfloor x^{1/3}\rfloor/\log z$ decrece más rápido que su inverso en infinito y es acotado en intervalos compactos. Al multiplicarlo por V y la masa $\int_I dt/\log t$ queda $O(x/\log^2 x)$. El error de progresiones es menor por [Bombieri–Vinogradov](https://kskedlaya.org/18.785/bombieri.pdf), tomando la versión con máximo en extremos, también E3 del [consolidado](https://github.com/ahaytoumi97/formal-conjectures/blob/ee7c261d68ce07395fdeed9521b50d1052386726/erdos51_consolidated.pdf). La suma parcial da (4). Para $z>x^{1/10}$ se usa $T(I,z)\le T(I,x^{1/10})$ y ambos términos de (4) quedan absorbidos por el error. Se permite $z=\infty$.

Si se exime de la criba un conjunto finito E de primos impares y $2\le z\le x^{1/10}$, queda la misma condición de dimensión uno con los mismos parámetros. Basta la forma superior
$$
        T_E(I,z)\ll\frac{1}{\log x\log z}\prod_{r\in E}\frac r{r-1}
                                  +\frac1{\log^2 x}.                          \tag{6}
$$
En efecto, el cociente entre los productos locales es a lo sumo $\prod_{r\in E}(1-1/(r-1))^{-1}\le C_2^{-1}\prod_{r\in E}r/(r-1)$.

## 3. Demostración del criterio integral

Podemos sumar $1/p$ en lugar de $\log(p/(p-1))$ con error absoluto acotado en total. Trabajar en intervalos diádicos $(x,2x]$ desde x igual a tres, recortando el último por X. Sea $g(t)=V(H(t))$, no creciente entre cero y uno.

Para la cota inferior, en cada intervalo tomar todos los p que cuenta (4) con $z=H(2x)$. Multiplicar los primos elegidos de todos los intervalos. Si r impar divide $p-1$, por monotonía $F(r)\ge2x\ge p$. Por tanto
$$
     \sum_{p\ {\rm elegidos}}v_r(p-1)\le
                 v_r(F(r)!)\le F(r)/(r-1)\le F(r),
$$
pues los enteros $p-1$ divisibles por r son distintos. Así el testigo es admisible, incluso para las potencias altas de r. Como $2x\le t^2$ en el intervalo, su masa es al menos la integral de $g(t^2)$ contra $dt/(t\log t)$ menos un error sumable.

En sentido opuesto, para un m admisible, en $(x,2x]$ hay a lo sumo $x^{1/8}x^{1/4}$ primos de m con algún divisor primo impar de $p-1$ menor que
$z=\min(x^{1/8},H(x^{1/4}))$. Cada uno de los a lo sumo $x^{1/8}$ posibles divisores sólo puede servir a menos de $x^{1/4}$ primos. Su contribución es sumable. Para los restantes usar (4) con $V(z)\le g(x^{1/4})+O(1/\log x)$. Se tiene $x^{1/4}\ge t^{1/8}$, de manera que la cota superior usa $g(t^{1/8})$. Los pocos intervalos iniciales en los que z sería menor que 2 pueden absorberse en la constante.

Al cambiar t por $t^2$ o por $t^{1/8}$ en la integral sólo cambian los extremos, con pérdida acotada porque $0\le g\le1$. Esto prueba (1). Por ejemplo, para todo $\alpha>0$ y
$F(r)=\lfloor\exp(\exp((\log r)^\alpha))\rfloor$,
el supremo es finito exactamente para $\alpha<1$. En efecto $\log H(t)\sim(\log\log t)^{1/\alpha}$ por la existencia de primos entre una cantidad grande y su doble. Aplicar (5) y cambiar a la variable $\log\log t$.

## 4. Multiplicidades excepcionales

Poner $P_E=\prod_{r\in E}r/(r-1)$ y $\log X_0=10(1+D)P_E$. Los factores de m hasta $X_0$ cuestan en producto $\ll\log X_0$ por Mertens. Por encima dividir en intervalos diádicos desde $x=X_0$ y tomar $z=x^{1/(10(1+D))}$. Los primos p de m con algún divisor impar $r<z$ de su predecesor fuera de E son a lo sumo $z^{1+D}=x^{1/10}$ en el intervalo, por la propia definición de E. La suma de recíprocos de los restantes es
$$
               \ll (1+D)P_E/(\log x)^2
$$
por (6). Sumando en x resulta $O(1)$ por la elección de $X_0$. Al exponenciar queda (2).

Por tanto toda sucesión que responda afirmativamente al 51 exige, para cada D fijo, masa recíproca **divergente** entre los primos r cuya multiplicidad en el valor a supera $r^D$. La exigencia se refiere a cada valor de la sucesión, en el sentido de que esa suma finita debe tender a infinito cuando lo hace $R(a)$.

## 5. El segundo término con tope constante

Sea $L=\log K$ y $B=K L$. Para $c=1/20$ tomar como bases todos los primos $p\le cB$ y también los de $cB<p\le K^2$ sin divisor primo impar $r<p/(cB)$ de $p-1$. El número m es su producto. Para un r fijo, cada base que consume una valoración de r es a lo sumo $cBr$. Por tanto
$$
 v_r(\varphi(m))\le\sum_{j\ge1}\pi(cBr;r^j,1).
$$
Para $r^{j-1}\le\sqrt{cB}$ usar [Brun–Titchmarsh](https://ford126.web.illinois.edu/sieve2023.pdf), teorema 4.2, con $\log(cB/r^{j-1})\ge\frac12\log(cB)$. El aporte es a lo sumo
$$
     (4+o(1))\frac{cB}{\log(cB)}\frac{r^2}{(r-1)^2}.
$$

En las demás potencias basta contar enteros, a lo sumo $cB/r^{j-1}$ por nivel j y $O(\sqrt B)$ en total. Las estimaciones son uniformes en r. Como $r^2/(r-1)^2\le9/4$, la elección de c da $v_r(\varphi(m))\le K$ para K grande.

Para la cota superior, las bases hasta B se cuentan todas. Las que superan $K^2$ aportan $O(1/L)$ a la suma de recíprocos. En efecto, en $(x,2x]$ con $x\ge K^2$, los divisores impares de los predecesores menores que $x^{1/4}$ y primos afectan a lo sumo $K x^{1/4}\le x^{3/4}$ bases, y (4) con $z=x^{1/4}$ aporta $O(1/\log^2 x)$.

Entre B y $K^2$ tomar intervalos diádicos desde B, usar $u=\log(x/B)$ y poner
$$
                     z=\max(2,e^u/(1+u)^2).
$$
Los divisores primos impares menores que z afectan a lo sumo $Kz$ bases por intervalo. Sumar $Kz/x$ da $O(1/L)$ por la convergencia de $\sum_j(1+j\log 2)^{-2}$. Se usa (4) para los demás. Para la cota inferior, entre $cB$ y $K^2$ tomar los intervalos diádicos desde $cB$, ahora con $u=\log(x/(cB))$ y $z=2e^u$. Todo primo contado por (4) está en la construcción.

En ambos casos, con $C=2e^{-\gamma}C_2$, (5) da
$$
                     V(z)=\frac{C}{1+u}
                    +O\left(\frac{\log(2+u)}{(1+u)^2}\right).
$$
Esto vale también al comienzo tomando la constante del error suficientemente grande. Se puede sustituir u por $\log(t/B)$ o $\log(t/(cB))$ respectivamente, ya que varía a lo sumo $\log 2$ en un intervalo.

El error integrado es $O(1/L)$, lo mismo que el coste de sumar los errores de (4). Así, con A igual a B o $cB$, la contribución estimada por la criba entre A y $K^2$ queda en ambos sentidos
$$
 C\int_0^{\log(K^2/A)}
         \frac{du}{(1+u)(\log A+u)}+O(1/L)
            =C\frac{\log L}{L}+O(1/L).
$$
Esto se comprueba por fracciones simples o sustituyendo el segundo factor del denominador por L con error integrado $O(1/L)$.

Cambiar $1/p$ por $\log(p/(p-1))$ para $p>A$ cuesta $O(1/A)$. Hasta A el producto de Mertens es $e^\gamma\log A+O(1)=e^\gamma(L+\log L)+O(1)$. Multiplicar por $\exp(C\log L/L+O(1/L))$ prueba (3). En particular se obtiene la cota superior de (3) para $R(a)$ bajo el tope K. La construcción de la cota inferior es para $\rho(m)$, sin afirmación de minimalidad.
