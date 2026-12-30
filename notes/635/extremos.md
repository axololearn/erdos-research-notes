# Escasez de contactos entre reservas cerca de un extremo

30 de diciembre de 2026 UTC. El [problema 635 y sus antecedentes](frontera.md). Aquí $P_*(m)$ es la mayor potencia de un primo que divide al entero positivo m, con $P_*(1)=1$. Los logaritmos usados para medir longitudes binarias tienen base dos.

**Lema.** Fijar $K>0$, $\sigma=\pm1$ y $\tau\in\{-1,0,1\}$. Para $N$ entero positivo, $L=\lfloor \log_2 N\rfloor$ grande, hay a lo sumo $O_K(L/\log L)$ índices $1\le a\le L$ para los que algún entero impar v satisface
$$
       |N-(2^a+\tau)v|\le K P_*(2^a+\sigma).                       \tag{1}
$$
La cota es uniforme en N. Los dos signos se pueden escoger independientemente.

## 1. Divisores de los exponentes

Poner $B=\lfloor L^{1/3}\rfloor$. Hay $O(L/\log L)$ índices a sin divisor primo impar menor o igual a B. En efecto, su parte impar es 1, primo o producto de dos primos mayores que B, permitiendo repetición. Para cada exponente de dos j, con $X=L/2^j\ge B$, el número de primos es $O(X/\log B)$ por la estimación de Chebyshev. El de productos es a lo sumo
$$
      \sum_{B<p\le X/B}\pi(X/p)
        \ll \frac{X}{\log B}\sum_{B<p\le L}\frac1p
        \ll \frac{X}{\log B}.
$$
La última suma es acotada por la misma estimación en intervalos diádicos, ya que $\log L/\log B$ permanece acotado. Sumar en j e incluir las potencias de dos.

Descartar además $a<L/\log_2 L$. Para el resto escribir $a=bl$ con l primo impar a lo sumo B. Entonces $b\ge R=L^{2/3}/\log_2 L$. Sean $A=2^a$, $U=2^b+\sigma$ y $V=(A+\sigma)/U$. Como $2^b\equiv-\sigma\bmod U$, la suma geométrica que define V da $\gcd(U,V)\mid l$. Para cada primo, el menor de los dos aportes de potencia en U,V es a lo sumo l. Por tanto
$$
      P_*(A+\sigma)\le l\max(U,V)\le 4BA\,2^{-b}.
$$
Con (1) se tiene $|N/(A+\tau)-v|\le 8KB\,2^{-R}$.

## 2. Interpolación y paridad

Sean $m=\lceil2\log_2 L\rceil$, $H=\lfloor R/(10m^2)\rfloor$. Poner
$$
        F(X)=N\sum_{j=1}^m(-\tau)^{j-1}X^j .
$$
El término inicial tiene coeficiente N incluso si $\tau=0$. El error al sustituir $N/(2^a+\tau)$ por $F(2^{-a})$ es a lo sumo $2N2^{-a(m+1)}\le2^{2-L}$. Se obtiene $|F(2^{-a})-v|\le2^{-R/2}$ para L suficientemente grande en función de K.

Supongamos que hay $m+1$ de tales índices $a_0<\dots<a_m$ en un intervalo de longitud H. Considerar $x_i=2^{a_m-a_i}$ y el polinomio $G(X)=F(2^{-a_m}X)$. Por interpolación en cero,
$$
   0=G(0)=\sum_{i=0}^m\lambda_i G(x_i),
   \qquad \lambda_i=\prod_{h\ne i}\frac{x_h}{x_h-x_i}.
$$
Tras retirar potencias de dos de cada fracción, los denominadores son impares. Los numeradores también lo son si $i=0$. Para cada $i>0$, el factor con $h=0$ deja numerador par. Así $\sum_i\lambda_i v_i$ tiene numerador impar sobre denominador impar para cualesquiera impares $v_i$.

Multiplicar por $D=\prod_{i<h}(x_i-x_h)>0$. Cada $D\lambda_i$ es entero de valor absoluto a lo sumo $2^{Hm(m+1)/2}$, pues m diferencias se sustituyen por m factores $x_h$. Entonces el entero no nulo $D\sum_i\lambda_i v_i$ tiene valor absoluto a lo sumo
$$
           (m+1)2^{Hm(m+1)/2-R/2}<1,
$$
contradicción. Hay a lo sumo $m(1+L/H)\ll L^{1/3}(\log L)^4$ índices restantes, que prueba el lema.

## 3. Dos aplicaciones precisas y el obstáculo

En [Volokitin, §3](https://github.com/jeckside/erdos-635/blob/102e7f237264d8af61888486222612282bebdc93/paper/main.tex) se apartan reservas $z=(A-1)v$, v impar, a distancia a lo sumo $10T(A-1)$ de un extremo de $I_A=((A-1)N/(A+1),(A-1)N/A]$, A diádico y $T=\operatorname{mcm}(1,\ldots,t-1)$. El recorte completo cuesta allí $O_t(L)$. Si se consideran sólo los contactos de un paso de potencia de primo $d\mid T(A-1)$ que salen de $I_A$, entonces la distancia es a lo sumo $d\le T P_*(A-1)$. Dividiendo por $A-1$ y multiplicando por A o $A+1$ se llega a (1) con $K=3T$. Por cada A sólo hay $O_t(1)$ opciones de v. En consecuencia hay $O_t(L/\log L)$ reservas afectadas por estos cruces. También vale si se permite un desplazamiento de a lo sumo diez veces ese paso.

En segundo lugar, si $p>\sqrt N$ es primo, $y\le N<y+p$, $p\mid y$, y $y-p=(2^a+\sigma)v$ con v impar y $p\mid2^a+\sigma$, entonces se cumple (1) con $K=2,\tau=\sigma$. Hay $O(L/\log L)$ de estos y, porque para cada a y signo hay a lo sumo un primo $p>\sqrt N$ que divida $2^a+\sigma$ (dos primos así tendrían producto mayor que $N+1$ para N grande), y para cada p hay sólo un último múltiplo. Se supone $1\le a\le L$.

Este argumento no autoriza a suprimir el recorte completo de Volokitin. Tampoco trata las reservas en que $y-p$ es reemplazado por $y-up$ para u grande, ni el coste de los marcadores del interior. Por sí solo no determina el coeficiente del exceso.

## 4. Alcance del control

[Lean](../../lean/Erdos/P635Parity.lean) verifica que una combinación entera con un coeficiente impar y los demás pares da un entero impar cuando el primer valor es impar, así como la desigualdad de error absoluto total al compararla con una combinación nula sobre los racionales. Se aplica al multiplicar por un denominador común impar. El argumento que produce esos coeficientes y las estimaciones asintóticas son manuscritos. [Programa exacto](../../experiments/635/interpolation.py) con fracciones para todos los conjuntos de nodos de diámetros binarios hasta 14 y grado hasta 7, normalizados en el origen de los exponentes. [Salida](../../experiments/635/interpolation.txt). [Revisión](../review-635-extremos.md).
