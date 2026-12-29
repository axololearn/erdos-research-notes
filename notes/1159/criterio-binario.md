# Cuándo bloquea una familia corta de arcos en característica dos

29 de diciembre de 2026 UTC. Usamos [Singer](singer.md) y comparamos con la construcción de [cuarenta arcos](cuarenta.md). Se admiten cambios de grupo de Singer. La prueba produce una condición necesaria y suficiente para la cobertura exacta.

## 1. Criterio

Sean $r=2^e$, $q=r^2$, $F=\mathbf F_r$ y $E=\mathbf F_q$. Considerar k arcos de Kestenband en $\mathrm{PG}(2,q)$ a los que corresponden las formas $B_i,P_i$ de Singer sobre el espacio dual $E^3$, visto como espacio de dimensión seis sobre F. Agrupar los índices por clases de proporcionalidad de $B_i$. En cada grupo normalizar a una misma B, dividiendo $P_i$ por el cuadrado de la constante de proporcionalidad para conservar $P_i/B_i^2$. Esto equivale a escalar el cambio de coordenadas por una constante de E pues la norma de E sobre F es sobreyectiva.

Fijar $\varepsilon>0$. Para r suficientemente grande y $k\le(1/2-\varepsilon)\log_2 r$, la unión bloquea **si y sólo si** en uno de los grupos hay un subconjunto I con
$$
           \sum_{i\in I}P_i=\lambda B^2,\qquad
           \lambda\in F,\qquad\operatorname{Tr}_{F/\mathbf F_2}\lambda=1 .       \tag{1}
$$
Es una identidad de polinomios. Si existe, basta esa subfamilia para bloquear. Debe tener cardinal par al menos cuatro. Si no existe, la unión deja exteriores al menos $(1-o(1))q^2/2^k$ rectas, uniformemente en el rango indicado.

