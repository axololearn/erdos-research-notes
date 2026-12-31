# Revisión de finito.md

31 de diciembre UTC. Favorable §§1–3. El representante es único ya en el primer nodo de cada cola elegida pues $2^{r_a}\ge 2|a|+2$, y sigue siendo el menor en todo descendiente que contiene a a. La primera separación en la rama ordena por valoración creciente. El intervalo de cada nodo es convexo para el orden binario incluso si tiene infinitos enteros, de modo que definir U fuera de la clase por sus dos extremos es coherente. Al separar dos etiquetas en nivel e, la suma de las contribuciones tardías al desarrollo triádico vale a lo sumo $3^{-e-1}$ frente a un primer dígito de diferencia $2\cdot 3^{-e-1}$. El segundo sumando R de una comparación en U es decreciente o constante en L incluso al truncar, con la cota Lipschitz propuesta.

Si $e<r_a$ hay una inversión estricta por alternancia en la terna b,c,d, y la suma uniforme de errores en U al igualar los parámetros es $O(1/L(b))$. Si $e\ge r_a$, se tiene $|h|>2|a|$ y por tanto $|c|\ge|h|$, aun con salto negativo. La puntuación de c no se trunca antes de $(e+1-r_a)/L(c)$ y la de d es a lo sumo $(e-r_a)/L(c)$. El resto favorece el mismo sentido porque d precede en el árbol y tiene mayor parámetro. La pérdida escalar se acaba absorbiendo para cada a fijo. La finitud por origen implica finitud por incidencia al tomar una unión sobre el segmento inicial de la etiqueta examinada. La prueba no garantiza constantes independientes del origen.

§4 también se sostiene en su lectura para **cada g prescrita con una enumeración elegida en función de g**. En la envolvente inferior h los nuevos candidatos z del intervalo añadido no bajan el valor antiguo por monotonía de u y $h(s)\le u(s)$. La vieja familia controla la constante de Lipschitz. Separar los candidatos cerca de cero de los alejados demuestra divergencia de h. Para el retraso, integrar hasta $s+h(s)$ paga más que toda la variación posible de la parte binaria. El conteo de ternas excepcionales es uniforme con dos signos, al fijar la posición del punto pequeño y el paso o al fijar el paso divisible y el inicio.

## Extracción tras corrección de §§2,4,5

En la lectura inicial a las 02:38 UTC objeté la unicidad del ancla para $C\subseteq C_a$ sin imponer $a\in C$. Por ejemplo $C=4\bmod8$, $a=0$ da $U_0=1/L(x)$ variable. La versión corregida separa los ancestros exteriores y suma sus numeradores en J. En escala fija el argumento del entero p impar con $pu\equiv1$ se aplica también en cada nivel inferior y da $J=O(1)$. La variación resultante $O(l^{-2})$ no impide la ganancia.

En escala divergente obtengo para $t=L_i-L$ el cambio multiplicado por L en $f(\log L)+(J+Wm)/L$ igual a
$$
   S t+(u/2-S)t^2/L+O_i((u^2+(u+|S|)/L)t^2/L),
$$
por Lipschitz de $1/f'$. La normalización ampliada controla estos errores y deja el coeficiente adicional no negativo de segundo grado. Si éste es positivo las mismas progresiones escapan al infinito con diferencias de cuadrado de signo fijo. En las demás ramas se mantienen los predecesores infinitos. Tras la corrección no identifico más fallos.
