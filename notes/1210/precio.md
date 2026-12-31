# Precio armónico de los residuos ya fijados

31 diciembre UTC. La [pregunta de Erdős](frontera.md) sigue abierta. Para cada primo p fijar una clase $h_p$ o sortearla uniformemente, con independencia entre todos los sorteos. La decisión de cuáles fijar y con qué valor se toma antes de los sorteos. Sea P el conjunto de primos fijados y $M_Y(h)$ el máximo del peso $\sum_{d\in S}1/d$ sobre subconjuntos de los enteros de $[1,Y]$ con a lo sumo un miembro en cada clase $h_p$.

Escribamos $c=e^{-\gamma}$. Proponemos la cota
$$
        \mathbb E M_Y(h)
        \le c\log\log Y+(2-c)\sum_{p\in P,\ p\le Y}\frac1p+O(1).         \tag{1}
$$
El error es absoluto para $Y\ge3$. Se mantiene el precio de pasar de la media a la cota de criba en la proporción de masa recíproca pagada, aunque se decidan primos intermedios en vez de un segmento inicial.

## 1. El denominador de Selberg

Para $s>0$ y un conjunto E de primos poner
$$
 H_E(s)=\sum_{\substack{r\le e^s\ {\rm libre\ de\ cuadrados}\\
                  p\mid r\Rightarrow p\in E}}\frac1{\varphi(r)}.
$$
Tomar el mismo valor por continuidad a derecha en cero, y cero en s negativo. Para $E\subset\{q\le p\}$, $a=\log p$ y $1\le u<v$ afirmo
$$
 \log\frac{H_E(v)}{H_E(u)}
 \le \int_u^v\left(1-\frac{H_E(t-a)}{H_E(t)}\right)\frac{dt}t
                  +O\left(\frac{\log(2+a)}u\right).                \tag{2}
$$

Escribir $H=H_E$. Al expandir $\log r=\sum_{q\mid r}\log q$ en los saltos de la medida $t\,dH(t)$ y permitir también que el cofactor contenga q, se obtiene una mayorante por la convolución de $dH$ con
$$
                 \sum_{q\le p}\frac{\log q}{q-1}\delta_{\log q}
$$
sobre todos los primos en la suma. Esta última medida difiere de la de Lebesgue en $[0,a]$ a lo sumo en constante sobre cada intervalo, por Mertens. Por ello para $z\in[u,v]$,
$$
  \int_{(u,z]} t\,dH(t)\le\int_u^z (H(t)-H(t-a))\,dt+O(H(z)).
$$
Para pasar al logaritmo de H se cuenta cada salto de la izquierda con multiplicador $1/(tH(t-))$, decreciente. Estrictamente, tomar $s_0=u<s_1<\cdots<s_m\le v$ con los saltos positivos de H en $(u,v]$, y si $m=0$ no hay nada que demostrar. En el intervalo $(s_{j-1},s_j]$ usar el multiplicador $b_j=1/(s_j H(s_{j-1}))$. Con él el salto ponderado domina el del logaritmo y la parte integrada queda acotada por el integrando de (2). Por suma parcial la contribución del error está acotada por una constante por
$$
 b_m H(s_m)+\sum_{j<m}(b_j-b_{j+1})H(s_j)
 \ \le\ \frac1u+\frac1u\sum_{j\le m}
                \frac{H(s_j)-H(s_{j-1})}{H(s_{j-1})}.
$$
Cada incremento relativo es a lo sumo uno y $H\le\prod_{q\le p}(1-1/q)^{-1}\ll1+a$. Esto da (2).


## 2. Comparación por el último primo

Usar la función de Dickman $\rho$, igual a uno en $[0,1]$, cero para argumentos negativos, con $t\rho'(t)=-\rho(t-1)$ para $t>1$. Poner $R(t)=\int_0^t\rho(v)\,dv$ para t positivo y cero antes. Se tiene
$$
 tR'(t)=R(t)-R(t-1),\qquad R(\infty)=e^\gamma .
