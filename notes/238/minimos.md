# Cambiar las clases para separar parejas

30 de diciembre de 2026. [Antecedentes](frontera.md). La escasez de una criba de dimensión uno, sin información adicional sobre posiciones, implica una conclusión para cadenas de primos. Esta vía admite la hipótesis $c_-=0$ en vez de los ceros excepcionales de [pendientes](pendientes.md). No se conoce ni se presupone incondicionalmente que $c_-=0$.

Sea $W_z$ el mínimo de supervivientes en $[1,N]$, $N=\lfloor z^2\rfloor$, al prohibir una clase por cada primo hasta z. Sea $b_z=W_z\log z/N$. Por el teorema chino y Mertens, a lo largo de los primos z se tiene $\liminf b_z=e^{-\gamma}c_-$, con el convenio de [Granville y Lumley](frontera.md). Tomar $N$ o $N+1$ cambia en a lo sumo una unidad el recuento.

**Teorema.** Si $\liminf b_z=0$, para todo H fijo se tiene $\limsup M_H(x)/\log x=\infty$. Si $b_z\to0$, se obtiene el enunciado del 238 para todo x suficientemente grande. En esta segunda hipótesis basta que el límite se cumpla a lo largo de los primos.

## 1. Puntos cubiertos una sola vez

Fijar $\xi=1/20$, $w=z^{1-\xi}$. Tomar cualquier elección de clases con $b_z N/\log z$ supervivientes, donde $b_z=o(1)$ a lo largo de la sucesión elegida. Llamar golpe en u a un primo p tal que u pertenece a su clase prohibida. En el tercio central J de $[1,N]$ hay $\gg N/\log z$ posiciones con exactamente un golpe y éste en $(w,z]$.

