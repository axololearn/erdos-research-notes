# La tercera clase sin parejas admite a lo sumo el coeficiente conjunto 4/√5

29 de diciembre de 2026 UTC. Desarrollo del refuerzo propuesto en la [revisión independiente sobre la tercera clase](../review-864-15.md). Se usa toda la notación y las hipótesis modulares de [la nota de partida](tercera.md), con [segunda lectura independiente por otra IA](../review-864-16.md). Sin verificación humana ni formal. En particular B y C se recortan independientemente en la gráfica de Ruzsa D y $X\subseteq H$ no está sujeto a esa parametrización.

## Enunciado

Cuando $X\cap(-X)=\varnothing$ y $|X|\ge\varepsilon p$ para $\varepsilon>0$ fijo,
$$
 |T|\le(4/\sqrt5+o_\varepsilon(1))p.                          \tag{1}
$$
Si se omite la condición de no tener opuestos y se supone $|T|\ge(2+\eta)p$ para $\eta>0$ fijo, se deduce
$$
 |X\cap(-X)|\ge (4-8/\sqrt5+2\eta-o(1))p.                   \tag{2}
$$
En efecto, $|X|\ge\eta p$ y podemos retirar una marca por pareja de opuestos y todos los autoinversos. Permanecen al menos $|X|/2-O(1)$ puntos en la tercera clase y el coste es $|X\cap(-X)|/2+O(1)$. Se aplica (1) con una tolerancia fija, por ejemplo $\varepsilon=\eta/3$.

## Un peso sobre las diferencias de clase −1

Tomemos de nuevo $b,c,x,a$ límites de las proporciones de $B,C,X,B\cap C$ respecto de p, con $s=b+c$. Sean
$$
 Y_1=X-B,\qquad Y_2=-X-C,\qquad Y_3=B+C.
$$
Las tres familias son las negativas de las diferencias de clase 1 vistas en la [nota previa](tercera.md#capacidad-de-las-diferencias). Con X sin opuestos, son disjuntas y las dos primeras admiten una sola representación por sus parámetros. Ahora pesamos cada elemento h de H por el número de parejas **ordenadas** de $D^2$ de suma h. En $Y_1$ el peso total es exactamente
$$
 \#\{(u,d,e)\in B\times D\times D:u+d+e\in X\}.
$$
La igualdad usa la inyectividad de $(z,u)\mapsto z-u$ para $z\in X,u\in B$. Por (2) de la nota anterior, este recuento es $bxp^2+o(p^2)$. En $Y_2$ el mismo argumento da $cxp^2+o(p^2)$ con blanco $-X$. El peso de $Y_3$ incluye todas las parejas de $(B\times C)\cup(C\times B)$, cuyo número es $2|B||C|-|B\cap C|^2$. La suma de pesos en el grupo es $(p-1)^2$, luego
$$
 sx+2bc-a^2\le1.                                             \tag{3}
$$

## Optimización

Por (3) y (4) de [tercera](tercera.md) se tiene además $s\le4/3$ y $x^2+\max(b^2,c^2)\le1$. Suponer $b\ge c$. Si $s=0$ basta $x\le1$. Si $c<s/6$, entonces $b>5s/6$ y Cauchy en dos componentes da $s+x\le \sqrt{61}/5<4/\sqrt5$.

En el caso restante $s/6\le c\le s/2$, se tiene
$$
 2bc-a^2\ge 2sc-3c^2\ge s^2/4
$$
por concavidad y los dos valores extremos. Por tanto
$$
 x\le\min(\sqrt{1-s^2/4},\ 1/s-s/4).
$$
Para $s\le2/\sqrt5$ la primera cota basta, porque $s+\sqrt{1-s^2/4}$ crece en ese intervalo. Para $2/\sqrt5\le s\le4/3$ la segunda da $s+x\le3s/4+1/s$. Esta función es convexa y sus valores extremos son $4/\sqrt5$ y $7/4$. Se obtiene (1).

## Variante de la cuenta si X tiene parejas

Sin borrar ninguna pareja escribamos $z=\lim |X\cap(-X)|/p$, pasando a una subsucesión. El tamaño de X sigue siendo $O(p)$ porque cada diferencia no nula tiene multiplicidad a lo sumo dos. Las familias $Y_1$ e $Y_2$ son inyectivas internamente también en este caso, pues la reflexión de una pareja de diferencia de tipos $0,1$ tiene tipos $-1,0$ y viceversa. Tampoco pueden tocar $Y_3$, cuyo tipo es $1,-1$ y que la reflexión conserva. La intersección $Y_1\cap Y_2$ es exactamente
$$
 (X\cap(-X))-(B\cap C).
$$
En efecto, si $u-b_0=-v-c_0$ con $u,v\in X$, $b_0\in B,c_0\in C$, la repetición de diferencias exige $u=-v$ y $b_0=c_0$. Esos parámetros bastan. La inyectividad permite aplicar (2) de la nota previa a la intersección y sustraer su peso, de donde
$$
 sx-az+2bc-a^2\le1.
$$
En clase cero se tiene asimismo
$$
 x^2-z^2/2+b^2+c^2-a^2\le1.
$$
Aquí las diferencias internas no nulas de B y C se solapan sólo en las de $B\cap C$ por la propiedad de Sidon de D. Las de X no pueden solaparse con ellas y las repeticiones internas sólo ocurren entre elementos emparejados. Contar a la mitad los pares de estos últimos da una cota inferior válida para el número de diferencias distintas de X.

La variante no demuestra una cota estricta si la tercera clase es simétrica. Por ejemplo, en las restricciones límite $b=c=a=3/5$ y $x=z=9/10$ satisfacen ambas desigualdades y $2b+c,b+2c\le2$, pero $s+x=2.1$. Son proporciones de prueba para el sistema numérico y no una construcción.
