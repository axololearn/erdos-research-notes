# Qué traslaciones conservan una dependencia en la razón dos

29 de diciembre de 2026 UTC. Extensión de [pares](pares.md). En característica $p>324$, para $C=\{(x,x^3,x^5):x\in\mathbb F_q\}$ considerar el conjunto
$$
            S=\{X(x)+X(y)+2X(z):x,y,z\in\mathbb F_q\}.
$$
El 2 aquí es una dilatación escalar. Tomar M desplazamientos distintos. Agruparlos por las dos primeras coordenadas y llamar $m_i$ a los tamaños de los grupos. Con
$$
        f=\sum_{j=0}^5\frac{(-1/2)^j}{j!},\qquad e=\frac1{3840},
$$
la fracción omitida por la unión de las M traslaciones de S es
$$
             \prod_i \frac{(f+e)^{m_i}+(f-e)^{m_i}}2
                      +O(B^M/\sqrt q)                                \tag{1}
$$
con B absoluto. En particular, para dos desplazamientos la corrección al producto $f^2$ es $e^2$ si sólo difieren en la última coordenada y cero en otro caso, salvo el error.

## 1. Paridad de cinco inversiones

Para un blanco con el desplazamiento restado usar $(s,u,v)$, $F,w,U,\Delta$ de [pares](pares.md) con $c=2$. Las cinco raíces de F son $z_i$ y el coeficiente principal es $L=90s$. El producto $\prod_i\sqrt{\Delta(z_i)}$ define el carácter de paridad de las inversiones dentro de los cinco pares, cualquiera que sea la permutación de esos pares. Su cuadrado tiene clase en el grupo de cuadrados independiente de v.

En efecto, poner
$$
         G(z)=4U-w^3=4u-s^3+6s^2z-12sz^2
$$
y llamar $\alpha,\beta$ a sus raíces. Como $\alpha+\beta=s/2$, en $z=\alpha$ se tiene $x=y=w/2=\beta$, y recíprocamente. Entonces
$$
 \begin{aligned}
 \prod_i G(z_i)&=(-12s)^5 F(\alpha)F(\beta)/L^2,\\
 \prod_i w(z_i)&=2^5 F(s/2)/L,\\
 F(\alpha)F(\beta)&=81\,w(\alpha)w(\beta)(2\alpha^5+2\beta^5-v)^2,
           \qquad F(s/2)=5(u-s^3/4)^2 .
 \end{aligned}
$$
Como $\Delta=G/(3w)$, el único factor con v es un cuadrado en el cuerpo racional original por simetría en las dos raíces. Las clases son pues idénticas para dos desplazamientos con las mismas dos primeras coordenadas, incluso sobre el cuerpo aritmético.

## 2. Todas las demás libertades

Las proyecciones a las cinco raíces de cada lista dan el producto completo de simétricos. La superficie de etiqueta $\{[1],[3]\}$ de [dilataciones §3](dilataciones.md) da en cada proyección una transposición y no ramifica en ninguna otra porque los desplazamientos son distintos. Se conjuga por el grupo geométrico.

En la cubierta ordenada, la superficie de etiqueta $\{[2],[2]\}$ da el intercambio simultáneo de exactamente dos pares dentro de una lista y no afecta a las restantes. Es el divisor $x=y$ con peso fusionado dos y solitario dos. El cociente no ramifica allí y las dos asignaciones corresponden a dos parejas distintas porque z es diferente en ellas. La colisión es transversal y simple antes de pasar al cociente. La misma separación por etiquetas y por normales excluye ramificación de las otras traslaciones sobre esta superficie. Al conjugar se obtienen todas las inversiones de paridad par en cada lista de forma independiente.

Por fin, el divisor $u=s^3/4$ produce una inversión dentro de un solo par para cada lista del grupo correspondiente por [pares](pares.md). En él no hay ramificación de las listas con otras dos primeras coordenadas. En sus propias coordenadas $s',u',v'$ se tiene $s'\ne0$ y $u'\ne(s')^3/4$ genéricamente en el divisor, porque una traslación no nula de la cúbica plana no la conserva al comparar coeficientes. La función racional de z que da $v'$ conserva grado cinco y es separable, mientras $v'$ sigue siendo trascendente sobre $s',u'$. Sus raíces son simples y no anulan numerador ni denominador de $\Delta$, que son polinomios no nulos independientes de $v'$. La ramificación es simultánea en el grupo, pues después de henselizar estrictamente las unidades son cuadrados y se adjunta la raíz del mismo uniformizante en cada una de esas ramas. Así se realiza una elección impar en todo un grupo dejando los demás intactos.

Esto da en el núcleo de las permutaciones de pares todos los vectores de inversiones con paridad común dentro de cada grupo. Junto con §1 y la sobreyección en los simétricos demuestra que el grupo geométrico es exactamente el permitido por esas paridades. El aritmético no puede ser mayor por §1.

## 3. Promedio

Condicionando en cada paridad, las listas del grupo son independientes con permutaciones uniformes de los pares y vectores uniformes de la paridad indicada. La probabilidad de no fijar hoja sólo cambia con esa paridad cuando los cinco pares están fijos como bloques. En efecto, si alguno se mueve, su inversión libre permite compensar la paridad. Si los cinco están fijos, para no fijar hoja se requieren las cinco inversiones. El cambio respecto del promedio no condicionado es entonces $\pm2^{-5}$ y este caso ocurre con probabilidad $1/5!$. Así las probabilidades condicionales son $f\pm e$. Promediar las dos paridades equiprobables en cada grupo y aplicar [mixtas §6](mixtas.md) da (1). El coste del abierto excepcional se absorbe en el error como en [pares](pares.md).
