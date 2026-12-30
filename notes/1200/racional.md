# Clases que comparten una fracción de denominador polilogarítmico

30 de diciembre UTC. [Antecedentes](frontera.md). En cada módulo primo el centro racional $h/q$ se interpreta como una congruencia lineal. Permitir $q$ creciente requiere adaptar el teorema para [centros enteros](centro.md). Se usa una ley sobre productos para ganar una potencia de logaritmo tan grande como se necesite contra los caracteres de conductor pequeño.

## 1. Resultado

Fijar $K,A,B>0$ y $J\ge0$. Se eligen primos hasta N de coste recíproco total a lo sumo K, y una clase $b_p$ por primo. Tomar enteros coprimos h y q con
$$
                1\le q\le(\log N)^B,\qquad |h|\le AqN .
$$
Sea Q el conjunto de primos elegidos con $qb_p\not\equiv h\pmod p$, incluyendo los divisores de q elegidos. Suponer que los de Q no superan $N^\theta$ y que $\sum_{p\in Q}1/p\le J$. Si $\theta$ satisface [centro (1) o (3)](centro.md), quedan sin cubrir en $[1,N]$ al menos
$$
                    N/(\log N)^{r^2+B}
$$
posiciones para N suficientemente grande, para cualquier r par fijo con $r>B+2$. En particular, en una cobertura completa no pueden darse esas congruencias por encima del corte ni siquiera con un subconjunto de excepciones de coste $o((\log N)^{-r^2-B})$.

## 2. Intervalo de los factores y restricciones locales

Si $2\in Q$ y q es impar poner $c=2$ y quitar el 2 de Q. En los demás casos poner $c=1$. Se buscarán posiciones n mediante
$$
              qn-h=\sigma c\,m_1\cdots m_r,\qquad \sigma\in\{1,-1\}.
$$
El signo se elige para que los valores continuos de $\sigma(qn-h)$ con $1\le n\le N$ contengan, en el semieje positivo, un intervalo de longitud al menos $qN/3$ para N grande. Poner $Y=(qN)^{1/r}$. Hay un intervalo $I\subset[c_1Y,c_2Y]$ de longitud al menos $c_1Y$, con $0<c_1<c_2$ según A y r, tal que cualesquiera $m_i\in I$ dan $1\le n\le N$ si n es entero. Basta tomar una parte interior de longitud $qN/6$ y aplicar la raíz de orden r después de dividir por c.

Cada factor entero de I debe evitar la divisibilidad por **cualquier** primo elegido, incluido el eventual 2 retirado de Q, y también por cada divisor primo de q. Así, si se obtiene n entero, evita automáticamente las clases con $qb_p\equiv h$ salvo el posible efecto del factor c, que sólo aparece si el primo 2 es no central. En ese caso n evita también la clase de 2 porque $qn\equiv h$ módulo dos.

Llamar $\psi$ al indicador de coprimalidad con los primos elegidos y $\psi_q$ al que incorpora además q. Escribir $Z=\sum_{m\in I}\psi_q(m)$ y $L=\log N$. Se tiene uniformemente
$$
              Z\ge Y L^{-o(1)} .                                    \tag{1}
