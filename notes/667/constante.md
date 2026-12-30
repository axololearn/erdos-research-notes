# Constante asintótica para el recuento de saltos

30 diciembre UTC. Adenda opcional a [saltos](saltos.md). Conservamos la escala de esa nota y damos una constante explícita. Aplicamos las dos mejoras propuestas en las revisiones de [retorno](../review-667-retorno.md) y [dígitos](../review-667-digitos.md), con un paso adicional para cubrir una medida arbitrariamente próxima a uno. Para $\varphi=(1+\sqrt5)/2$ y logaritmos naturales se obtiene
$$
        \liminf_{p\to\infty}\frac{S(p)\sqrt{\log\log p}}{p}
                   \ge \frac{\pi\sqrt{\log\varphi}}{2}.             \tag{1}
$$

## 1. Entrada con casi todas las pendientes

Fijar $\epsilon\in(0,1/4)$ y entero $C\ge40$ con $10^8 2^{-C}<\epsilon$. Empezar con pendiente $\beta$ uniforme en $(0,1)$, prescindiendo de los racionales. Hasta activar los dos dígitos, usar $u=\lceil1/v\rceil$, $z=uv-1$ en cada paso, donde v es la pendiente que se sustituye por z. Condicional a un prefijo de estos enteros que termina en u, z es uniforme en $(0,1/(u-1))$. Esto se ve por inducción, pues el siguiente entero recorre los valores $u'\ge u$, y su intervalo completo $(1/u',1/(u'-1))$ está dentro del anterior. Se trata de la misma regla condicional usada por Moyano.

Esperar a que $u\ge 2^{C+20}$. Se alcanza en casi todo punto, pues si la sucesión no acotada fallase tendríamos un entero fijo u repetido siempre desde algún paso, de probabilidad cero al costar cada repetición un factor $1/u$.

Desde ese momento seleccionar el primer paso con
$$
                      z<1/(1024u).
$$
La condición equivale a que el entero del paso siguiente supere $1024u$, así que cada intento fallido queda determinado por el entero siguiente. Cada intento tiene probabilidad condicional al menos $1/2048$, incluso tras los fallos anteriores. Por tanto está definido el primer éxito salvo en medida nula. Para el prefijo que termina en u con primer éxito ahí, z recorre todo el intervalo $(0,1/(1024u))$. Los intentos anteriores dependían sólo de ese prefijo.

Tomar un límite M para la cantidad de pasos hasta ese éxito, perdiendo a lo sumo $\epsilon$ de medida. Poner $x_0=1/u$ y dividir el intervalo de z en bandas diádicas $[x_1,2x_1]$ a partir de su extremo superior, descartando los extremos. Se tiene $v=(1+z)/u\in[x_0,2x_0]$. Reindexar la continuación con estas dos bandas como las de índices 0 y 1.

## 2. Continuación uniforme

En cada paso $i\ge1$ de [dígitos](digitos.md) poner
$$
        y=x_{i-1},\quad x=x_i,\quad \eta=2^{C+i} y,\qquad x_{i+1}=x\eta .
$$
Se tiene por inducción $x_i\le 2^{-C-20-10i}$ y $\eta\le 1/1024$. Además $16y\le\eta/100$. La prueba de los trozos es idéntica, pues en ella sólo se usan estos límites y $x\le y/1024$. En la conversión de la medida del conjunto excepcional se tiene la cota $10^8 y/\eta$, por lo que la pérdida relativa sumada en todas las etapas es menor que $\epsilon$.

Las cantidades $L_i=-\log_2 x_i$ satisfacen $L_{i+1}=L_i+L_{i-1}-C-i$, así que $L_i-C-2-i$ cumple la recurrencia de Fibonacci y es al menos $\varphi^i$ por inducción desde i igual a cero y uno. De este modo se obtiene un conjunto E medible de medida al menos $1-2\epsilon$ de pendientes iniciales con trayectorias en la regla de retorno, para las que se puede exigir $p\beta_k\le2$ con
$$
            k\le M+\lceil\log_\varphi(\log_2 p)\rceil .
$$
Además la suma de todas las pendientes de cualquier trayectoria de E está acotada por $M+2$, por los pasos iniciales y la suma geométrica posterior.

## 3. Gasto

En [retorno §2](retorno.md) ajustar la cota por prefijo de petición en la etapa i a $i+2$. Una petición por el camino que se interrumpe mientras se está sirviendo una de sus letras tiene coste a lo sumo el del prefijo anterior más uno, porque las letras terminadas omiten al menos la última y su suma de pendientes es menor que uno. Si se completó todo, cuesta a lo sumo dos. La reserva conserva la cota.

El inicio de la etapa i tiene coste completo a lo sumo $i+M+2$ por la suma de pendientes de las raíces. Un prefijo durante la incorporación de una raíz queda por tanto por debajo de $2i+M+5$. En la colisión añadir dos peticiones, de coste total a lo sumo cuatro, luego sufijos de coste no positivo. La interrupción dentro de un sufijo suma a lo sumo uno más el prefijo de petición. En la estrella hay que contar dos por el centro, dos por todas las hojas acabadas y el prefijo de petición. En consecuencia basta en lugar de $4k+8$ el entero
$$
      D=3M+10+2\lceil\log_\varphi(\log_2 p)\rceil .
$$

## 4. Recuento por filas

Fijar A positivo y $0<\delta<1/4$. Para cada entero $0\le h\le A\sqrt D$, considerar $t=h+1+\beta$ con $\beta\in E\cap[\delta,1-\delta]$. Repetir [saltos §1](saltos.md) con la cota D uniforme del §3 de esta nota para $p-h$, manteniendo las trayectorias y el presupuesto elegidos para p. Tomar
$$
  W_h=D+(h^2+5h)/2+1,\qquad
  r_0=\lfloor tp-W_h\rfloor,\qquad r_1=\lfloor tp\rfloor.
$$
Se tiene $W_h>D+h(h+3)/2+\beta h$. Por tanto sigue habiendo un salto $s,s+1$ entre los dos índices. Los rangos siguen siendo válidos para p suficientemente grande por el margen $\delta$ y el crecimiento de D.

Los s elegibles para dos filas distintas son disjuntos por la separación $2\delta p$ de los productos tp frente a $W_h=O_A(D)$. Dentro de una fila, un s sólo cubre una longitud de pendientes a lo sumo $W_h/p$. Por ello
$$
          S(p)\ge (1-2\epsilon-2\delta)p
               \sum_{0\le h\le A\sqrt D}\frac1{W_h}.
$$
Al multiplicar la suma por $\sqrt D$ se obtiene en el límite la integral de $1/(1+x^2/2)$ entre 0 y A por sumas de Riemann. Como $D/\log\log p\to 2/\log\varphi$, al hacer crecer A la integral tiende a $\pi/\sqrt2$ y, haciendo tender $\delta,\epsilon$ a cero, se obtiene (1). Esta mejora de constante no está incluida en los lemas de Lean de gastos.
