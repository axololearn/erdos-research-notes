# Un mismo denominador en muchos tramos

30 de diciembre UTC. Usamos [positividad](positivo.md), [espectro §2](espectro.md) y [escalas §2](escalas.md). Este argumento aborda el obstáculo señalado al final de [segundo](segundo.md). En [la aplicación](varios.md) se detallan los costes armónicos.

## 1. Comparación finita

Fijar un entero $r\ge1$. Sean x e y las coordenadas bajas y altas de un producto finito de espacios finitos con ley producto. Dar pesos $w_i>0$ a las coordenadas bajas. Para un soporte bajo J poner
$$
             w(J)=\sum_{i\in J}w_i,\qquad V(J)=\sum_{i\in J}\sqrt{w_i}.
$$
Hay una lista de cilindros ordenada por tramos $s=R,2R,4R,\ldots,s_*$, siendo $R\ge 1$ grande. En el tramo s el soporte alto B de cualquier cilindro tiene a lo sumo r elementos y el bajo J cumple
$$
                          V(J)\le s^{1/4}.                         \tag{1}
$$
Denotar por $f_s$ el indicador de la unión hasta s inclusive. Sea $\beta=\mathbb E f_{s_*}$.

Sea $\nu$ otra ley en el mismo producto. Asignar disjuntamente puntos cubiertos a un solo cilindro que los contiene, y llamar $\rho$ a la masa total asignada bajo $\nu$. Para cada conjunto D de coordenadas altas contenido en algún B, incluido $D=\varnothing$, sea $t_D$ el último tramo en que aparece como subconjunto. Suponer que
$$
               \|h\|_{L^2(\nu)}\le 2\|h\|_2                         \tag{2}
$$
para cualquier h dependiente sólo de x e $y_D$, con todos los soportes bajos de peso $\le 2t_D$. La norma a la derecha es bajo la ley producto. Entonces
$$
                   \rho\ll_r \beta^{1/4}+\exp(-c_r R^{1/4}).       \tag{3}
$$
Los soportes son los de la descomposición ortogonal según coordenadas, salvo al hablar de un cilindro, donde aluden a las coordenadas que se fijan para declararlo. El punto esencial es que la constante en (3) no depende del número de tramos por los que pasa D.

## 2. Cubos de etiquetas

Dar a cada punto su etiqueta H, que vale el tramo del primer acierto o infinito si no lo hay. H es una función de una lista de decisión. Para D de tamaño a lo sumo r, fijados x, y y otra muestra independiente $y'$, formar el cubo de $2^{|D|}$ etiquetas
$$
             H(x,y^{I}),\qquad I\subseteq D,
$$
reemplazando por $y'_i$ las coordenadas con $i\in I$. Poner
$$
  b_j^D=\sum_{I\subseteq D}(-1)^{|I|}1_{\{H(x,y^I)=j\}},\quad
  a_s^D=\sum_{j\le s} b_j^D,\qquad
  Z_s^D=\sum_{j\le s}|b_j^D|
$$
para los tramos finitos j. Claramente $Z_s^D$ es creciente, $\le2^r$ y domina a $|a_s^D|$. El promedio de $a_s^D$ fijados x e $y_D$ es la componente de soporte alto exacto D de $f_s$. Esto resulta de expandir $\prod_{i\in D}(1-E_i)$ y promediar fuera de D.
Primero,
$$
                    \sum_{|D|\le r}\|Z_{s_*}^D\|_2^2\ll_r\sqrt\beta .\tag{4}
$$
En efecto, $Z^2\le 2^r\sum_j|b_j^D|^2$ por integridad y la cota de Z. Denotar por $L_j$ el indicador de etiqueta j y descomponerlo por soportes altos A. El cuadrado medio de $b_j^D$ vale
$$
                 2^{|D|}\sum_{A\supseteq D}\|(L_j)_A\|_2^2
$$
por centrado e independencia de los reemplazos. Al sumar en D se paga $O_r((1+|A|)^r)$. La suma de energías de los $L_j$ en j y A es $\beta$. Además, uniformemente en el número de tramos,
$$
          \sum_{j,A:\ |A|>t}\|(L_j)_A\|_2^2\ll_r e^{-c_r t}.
$$
Para verlo asignar signos justos independientes a los tramos finitos e integrar sobre ellos el espectro de $\sum_j\pm L_j$. Para cada elección de signos, fijado x, sigue siendo una lista de decisión con soportes de peso unitario por coordenada y coste a lo sumo r por término. La prueba de espectro §2 se aplica sin cambio, pues se interroga el primer término posible hasta hallar el primer satisfecho y sólo cambia el valor en cada hoja, de módulo a lo sumo uno. Esto acota el momento de orden $2r$ de la energía y Cauchy da (4).
## 3. Cola simultánea en las coordenadas bajas

