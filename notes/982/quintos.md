# Una cota uniforme por la proporción de vértices concíclicos

29 de diciembre de 2026 UTC. [Pregunta 982 y comparación](frontera.md). Se da una condición para todos los tamaños desde 22. El trabajo de [Ecam70 para un 22-gono](https://github.com/Ecam70/erdos-982-notes/blob/main/pinned22.tex) aporta las primeras desigualdades y el subgrupo de rotaciones. Aquí acotamos las coincidencias en mallas grandes mediante un automorfismo ciclotómico y polinomios de Chebyshev. Para las mallas pequeñas usamos convexidad en dos arcos críticos y un cálculo con intervalos.

**Teorema.** En un polígono estrictamente convexo de $n\ge22$ vértices hay un vértice desde el que se ven al menos $\lfloor n/2\rfloor$ distancias positivas distintas si existe una circunferencia que deja fuera de ella a lo sumo
$$
                    \left\lfloor\frac{n+3}{5}\right\rfloor
$$
vértices. Fuera de la circunferencia incluye a los puntos del disco abierto. Para 22 y 23 vale también la cota de seis excepciones por [el cálculo de dieciséis](dieciseis.md).

## 1. La malla y las coincidencias

Se puede borrar un punto excepcional para pasar de impar a par, conservando la condición. Si todos son concíclicos la afirmación es inmediata. Los órdenes 22 y 23 se han tratado aparte. Suponer a partir de ahora que $n\ge24$ es par y que todas las filas tienen como máximo $n/2-1$ distancias. Sea A el conjunto de los a puntos de la circunferencia elegida y $s=n-a\ge1$. Se tiene $a>4(s-1)$ y $a\ge19$. Por una traslación y cambio de escala el círculo es unitario de centro O.

El centro es interior al polígono de A. Si hubiese un semicírculo cerrado que contuviera A, desde uno de sus puntos extremos en dicho arco se verían $a-1\ge n/2$ longitudes, por crecimiento estricto de la cuerda. Así todos los vértices tienen direcciones diferentes vistas desde O. Medimos ángulos en vueltas. Desde cada vértice excepcional se ve un par de puntos de A equidistantes, pues $a>n/2-1$. Su dirección es por tanto una mitad de una suma de dos argumentos de A, módulo media vuelta.

Para $x\in A$ escribimos $d_x=d_A(x)$. Es al menos $\lfloor a/2\rfloor$. Entre $a-1$ blancos hay $2d_x-(a-1)\le s-1$ distancias sin pareja, pues cada longitud ocurre como mucho dos veces. La reflexión $u\mapsto 2x-u$ en notación angular conserva x y empareja los blancos repetidos. Pierde a lo sumo esos $s-1$ blancos. Definir
$$
 D=\{2(x-y):x,y\in A\},\qquad r(h)=|A\cap(A+h)|,\qquad L=a-2(s-1).
$$
Al componer dos reflexiones se obtiene $r(d)\ge L>a/2$ para todo $d\in D$. En particular $A,A+d,A+e$ tienen un punto común para $d,e\in D$, así que $2(d-e)\in D$.

Reproducimos para cualquier tamaño el paso de Ecam70 al grupo. El conjunto D es finito y estable por duplicación. Cada elemento tiene dos dobles iterados iguales, luego es racional. El grupo $G=\langle D\rangle$ es cíclico finito, de orden M. La imagen estable K de $2^jD$ es cerrada bajo $2(x-y)$ y el doblado es biyectivo en K, así que K es un subgrupo. Es igual a $2^jG$ para j grande y tiene orden impar. Si M es impar entonces $D=G$. En caso contrario tomar $d_0\in D$ que genere $G/K$ al pasar al cociente. Existe porque éste es cíclico de orden potencia de dos. Se tiene $2G\subset D$ pues $2h d_0+K\subseteq D$ por inducción en h natural. Para $h=2i+b>0$ con $b\in\{0,1\}$, aplicar la operación a $2i d_0+z$ y $-b d_0$ mientras z recorre K.

Tras girar un punto de A al argumento cero, todos los puntos de A están en la malla de $g=2M$ posiciones y todos los excepcionales tienen dirección en la malla de $2g$. Cuando M es impar, sumar $r(d)$ en G da $a+(M-1)L\le a^2$. Si M es par, sean $a_i$ las cuatro ocupaciones de A por residuo módulo cuatro en la malla de g posiciones. Las traslaciones de $2G$ son las de paso múltiplo de cuatro. Poniendo $e=a_0+a_2$ y $o=a_1+a_3$,
$$
 S=\sum_{h\in2G}r(h)=\sum_{i=0}^3a_i^2\ \ge a+(M/2-1)L.
$$
El paso $d_0$ es dos módulo cuatro. Por tanto $L\le r(d_0)\le2\min(a_0,a_2)+2\min(a_1,a_3)$, de donde
$$
                 2S\le e^2+o^2+(a-L)^2\le a^2+(a-L)^2.               \tag{1}
$$
En ambos casos $g<5a$ por $L>a/2$. En el caso par se usa $M L\le a^2+(a-L)^2-2(a-L)$.

H cuenta incidencias $(p,X)$ de punto de A y vértice excepcional tales que la distancia $|pX|$ ya aparece entre las cuerdas desde p. Por [la suma de clases nuevas](dieciseis.md#4-puntos-sobre-la-circunferencia-y-fuera-de-ella), si $J=\sum_{x\in A}(n/2-1-d_x)$ se tiene
$$
 H\ge as-J-\min\{s(s-1),\lfloor (s(s-1)+J)/2\rfloor\}.              \tag{2}
$$
En particular $J\le a(s-1)/2$ y $H/s\ge a/2+a/(2s)-(s-1)>a/4$.

## 2. Mallas grandes

Sea p el menor primo que no divide g. Es impar. **Todo vértice excepcional aporta a H a lo sumo $2p$.** En efecto, sea $\rho>0$, $\rho\ne1$ el radio de ese punto. Para cada coincidencia existen dos cosenos u y v de ángulos múltiplos de $\pi/g$ con
$$
                   v=\rho u+c,\qquad c=(1-\rho^2)/2.
$$
Aquí u procede de la dirección del centro de la fila respecto de la del punto y v del paso de la cuerda. Cada u da como mucho dos centros. Si hay dos valores distintos de u, tomando diferencias se deduce que $\rho$ y c pertenecen a $\mathbb Q(\zeta_{2g})$. Sea $\sigma$ el automorfismo que eleva la raíz primitiva a p. En estos cosenos actúa por el polinomio de Chebyshev $T_p$ porque $T_p(\cos t)=\cos(pt)$. Todo valor u es raíz de
$$
 T_p(\rho U+c)-\sigma(\rho)T_p(U)-\sigma(c).
$$
El coeficiente de grado $p-1$ es $2^{p-1}p\rho^{p-1}c\ne0$, pues $T_p$ es impar de coeficiente principal $2^{p-1}$. Hay a lo sumo p raíces. La cota es inmediata si no había dos u distintos.

Para $a\ge88$ se tiene $2p\le a/4$. Esto es directo si $p\le11$. Si $p\ge13$, el producto de los primos anteriores a p es mayor que $40p$. Para 13 es 2310 y el paso al primo siguiente usa el postulado de Bertrand, pues el producto se multiplica por p y el primo siguiente es menor que $2p$. Dicho producto divide g, que es menor que $5a$. Resulta la desigualdad, incompatible con $H/s>a/4$.

## 3. Mallas pequeñas

Para $a<88$ basta estudiar $16\le g\le438$ par. [grid.py](../../experiments/982/grid.py) reutiliza los [intervalos certificados](dieciseis.md#4-puntos-sobre-la-circunferencia-y-fuera-de-ella), ahora permitiendo todas las cuerdas de la malla. Con la posición del punto excepcional como origen en la malla doble, los centros tienen índices todos de una misma paridad. Para cada paridad se consideran las separaciones $0\le h\le g$ de esa paridad y todos los pasos pares de cuerda $2\le k\le g$. Cada h cuenta como dos posiciones salvo los extremos que cuentan una. Si $6k=2g$ y $h\ne k$, la cuadrática de radios tiene raíz cero que podemos eliminar, quedando el doble del coseno del ángulo h. Si $h=k$ se elimina sólo la raíz unidad. Con ambas igualdades el intervalo residual alrededor de cero puede sobrecontar. Se unen los intervalos que se tocan y se calcula en cada componente la suma de los pesos de las separaciones distintas. Denotamos por $B(g)$ el máximo sobre todas las componentes y paridades, antes de usar convexidad.

El cálculo exige por aserciones que toda componente de más de diez posiciones tenga g múltiplo de 60, paridad cero y una de las dos formas siguientes. Se usan como unidades los sesentavos de vuelta con signos relativos a la dirección de X.

* Si $\rho>3/2$, las posiciones pertenecen a $\{0,\pm4,\pm6,\pm10,\pm12,\pm15,\pm16\}$. Cero es imposible por la dirección ya ocupada. A lo sumo dos de las cuatro posiciones $\pm4,\pm6$ pueden estar en A. En efecto están en el arco abierto donde $X\cdot y>1$, pues $\cos(\pi/5)>2/3$. Si tres puntos de A están en ese arco, ninguna forma lineal de vector normal unitario puede tener máximo estricto en el intermedio. Para superar a los dos flanqueantes, el argumento de la normal tendría que estar entre las bisectrices del intermedio con cada uno de ellos, dentro del mismo arco de longitud menor que media vuelta. En esa dirección X da valor mayor que uno. Esto contradice que el punto intermedio sea extremo.
* Si $\rho<2/3$, las posiciones pertenecen a $\{\pm2,\pm6,\pm12,\pm15,\pm20,\pm22,30\}$. Elegir una forma lineal unitaria con máximo estricto en X. Su valor en X es positivo, por la interioridad de O. En la circunferencia unitaria las direcciones con valor mayor que el de X forman un arco que contiene la dirección de X y mide más de 15 sesentavos, al ser el valor en X menor que $\cos(\pi/4)$. En ese arco no hay puntos de A. Se pierden al menos tres posiciones de la lista. En efecto, un intervalo alrededor de cero que conserva en su interior a lo sumo dos posiciones puede extenderse como máximo de $-2$ a 12, de $-6$ a 6 o de $-12$ a 2.

Así cada vértice excepcional aporta como mucho $\min(10,B(g))$ incidencias.

## 4. Recuento y excepción

Para a par usamos $J\le a(n/2-1-\lfloor a/2\rfloor)$. Para a impar, la igualdad $d_x=\lfloor a/2\rfloor$ exige que la reflexión de centro angular x preserve A. Dos de tales puntos difieren, tras duplicar, en una rotación que preserva A. El orden h del grupo de rotaciones de A divide a, por las órbitas, y es impar. Los centros perfectos tienen argumentos dobles distintos porque no tienen antípoda en A. Por consiguiente hay a lo sumo h de ellos. Si A no es regular, h es a lo sumo el mayor divisor propio de a y podemos disminuir en $a-h$ la cota trivial para J. Si A es regular basta usar la malla $g=2a$ y $B(2a)$.

El bucle audit de grid.py comprueba (2) con estas elecciones para todos los enteros $18\le a<88$, $s\ge1$, $n=a+s\ge24$ par y $a>4(s-1)$. El caso impar regular siempre supera $s B(2a)$. En los restantes la única fila que no supera $10s$ es $a=22$, $s=6$, para la que (2) da al menos 58. Como $22\le g<110$, el mismo cálculo exige $g=60$ u 84 para aportar al menos 58 entre seis. Además debe ser $J\ge42$, pues $J\le41$ da al menos 61.

Cada centro de A aporta a J a lo sumo dos. Al menos veinte centros aportan dos, es decir tienen $d_x=11$. Llamarlos buenos. Cada reflexión buena pierde a lo sumo un punto, de modo que una diferencia de dos argumentos dobles buenos tiene $r\ge20$. En este caso $L=12$, $2G$ tiene $g/4$ elementos y (1) da $S\le292$. Si una paridad contiene t buenos, al proyectarlos en la malla módulo $g/2$ hay al menos $\lceil t/2\rceil$ imágenes. Duplicar sus diferencias con un mismo bueno de esa paridad da otras tantas traslaciones en $2G$, incluida la identidad.

Hay una paridad con al menos diez buenos. Para $g=84$ esto da
$$
                  S\ge22+20\cdot12+4(20-12)=294,
$$
imposible. Para $g=60$ da $S\ge22+14\cdot12+4(20-12)=222$. Si ambas paridades tienen a lo sumo catorce buenos, hay a lo sumo dieciséis puntos por paridad. Entonces $2S\le16^2+6^2+10^2=392$ por (1). Si una tiene quince o más buenos sus proyecciones llenan al menos ocho de las quince posiciones de esa paridad módulo 30. Dos subconjuntos de tamaño ocho entre quince se cortan, así que las diferencias de esas proyecciones cubren todos los pasos pares módulo 30. Tras duplicar cubren $2G$, dando $S\ge22+14\cdot20=302$. Esto concluye la contradicción.

## 5. Verificación

Para reproducir el control de las mallas desde la raíz del proyecto, ejecutar

```sh
python3 experiments/982/grid.py
```

El programa usa la biblioteca estándar. Deben mantenerse activas las aserciones. Imprime las dos cotas brutas por malla y termina con `Exceptional rows [(22, 6, 58)]`. Las verificaciones para 22 y 23 están en [la nota de los dieciséis puntos](dieciseis.md). Ver el [alcance de Lean](lean.md), que incluye una segunda prueba por el coeficiente principal para el paso de interpolación.
