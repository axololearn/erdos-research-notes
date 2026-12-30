# Dos dígitos para acortar la recursión

30 diciembre UTC. Aplicamos [retorno](retorno.md). El objetivo de esta parte es puramente numérico. Sólo se necesita una proporción fija de pendientes. La recursión con un dígito, que resta uno tras multiplicar por un entero, se reemplaza por una que permite utilizar un múltiplo de la pendiente anterior en el mismo paso.

## 1. Proposición

Existe un conjunto medible de medida positiva de $\beta\in(0,1)$ que admiten una trayectoria infinita de la forma (1) de retorno, con
$$
        \beta_i\le 2 x_i,\qquad
        x_0=2^{-90},\qquad x_1=x_0/1024,\qquad
        x_{i+1}=x_i x_{i-1}^{1/3}\quad(i\ge1).
$$
En particular la primera etapa que garantiza $p\beta_i\le2$ por esta cota se alcanza en $O(1+\log\log p)$ pasos, uniformemente en esas pendientes, ya que $-\log x_i$ crece al menos por un factor $4/3$ cada dos etapas.

## 2. Intervalos de control

Trabajamos con intervalos I para la pendiente inicial, en los que los dígitos anteriores ya están fijados y
$$
 \beta_i\in[x_i,2x_i],\qquad
 \beta_{i-1}\in[x_{i-1},2x_{i-1}],\qquad
 |\beta_i(I)|\ge x_i/400 .
$$
Las pendientes sucesivas son afines de derivadas positivas no decrecientes. Para iniciar en i igual a uno, tomar $a_0=3\cdot 2^{88}$, $b_0=0$ y el intervalo donde $a_0\beta-1\in[x_1,2x_1]$. La pendiente original queda en $[x_0,2x_0]$.

Escribir $x=x_i$, $y=x_{i-1}$, $\eta=y^{1/3}$, $w=x\eta$, $z=\beta_i$, $v=\beta_{i-1}$ y $B=\lfloor1/(8y)\rfloor$. Trabajamos en coordenada z, que conserva las proporciones de longitudes. Se cumple $x\le y/1024$, $0<v'(z)\le 1$, y para el cociente $\alpha=v/z$
$$
      -\frac{d\alpha}{dz}=\frac{v-zv'}{z^2}\ge\frac{y}{8x^2}.
$$

## 3. Conjuntos buenos para la rotación

Fuera de un conjunto de medida a lo sumo $200/(B\eta)$ por periodo de $\alpha$, los puntos $b\alpha\bmod1$, $0\le b\le B$, quedan a distancia a lo sumo $\eta/20$ de todo punto del círculo, en el sentido de que para cada blanco hay al menos uno a esa distancia.

En efecto, por Dirichlet existe una fracción reducida $a'/q$ con $1\le q\le B$ y $|\alpha-a'/q|\le 1/(qB)$. Si $q\ge 100/\eta$ basta tomar los primeros q múltiplos, porque dan una malla de paso $1/q$ con perturbación a lo sumo $1/B$. Si no, sumar los intervalos de radio $1/(qB)$, a lo sumo q por periodo y por denominador.

Como $\alpha\in[0,2y/x]$, la proporción excluida en I es a lo sumo
$$
 \frac{400}x\frac{8x^2}y (2y/x+2)\frac{200}{B\eta}
 \le 10^8 y^{2/3}.
$$
No se supone independencia entre distintos cocientes.

## 4. Elección de los dígitos

Dividir el intervalo de z en trozos iguales de longitudes entre $xw/100$ y $xw/50$, posible por el tamaño inicial (usar el techo del cociente por $xw/50$). Retener cada trozo con algún punto bueno del §3. En ese punto aproximar el blanco $(1+3w/2)/z\bmod1$. Así hay $0\le b\le B$ y un entero a tales que
$$
          |az+bv-(1+3w/2)|\le z\eta/20\le w/10 .
$$
Se tiene $bv\le1/4$, luego $3/(8x)\le a\le2/x$ y $b\le a$. En el trozo entero, con esos mismos enteros, la función $az+bv-1$ tiene derivada entre $3/(8x)$ y $3/x$, así que varía a lo sumo $3w/50$ y al menos $3w/800$. Por tanto sus valores están en $[w,2w]$, ocupando longitud al menos $w/400$. Tomarla como $\beta_{i+1}$ da todas las hipótesis para el trozo y la etapa siguiente, incluida la monotonía de derivadas respecto de la pendiente inicial.

Quitar los extremos de los trozos no afecta a la medida. La pérdida total como proporción del intervalo inicial está acotada por
$$
             10^8\sum_{j\ge0} x_j^{2/3}<1/2 ,
$$
pues las x decrecen al menos en razón $1/1024$. Esto demuestra la proposición.