$$
La primera identidad se verifica derivando y evaluando en uno. Así $\rho$ es positiva (examinar un posible primer cero) y decreciente con $\rho(t)\le\rho(t-1)/t$ para $t>1$. Para recordar la constante, su transformada de Laplace B cumple $-B'(z)=B(z)(1-e^{-z})/z$ por la primera identidad y Fubini. Como $z B(z)\to1$ en el infinito, usar la identidad clásica $\int_0^z(1-e^{-t})\,dt/t=\log z+\gamma+o(1)$. Ésta se obtiene también comparando en z entero con $\int_0^z (1-(1-t/z)^z)\,dt/t=\sum_{j=1}^z 1/j$ por convergencia dominada, con mayorante uno hasta 1 y $e^{-t}/t$ después.

Para $x>0$ definir
$$
  f(x)=1-H(a(x-1))/H(ax),\qquad F(x)=1-R(x-1)/R(x).
$$
Entonces, uniformemente en E y a suficientemente grande,
$$
        \int_1^\infty f(x)\,\frac{dx}x\le\gamma+O(a^{-1/4}).      \tag{3}
$$

En efecto F tiene integral $\log R(\infty)-\log R(1)=\gamma$ con esa medida y para $x>1$ cumple
$$
             F(x)=1-\exp\left(-\int_{x-1}^x F(s)\frac{ds}s\right).
$$
Sea $\eta=\sqrt{\log(2+a)/a}$ y $D=\sup_{x>0}(f(x)-F(x))_+$. Si $x\le1+\eta$ la diferencia es a lo sumo $\eta$ porque $1-F(x)\le\max(0,x-1)$. Para x mayores, por (2)
$$
      f(x)-F(x)\le (1-F(x))\left(
                   D\log\frac{x}{x-1}+O(\eta)\right).
$$
El coeficiente de D es a lo sumo $\log2$ porque $\min(1,x-1)\log(x/(x-1))\le\log2$. Así $D\ll\eta$. Para $x\ge2$ se tiene además $f(x)\ll1/x$ por (2). Integrar hasta a y usar esta cota en la cola da (3). Para los p acotados la integral es finita pues el producto de los primos hasta p también lo es.

## 3. Integración en la escala de criba

Poner $V_P(x)=\prod_{p\in P,\ p\le x}(1-1/p)$ y
$$
         U(s)=\frac1{V_P(e^s) H_P(s/2)},\qquad s\ge1 .
$$
Es creciente al añadir primos a P pues sus recíprocos son probabilidades de que un producto de primos independientes, presentes con probabilidad $1/p$ hasta $e^s$, no supere $e^{s/2}$. Para P con todos los primos, $H_P(s/2)\ge s/2$ por agrupación de la serie armónica por radical. Mertens da por tanto $1\le U(s)\le 2e^\gamma+O(1/s)$.


Introducir los primos de P en orden creciente. Al incorporar p, para $s\ge a=\log p$ el multiplicador de U es $1/(1-f(s/(2a))/p)$, con E los primos anteriores. Para $s<a$ no hay cambio. El logaritmo del multiplicador no supera $(1/p+O(p^{-2}))f(s/(2a))$. Por (3) y la contribución $\log2$ en $a\le s<2a$, para $S\ge1$ resulta
$$
 \int_1^S\log U(s)\frac{ds}s
    \le \log(2e^\gamma)\sum_{p\in P,\ p\le e^S}\frac1p+O(1).
$$
Aquí el coste adicional es sumable por $\sum_p1/(p(\log p)^{1/4})<\infty$. Mediante la cuerda de la exponencial en $[0,\log(2e^\gamma)]$ y error $O(1/s)$ en el extremo,
$$
       \int_1^S U(s)\frac{ds}s\le
            \log S+(2e^\gamma-1)\sum_{p\in P,\ p\le e^S}\frac1p+O(1).  \tag{4}
$$


## 4. Del denominador al peso

