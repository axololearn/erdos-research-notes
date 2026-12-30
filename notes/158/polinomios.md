# Tres parejas con todas sus fases polinómicas juntas

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). En la primera propiedad de [cuadrática §1](cuadratica.md), se puede sustituir el conjunto de índices I por
$$
              I=\{n\ge1:G(n)\bmod1\in U\}\ne\varnothing,         \tag{1}
$$
donde G es cualquier lista finita de polinomios reales de grados arbitrarios y U es un abierto en el toro correspondiente. El resto de las conclusiones se conserva, incluyendo la cuenta $\gg X^{1/3}$ en $[X,2X]$. En particular se excluye el tope dos si la sucesión en ese conjunto de índices coincide eventualmente con $\lfloor P(n)\rfloor$ más una misma constante entera, donde $P(n)=\alpha n^2+\beta n+\gamma$, $\alpha>0$. En la prueba, la parte fraccionaria de cada uno de los valores de P se aproxima al **mismo** punto en el círculo.

## 1. Cambio de variable

Tomar $n_0\in I$, pasar a $n_0+L n$ y cambiar P y G en consecuencia. Se elige L fijo de modo que todos los coeficientes no constantes de P y G sean enteros más combinaciones enteras de un vector $\nu$ racionalmente independiente junto con 1. Esto es posible eligiendo primero una base racional que contenga a 1 y luego limpiando denominadores. Incluir también en el espacio racional la cantidad $u=\beta/(2\alpha)$ tras el cambio de variable, ampliando la base si hace falta.

Si P tiene al menos un coeficiente irracional de grado positivo, podemos suponer $P(n_0)\notin\mathbb Z$ en las variables originales. En efecto, antes de fijar definitivamente $n_0$, los valores de G tras el primer cambio pasan por U en infinitos índices por Weyl aplicado a $(\nu n,\ldots,\nu n^r)$, donde r domina todos los grados.
Y tres valores enteros de P en tres enteros distintos forzarían que todos sus coeficientes fueran racionales por interpolación. Hecha la elección de $n_0$ se repite la preparación anterior. En el caso de coeficientes no constantes racionales, la parte fraccionaria de P en las nuevas variables será constante, incluso si es cero.

Fijar un entero $r\ge2$ que domine los grados. Bastará aproximar el origen en el toro de las fases $\nu n^l$, $1\le l\le r$, para cada uno de los seis índices de [cuadrática §4](cuadratica.md). Así las seis fases de G entran en U y las seis partes fraccionarias de P están en un mismo intervalo ordinario de longitud menor que $1/10$. La aproximación al origen se referirá sólo a los índices en la nueva variable.

## 2. Parámetros sucesivos

Seguimos [cuadrática §§2–4](cuadratica.md) con una precisión $\rho\to0$. Usaremos enteros $q\to\infty$ y a tales que
$$
     qu-a\to0,\qquad \|q\nu\|\to0,\qquad \|a\nu\|\to0.            \tag{2}
$$
Se puede mantener $q=8b_0^2Q$ y a de la construcción previa. Basta ampliar el espacio racional al generado también por las coordenadas de $u\nu$ y tomar $b_0$ múltiplo de los denominadores de las partes racionales de esas coordenadas además de la de u. Se permite dividir los elementos no constantes de la base ampliada por un denominador común, de modo que los datos, incluidos los vectores originales $\nu$ y $u\nu$, se expresen por una parte racional más combinaciones enteras de la nueva base.

La frecuencia $\nu$ a aproximar en (2) sigue siendo la inicial. Al escoger el primo Q, se pide aproximar cero con el vector de la base ampliada sin 1. Se obtiene así (2), pues $q u\nu$ se aproxima a cero módulo uno y $a-qu\to0$. Se mantienen las condiciones en los factores primos de $2tq$ y la elección de t en una clase reducida, pudiendo exigir $\|t\nu\|\to0$.

Escribir $j=-1,0,1$ en lugar de $i=0,1,2$ y
$$
   S=(dh-a)/q,\qquad d=(h^2+q^2-t^2)/(2t),\qquad
   X_{j,\pm}=S+jq\pm(d-jh+\mathbf1_{j=0}t).
$$
Son los seis índices. Las posiciones recorren h en la progresión de [cuadrática §3](cuadratica.md). Consideramos combinaciones con coeficientes enteros fijos
$$
        H=\sum_{j,\pm}\sum_{l=1}^r c_{j,\pm,l} X_{j,\pm}^l .         \tag{3}
$$
En el paso número b de la sucesión elegimos t evitando todos los accidentes excepcionales para los arreglos de coeficientes de módulo a lo sumo b. Concretamente, si H es constante en h para el t elegido, lo ha de ser como identidad racional en t con q y a fijos. Se puede pedir porque, para cada arreglo, los coeficientes de potencias positivas de h son polinomios de Laurent en t. Si alguno no se anula idénticamente, sólo excluye finitos valores de t.

## 3. Dependencias en grado alto

Afirmamos que si H es constante en h en infinitos pasos entonces no interviene ningún grado $l\ge3$. Fijemos un arreglo no nulo y consideremos el mayor grado l con un coeficiente no nulo. Para cada paso de los indicados suficientemente grande, podemos trabajar con t indeterminada.

Abreviamos $A_j=c_{j,+,l}+c_{j,-,l}$ y $B_j=c_{j,+,l}-c_{j,-,l}$. Por los términos de grados $3l,3l-1,3l-2$ en h se tiene sucesivamente
$$
             \sum A_j=0,\qquad \sum B_j=0,\qquad \sum jB_j=0.       \tag{4}