Sea $H_s$ la etiqueta al detener la lista tras s, poniendo infinito si no hay acierto hasta ese momento. Para cada D de tamaño $\le r$ sea $G^D$ una función de las etiquetas de su cubo de $H_s$, con módulo $\le1$, nula si hay alguna dirección de D en la que **todas** las parejas paralelas tienen igual etiqueta. En D vacío no se exige anulación. Entonces, por soportes bajos T,
$$
       \sum_{|D|\le r}\sum_{T:\ V(T)>L}\|(G^D)_T\|_2^2
                  \ll_r \exp(-c_r L/s^{1/4}),\qquad L\ge s^{1/4}. \tag{5}
$$
En particular se aplica a los indicadores de nivel positivo de $Z_s^D$, de $Z_s^D-a_s^D$ y de los incrementos de Z hasta s desde cualquier tramo anterior. En efecto, ante la dirección indicada se anulan todas las sumas alternadas.

**Prueba.** Tomar dos muestras independientes por coordenada, alta y baja, y bits justos para elegir una de las dos. Congelar las muestras como en espectro §2. En D usar para la segunda muestra del cubo la alternativa del bit inicial, lo cual reproduce su ley conjunta. En las variables bajas la reducción a bits transfiere la energía por encima de L a lo sumo al doble de la energía en bits sobre $L/2$, promediada, por el mismo argumento de semisumas y semidiferencias. Las variables altas se integran con su ley.

Hacer una sola restricción aleatoria de los bits de $H_s$. Dejar libre cada bit bajo i de probabilidad $\delta_r\sqrt{w_i}/s^{1/4}$, cada alto de probabilidad $\delta_r$, fijando todos los demás por bits justos. Se excluyen las coordenadas ausentes de la lista.
El árbol restringido de la etiqueta tiene profundidad d con
$$
                \Pr(d\ge m)\ll_r 2^{-(r+3)m}.
$$
Basta elegir $\delta_r$ pequeño. En el recuento de codificaciones de espectro §2 la suma de probabilidades de quedar libre dentro de cada término es $\le(1+r)\delta_r$, y el factor por pregunta puede tomarse $12(1+r)\delta_r$.

Para cada D contar su energía restringida sólo si todos sus bits altos quedaron libres. Esto tiene probabilidad $\delta_r^{|D|}$. Se mide el grado en bits bajos libres, promediando en todos los altos, incluidos los valores fijados. Por ortogonalidad sobre los bits bajos fijados, la contribución media de un soporte de bits bajos de peso $>L/2$ a grado al menos
$$
                    m=\lfloor\delta_r L/(4s^{1/4})\rfloor
$$
es al menos la mitad de su energía, para $L/s^{1/4}$ suficientemente grande en función de r. En efecto, el número de sus bits libres tiene media al menos $2m$ y varianza a lo sumo la media. Para los L menores tomar $m=0$ y usar toda la energía. La condición sobre D es independiente de estas probabilidades bajas.

En cada restricción, si D incluye un bit libre que no se consulta en ningún nodo del árbol, $G^D$ es idénticamente cero. Hay a lo sumo $O_r(2^{rd})$ conjuntos D restantes, contando el vacío. Para cada uno y fijados los bits altos libres, basta recorrer el árbol en las $2^{|D|}$ esquinas para decidir $G^D$. El grado bajo no supera $2^r d$ y la energía no supera uno. Por tanto la suma buscada se acota por una constante dependiente de r veces
$$
                      \mathbb E[2^{rd}1_{2^r d\ge m}],
$$
lo que demuestra (5).
## 4. Selección y telescopado

Usar el multiplicador bajo $P_s$ de positivo §1 con $u_i=w_i/s$. Para cada punto asignado a un cilindro de tramo s y soporte alto B consideremos el promedio de $P_s f_s$ fijando x e $y_B$. Integrar esos valores en los puntos asignados. Por §2 el resultado total es
$$
                  \sum_{D,s}\int_{A_{s,D}} P_s a_s^D\,d\nu_D .    \tag{6}
$$
Precisamos la notación de medida. Para cada D se toma la ley $\nu$ de los puntos originales, se conservan x e $y_D$, se vuelven a sortear las altas fuera de D con la ley producto y se agrega una copia alta $y'$ independiente. $A_{s,D}$ significa que el punto original se asignó en s y $D\subseteq B$. Se incluye en $\nu_D$ el punto original para hacer esa selección, aunque las funciones de los cubos sólo ven las coordenadas resorteadas y las conservadas. Para cada D las selecciones son disjuntas en s y
$$
                    \sum_{D,s}\nu_D(A_{s,D})\le 2^r\rho .
