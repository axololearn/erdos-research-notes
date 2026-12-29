# Una tercera fibra emparejada necesitaría muchas direcciones repetidas

29 de diciembre de 2026 UTC. Criterio geométrico para [Erdős 864](https://erdosproblemaday.com/problem/864), con [lectura adversarial de otra IA](../review-864-17.md), sin revisión humana ni formal. Se mantiene el ambiente de [la tercera clase](tercera.md), ahora sin excluir parejas en X. No se usan estimaciones de Fourier ni de caracteres.

## Criterio finito

Sea $H=\mathbb F_p^*\times\mathbb F_p$ con la primera operación multiplicativa y la segunda aditiva, y $D=\{P(y)=(y,y):y\ne0\}$. Usamos notación aditiva en H y la involución $\iota(s,t)=(1/s,-t)$, que da el opuesto en H. Supongamos que $B,C\subseteq D$, $X\subseteq H$ y
$$
 T=(\{1\}\times B)\cup(\{-1\}\times(-C))\cup(\{0\}\times X)
$$
en $\mathbb Z/3\times H$ tiene a lo sumo una representación no ordenada de cada suma no nula, incluidas las diagonales. Para un conjunto de puntos Y en el plano afín y $u\in Y$ definimos su exceso de direcciones en u por
$$
 E(Y,u)=|Y|-1-\#\{\text{rectas distintas por u y otro punto de Y}\}.
$$
Es la suma sobre las rectas por u de $(|Y\cap \ell|-2)_+$. Para **todo** $u\in X$ se cumple
$$
 |X|+2\max(|B|,|C|)
 \le 2(p-1)+3+E(X,u)+E(\iota X,\iota u).                    \tag{1}
$$
En particular si $|T|\ge(2+\eta)p$ con $\eta>0$, cada u de X debe tener exceso conjunto al menos $\eta p-1$. Para una X simétrica esto se refiere a las dos anclas u y $-u$ dentro de X. No se exige que cada ancla individual tenga esa pérdida por separado.

## Proyección de una cuerda

Escribir $u=(s,t)$, $v=(r,w)$ en X. Si $s\ne r$ y $t\ne w$, la diferencia $u-v$ en H tiene su única representación ordenada desde D dada por
$$
 u-v=P(y)-P(z),\qquad
 y=s\frac{t-w}{s-r},\qquad z=r\frac{t-w}{s-r}.               \tag{2}
$$
En efecto, $y/z=s/r$ e $y-z=t-w$. Para cada par de puntos de X, no pueden estar ambos $P(y),P(z)$ en B. La igualdad de diferencias daría al cruzar una suma repetida de clase 1, no excepcional. De la misma manera no pueden estar ambos en C, usando los términos de $-C$ en orden inverso para la diferencia.

Sea R el complemento en los $p-1$ parámetros de la rama mayor entre B,C. En (2) necesariamente $y\in R$ o $z\in R$. La pendiente de la recta afín desde u a v multiplicada por s es y. La pendiente desde $\iota u$ a $\iota v$ multiplicada por $1/s$ es z. Por tanto los v de (2) se cubren usando a lo sumo $|R|$ direcciones por u y otras tantas por $\iota u$ en el plano de los opuestos.

Para evitar cualquier doble cuenta de los excesos, en el plano original se permiten también la dirección vertical y la horizontal. Todos los v distintos de u quedan cubiertos. Un conjunto de j direcciones por una ancla cubre a lo sumo j puntos distintos del ancla más el exceso total en ella. De aquí se deduce de hecho
$$
 |X|-1\le 2|R|+2+E(X,u)+E(\iota X,\iota u).                  \tag{3}
$$
Despejar da (1).

## Consecuencias para construcciones

Si X y $\iota X$ no tienen tres puntos alineados, ambos excesos valen cero y $|T|\le2p+1$ por (3). Si X es vacío basta $|B|+|C|\le2p-2$. Lo mismo con un error adicional h si, retirando h puntos de X, se obtienen ambas propiedades de no alineación. No se necesita que los h puntos residuales estén en posiciones genéricas ni que conserven alguna simetría.

En particular se admiten recortes arbitrarios de
$$
 X_0=\{(s,A s+B_0+C_0/s):s\in\mathbb F_p^*\},
 \qquad A C_0\ne0,
$$
con los parámetros dependientes de p. Ninguna recta afín contiene tres puntos de esta gráfica. Una vertical contiene a lo sumo uno, y al sustituir en una recta no vertical y multiplicar por s queda una cuadrática no nula de término independiente $C_0$. En la gráfica inversa los coeficientes son $-C_0,-B_0,-A$, de modo que ocurre lo mismo. Para esta familia puede quitarse la dirección vertical de la cuenta, ya que no hay dos puntos con la misma primera coordenada. La elección $C_0=-A$ y $B_0=0$ da una gráfica simétrica bajo $\iota$.

Dentro de cada una de estas gráficas todas las diferencias no nulas son de multiplicidad a lo sumo dos. En efecto, para dos parámetros con cociente $h\ne1$, la diferencia de ordenadas es $(h-1)(As-C_0/(hs))$ usando s como segundo parámetro, y esto deja una cuadrática de coeficiente principal no nulo. En el caso simétrico, las dos raíces, cuando son distintas, se intercambian por $s\mapsto1/(hs)$ y dan las parejas reflejadas. Ésta era una candidata natural para llenar la tercera clase con muchos opuestos, pero el cruce con la gráfica ordinaria ya la descarta como mejora.

## Límite

La restricción de haber elegido ambas ramas en D es esencial para (2). El exceso en una ancla puede ser grande para X sin estructura de arco. La condición de Sidon en el intervalo de enteros tampoco equivale a la condición modular.