$$
En efecto, el primer término viene de $S^l$. Al cancelarse esa expresión, el segundo procede de $l S^{l-1}d$, y cancelada también esta contribución el tercero viene de $-lj S^{l-1}h$. El término con $S^{l-2}d^2$ si aparece se cancela por la primera igualdad. Los grados anteriores a l en (3) dan grado a lo sumo $3l-3$ en h.

Así $B=(b',-2b',b')$. Sustituimos $h=qz$, $z=1-2x$, y escribimos $W=q^2(1+z^2)$. Reordenando los signos en cada j, primero el negativo en los extremos y el positivo en el centro, tenemos exactamente
$$
\begin{aligned}
 X_{j,\mathrm{primero}}&=tx+2jq(1-x)-a/q+\lambda_j W/t,\\
 X_{j,\mathrm{segundo}}&=t(x-1)+2jqx-a/q+\mu_j W/t .
\end{aligned}
$$
Aquí $(\lambda_j,\mu_j)=(-x,1-x)$ en los extremos y $(1-x,-x)$ en el centro. El coeficiente de $t^l$ en H es $-2b'[x^l-(x-1)^l]$. Al ser constante en x, para $l\ge2$ se obtiene $b'=0$, luego $c_{j,+,l}=c_{j,-,l}=C_j$ con $\sum C_j=0$.

Supongamos $l\ge3$. El coeficiente de $t^{l-1}$ dividido por q debe ser constante en x. Pero su límite para $q\to\infty$ en los pasos elegidos es
$$
       2l\Big(\sum j C_j\Big)
               [x^{l-1}(1-x)+(x-1)^{l-1}x],
$$
pues $a/q$ está acotado y los términos de grado menor que l aportan $O_x(1)$ antes de dividir. El corchete es un polinomio no constante por ser $x(x-1)((x-1)^{l-2}-x^{l-2})$. Así también $\sum jC_j=0$, es decir $C=(c,-2c,c)$ con $c\ne0$.

Por último el coeficiente de $t^{l-2}$ dividido por $2cl q^2$ tiene como límite
$$
\begin{aligned}
 &(1+(1-2x)^2)[(x-1)^{l-1}-x^{l-1}]\\
 &\qquad+2(l-1)[x^{l-2}(1-x)^2+(x-1)^{l-2}x^2].
\end{aligned}
$$
La primera línea usa $\sum C_j \lambda_j=-2c$ y $\sum C_j\mu_j=2c$. La segunda usa $\sum j^2 C_j=2c$ y el binomial de orden dos. Los demás términos son $O_x(q)$ antes de dividir. El límite vale $2(-1)^{l-1}$ en cero y $-2$ en uno. Para l par vale además $(l-2)2^{2-l}>0$ en $1/2$. En ningún caso sería constante, contradicción.

## 4. Las fases restantes

Para $l=2$ tenemos, por los mismos cálculos hasta determinar que ambos signos llevan el mismo coeficiente,
$$
      \sum C_j (X_{j,+}^2+X_{j,-}^2)=-4a\sum j C_j,
$$
pues $(X_{j,+}^2+X_{j,-}^2)/2=S^2+(d+t)^2-2ja$ por (2) de la nota anterior y $\sum C_j=0$. Restada esta constante, aplicamos (4) al grado uno. Ahora $B=(b',-2b',b')$ da como contribución de las potencias primeras
$$
                    q\sum j A_j-2tb'.
$$
Por tanto si H es constante en h en infinitos pasos entonces es una combinación entera fija de $a,q,t$, como identidad universal en los parámetros de §2.

Consideremos en cada paso b el vector de todas las fases $\nu X_{j,\pm}^l$ sobre la progresión de h correspondiente. Un carácter entero tiene fase $\sum_i\nu_i H_i$ con cada $H_i$ como en (3). Si algún $H_i$ es no constante, hay un coeficiente irracional en grado positivo por independencia racional, también después de restringir a la progresión. Por Weyl la media de ese carácter es cero.

Al tomar primero la media en h y luego el límite en b, obtenemos para cada carácter cero o uno. En efecto, o bien en todo paso grande su media es cero por el argumento anterior, o bien **todos** sus polinomios son combinaciones fijas de $a,q,t$, y se aplica (2) junto con $\|t\nu\|\to0$.

Tomar una función continua $\psi$ no negativa con integral positiva soportada en una bola suficientemente pequeña alrededor del origen del toro de todas las fases y usar $F=\psi*\widetilde\psi$, con $\widetilde\psi(x)=\psi(-x)$. Su soporte está en la vecindad pedida en §1. Su serie de Fourier converge absolutamente, pues los coeficientes son $|\widehat\psi|^2$ y se aplica Parseval. Así la media iterada de F es al menos su integral positiva.

Fijemos **un** paso b con media positiva de F en h y $8\alpha|qu-a|<1/10$. Por (4) de la nota anterior las tres sumas de valores de P difieren en menos de $1/10$, y cuando F es positiva las sumas de las partes enteras difieren en menos de $1/10+2/10<1$. Por integridad coinciden. Como F es acotada y tiene media positiva, hay proporción positiva de h admisibles en los intervalos de [cuadrática §7](cuadratica.md), restando dos sumas iniciales. Ese mismo apartado permite concluir.
