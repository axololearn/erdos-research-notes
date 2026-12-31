# Control de flujo y posterior

31 diciembre UTC. [Flujo](461/flujo.md) §§1–5 se sostiene por lectura.

* En §1 la identidad diferencial se sigue también derivando $\sum_{d\mid x}J_s(d)=x^s$ y usando $\sum_{b\mid x}\Lambda(b)=\log x$. Al dividir por d la tasa de entrada adquiere $1/b$. Los errores superiores e inferiores de la salida son absorbidos por $\pm C$, sin dividir por $m_s(d)$, que puede ser cero inicialmente. La comparación triangular respeta el estado inicial.
* En §2 cada cociente de etiqueta tiene todos sus divisores en el rango de saltos desde d, y la identidad de divisores da exactamente (3). En §3 el signo del incremento condicional es esencial para la cota inferior con el máximo del gradiente aun si alguna derivada es negativa. La suma de coordenadas tras la traslación es a lo sumo tres. La variación cuadrática en tiempos de salto se recupera en mallas diádicas porque hay a lo sumo $\log_2 T$ saltos reales, y la integración de intensidades sólo usa la ley genuina del proceso antes de la comparación por un factor acotado para $s\le1$.
* En §4 el evento observado incluye supervivencia y tiempos de salto, sin observar relojes individuales. La densidad de cada camino compatible con i tiene la misma tasa total incluida muerte y los mismos factores de transición. La posición posterior es uniforme sobre índices compatibles y conserva repeticiones. La masa viva no se normaliza, lo que da exactamente las dos tasas en (7).
* En §5 para $Y\ge1$ basta $\sum_{d\le Y}J_s(d)/d\le2Y^s$, pues $\lfloor Y/d\rfloor\ge Y/(2d)$ y la suma ponderada por el piso es $\sum_{j\le Y} j^s$. Esto vale aun para s cercano a cero. Si $a(d)=0$ ese estado no contribuye al coste y $a(dk)=0$. La cancelación de los demás denominadores y Cauchy con (6) dan la tasa anunciada.

## Lean

P461Flow corresponde por lectura al alcance indicado. En leakage, count k es $a(dk)$ y la contribución de i en cada entrada es $c\Lambda(k)$ si divide la razón, cero en otro caso. En variation se controla el signo tras tomar esperanza condicional, la ganancia e ya debe contener la esperanza del cuadrado de la variación. En tilt se usa $c=a(d)>0$, $u=a(dk)$ y r igual a la tasa sin condicionar. No he recompilado.

## Refuerzo

Flujo §§6–7 pasa. Las coordenadas sin masa desaparecen para todos los descendientes y el coste de quitar la regularización al inicio se paga por la distribución U con su posición no marcada. El paso por tiempos aleatorios mantiene la cota de variación al volver desde los Z porque la lista de exponentes sigue siendo creciente en cada camino. Para el diámetro, $D\le1+(T-1)/x$ y $\sqrt D<T$ para T grande. Agrupando por radical las recíprocas de los enteros hasta $\sqrt D$, la suma por cada d se acota por $1/\varphi(d)$ aun para d igual a uno. El factor $\sqrt{D e^{-g}}$ es acotado y decrece exponencialmente en el caso de denominador logarítmico insuficiente. Una banda de razón dos cuesta una constante uniforme y el supuesto de fallo implica $x/T\to0$ en probabilidad, necesario para pasar del diámetro a $B_i$.