Los grupos son exactamente los de tangentes comunes. En efecto, las tangentes de un arco tienen ecuación $B=0$ sobre E. En tres coordenadas sobre E, después de sustituir las conjugadas por potencias r, esta ecuación define una curva hermitiana lisa de grado $r+1$. Posee al menos $r^3$ puntos racionales por la cuenta (1) de [cuarenta](cuarenta.md#1-diez-direcciones-isotrópicas) en una base hiperbólica. Si dos de estas curvas tienen los mismos puntos racionales, Bézout da proporcionalidad para r grande. Los monomios $X_i X_j^r$ son distintos y una proporcionalidad entre matrices hermitianas no nulas tiene razón en F. En particular en una sola partición cíclica por clases laterales del subgrupo de Singer cada grupo tiene un solo arco. En el modelo de Singer las clases $[v]A$ dan formas $\operatorname{Tr}_{K/F}(Nv\,Nx)$ donde $K=\mathbf F_{r^3}$. Su proporcionalidad fuerza proporcionalidad de los $Nv$ sobre F, por la sobreyectividad de la norma hacia K y la no degeneración de la traza, es decir, igualdad de clases.

La suficiencia de (1) sigue inmediatamente de [la prueba de secante](singer.md#cuenta-de-intersecciones). Para $B=0$ la recta es tangente a todos los índices de I. Para $B\ne0$ el número de secantes dentro de I es impar. Para la necesidad contaremos los bits de secante simultáneamente.

## 2. La derivada de una suma de numeradores

En una clase normalizada, escoger sobre la clausura algebraica coordenadas independientes $X_i,Y_i$, $0\le i\le2$, en que
$$
      B=\sum_i X_iY_i,\qquad
      P_{\rm base}=\sum_{i<j}X_iY_i X_jY_j.
$$
En efecto, en el modelo de Singer las seis formas vienen dadas por las tres inclusiones sobre E y sus conjugadas. Son independientes al extender el cuerpo de escalares desde F porque son las seis inclusiones de la extensión separable de grado seis. Cada otro sistema de la misma clase tiene forma $X'=T X,\ Y'=T^{-t}Y$ para una matriz invertible T. Los dos grupos de variables no se mezclan porque los cambios de coordenadas son E-lineales y la segunda matriz es la inversa transpuesta de la primera por conservación de B.

El operador $\mathcal D=\sum_i\partial_{X_i}\partial_{Y_i}$ se conserva bajo esos cambios. Anula a $P_{\rm base}$ porque cada producto $X_iY_i$ queda dos veces. Así, para toda suma R de los numeradores de la clase vale $\mathcal D R=0$.

Para un vector no nulo d de las seis coordenadas escribir $R_d,B_d$ para las derivadas direccionales. Afirmamos que
$$
               R_d^2+R B_d^2\equiv0\pmod B
                      \quad\Longrightarrow\quad R=\lambda B^2 .       \tag{2}
$$
La cuádrica B es irreducible y $B_d$ es una forma lineal no nula porque la forma polar de B es no degenerada. En el campo de fracciones del anillo módulo B, la expresión $R_d/B_d$ tiene cuadrado R. Ya es un polinomio módulo B. En efecto, el corte de B por $B_d=0$ es reducido. Su polar restringida al hiperplano tiene rango cuatro, por lo que no puede ser producto de dos formas lineales. Así el ideal $(B,B_d)$ es primo y contiene $R_d$ porque contiene su cuadrado. Se obtiene $R_d\equiv H B_d\bmod B$ con H homogénea cuadrática. Se deduce $R=H^2+BJ$ con J cuadrática. Derivando en dirección d, $R_d\equiv J B_d\bmod B$, luego $J=H+cB$ para una constante c. Ahora
$$
              0=\mathcal D R=\mathcal D(BH)
                        =H+B\mathcal D H .
$$
Se usó $\mathcal D B=3=1$ en característica dos y la suma de los términos cruzados es el operador de Euler sobre H, que da $2H=0$. Por tanto H es múltiplo de B y se sigue (2). Si R y B se definen sobre F, entonces $\lambda\in F$.

## 3. Cortes y sumas de caracteres

Elegir d racional con todos los denominadores $B(d)$ no nulos. Esto es posible porque la unión prohibida tiene a lo sumo $2kr^5$ puntos de $F^6$. Para un subconjunto de los k arcos agrupar su suma de cocientes como
$$
                         f=\sum_B R_B/B^2 .
$$
Si algún $R_B$ no es múltiplo de $B^2$, entonces en el abierto de todos los denominadores no nulos se tiene
$$
             \left|\sum_{x\in F^6\ \text{del abierto}}
                    (-1)^{\operatorname{Tr}_{F/\mathbf F_2} f(x)}\right|
                       =O(kr^{11/2}+k^2 r^5).                         \tag{3}
$$

Para verlo cortar por las $r^5$ rectas afines $x=v+td$ de dirección d, tomando v en un complemento de dimensión cinco. Cada denominador $B(v+td)$ es cuadrático en t con término principal constante no nulo. Excepto en $O(k^2r^4)$ cortes, todos estos cuadráticos son separables y coprimos dos a dos, y para una clase B con $R=R_B$ no múltiplo de $B^2$ elegida antes de cortar se exige además que $R_d^2+R B_d^2$ no se anule en ninguna raíz del cuadrático de B. En efecto, las resultantes correspondientes en t no se anulan idénticamente, por irreducibilidad, no proporcionalidad, $B_d\ne0$ y (2). El cambio $(v,t)\mapsto v+td$ es lineal invertible y cada cuadrático tiene coeficiente principal constante, de modo que la coprimalidad se mantiene al pasar al cuerpo de funciones de v. Las resultantes tienen grados acotados absolutamente y basta la cota elemental de ceros de polinomios.

En un corte admisible, sobre una raíz $\theta$ de $B(v+td)$ los coeficientes de $(t-\theta)^{-2}$ y $(t-\theta)^{-1}$ en f son respectivamente
$$
          \frac{R}{B_d^2},\qquad \frac{R_d}{B_d^2}
$$
evaluados en $v+\theta d$. En efecto el denominador se eleva al cuadrado. Al sumar una expresión $h^2+h$ que cancele el posible polo doble mediante la raíz cuadrada del primer coeficiente, queda un polo simple precisamente si el cuadrado del segundo coeficiente difiere del primero. Ésta es la condición obtenida de (2). Los demás denominadores no se anulan allí y el infinito no aporta polo. Al reducir de la misma manera todos los polos sobre la clausura algebraica quedan entre uno y $2k$ polos simples.

Por tanto $w^2+w=f$ define una curva geométricamente irreducible, pues una expresión $h^2+h$ no puede tener un polo simple como único término polar local. Su completación lisa tiene género a lo sumo $2k-1$. Para comprobarlo, después de la reducción geométrica la cubierta es étale fuera de los polos simples y totalmente ramificada de grado dos en cada uno por valoración. Si u es parámetro de un polo simple y $w^2+w=c/u+O(1)$, entonces $v'=1/w$ es uniformizante arriba y $u=c(v')^2+c(v')^3+O((v')^4)$. El orden de la diferencial da exponente de la diferente dos. Riemann–Hurwitz da género igual al número de polos simples menos uno. En el abierto racional de la ecuación original, cada fibra tiene $1+(-1)^{\operatorname{Tr}_{F/\mathbf F_2} f}$ puntos racionales. Hasse–Weil y la exclusión del infinito y de las raíces de los denominadores dan error $O(k\sqrt r)$ en el corte. Sumando y usando la cota trivial r en los cortes excepcionales se obtiene (3).

