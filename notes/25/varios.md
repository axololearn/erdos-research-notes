# Una condición sobre el primo en cualquier posición fija

30 de diciembre UTC. [Antecedentes](frontera.md). Usamos [caras](caras.md) y su lema auxiliar de [positividad](positivo.md).

## 1. Enunciado

Fijar $r\ge1$ entero. Para un módulo q llamar $p_{r+1}(q)$ al primo de posición $r+1$ en orden decreciente entre los que aparecen con exponente uno, poniendo 1 si hay menos. Basta que eventualmente en la lista
$$
             (\log p_{r+1}(q))^2(\log\log q)^{r-1}
                                      \ll \log q                 \tag{1}
$$
para que en el problema 25 haya densidad **natural**, con la activación original, para una sola clase arbitraria por módulo. La densidad de la unión activada es la medida de Haar de la unión U de las clases completas. Para $r=1$ se recupera [segundo](segundo.md). Para r arbitrario se sustituye el producto de todos los factores restantes de [escalas](escalas.md) por sólo el mayor de ellos.

Poner $Y=\log X$, $J=\log Y$, $W=C\sqrt{Y/J^{r-1}}$ con C suficientemente grande según (1). Todos los módulos activados hasta X, salvo un prefijo fijo, tienen a lo sumo r primos de exponente uno por encima de $e^W$, por monotonía eventual. Trabajamos en $[1,X]$ con X entero. Las cotas implícitas pueden depender de r y C. Tomar M fijo grande y evitar la unión hasta M. Llamar V al conjunto de evitación y $\beta_M=\mu(U\setminus U_M)$.
## 2. Preparación de los tramos

Cada clase activada hasta X aporta a la proporción a lo sumo $1/q$. Descartar las partes poderosas mayores que $Y^8$ a coste $o(1)$ como en [mixto §5](mixto.md). Quedan módulos $q=bd$ con b en primos bajos $\le e^W$, d en primos altos, libre de cuadrados y $\omega(d)\le r$. Usamos la cantidad $L(b)=(\sum_{\ell^a\parallel b}\sqrt{a\log\ell})^2$ de escalas.

Para toda $S\ge1$, sobre estas posibles partes altas,
$$
                \sum_{\log(X/d)< 2SW,\ d\le X}\frac1d
                  \ll_r (SW/Y)J^{r-1}(1+\log S).                 \tag{2}
$$
Cuando $2SW\le Y/2$ basta agrupar según d sin su mayor primo p, de modo que $p>X^{1/(2r)}$. Cada intervalo diádico de p paga $O_r(1/Y)$, hay $O(SW)$ de ellos y los demás factores tienen suma de recíprocos $O_r(J^{r-1})$. En la otra región $1+\log S\gg J$ para X grande y sirve Mertens, incluso con $d=1$.

Fijar R diádico grande, independiente de X. En los tramos
$$
             sW\le\log(X/d)<2sW,\qquad s=R,2R,4R,\ldots
$$
desechar los b con $L(b)>W\sqrt s$. Por (2), la estimación (2) en [segundo](segundo.md) con $h=8$ y $W^2J^{r-1}/Y=C^2$, el coste se acota por una constante veces
$$
                 \sum_{s\ge R\text{ diádico}}(1+\log s)s^{-3}.
$$
## 3. Transferencia por cada divisor

Representar cada primo bajo por los bloques de cifras $[2^j,2^{j+1})$ de [diferencias §3](diferencias.md), empezando en la posición uno, y dar a cada bloque peso
$$
                        w_{\ell,j}=\frac{2^{j+1}\log\ell}{2^{16}W}.
$$
Tomar los primos altos como coordenadas sueltas. En todas las clases se impone además V, desdoblando en cilindros según los bloques que deciden V y los bloques leídos sólo en parte en b. El coste en la suma de raíces de los pesos bajos es $\le (s/2^{20})^{1/4}$ para X grande. En efecto, hasta la última posición a de cada primo la suma de raíces antes del factor $1/\sqrt{2^{16}W}$ es $\le 5\sqrt{a\log\ell}$, y el prefijo fijo cuesta $O_M(1/\sqrt W)$. La distribución producto de las cifras es la periódica por restos chinos.

Usamos [caras (2)](caras.md) para la ley $\nu$ obtenida al elegir un entero uniforme hasta X. D es cualquier subconjunto de alguna parte alta y se identifica con el divisor producto de sus primos, incluyendo 1. En caras etiquetar el tramo s por $s/2^{20}$. En el último tramo $t_D$ para D en esta notación se tiene $X/D\ge\exp(2^{20} t_D W)$ porque D divide a d de ese tramo. Fijado el residuo módulo D, cada función de soportes bajos de peso $\le2t_D$ tiene frecuencias de denominador $\le Z=\exp(2^{17}t_D W)$, pues un bloque de cifras tiene período que divide la potencia del primo hasta su posición final.
En la progresión correspondiente hay $X/D+O(1)$ puntos. Dos frecuencias diferentes permanecen distintas al multiplicar por D y su diferencia tiene período a lo sumo $Z^2$. El producto escalar normalizado es $O(Z^2D/X)$. Como hay $O(Z^2)$ frecuencias, la matriz de Gram difiere de la identidad en norma $O(Z^4D/X)=o(1)$ uniformemente por el reescalado. Además cada residuo módulo D tiene probabilidad $(1+o(1))/D$. Esto prueba caras (2).

Por tanto todas las clases de los tramos en V aportan en conjunto a lo sumo $O_r(\beta_M^{1/4}+\exp(-c_r R^{1/4}))$ aparte del coste del descarte, pues su unión de cilindros tiene medida a lo sumo $\beta_M$.

## 4. El extremo de tamaño próximo a X

Queda $0\le\log(X/d)< RW$. En esta parte repetir el segundo corte de [segundo §2](segundo.md). Para K entero grande fijo escribir $b=uv$ con u en primos hasta $e^{w}$, $w=W/K$, y v en el resto de primos bajos. Aquí v es libre de cuadrados. Retirar los que tengan $\log u>K^{1/4}w$ o $\omega(v)>K$. Por el cálculo de medias de segundo §2 sobre los bajos y (2) a R fijo, su coste es
$$
                    O_R(K^{-1/4}+(1+\log K)/K).
$$
Reagrupar ahora como $q=u(vd)$ y poner $W'=K^{1/4}w$. Si falla [escalas (5)](escalas.md), para $u,v$ y los factores de d salvo el mayor p prefijados, el primo p tiene ancho logarítmico $O(W'+L(u))$ y es mayor que $X^{1/(2r)}$ para X grande. El coste total de esos fallos es
$$
       \ll_r \frac{J^{r-1}}Y
                     \sum_v\frac1v\sum_{u\le e^{W'}}\frac{W'+L(u)}u
       \ll_r \frac{J^{r-1}}Y K(W')^2
       \ll K^{-1/2}.
$$
Se usó Mertens para v y escalas (8) para u. En lo restante la parte alta tiene rango $\le K+r$ y escalas (6) da una contribución que tiende a cero con $\beta_M$ a K fijo. El prefijo sólo usa primos bajos con el corte nuevo para X grande.

## 5. Conclusión

Tomar sucesivamente X, M, K y R hacia infinito. Las contribuciones adicionales sobre el prefijo tienden a cero y cada prefijo finito aporta su propia masa profinita en el límite. Queda probada (1). Esto no resuelve el 25 para módulos sin restricciones. Las dos pérdidas principales son el coste del extremo y la dependencia del rango en la estimación de cubos de [caras §3](caras.md).
