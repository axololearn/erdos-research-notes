# Un certificado de exponente 1.46 para el resto

30 de diciembre UTC. Variante de [resto](resto.md), con [antecedentes](frontera.md) y [programa](../../experiments/1200/retardo.py). La idea de cambiar el peso en la prueba de contracción procede de la [segunda revisión](../review-1200-proceso.md). Aquí se construye directamente una función positiva que el operador reduce punto a punto.

## 1. Resultado

En [resto §1](resto.md) pueden sustituirse simultáneamente $1.99$ por $U=1.9999$, $4/3$ por $p=73/50$ y $7/3$ por $1+p$. Se conservan el mismo orden de cuantificadores y las mismas entradas. Al repetir resto §2 basta cambiar $.005$ por $.00005$ pues $U+2\cdot.00005=2$ y sigue siendo $p<2$.

Tras absorber los argumentos menores que U como en resto §4, basta construir una función continua $Z>0$ en $[U,\infty)$ que decaiga como una constante positiva por $w^{-2}$ y cumpla, con $\lambda=.9999$,
$$
   \lambda Z(w)\ge\int_{\max(U,w-1)}^\infty
                         (t+1)^p t^{-p-1}Z(t)\,dt .                     \tag{1}
$$
En efecto, para $P(w)=w^{-1-p} Z(w)$ esto da $TP\le\lambda P$ según el operador de resto §3 con los nuevos parámetros. Tanto $F-f$ como $e^{-w}$ están acotadas por múltiplos absolutos de P por continuidad, positividad y el comportamiento en infinito.
Por inducción, los mayorantes de resto §4 cumplen
$$
              q_j\le C\left(b^{-p}\lambda^j+\frac1{1-\lambda}\right)P
$$
con C independiente de b. Dejando j crecer a b fijo se obtiene la conclusión pues P está acotada.

## 2. Descenso lineal por tramos

Es suficiente que Z sea constante hasta $U+1$ y continua, localmente absolutamente continua, con límite cero y
$$
    -\lambda Z'(w)\ge R(w) Z(w-1),\qquad
       R(w)=\frac{w^p}{(w-1)^{1+p}}                                 \tag{2}
$$
para casi todo $w>U+1$, pues basta integrar hasta infinito.

Tomar $H=2000$, $w_i=U+i/H$, $W=U+10$. Para $U\le w\le W$ interpolar linealmente los valores $Y_i$ que genera retardo.py, todos enteros positivos, empezando con $Y_i=10^{14}$ hasta $i=H$. En cada paso $H\le i<10H$ el programa verifica antes de restar un entero positivo d que
$$
                   \lambda dH\ge R(w_i)Y_{i-H}.
$$
Esto basta en todo el tramo pues $R(w)=(w/(w-1))^p/(w-1)$ es decreciente y Z no crece. La elección de d se propone con decimales de máquina. Su verificación usa sólo enteros, elevando los dos miembros a la potencia 50. Para $w=t/D$, $D=10^4$, comparar $A/B\ge R(w)$ equivale para $A,B>0$ a
$$
                    A^{50}(t-D)^{123}\ge(DB)^{50}t^{73}.
$$

A partir de W usar $Z(w)=Z(W)(W/w)^2$. Para $W<w<W+1$ basta
$$
                   2\lambda Z(W)W^2/(W+1)^3\ge R(W)Z(W-1).
$$
Para $w>W+1$ basta $2\lambda\ge (W/(W-1))^5$ pues el exponente exacto requerido es $p+3<5$. Ambas se comprueban también por enteros en el programa con $T=DW$ y $L=D\lambda$.

La ejecución de `python3 -O experiments/1200/retardo.py` produjo $Z(W-1)=4150065110$, $Z(W)=3664502518$ y 20001 valores de malla. No se afirma optimalidad del exponente.