## 4. Necesidad y tamaño mínimo de la identidad

Si no se cumple (1), cada subconjunto en que todos los $R_B$ son múltiplos de sus $B^2$ da carácter constante uno. En el abierto, el indicador de que la recta no toca la unión es
$$
        2^{-k}\prod_{i=1}^k
                 \big(1+(-1)^{\operatorname{Tr}_{F/\mathbf F_2}(P_i/B_i^2)}\big).
$$
Al expandir, el término vacío aporta al menos $2^{-k}(r^6-2kr^5)$. Los demás términos constantes no restan. Por (3) el error agregado de los restantes es $O(kr^{11/2}+k^2r^5)$, que es $o(2^{-k}r^6)$ bajo la hipótesis del enunciado. Si $k\ge1$ el abierto no contiene el origen. Cada recta aporta $q-1$ vectores no nulos por homogeneidad y la cuenta de exteriores sigue al dividir por $q-1$. Para $k=0$ el resultado es inmediato.

Para ver la restricción de cardinal en (1), usar las coordenadas de la sección 2. Escribir $P_T$ para el numerador en $TX,T^{-t}Y$. El coeficiente de $X_iX_jY_kY_l$ para $i<j,k<l$ es uno si $(i,j)=(k,l)$ y cero en otro caso. En efecto, se suman productos de menores de orden dos de T y de su inversa, y los signos de la fórmula de Cauchy–Binet son positivos en característica dos. Por tanto en (1) el número de sumandos es par.

Si hubiera exactamente dos, considerar el polinomio cúbico
$$
                  C_T(X)=\frac{\prod_{j=0}^2 (TX)_j}{\det T}.
$$
Su coeficiente de $X_0X_1X_2$ es uno. El de $X_i^2 X_l$, permitiendo $i=l$, coincide con el de $X_i^2Y_jY_k$ en $P_T$ cuando $\{j,k,l\}=\{0,1,2\}$. Para comprobarlo, elegir las filas s y t que proporcionan $X_i^2$. El menor complementario de la inversa aporta $T_{a l}/\det T$ con a la fila restante. La suma sobre las tres parejas da el coeficiente indicado, incluso si $i=l$ por $3=1$. Así la identidad (1) para dos arcos exigiría igualdad de sus cúbicos. Por factorización única, las filas de las dos matrices son las mismas salvo permutación y escalas. La transformación contragrediente en Y cancela esas escalas, de modo que los dos numeradores son iguales y su suma es cero. No se obtiene traza uno. Queda probado todo el criterio. $\square$

## 5. La condición depende sólo del rango

Por [la observación de la revisión](../review-1159-26.md#refuerzo-de-alcance-para-grupos-compartidos) el número de arcos puede ser arbitrario si el siguiente rango binario es pequeño. Para cada clase normalizada tomar el rango sobre $\mathbf F_2$ de los numeradores $P_i$ en el cociente de las cuárticas por el subespacio $F B^2$. Llamar h a la suma de esos rangos. En el enunciado de §1 se puede sustituir k por h tanto en la hipótesis de tamaño como en la cota inferior del número de exteriores.

En efecto, elegir una base de numeradores por clase entre los índices de esa clase. Cada clase no vacía tiene rango positivo por el coeficiente de $X_iX_jY_iY_j$ de §4, ausente en $B^2$. En consecuencia, el abierto común de los denominadores de las bases es exactamente el de la familia entera. Si falta (1), al expresar cualquier numerador por la base el término residual $\lambda B^2$ tiene $\operatorname{Tr}_{F/\mathbf F_2}\lambda=0$. En el abierto el bit correspondiente es entonces la suma binaria de los bits de la expresión por la base. La anulación simultánea para las bases equivale a la anulación para la familia entera. Aplicar §§1–4 a los h índices elegidos termina la prueba. La suficiencia de (1) no tiene restricción de tamaño.