$$
Por (2), la marginal resorteada con su copia satisface (1) de positivo con corte $u_i=w_i/t$ para todo $t\le t_D$. Basta fijar los parámetros adicionales e integrar tras usar (2). Las normas sin medida explícita para funciones de cubos siempre se refieren a x,y,$y'$ independientes con la ley producto.

Usamos el siguiente coste. Para subconjuntos $A_D$ de selecciones en (6) o uniones de ellas con $t\le t_D$, y $G^D$ indicadores de §3 a tramo t,
$$
           \sum_D\int_{A_D}(P_t G^D)_-\,d\nu_D
                    \ll_r e^{-c_r t^{1/4}}                        \tag{7}
$$
si $\sum_D\|G^D\|_2^2\ll_r 1$. Por positivo (3) basta Cauchy en D y (5) con $L=\sqrt t/4$. Para los indicadores citados tras (5) el requisito resulta de (4), pues todos se anulan donde $Z_{s_*}^D=0$.

En cada sumando de (6) se tiene
$$
 P_s a_s^D=P_{t_D} Z_{t_D}^D-P_s(Z_s^D-a_s^D)
 -\sum_{s\le v<t_D}\left(P_{2v}(Z_{2v}^D-Z_v^D)
                      +(P_{2v}-P_v)Z_v^D\right).                 \tag{8}
$$
El primer término aporta en total $O_r(\beta^{1/4})$ por (2), disjunción en s, Cauchy en D y (4). Para el segundo y el primer término de la suma aplicar (7), descomponiendo cada entero no negativo en la suma de sus indicadores de umbral, a lo sumo $2^{r+1}$. Para v fijo se juntan todas las selecciones con $s\le v$ antes de estimar. El coste de las partes negativas es por ello $O_r(e^{-c_r R^{1/4}})$.

Para el último término de (8) también juntar las selecciones hasta v. El multiplicador se anula para $w(T)\le v/2$, de modo que sólo aparecen soportes de $V(T)>\sqrt{v/2}$. Usar (2) para $t_D\ge2v$, aplicar Cauchy en D y luego (5) a los indicadores de umbral de $Z_v^D$. Esto cuesta en valor absoluto $O_r(e^{-c_r v^{1/4}})$ y sumando en v da el mismo error anterior. Queda (6) acotado por el lado derecho de (3).
## 5. Los términos de orden positivo

En cada cilindro asignado, $f_s$ se vuelve constante uno al fijar las coordenadas altas B y bajas J en el punto, dejando incluso libres todas las demás. Aplicar la identidad de [diferencias (1)](diferencias.md) **sólo en las bajas** al fijar las altas, con multiplicador $P_s$. Promediar en las altas dejando fijos los valores en B. La suma de orden cero dio (6). Completamos la prueba controlando los otros órdenes.

Sea $F_{I,s}$ el término correspondiente a diferencias en $I\subseteq J$, de tamaño k positivo. Por (1) podemos limitar los I a $w(I)\le\sqrt s$. La cota [escalas (3)](escalas.md) con $S=s$ y $S+1$ cambiado a $s+\sqrt s$ da, poniendo $p_I=\prod_{i\in I}\sqrt{w_i}$,
$$
 \sum_I\frac{\|F_{I,s}\|_2^2}{p_I}
 \le(16/s)^{2k}(k!)^{12/5}
            \left(\frac{(s+\sqrt s)^k}{k!}\right)^{3/2}
                \sum_{T:w(T)>s/2}\|(f_s)_T\|_2^2 .
$$
La misma prueba vale para la convolución infinita, pues cada diferencia se pone en una de las primeras k variables. La última suma es $O(e^{-c\sqrt s})$ por espectro §2 aplicado en cada sección a la unión de coste $\le\sqrt s$.
Para evaluar las medias fijando $y_B$, separar los soportes altos exactos $D\subseteq B$ de cada $F_{I,s}$. Sus pesos bajos son $\le s+\sqrt s\le2t_D$. Por (2) y ortogonalidad en la ley producto, la suma de sus normas cuadráticas bajo $\nu$, divididas por $p_I$ y sumadas en I, es a lo sumo cuatro veces el lado derecho anterior. En cada punto asignado la suma de los $p_I$ sobre D e I posibles es $\le2^r s^{k/4}/k!$ por (1). Aplicando Cauchy en punto, I y D, el coste es a lo sumo
$$
         O_r\left(\left[16s^{1/8}(s+\sqrt s)^{3/4}/s\right]^k
                   (k!)^{-1/20} e^{-c'\sqrt s}\right).
$$
El corchete es menor que $1/2$ para R grande. La suma en k y en s se absorbe en (3), que queda probada.