$$
En efecto para $\psi$ sola, por el teorema 1 de Erdős y Ruzsa y [Davis (1)](https://itsdavis.com/solved-conjectures/docs/erdos-ruzsa-research/) el total en I es $\gg Y$. Si e divide q y $\psi(e)=1$, por multiplicatividad completa y la misma estimación de variación lenta,
$$
   \sum_{m\in I,\ e\mid m}\psi(m)
      =\frac1e\sum_{m\in I}\psi(m)+
                        O\left(\frac{Y(1+\log e)}{e\log Y}\right).
$$
Basta aplicar el argumento en los dos extremos, tomando I semiabierto. Inclusión y exclusión sobre los primos de q no elegidos da como multiplicador principal al menos $\varphi(q)/q=L^{-o(1)}$ por Mertens. Los errores cuestan a lo sumo $YL^{-1+o(1)}$ pues $q\le L^B$.

## 3. Caracteres de conductor pequeño

Escribir $S(\chi)=\sum_{m\in I}\psi_q(m)\chi(m)$. Para H fijo tan grande como haga falta y para todo carácter primitivo no principal de conductor a lo sumo $L^H$ se cumple
$$
                            S(\chi)\ll Y L^{-1+o(1)} .               \tag{2}
$$
Para verlo repetir una descomposición de Davis. El valor absoluto de $\mu*\psi_q$ es el indicador $h_0$ de productos libres de cuadrados de los primos prohibidos a los factores. Se tiene
$$
     \sum_{d\ge1}h_0(d)/d\ll L^{o(1)},\qquad
     \sum_{d\le t}h_0(d)\ll t L^{o(1)}/\log t \quad(t\ge 2).
$$
La primera es el producto finito, y para la segunda sumar $\log d$ sobre el soporte de $h_0$. Cada factor primo $\ell$ de d deja $d/\ell$ en el soporte, de modo que la suma se acota por
$\sum_{m\le t}h_0(m)\sum_{\ell\le t/m}\log\ell\ll t L^{o(1)}$
con $\ell$ primo. Tratar $d\le\sqrt t$ trivialmente.

Desarrollar $\psi_q=1*(\mu*\psi_q)$, con 1 la función constante. Para $d\le Y/L^{H+3}$ el carácter sumado en el cofactor cuesta a lo sumo $L^H$ por periodicidad. Para d mayor usar la cota trivial y la estimación anterior, sumando sobre los cofactores $m\le c_2L^{H+3}$ un coste $O(YL^{-1+o(1)}/m)$. Resulta (2).

## 4. Una suma de errores con módulo común

Sea $\mathcal D$ la familia de productos de primos distintos de Q. Fijar $0<d_*<1/2$, $D=N^{d_*}$. Para $d\in\mathcal D$ contar las r-tuplas de factores admisibles de I cuyo producto es b módulo $qd$. Denotar ese número por $A_d(b)$. Entonces
$$
 \sum_{d\in\mathcal D,\ d\le D}
   \max_{(b,qd)=1}\left| A_d(b)-\frac{Z^r}{\varphi(qd)}\right|
                       =o(Z^r/\varphi(q)).                          \tag{3}
$$
En efecto por ortogonalidad el error por módulo se acota por la suma de $|S(\chi)|^r/\varphi(qd)$ sobre los caracteres no principales. Cada carácter puede reemplazarse por el primitivo que lo induce, pues todo factor admisible es coprimo a $qd$. Para cada carácter primitivo de conductor l el peso acumulado es a lo sumo
$$
 \sum_{\substack{d\in\mathcal D\\ l\mid qd}}\frac1{\varphi(qd)}
   \ll_K \frac1{\varphi(q)}\sum_{s\mid d,\ d\in\mathcal D}\frac1d
   \ll_K \frac1{s\varphi(q)}
   \le L^{o(1)}/l,\qquad s=\frac{l}{(l,q)} .
$$
Se usa $d/\varphi(d)\le e^{2K}$, $l\le qs$ y $s\mid d$ como condición necesaria y suficiente, aun si $q,d$ tienen factores comunes.

Para $1<l\le L^H$ aplicar la [gran criba multiplicativa, teorema 16.2](https://kskedlaya.org/ant/chap-largesieve2.html) a los coeficientes $\psi_q(m)\mathbf1_{m\in I}$. La suma de los cuadrados de $|S|$ sobre todos estos caracteres primitivos es $O((Y+L^{2H})Y)=O(Y^2)$. Acotar los $r-2$ factores restantes por (2). La contribución total es
$$
              \ll Y^r L^{2-r+o(1)}=o(Z^r/\varphi(q))
$$
por (1) y $r>B+2$.

Para $l>L^H$ escribir $S^{r/2}$ como suma de caracteres con coeficientes de conteo de productos de $j=r/2$ factores. La suma de cuadrados de los coeficientes es $\ll Y^j L^{j^2-1}$. En efecto están soportados hasta $(c_2Y)^j$ y acotados por la función de divisores ordenados $\tau_j$, con $\tau_j^2\le\tau_{j^2}$ y
$\sum_{n\le x}\tau_k(n)\le x(1+\log x)^{k-1}$. La desigualdad puntual se ve para potencias de primos acoplando cada pareja de composiciones débiles del exponente mediante una tabla de $j\times j$ con esas sumas por filas y columnas. Basta emparejar en orden los elementos de los dos repartos. La tabla recupera la pareja.

La misma gran criba y el peso por conductor acotan cada banda $R<l\le2R$ por
$$
           \ll L^{j^2-1+o(1)}(Y^r/R+R Y^j).
$$
Sumando diádicamente hasta $qD$ se obtiene $o(Z^r/\varphi(q))$ tomando $H>j^2+B+2$, pues $qD/Y^j=N^{d_*-1/2+o(1)}$. Así queda (3).

## 5. Clases simultáneas y criba

Retener las tuplas con $\sigma c\prod m_i\equiv-h\bmod q$, de modo que n es entero. Son $(1+o(1))Z^r/\varphi(q)$ por (3). Darles la ley uniforme. Para cada $p\in Q$ considerar el suceso de que n reciba la clase $b_p$. Si $b_d$ agrupa por el teorema chino las clases de los primos de d, el suceso simultáneo corresponde exactamente a
$$
               \sigma c\prod m_i\equiv qb_d-h\pmod {qd}.
$$
En efecto $d\mid n-b_d$ equivale a $qd\mid q(n-b_d)$ sin pedir $(q,d)=1$. El segundo miembro es coprimo con $qd$ y c también, por la retirada especial del 2. Por (3), las probabilidades de intersecciones, para $d\le D$, difieren en norma suma $o(1)$ del modelo independiente de probabilidades
$$
    \nu(p)=\frac{\varphi(q)}{\varphi(qp)}
       =\begin{cases}
         1/p & p\mid q,\\
         1/(p-1) & p\nmid q .
        \end{cases}
$$
En efecto $\nu(d)=\prod_{p\mid d}\nu(p)=\varphi(q)/\varphi(qd)$ y la suma de estas probabilidades modelo es $\le\exp(2K)$, de modo que el error del normalizador se absorbe. La retirada garantiza $\nu(p)\le1/2$.

Para aplicar [sucesos](sucesos.md) condicionar primero a evitar los aciertos de los $p\le\sqrt L$ de Q. Su producto w es $\exp(O(\sqrt L))=N^{o(1)}$. La probabilidad de la condición es $\prod_{p\mid w}(1-\nu(p))+o(1)\gg_K1$ por inclusión y exclusión. En la ley condicionada, hasta nivel $D/w$, el error en norma suma respecto de $\nu(d)$ sobre los productos restantes sigue siendo $o(1)$, porque las expansiones por inclusión y exclusión gastan cada error en $ed$ con $e\mid w$ a lo sumo una vez, y la renormalización se controla como antes. El coste de sustituir $\nu(d)$ por $1/d$ es $o(1)$ en suma, por comparación de productos eulerianos y la convergencia de $\sum_p1/(p(p-1))$.

Así (1) de sucesos vale con $X=N^\theta$, nivel $D/w$ y coste J. Elegir $d_*$ exactamente como en centro §3. Queda una proporción positiva de las tuplas retenidas sin recibir clase alguna.

## 6. Volver a las posiciones

En total sobreviven $\gg Z^r/\varphi(q)\ge N L^{-o(1)}$ tuplas. Cada n recupera el producto $\sigma(qn-h)/c$. La suma de cuadrados de los números de representaciones por n es $\ll qN L^{r^2-1}$ por la misma cuenta de divisores del §4, ahora con r factores. Cauchy da al menos $N L^{1-r^2-B-o(1)}$ posiciones distintas, que basta. Los primos excepcionales que se hubieran retirado al comienzo con coste $o(L^{-r^2-B})$ cuestan a lo sumo $2N$ por dicho coste. Esta prueba no afirma una proporción fija cuando q crece arbitrariamente dentro del rango polilogarítmico.
