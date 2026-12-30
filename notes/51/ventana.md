# Saltar el intervalo intermedio con Brun–Titchmarsh en promedio

[Objetivo y notación](umbral.md). Para $0.1\le\lambda\le0.58$ y b no excepcional se tienen $\gg y/(M_bL)$ primos de (2), sin factores impares no provistos hasta S, sin factores en $(S,Y]$ y sin cuadrados de primos mayores que Y en n. Incluimos este último requisito también cuando $Y<\sqrt y$.

## 1. El insumo para módulos grandes

Sea $x=1000y$. De [Konyagin, Pomerance y Shparlinski, (10) y prueba del lema 6](https://math.dartmouth.edu/~carlp/PDF/PseudoPowers-1.pdf#page=7), que remiten a Fouvry, Baker y Harman y a los teoremas 8.2 y 8.4 de *Prime-detecting sieves*, usamos lo siguiente. Para cada u fijo en $[1/2,0.55]$ y cualquier A fijo, para todos los $k\le x^u$ salvo $O_A(x^u/(\log x)^A)$ excepciones,
$$
                \pi(x;k,1)\le C\,\frac{x}{\varphi(k)\log x},
                  \quad C=2.85.                                \tag{3}
$$
Para $u\in[1/2,0.581]$ se puede tomar $C=3.18$. En efecto, los valores citados de la función no decreciente en 0.55 y 0.581 son 2.66 y $14/(12-13\cdot0.581)<3.15$. Ambas elecciones dejan holgura para el épsilon. Sólo necesitamos la clase 1.

## 2. Cómo sumar las excepciones

Para $y^{0.5001}<\sigma\le y^{0.5498}$ primo aplicar (3) con $k=M_b\sigma$ y $C=2.85$. Para $y^{0.5498}<\sigma\le y^{0.58}$ aplicar con $C=3.18$. En cada rango, salvo para b excepcionales, las $\sigma$ que violan la cota contribuyen $o(1)$ a $\sum 1/\sigma$, uniformemente aunque se recorte el rango.

Aquí van los detalles para no presuponer uniformidad en u. Fijar uno de los rangos y su C. Integrar sobre $[1/2,u_*]$ con $u_*=0.55$ o $0.581$, respectivamente. Para cada u contar los k en $(x^u/2,x^u]$ que violan (3). Fuera de un conjunto medible de u de longitud $o(1)$, el número es a lo sumo $x^u/(\log x)^{50}$. En efecto, para cada u fijo esto se cumple eventualmente por (3) con $A=51$. Aplicar convergencia dominada a los indicadores de incumplimiento, sin exigir tasa.

Para cada $k=M_b\sigma$ considerado, el intervalo $[\log k/\log x,\log(2k)/\log x)$ está dentro del intervalo de integración para y grande. Su longitud es $(\log 2)/\log x$. La suma de los recíprocos buscada es la integral de la suma sobre $x^u/2<M_b\sigma\le x^u$ de los recíprocos correspondientes, multiplicada por $(\log x)/\log 2$. En los u descartados la suma interior es $O(1/L)$ para cada b por el teorema de los números primos en el intervalo diádico de $\sigma$. En el resto sumar primero sobre $B\le b<2B$. Cada k determina a $\sigma$ por ser su mayor factor primo, y luego a b. Además $1/\sigma\le4\cdot2^eB/x^u$. Por tanto la contribución integrada de esos u, incluyendo el multiplicador, sumada sobre esos b, es $O(B L^{-21})$, pues $2^e\le L^{28}$. Quedan $O(B L^{-20})$ excepciones si se permite $1/L$ por b para esta parte. Esto prueba la afirmación.

## 3. Contar los nuevos primos

Normalizar por $V_b=x/(\varphi(M_b)\log x)$. Se parte de $(0.999+o(1))V_b$ primos $y<q\le x$, $q\equiv1\pmod{M_b}$, por el teorema de los números primos y Bombieri–Vinogradov para los b no excepcionales. Sea $n=(q-1)/M_b$. Descartar los que tienen un divisor primo $\sigma\in(S,Y]$. Un divisor así exige $q\equiv1\pmod{M_b\sigma}$ y $\varphi(M_b\sigma)\ge\varphi(M_b)(\sigma-1)$.

Usamos sólo la cota hasta x para los descartes. Para $\sigma\le y^{0.4998}$ aplicar Bombieri–Vinogradov. Para $y^{0.4998}<\sigma\le y^{0.5001}$ basta Brun–Titchmarsh con constante 5 en la escala de (3), pues $M_b\sigma\le y^{0.501}$. Por encima usar §§1–2. El $o(1)$ de masa recíproca excepcional cuesta $o(V_b)$ por Brun–Titchmarsh ordinario con constante 6 para los módulos hasta $y^{0.581}$. En las dos aplicaciones de Bombieri–Vinogradov se suman los errores absolutos sobre todos los b y, donde corresponda, sobre $\sigma$. Los módulos están por debajo de $y^{0.49995}$ y la multiplicidad es $O(L)$. Esto da $O(y/L^{50})$ en total, permitiendo error $V_b/L$ para cada b salvo excepciones admisibles.

En unidades de $V_b$, por Mertens la pérdida total es a lo sumo, salvo $o(1)$,
$$
 \int_{\lambda/2-0.0003}^{\lambda}\frac{c(u)}{u}\,du,\qquad
 c(u)=\begin{cases}
  1& u\le0.4998,\\
  5& 0.4998<u\le0.5001,\\
  2.85& 0.5001<u\le0.5498,\\
  3.18& 0.5498<u\le0.58.
 \end{cases}
$$
Hasta $\lambda=0.4998$ la integral es menor que $0.71$ y después crece, pues $c(\lambda)/\lambda>1/(\lambda-0.0006)$ en los tramos abiertos posteriores. En el extremo derecho vale
$$
 \log(0.4998/0.2897)+5\log(0.5001/0.4998)
 +2.85\log(0.5498/0.5001)+3.18\log(0.58/0.5498)<0.989.
$$
Así queda margen frente a 0.999.

Para acabar basta contar enteros $n\le x/M_b$. Los que tienen un factor primo impar no provisto hasta S o un factor cuadrado de primo superior a Y son $O((x/M_b)(L^{-20}+1/Y))$. Para $\Omega(n)> e$ son $O((x/M_b)L^{3/2}(2/3)^e)$ por el producto de Euler para $(3/2)^{\Omega(n)}/n$. Estas pérdidas son $o(V_b)$. No se impone que n sea impar, pues cada potencia adicional de dos se paga en [umbral §4](umbral.md).