En efecto la [criba lineal](https://dms.umontreal.ca/~andrew/PDF/SievingSiegel.pdf#page=2) en J da al menos
$$
 (\log((1+\xi)/(1-\xi))+o(1))\,|J|/\log z
$$
posiciones sin golpes hasta w. Se usa $u\to2/(1-\xi)$ en $f(u)=2e^\gamma\log(u-1)/u$ y Mertens. Las clases equivalen a trasladar el intervalo. Los restos están acotados por uno, pudiéndose tomar nivel $|J|^{1-\eta}$ y pasar $\eta\downarrow0$ después del límite. Para una pareja distinta de primos p y r de $(w,z]$ exigir ambos golpes reduce el intervalo a una progresión de longitud $X+O(1)$ con $X=|J|/(pr)$. En el nuevo índice queda otra clase por cada primo hasta w. La cota superior para los que las evitan es
$$
                    (2+o(1))X/\log X\qquad (X\to\infty),
$$
por la misma criba con tope $\sqrt X<w$ y $F(2)=e^\gamma$. Uniformemente para todo X aquí basta $O(X/(1+\log^+ X))$, pues $X\gg1$ (con $\log^+ X=\max(0,\log X)$).

Escribir $u_p=\log(z/p)/\log z$. En la parte $u_p+u_r\ge\kappa$ fija positiva, la suma de esas cotas dividida por $|J|/\log z$ tiene límite superior a lo sumo
$$
 \iint_{[0,\xi]^2}\frac{du\,dv}{(1-u)(1-v)(u+v)}
 \le \frac{2\xi\log 2}{(1-\xi)^2}.
$$
El factor 2 se cancela por usar parejas sin orden. Se emplea la convergencia de las masas $1/p$ hacia $du/(1-u)$ por Mertens, con núcleo acotado en esta parte.

Para la esquina $u_p+u_r<\kappa$ agrupar por $i=\lfloor\log(z/p)\rfloor$ y análogamente j para r. La masa por grupo es $O(1/\log z)$ uniformemente por el teorema de los números primos y $1+\log^+X\gg1+i+j$. La contribución normalizada es
$$
 \ll \frac{1}{\log z}\sum_{i+j\le\kappa\log z}\frac1{1+i+j}
 \ll \kappa+1/\log z .
$$
Hacer $\kappa\downarrow0$. Como $2\xi\log 2/(1-\xi)^2<2\xi<\log((1+\xi)/(1-\xi))$, al restar los puntos con al menos dos golpes y aquellos sin golpes quedan $\gg N/\log z$ con un golpe.

## 2. Elección de las clases

Usar [pendientes §1](pendientes.md). Para K fijo arbitrariamente grande tomar $s=1/K$, $e=s^2$, $y=z^{1-e}$, $m=\lceil K y^2/s\rceil$, $D=\lfloor N/(10m)\rfloor$. Así $\log D\sim2e\log z$ y $HD<w$. El módulo W contiene todos los primos hasta y con la posible excepción de un único $b_0\gg\log y$.

Tomar d uniforme de 1 a D y j uniforme de 1 a $\lfloor4N/5\rfloor$, independientes. Insertar i de 1 a m en la posición $u=j+di$. Condicionar a que ningún primo de d golpee en j. Queda probabilidad separada de cero, pues se pierde a lo sumo $\sum_{p\le D}p^{-1}(p^{-1}+O(1/N))$. Para cada primo p de W proceder independientemente.

- Si $p\mid d$, elegir una clase prohibida uniforme para i.
- Si $p\nmid d$, prohibir el residuo de i que da golpe en u. Para $p>w$, con probabilidad s sustituir esta prohibición por una clase uniforme módulo p.

Todo i, para cada d, accede a todo J al variar j. Un u de §1 pasa automáticamente el condicionamiento, pues el único golpe supera w. La probabilidad de conservar i dado ese u es al menos
$$
 s\frac{\phi(d)}d\prod_{w<p\le y}(1-1/p)\gg s\frac{\phi(d)}d .
$$
Aquí se exige sustituir el golpe si está entre las clases utilizadas. Si no lo está el mismo minorante sirve. Promediando sin condicionar y usando $\mathbb E_d\phi(d)/d\ge1-\sum_p p^{-2}$ se obtiene la primera cota de (1) de pendientes, también tras condicionar.

## 3. Las parejas

Fijar $i,i+h$ con $1\le h\le H$ y contar con el condicionamiento impuesto, pagando al final una constante absoluta. Si ambos sobreviven, entonces $u,u+dh$ evitan todo golpe hasta w salvo el posible $b_0$, incluso para $p\mid d$ por la elección de j.

Para cada d hay a lo sumo $\ll_H N(d/\phi(d))^2/\log^2 z$ posiciones u que cumplen esta condición. Si se prescribe además una clase de u módulo un primo l igual a $b_0>1$ o con $y<l\le z$, vale el mismo mayorante dividido por l. En efecto, en el índice de la progresión quedan dos clases distintas hasta $z^\alpha$ salvo para los primos de $2dhb_0l$. Usar el [lema fundamental de dimensión dos](frontera.md) con $\alpha$ pequeña absoluta, nivel $z^{1/3}$ y restos de suma $O(z^{1/3}\log z)$ frente a longitud $\gg z$. Se aplica Mertens como en [pendientes §3](pendientes.md). El factor de d tiene media acotada, pues al expandir sobre divisores libres de cuadrados se obtiene
$$
 \mathbb E_d (d/\phi(d))^2\le
 \prod_p\left(1+\frac{(1-1/p)^{-2}-1}p\right)<\infty .
$$

Si alguno de los dos puntos tenía un golpe omitido de W, aplicar la cota con una clase prescrita. La probabilidad de estas parejas es
$$
 \ll_H \frac{1/\log y+\sum_{y<l\le z,\ l\ {\rm primo}}1/l}{\log^2 z}
 \ll_H \frac{e+o(1)}{\log^2 z}.
$$
Si alguno estaba libre de golpes, fijar ese punto, en a lo sumo $b_zN/\log z$ formas. En el otro se deben evitar los golpes pequeños al variar d. Para cada primo hasta $D^\alpha$ excepto los que dividen $hb_0$, una clase de d queda prohibida. La criba superior unidimensional deja $O_H(D/\log D)$ elecciones. Esto incluye los primos divisores de d, ya que el condicionamiento exige ausencia de golpe también en ellos. Como j viene determinado por el punto y d, la probabilidad es
$$
 \ll_H b_z/(\log z\log D)=o_{K,H}(1/\log^2 z).
$$

En lo restante ambos puntos requieren la sustitución de un golpe en $(w,y]$. Los golpes necesariamente se dan para primos distintos porque $dh<w$. Así basta la primera cota de criba para las parejas, multiplicada por $s^2$. En suma la probabilidad es $O_H(s^2/\log^2 y)$ una vez z es suficientemente grande en función de H y K. Resulta (1) de pendientes.

Por la transferencia a filas se obtiene $M_H(x)\gg_H Ky$ para un $x$ con $\log x\sim(C+1)y$ y C absoluto. Si se dispone de todos los primos z suficientemente grandes, para cada X grande elegir uno asintótico a $(\log X/(2(C+1)))^{1/(1-e)}$. Así $x<X$ y se obtiene la misma conclusión para X con una pérdida acotada. Esto prueba el teorema.

## 4. Pendientes polilogarítmicas

Para $D=\lfloor(\log z)^{12}\rfloor$, una elección arbitraria de clases hasta w y un entero fijo $1\le |h|\le H$, sea $R(u)$ la fracción de $1\le d\le D$ para la que $u+hd$ evita esas clases, salvo la de un primo exento $b_0$ si lo hay. Uniformemente salvo en $O_H(N/\log^7 z)$ enteros $1\le u\le N$,
$$
                         R(u)\ll_H 1/\log z .
$$

Omitir también los primos de h. Usar el mayorante del [lema fundamental](frontera.md) hasta $z^\alpha$ con profundidad absoluta grande y $0<\alpha$ suficientemente pequeña, con coeficientes $|\lambda_r|\le 1$ soportados en productos libres de cuadrados $r\le L=z^{1/3}$ de los primos retenidos. Si $a_r$ es la clase que cumple las prohibiciones en todos los factores de r, se tiene
$$
 R(u)\le B(u)=\frac1D\sum_{d\le D}\sum_{r\le L}
               \lambda_r\mathbf1_{u+hd\equiv a_r\bmod r},
 \qquad B_0=\sum_{r\le L}\lambda_r/r\ll_H 1/\log z.
$$
En la media sobre u, dos términos con módulos r,t y pendientes d,f tienen esperanza conjunta $O(1/N)$ más
$$
             \frac{g}{rt}\mathbf1_{g\mid d-f},\qquad g=(r,t),
$$
por compatibilidad de clases y $(g,h)=1$. Al promediar sobre d,f se obtiene $1/(rt)+O(g/(Drt))$. Análogamente la media individual de la clase de r es $1/r+O(1/N)$. Por tanto
$$
 \mathbb E_u (B-B_0)^2\ll
 L^2/N+D^{-1}\sum_{g\le L}\frac1g
    \left(\sum_{a\le L/g}1/a\right)^2\ll(\log z)^{-9}.
$$
Aplicar Chebyshev con umbral $1/\log z$.

## 5. Basta la escasez de parejas

Sea $P_H(z)$ el número mínimo de parejas a distancia entre 1 y H de posiciones sin golpes en $[1,N]$ al prohibir un residuo por primo hasta z. Equivale al mínimo sobre todas las traslaciones del intervalo, exigiendo que ambas posiciones trasladadas sean coprimas con el primorial.

**Criterio.** Si a lo largo de una sucesión $z\to\infty$ se tiene
$$
                     P_H(z)=o(N/\log^2 z),
$$
entonces $\limsup M_H(x)/\log x=\infty$. Si la estimación se cumple para todos los primos z suficientemente grandes, entonces $M_H(x)/\log x\to\infty$. No hace falta información sobre el número ni la distribución de supervivientes individuales. La estimación sobre parejas queda abierta.

Fijar $s=1/K$ como antes. Tomar
$$
              y=z/(\log z)^8,\qquad m=\lceil K^6 y^2\rceil.
$$
Con D de §4 se cumple $mD=o(N/\log z)$. En una elección minimizante contar b veces $N/\log z$ puntos sin golpes. En ambos casos siguientes el error por parejas con algún golpe en los primos omitidos es $o_H(1/\log^2 z)$ en probabilidad por §3, ya que ahora $\log z/\log y\to1$.

**Si $b\le s^2$**, tomar las pendientes de §4 y repetir §2. El margen absoluto del §1 basta en este caso al ser K suficientemente grande. En §3 al fijar un punto u sin golpes, la proporción de pendientes para el otro extremo está acotada por $R(u)$, usando h o su opuesto y ampliando el rango de j. Por §4 la contribución es
$$
 \ll_H b/\log^2 z+1/\log^7 z\ll_H s^2/\log^2 z .
$$
El resto de §3 se mantiene. Quedan $\gg K^6 s y$ primos en media por fila y $\ll_H K^6 s^2$ parejas cortas. El cociente tras añadir uno al denominador es $\gg_H K y$.

**Si $b>s^2$**, fijar $d=1$, elegir j uniforme en $[0,N-m]$ y conservar las prohibiciones originales trasladadas para todo primo de W, sin sustituir ninguna. Para cada i la pérdida por extremos es de a lo sumo $2m=o(N/\log z)$ posiciones, por lo que la probabilidad de conservarlo es $\gg s^2/\log z$. Para cada pareja, salvo el error de los omitidos, ambos puntos estaban ya sin golpes. La probabilidad está entonces acotada por $P_H(z)/(N-m+1)$. El número medio de primos es $\gg K^6 s^2 y$ y el de parejas $o_{K,H}(1)$.

Así para las mismas escalas z e y cualquiera de los casos da una cadena de longitud $\gg_H Ky$. Concluir como en §3, usando ahora que para t grande hay un primo z asintótico a $t(\log t)^8$, con lo que $y\sim t$.