Escribir $z(d)=d/\log(2d)$ y $I_d$ para el indicador de evitar todas las clases hasta $z(d)$. El máximo en (1) es a lo sumo $\sum_{d\le Y} I_d/d+O(1)$ por el argumento de Li y [DotCSV §2](https://erdosproblemaday.com/submission/5y8ej9). Para un d admitido que no se cuenta elegir un primo p infractor. El coste es a lo sumo $1/(p\log(2p))$ y esos primos son distintos.

Para $D=e^s$ grande,
$$
             \sum_{d\le D}\mathbb E I_d
             \le \frac{c D}s U(s)+O(D\log s/s^2).            \tag{5}
$$
Ignorar a coste admisible $d\le D/s^3$. Para los demás la probabilidad de evitar las clases aleatorias es
$$
    \prod_{p\notin P,\ p\le z(d)}(1-1/p)
         \le\frac{c}{s V_P(D)}(1+O(\log s/s))
$$
por Mertens. En las clases fijadas cribar la totalidad de $[1,D]$ hasta $R=e^{s/2}/s^3$, menor que cada $z(d)$ que queda. Selberg da la cota
$$
             D/H_P(\log R)+O(R^2\log^2 R)
$$
para el número de enteros que sobreviven.

En efecto sobre los r de $H_P(\log R)$ tomar pesos definidos por
$$
      \sum_{r\mid k}\lambda_k/k=\frac{\mu(r)}{\varphi(r)H_P(\log R)}
$$
con k en la misma lista. La inversión da $\lambda_1=1$, $|\lambda_k|\le k/\varphi(k)\le\tau(k)$. Sumar sobre d el cuadrado de la suma de $\lambda_k$ sobre k donde todas las congruencias se cumplen. La contribución principal por el resto chino es D por la suma de los cuadrados de los miembros derechos con pesos $\varphi(r)$, al expandir el máximo común divisor por divisores. El error total es del orden indicado por la cota de la suma de $\tau$. Con E los primos de P hasta D, (2) aplicado al pasar de $\log R$ a $s/2$ da cociente $1+O(\log s/s)$. Esto demuestra (5), pues U está acotada. Integrar (5) por sumación parcial da (1) por (4).

## 5. Progresiones de enteros con un mismo paso

Sean $Q,H$ enteros positivos con $H\ge3$. Elegir n uniformemente entre $n_0+Qj$ para $1\le j\le H$, con $n_0$ arbitrario. Usar $h_p=n\bmod p$ y truncar en cualquier $Y\ge3$. Entonces
$$
 \mathbb E M_Y(n)\le c\log\log Y+
       (2-c)\left(\sum_{\substack{p\mid Q\\p\le\min(H,Y)}}\frac1p+
           \max(0,\log(\log Y/\log H))\right)+O(1).            \tag{6}
$$
No hay cota de altura en $n_0$. Si todos los n están en $[2,Y+1]$, se obtiene también la cota para el máximo original con su distancia final real.

Para verlo, con A una constante absoluta grande poner $Z=\min(Y,H^{1/A})$. Hasta Z tomar P el soporte primo de Q. Los requisitos de $I_d$ en los primos que no dividen Q consisten en evitar una clase por primo sobre el índice j. Por [DotCSV, (6)](https://erdosproblemaday.com/submission/5y8ej9), en dimensión uno la probabilidad difiere de la del modelo de §4, con los residuos de $n_0$ en los primos de Q, a lo sumo en un error relativo $O(\exp(-b\log H/\log d))$ para $d\ge2$, con $b>0$ absoluto. Se puede omitir toda d con una infracción fija. Este es el lema fundamental ordinario. En la suma armónica de cada tramo $\sqrt X<d\le X$ la probabilidad modelo da a lo sumo constante por (5). Así los errores hasta Z suman $O(1)$ tomando $X=Z,Z^{1/2},Z^{1/4},\ldots$.

Si $Z<Y$, basta aplicar (5) con todos los primos fijados y usar $cU(s)\le2+O(1/s)$ en la suma parcial desde Z hasta Y. Añadir $2\log(\log Y/\log Z)$ a la cota hasta Z da (6), pues $|\log(\log H/\log Z)|$ es entonces una constante. Los tamaños pequeños en que $H^{1/A}<3$ se tratan directamente por esta última criba.

En particular si $\sum_{p\mid Q}1/p\le K$ está acotada y
$$
                H\ge \exp((\log Y)^{1/(2-c)})
$$
la media no supera $\log\log Y+O_K(1)$. Para el coeficiente uno resulta suficiente ese tamaño, incluso lejos del origen. No se ha demostrado la cota en cada punto de la progresión.
