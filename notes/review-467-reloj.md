# Revisión del máximo de la discrepancia en 467

30 de diciembre UTC. Lectura de record.md §§1–5 bajo las entradas externas señaladas. Sin objeción invalidante.

La comparación con $p-1$ usa el extremo $\log p$ y da el factor $W_p^2$ incluyendo p. La restricción de R implica $\lambda T\ge e^{t/2}$ porque $(3n+4)\log R=O(\log^2t)$. El nivel raíz de Y cuesta $O(T/\sqrt Y)$ tras normalizar y resulta mucho menor que $e^{-2H}$. Incluso usando corte estricto en z, los primos de (2) quedan cubiertos ya que $W_p>1$. Con sólo primos hasta T se puede usar H al tener $\log(Y+1)\ge\eta e^{t/2}$.

La nueva escala pierde a lo sumo un nivel de R. El redondeo de cada progresión permite $Y_p+1\ge(Y+1)/p$, así (5) cubre todo v. El término de restitución usa el producto al final sin duplicar p. El efecto de redondeos usa cota T por celda y longitud total $O(V)$. La celda que rebasa V tiene (5) con argumento $H-1$, suficiente para cota absoluta.

En (7) para argumentos cerca de uno la cota trivial cuesta $t^{-80}$, la división por h al término del segundo paso pierde a lo sumo $t^{40}$ y quedan los errores de (8). Cada iteración utiliza tres niveles de R, de modo que el índice final desde 2 no supera el permitido. Con factor $.97$ o menor y $2000\log t$ pasos se absorbe el término inicial.

En §4 la parte de longitud $O(\eta)$ con progresión de exponente al menos $\eta$ cuesta $O(\sqrt\eta)$ y para la cola extrema la comparación con el piso se justifica por $\log(\lfloor X/p\rfloor+1)\gg\log(2X/p)$. La mejora ocurre en argumentos próximos a $e-1<2$, con derivada separada de cero. Su ganancia $t^{-4}$ domina todos los errores. En §5 reemplazar $Y_*$ por $Y_*-1$ sólo requiere una cota en un sentido, válida incluso si hay salto de V.

Lectura de P467Record frente a lean.md. progression usa el piso y deja el entero adicional a la izquierda, rescale equivale al paso exacto con $a=\lambda T$ y $b=\log p$ y step proporciona una cantidad compensada decreciente para la suma final. Se mantiene fuera de Lean la parte analítica. Sin objeciones. No repetí compilación.
