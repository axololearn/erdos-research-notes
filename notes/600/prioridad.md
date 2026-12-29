# Una prioridad de eliminación mejora la cota del primer cociente

29 de diciembre de 2026 UTC. Complemento de [cociente](cociente.md) para [Erdős 600](https://erdosproblemaday.com/problem/600). Usamos sus definiciones, la proyección de la sección 1 y la operación de la sección 2, cambiando la regla de elección. La prueba anterior sigue siendo independiente de este refuerzo.

**Teorema.** Si $n\ge3000$,
$$
                      F_3(n)\le\frac{27}{14}F_2(n).
$$
Por tanto también $e(n,3)/e(n,2)\le 27/14$. Sigue pendiente la convergencia a uno.

## Un obstáculo en el grafo auxiliar

Tomar una componente auxiliar inicial H distinta del $K_4$ y escribir $m_H=3|V(H)|-e(H)$, el número de aristas originales de su pieza. Como en la [sección 1](cociente.md#1-componentes-de-triángulos), H no contiene triángulos. Además dos vértices no adyacentes de H tienen a lo sumo dos vecinos comunes. En efecto, los triángulos A,C de G que representan se cortan a lo sumo en un vértice. Cada vecino común debe compartir una arista con A y otra con C. Esas dos aristas de un mismo triángulo comparten un vértice, necesariamente el único de $A\cap C$. Sólo hay dos aristas así en A y cada una permite a lo sumo un triángulo adicional.

Continuamos llamando **original** a una arista de H y **añadida** a una creada al eliminar. Un activo conserva todos sus vecinos originales y nunca recibió una añadida. Por tanto cada arista añadida une dos vecinos originales del activo retirado que la originó. En consecuencia un $K_4$ terminal consume al menos **tres** aristas añadidas. De tener sólo dos, las cuatro originales formarían un ciclo de cuatro por la ausencia inicial de triángulos. Los extremos de una diagonal tendrían como vecinos comunes en H los otros dos vértices del ciclo y el activo ya retirado que originó esa diagonal. Esto contradice la cota de dos.

## Regla y cuenta en cada paso

Se procesa cada componente actual por separado y en un paso se selecciona v, se retira con todos sus vecinos, se conectan por parejas los dos vecinos supervivientes de cada vecino activo retirado cuando corresponde y se desactivan quienes perdieron vecinos. La validez de esta operación para la selección no usaba el grado mínimo. Como antes, $\delta$ será ahora el grado **del elegido** en ese momento, h el número de aristas entre sus vecinos, A el número de aristas nuevas distintas efectivamente añadidas en el paso y
$$
      S_v=3-3\delta+\sum_{w\in N(v)}d(w)-h-A.
$$
Sean R el número de aristas añadidas en pasos anteriores y retiradas en éste, y C el número de componentes $K_3$ que aparecen **como componentes enteras** al dar este paso en la componente que se procesa. Las demás componentes anteriores no se cuentan.

Los $K_3$ y $K_4$ enteros se procesan como terminales. En las componentes restantes elegiremos v para que $S_v\ge1$ y
$$
                            A+C\le2S_v,                         \tag{1}
$$
salvo posiblemente en el primer paso de H, donde cabe $S_v=0$, $A=3$ y $C=0$. Además, cuando se elige en una componente cúbica en un paso positivo se tendrá $R\ge1$ si la componente es posterior al primer paso.

### Cuando la componente contiene un triángulo

Si hay un triángulo con un vértice de grado dos, escoger ese vértice. Sus dos vecinos son adyacentes y por tanto $A=0$. El ahorro es la suma de los dos grados vecinos menos cuatro, positiva salvo en el caso terminal. También es el número de aristas que salen de ese triángulo. Cada nueva componente entera de tamaño tres necesita al menos una de ellas, luego $C\le S_v$.

En otro caso todos los vértices que participan en triángulos tienen grado tres. Escoger un triángulo de vértices v,b,c. Sea x el otro vecino de v. Si x tiene grado uno, seleccionar x en vez de v. El paso no añade arista porque b y c ya están unidos, el ahorro es tres y hay a lo sumo dos aristas salientes del conjunto retirado. Esto da (1).

Si x tiene grado al menos dos seleccionar v. Si x es vecino de b o de c, lo es sólo de uno de ellos, pues se excluyó el $K_4$ entero. Entonces x tiene grado tres, $h=2$, $A=0$, $S_v=1$ y sólo salen dos aristas del conjunto retirado. Ningún triángulo anterior puede quedar como componente entera porque sus tres vértices tendrían que bajar de grado tres a dos. Luego $C=0$.

Si x no es vecino de b ni de c, $h=1$, $A\le1$ y $S_v=d(x)-1-A\ge1$, pues $A=1$ exige $d(x)=3$. Cuando $A=0$ salen a lo sumo cuatro aristas del conjunto retirado, así que $C\le1$ por los tres descensos de grado necesarios por triángulo. Cuando $A=1$ sólo se pierden dos unidades de grado en los supervivientes, ya que se compensan las dos aristas salientes desde x. No puede quedar una componente triangular que ya fuera un triángulo antes del paso. Toda nueva debe usar la única arista añadida y $C\le1$ de nuevo. Esto prueba (1). En cualquiera de los casos, si se parte de una componente cúbica se retira un triángulo, que contiene necesariamente una arista añadida, lo que prueba $R\ge1$.

### Cuando la componente no contiene triángulos

Ahora siempre $C\le A$. Si el grado mínimo es cero o uno escoger un vértice de ese grado. El ahorro es al menos uno y se añade a lo sumo una arista.

Si el mínimo es dos, escoger un vértice de grado dos que tenga vecino de grado dos si tal pareja existe, y de grado dos cualquiera en otro caso. Los vecinos no están unidos y cada uno contribuye al menos dos al total de grados vecinos menos A. Por tanto $S_v\ge1$. Si $A\le1$ basta con $C\le A$. Si $A=2$ ambos vecinos son activos de grado tres. Por la prioridad no había pareja adyacente de grado dos en la componente. Cada arista saliente del conjunto retirado queda compensada por una incidencia de arista añadida, así que los supervivientes mantienen sus grados. Una componente triangular requeriría tres vértices antes de grado dos con al menos una arista anterior entre ellos, imposible. Luego $C=0$.

En una componente cúbica escoger un extremo de una arista añadida si existe, y cualquier vértice en otro caso. Si la componente es posterior al primer paso de H, contiene alguna arista añadida. En efecto, por conexión de H ha perdido algún vecino exterior en un paso anterior. Para sostener el grado tres ese extremo debe ser incidente a una arista añadida. El v elegido tiene entonces un vecino inactivo y retira esa arista, con lo que $R\ge1$ y $A\le2$.

En cualquier caso cúbico sin triángulos $S_v=3-A$. Si $A\le1$ basta $C\le A$. Si $A\ge2$, el déficit total de los grados de los supervivientes respecto de tres es $6-2A\le2$, insuficiente para una componente triangular. Así $C=0$. Sólo $A=3$ puede dar ahorro cero y ello sólo cabe en el primer paso de H.

## Ahorro acumulado

Sean s el número de pasos, S el ahorro total, u el número de pasos positivos y z el número de pasos de ahorro cero no terminales. Sean $c_3,c_4$ las cantidades de terminales y $c=c_3+c_4$. Denotar por $R_*$ la suma de R sólo en los pasos no terminales. Se tiene
$$
 s=u+z+c,\qquad 6s=m_H+S,\qquad u\le S,\qquad z\le1 .
$$
Cada $K_3$ terminal consume una o más aristas añadidas y cada $K_4$ al menos tres. Cada $K_3$ terminal se ha contado una vez en C, pues no había triángulos iniciales, y una componente entera queda separada del resto para siempre. Sumando (1) y admitiendo el paso inicial de coste excepcional se obtiene
$$
       2c+c_4+R_* =2c_3+3c_4+R_*\le \sum_v (A+C)\le2S+3z.          \tag{2}
$$
Por ello $s\le2S$ si $z=0$.

Si $z=1$, H es cúbico. En el caso $S=0$ sólo puede quedar un $K_4$ tras el primer paso porque el grafo restante es cúbico y hay tres aristas añadidas. Como se excluyó el $K_4$ inicial, queda exactamente uno, con lo que $|V(H)|=8$ y la pieza original es el octaedro, por la [sección 3 de la prueba anterior](cociente.md#3-margen-fuera-de-dos-excepciones).

Sea entonces $S>0$. Como $3|V(H)|/2=m_H$ es múltiplo de tres, S es múltiplo de tres y al menos tres. El déficit total de grados respecto de tres, cero al principio y al final, cambia en un paso en $2S_v+3\delta-9$. En particular $3c_3\le 2S$. Si se tuviera $s>2S$, se necesitaría $c\ge S$ y por tanto $c_4\ge S/3$. Por (2) necesariamente $c=S$, $u=S$ y todos los pasos positivos dan ahorro uno. En este caso el único modo de aumentar el déficit es un paso positivo de grado elegido tres, que aporta dos unidades.

Para precisar el coste de los pasos de grado tres basta observar que en la regla anterior se elige dicho grado sólo en una componente cúbica o cuando se procesa un triángulo. En ambos casos un paso positivo de grado tres retira una arista añadida, aunque en el segundo caso la componente tenga algún otro vértice de menor grado. Si hay b pasos positivos de grado elegido tres se tiene entonces
$$
                R_*\ge b,\qquad 2b\ge3c_3.
$$
Pero (2) da $3\ge c_4+R_*\ge c+c_3/2\ge S\ge3$. Sólo cabría $S=c=3$, $c_3=0$ y $R_*=0$. Esto es imposible porque el primer paso deja sólo componentes cúbicas y la primera de ellas que no sea terminal requiere un paso positivo de grado tres. Hay al menos una pues $S>0$.

En resumen, salvo en las piezas $K_4$ y octaedro, $s\le2S$. Por telescopaje $m_H\le11s/2$ y la extracción retiene al menos $6m_H/11$ aristas.

## Nuevo cociente

Usar la [composición global](cociente.md#4-una-composición-que-mantiene-el-orden-total) con $k=\lceil 2n/125\rceil$ vértices de multiplicidad cero y otros tantos de multiplicidad dos. Para $n\ge3000$ se cumple $2/125\le p=k/n\le49/3000$. Las piezas ordinarias conservan en esperanza la fracción al menos
$$
             (6/11)(1-3p)\ge (6/11)(951/1000)>14/27 .
$$
Para las excepcionales sigue valiendo la cota $1/2+(3/2)p-20p^2$, creciente en este intervalo y con valor $0.51888>14/27$ en el extremo inferior. Sumando y pasando a los máximos se obtiene el enunciado. $\square$
