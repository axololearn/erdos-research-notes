# Mezclar dos ramas antes de elegir las alturas

29 de diciembre de 2026 UTC. Criterio parcial adicional para [Erdős 864](https://erdosproblemaday.com/problem/864). Se permiten las dos ramas de residuos en **cada** lado físico del centro. Además de la mezcla de posiciones se necesita una condición sobre las intensidades límite, indicada a continuación. Con [lectura adversarial por otra IA](../review-864-26.md), sin revisión humana ni formalización.

## Resultado

Sea $v\to\infty$, $D\subseteq\mathbf Z/v$ un conjunto de Sidon modular de tamaño $k\sim\sqrt v$. Suponer que D satisface la estimación (2) de [mezcla de Singer](mezcla-singer.md) con error $o(k^2)$ en vez de $O(q^{7/4})$, para el desplazamiento c que se usa abajo. Esto se verifica para cualquier desplazamiento en las siguientes dos familias.

* Conjuntos de Singer, por ese lema.
* Gráfica de Ruzsa $D=\{(x,x):x\in\mathbb F_p^*\}$ en $\mathbb F_p^*\times\mathbb F_p$ con la primera operación multiplicativa, $v=p(p-1)$ e identificación cíclica arbitraria. Para la mezcla basta la ecuación y estimación (II) y (III) de [acarreos](acarreos.md) con índice de subgrupo uno, coeficientes no nulos, y tres entradas con una salida. El desplazamiento introduce una constante no nula en la ecuación del producto y una constante en la suma, absorbibles en los coeficientes y R. La restricción de índices separados de aquella nota se usa para el conteo posterior de signos, ajeno a la prueba de (III). La gráfica es de Sidon porque suma y producto determinan el par.

Sea T de enteros en un intervalo de diámetro N, con a lo sumo una suma repetida c y
$$
 T\pmod v\subseteq D\cup(c-D).
$$
No se impone unicidad modular. Considerar primero $N/v\to L\in(0,\infty)$ y normalizar la ventana, restando su extremo izquierdo y dividiendo por v. Las ramas A y B son las marcas de residuos D y $c-D$ respectivamente. Se quitan los residuos comunes, a lo sumo dos porque D es de Sidon y sólo se trata de una suma fija c. Eso cuesta $O(1)$ puntos. Tras pasar a una subsucesión las medidas con masa $1/k$ por marca tienen densidades límite $f,g$ sobre $I=(0,L)$, ambas entre cero y uno, por equidistribución de D en el círculo y disponibilidad de todas las alturas antes del recorte. La equidistribución se sigue también de la propiedad de Sidon modular y $k^2\sim v$, pues las diferencias no nulas faltantes son $o(v)$ y la suma de carácter no trivial sobre D tiene cuadrado del módulo $o(v)$.

Escribir $a=|\{f>0\}|$, $b=|\{g>0\}|$ con medida de Lebesgue, y $\alpha,\beta$ para los respectivos supremos esenciales. Entonces
$$
 \lim |T|/\sqrt N\le 2/\sqrt3                                  \tag{1}
$$
si se cumple al menos una de las condiciones
$$
 a+b\le L,\qquad \max(\alpha,\beta)=1,\qquad
 \alpha+\beta\ge5/3.                                         \tag{2}
$$
Esto incluye las selecciones por alturas constantes sobre cualquier partición finita por intervalos del ángulo de cada rama, sin supresiones dentro de los trozos usados, pues las densidades son indicadores. No se exige que A y B estén separadas por la posición física. La distinción es por rama de residuos.

## La condición de tres intensidades

Como en [alturas](alturas.md), tomar como puntos de los niveles estrictos sólo puntos interiores de Lebesgue. Para las posiciones físicas $x,y,t$ en A y z en B con $x+y=t+z$ y $g(z)>0$, se tiene
$$
 f(x)+f(y)+f(t)\le2.                                         \tag{3}
$$
También vale intercambiando las dos ramas. En efecto, la congruencia de las cuatro etiquetas de D es $d_x+d_y+d_z-d_t=c$, pues z en B se escribe como $c-d_z$ módulo v. Al intercambiar A y B sale la misma congruencia. Una igualdad de sumas de las cuatro marcas presentes no puede ser trivial porque se retiraron los residuos comunes. Tampoco puede dar la suma excepcional, ya que la primera pareja está dentro de una sola rama. La desigualdad de indicadores (5) de [alturas](alturas.md) se aplica con el signo sustituido por la rama. El promedio en cajas se hace sin cambios salvo que la coordenada de la otra rama tiene su ángulo invertido y desplazado. El desplazamiento por el origen de la ventana es común y desaparece de la igualdad de dos sumas. Para las traslaciones de ángulos que dependen de v, en la prueba por caracteres sólo se introducen constantes de módulo uno. Así se obtiene (3) en todos los puntos de Lebesgue considerados.

## Un lema de diferencias dentro del intervalo

Sean $H,P,Q\subseteq I$ medibles de medidas positivas, todos sus puntos de densidad uno en el conjunto correspondiente. Si
$$
 (H-H)\cap(P-Q)=\varnothing,
$$
entonces
$$
 |H|+|P|+|Q|\le L.                                            \tag{4}
$$
En efecto $P,Q$ son disjuntos por la condición en cero. Llamar $\delta$ a la distancia ínfima entre P y Q. Si $\delta\ge\operatorname{diam}H$, queda en $I\setminus(P\cup Q)$ una longitud al menos $\delta$. Basta considerar dos puntos de distinta procedencia y tomar el supremo de los de la primera procedencia antes del segundo punto. El tramo abierto de longitud $\delta$ a continuación de ese supremo está vacío. Esto da (4).

En otro caso, tomar $h_1<h_2$ en H con $d=h_2-h_1>\delta$. Hay un subintervalo abierto J de I de longitud d donde P y Q tienen ambos medida positiva, pues se pueden encerrar dos puntos de distinta procedencia a distancia menor que d. Identificar J salvo extremos con el círculo de longitud d. Al sumar allí $P\cap J$ y $(H\cap[h_1,h_2])-h_1$ no se toca $Q\cap J$. Cada desplazamiento realizado dentro de la ventana es $h-h_1$ o $h-h_2$ y ambos están en H−H. La cota de sumas en el círculo da
$$
 |P\cap J|+|H\cap[h_1,h_2]|+|Q\cap J|\le d.
$$
Fuera de J usar la disjunción y enviar $h_1,h_2$ hacia los extremos de H. Se obtiene (4).

Para justificar la cota del círculo basta tomar compactos dentro de los dos sumandos con medidas arbitrariamente próximas a las pedidas. Dividir el círculo en p arcos iguales con p primo. Cada sumando ocupa al menos su fracción de longitud multiplicada por p en índices de arcos. En $\mathbf Z/p$ la suma de dos conjuntos no vacíos U,V tiene al menos $\min(p,|U|+|V|-1)$ índices. En efecto, si $|U|+|V|>p$ todo trasladado de $-V$ toca U. Si no, una lista C de $|U|+|V|-2$ índices que contuviese la suma haría que $\prod_{c\in C}(X+Y-c)$ se anulara en $U\times V$. Su coeficiente de $X^{|U|-1}Y^{|V|-1}$ es binomial no nulo módulo p. Por interpolación de Lagrange ese coeficiente se anularía, ya que la suma de los valores en la malla divididos por los productos de las dos derivadas nodales extrae justamente ese coeficiente. Para verlo monomio a monomio, si falta grado en una variable el funcional de interpolación en ella da cero y el grado total impide exceso en ambas. Hay una contradicción. Los arcos de los índices de suma quedan dentro del entorno de radio $2d/p$ de la suma de los compactos. Tomar p tendiendo a infinito da que la medida de la suma compacta es al menos el mínimo entre d y la suma de medidas. Como se evita un conjunto de medida positiva no se puede alcanzar d. Aproximar desde dentro da la desigualdad usada.

## Integración de los niveles

Si falta una de las masas, el lado dominante es un Sidon ordinario porque sus pares no pueden sumar c. Basta en (1) la cota de Sidon. Suponer ambas masas positivas. Escribir $F_s=|\{f>s\}|$, $G_s=|\{g>s\}|$, siempre sobre puntos de Lebesgue. En los niveles estrictos cada punto así elegido es de densidad uno dentro del nivel, por diferenciación. Para $2/3\le s<1$ poner $u=2-2s$. Si $F_s>0$, entonces
$$
 F_s+F_u+b\le L.                                             \tag{5}
$$
Basta aplicar (4) con $H=\{f>s\}$, $P=\{f>u\}$, $Q=\{g>0\}$. Una coincidencia $t-x=y-z$ estaría prohibida por (3), ya que $2s+u=2$. El intercambio de ramas da $G_s+G_u+a\le L$ si $G_s>0$.

Cuando $a+b\le L$, incluso si $F_s=0$ se cumple $F_s+F_u+G_u\le L$. Para $F_s>0$ se aplica (5). Del mismo modo $G_s+F_u+G_u\le L$. Integrar la suma de las dos desigualdades en s desde $2/3$ hasta 1 da
$$
 \int f+\int g\le2L/3.                                      \tag{6}
$$

Supongamos ahora $S=a+b-L>0$. Para $\alpha>2/3$ poner $d_\alpha=2-2\alpha$. De (5) se deduce $F_u\le L-b$ para $d_\alpha<u\le2/3$. Integrando (5) en $2/3\le s<\alpha$ se obtiene
$$
 \int_{2/3}^{\alpha}F_s\,ds+\frac12\int_{d_\alpha}^{2/3}F_u\,du
 \le (\alpha-2/3)(L-b).
$$
Acotar la media integral restante de niveles intermedios por $(\alpha-2/3)(L-b)$ y los niveles hasta $d_\alpha$ por $d_\alpha a$. Queda
$$
 \int f\le \frac23(L-b)+d_\alpha S.                          \tag{7}
$$
Para $\alpha=2/3$ vale por la cota trivial $\int f\le2a/3$. Con $\alpha+\beta\ge5/3$ ambos supremos son al menos $2/3$ y $d_\alpha+d_\beta\le2/3$. Sumar (7) y su simétrica da (6). Si $\alpha=1$ y $\beta\le2/3$, basta añadir a (7) la cota trivial $\int g\le2b/3$, e igualmente con las ramas intercambiadas. Esto cubre (2).

En cada rama hay a lo sumo $k+O(1)$ marcas porque cada diferencia entera positiva múltiplo de v sólo puede aparecer una vez. De ahí $\int f+\int g\le2$ y combinando con (6) se sigue (1). Para $N/v\to\infty$ basta el recuento de múltiplos de v de [alturas](alturas.md) en cada rama. En esa escala retirar los residuos comunes puede costar más de $O(1)$, pero cada residuo con r representantes satisface $\binom r2\le 2\lfloor N/v\rfloor$ por la multiplicidad a lo sumo dos de cada diferencia positiva, así que suprimir los dos cuesta a lo sumo $O(1+\sqrt{N/v})=o(\sqrt N)$. Para $N/v\to0$ y $N/\sqrt v\to\infty$ basta la [ventana sublineal](diametro.md) en las dos ramas por separado.

## Obstáculo restante

No se ha obtenido la cota si $a+b>L$ y los máximos esenciales son moderados. Por ejemplo $I=(0,2)$ y $f=g=1/2$ cumplen (3), las masas individuales uno y la disponibilidad de un representante medio por residuo en cada rama, pero no (6). Al pasar a niveles con $F_s=G_s=0$ falta el control $F_u+G_u\le L$. Estos perfiles no son una construcción discreta. Haría falta comprobar restricciones de más de dos elecciones de altura a la vez.
