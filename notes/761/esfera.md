# Casi todos los colores en las iteraciones de Mycielski

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Se fortalece [la primera cota lineal](mycielski.md). Partir de una arista y aplicar t pasos generalizados de Mycielski de alturas enteras arbitrarias $h_j\ge1$. El paso j conserva cada arista entre las copias de capa cero, pone aristas entre las copias correspondientes de capas consecutivas en ambos órdenes y agrega un ápice conectado a toda la última capa. Sea $G_t$ el resultado. Escribir $\delta_4$ para el máximo entre orientaciones del menor número de colores que impide ciclos dirigidos monocromáticos de cuatro, aun con cuerdas.

**Proposición.** Con logaritmos binarios, uniformemente en las alturas,
$$
       t-2\log t-2\log\log t-O(1)\ \le\
       \delta_4(G_t)\le\delta(G_t)\le\chi(G_t)\le t+2.                \tag{1}
$$
La última cota asigna a cada copia el color de su original y reserva un color nuevo al ápice. Para la inferior sólo se utilizarán los ápices de los t pasos y sus descendientes.

## 1. Orientar con códigos de paridad

Cada descendiente del ápice i al terminar el proceso queda determinado por i y una lista de capas $a_j\in\{0,\ldots,h_j\}$ para $i<j\le t$. Dos descendientes de ápices $i<i'$ son adyacentes si y sólo si
$$
 a_{i'}=h_{i'},\qquad
  \text{para }j>i'\text{ se tiene }(a_j,a'_j)=(0,0)
                  \text{ o }|a_j-a'_j|=1.                          \tag{2}
$$
La primera condición es la creación de la arista y las demás corresponden a conservarla en los pasos sucesivos. El código de un descendiente en su familia i es la palabra de t bits de paridades de sus capas, completando por ceros hasta i incluido.

Sea $L=\lceil20\log t\rceil$ y $k=\lceil\log(tL)\rceil$. Se trabaja con t suficientemente grande. Hay una orientación de un bipartito completo con una copia del cubo binario de dimensión t en cada lado con la propiedad siguiente. Entre cualesquiera dos subcubos de dimensión k, uno por lado, cualesquiera L palabras en uno y L en el otro contienen un ciclo dirigido de cuatro. Un subcubo deja k coordenadas libres y fija todas las demás.

Para probarlo orientar de modo independiente y uniforme. Una orientación del bipartito completo sin ciclo dirigido de cuatro es acíclica, pues un ciclo dirigido mínimo de longitud mayor tendría una cuerda que lo acorta. Así se tienen a lo sumo $(2L)!$ posibilidades para esas aristas, por órdenes lineales. Para cada par de subcubos el suceso malo de encontrar dos selecciones de L sin tal ciclo tiene probabilidad a lo sumo
$$
 \binom{2^k}L^2 (2L)!\,2^{-L^2}\le 2^{2(k+1)L-L^2}.
$$
Depende sólo de las $2^{2k}$ aristas entre esos dos subcubos. Una arista pertenece a $\binom tk^2$ pares de subcubos. Así el grado de dependencia más uno es a lo sumo $2^{2k}\binom tk^2$. El logaritmo del producto de esta cota por la probabilidad y por $\mathrm e$ es a lo sumo
$$
 \log\mathrm e+2k+2k\log t+2(k+1)L-L^2
         =(-358+o(1))(\log t)^2<0.
$$
El lema local simétrico de Lovász da la orientación. Aplicarla a los códigos para cada par de ápices, poniendo el menor a la izquierda. Los códigos que coinciden entre descendientes distintos no causan problema. Sólo se usará la propiedad sobre conjuntos con códigos distintos en cada lado y con todas las aristas cruzadas presentes. Orientar las demás aristas arbitrariamente.

## 2. Dos zonas de la esfera

Usamos la esfera $\max_j|x_j|=1$ en $\mathbb R^t$ y ponemos $\rho=1/10$. Una etiqueta será un signo con un entero positivo. La regla al pasar de x a $-x$ cambiará únicamente el signo. Probaremos que puntos suficientemente próximos nunca tienen etiquetas opuestas. Una regla así necesita al menos t enteros. En efecto, tomar una triangulación antipodal de malla suficientemente pequeña. Reemplazar las etiquetas por los vectores coordenados con signo y extender linealmente por cada simplejo. No se obtiene cero, pues no hay una pareja opuesta en el simplejo. Con menos de t enteros se contradice Borsuk–Ulam. Es la forma esférica del lema de Tucker.

Llamar grande a x si hay al menos $k+1$ coordenadas $\ge4\rho$ y al menos $k+1$ coordenadas $\le-4\rho$. Para los demás puntos usaremos los enteros de 1 a $2k+1$. Poner
$$
       f(x)=\sum_{j=1}^t \operatorname{sgn}(x_j)
              (|x_j|-4\rho)_+ (1,j,\ldots,j^{2k}).
$$
Es continua e impar y no se anula en la clausura de la zona no grande. En esa clausura uno de los dos signos aparece a lo sumo k veces entre los términos no nulos. Hay al menos un término por la normalización. Al leerlos en orden de j se tienen a lo sumo $2k$ cambios de signo. Un polinomio real de grado a lo sumo $2k$ puede tener esos signos en esos índices, poniendo una raíz entre cada dos términos consecutivos que cambian de signo y ajustando el signo global. Evaluar el vector de coeficientes contra $f(x)$ da un número positivo. Etiquetar por el índice de una componente de valor absoluto máximo, desempatando por el menor índice, y por su signo. Por compacidad el máximo está acotado lejos de cero en esta clausura. La continuidad uniforme impide etiquetas opuestas en puntos no grandes suficientemente próximos.

## 3. Grupos de descendientes para los puntos grandes

Para x grande tomar el menor i con $|x_i|\ge4\rho$. El signo del punto es $\sigma=\operatorname{sgn}(x_i)$. Asignaremos a x un grupo de $2^k$ descendientes del ápice i. Para cada j definir la cantidad continua
$$
 g_j(x)=\max_{\tau\in\{-1,1\}}
          \min\{(\tau x_j)_+,\ \text{k-ésimo mayor de los }
                                      (\tau x_l)_+\ (l>j)\},
$$
completando por ceros si faltan entradas. Se cumple $g_i(x)\ge4\rho$, pues después de i quedan al menos k coordenadas de su signo con magnitud al menos $4\rho$. Cada $g_j$ es par bajo la inversión simultánea de signos.

Reservar los k últimos índices j con $-\sigma x_j\ge\rho$. Todos son posteriores a i porque después de i hay al menos $k+1$ entradas del signo contrario de magnitud al menos $4\rho$. En cada índice reservado $g_j(x)\le\rho$. Para el grupo de x dejar variar libremente la capa entre cero y uno en cada índice reservado. En los otros índices posteriores a i usar la siguiente regla.

Para la altura $h=h_j$ poner
$$
 m_j(x)=\min\{h,\ \lfloor h(g_j(x)-2\rho)_+/\rho\rfloor\}.
$$
En el estado $m=0$ la capa es cero para los dos signos del punto. En los estados $1\le m\le h$ las capas para los dos signos son m y $m-1$. Asignar la mayor al signo opuesto a $\operatorname{sgn}(x_j)$ si $h-m$ es par y al mismo signo si es impar. En particular, si $g_j(x)\ge3\rho$ el signo opuesto recibe la capa h. De un estado al siguiente se alterna el signo que recibe la capa mayor. Los dos grupos de x y $-x$ son idénticos porque se invierten simultáneamente el signo del punto y todos los signos de las coordenadas. Los códigos del grupo forman un subcubo de dimensión k, sin repeticiones.

## 4. Verificación de las aristas y cierre

Considerar dos puntos grandes x e y suficientemente próximos con signos de punto opuestos, de ápices i e $i'$. Tomar la distancia tan pequeña que todas las coordenadas cambien en menos de $\rho/2$ y que $|g_j(x)-g_j(y)|<\rho/(2h_j)$ en cada j. Es posible para todas las alturas fijadas porque son finitas. Los índices de ápice son distintos por la proximidad y el umbral $4\rho$. Suponer $i<i'$.

En $i'$ se cumple $g_{i'}(y)\ge4\rho$ y por tanto $g_{i'}(x)>3\rho$. Este índice no es reservado para x. Su signo de coordenada es el del punto y, contrario al de x. Por tanto x utiliza allí la capa $h_{i'}$.

Para $j>i'$ reservado en un punto no puede serlo en el otro, por la proximidad de las coordenadas y los signos opuestos de los puntos. En el otro punto se tiene $g_j<2\rho$, con capa cero. Así cualquier elección de la capa libre da una pareja permitida en (2).

En los índices restantes los estados difieren a lo sumo en uno. Si alguno es positivo los signos de la coordenada j coinciden en ambos puntos. Dos estados iguales dan capas consecutivas o dos ceros. Para estados consecutivos positivos m y $m+1$, con los signos de punto opuestos, se comparan las dos capas mayores o las dos menores, que difieren en uno. Entre cero y uno se compara cero con cero o uno. Esto prueba (2) para cada par de descendientes de los dos grupos.

Supongamos una coloración de la orientación con $q\le t$ colores sin ciclo dirigido monocromático de cuatro. A cada punto grande darle su signo de punto y el entero $2k+1+c$ donde c es el color más frecuente en su grupo, con colores de 1 a q y desempate por el menor. Hay al menos $2^k/q\ge L$ miembros de ese color. Por §1 y la adyacencia completa de los grupos, dos puntos próximos con signo opuesto no pueden elegir el mismo entero. Las zonas usan intervalos disjuntos de etiquetas y la regla es antipodal. Por §2 se sigue $2k+1+q\ge t$. Esta cota es automática para $q>t$. Se obtiene (1), con constantes independientes de las alturas, aunque la malla usada pueda depender de ellas.

## 5. Imágenes con fibras acotadas

Sea H un grafo simple que recibe un homomorfismo de $G_t$ con a lo sumo b preimágenes por vértice. Basta imponer la condición en los descendientes de ápices, contando todas las familias juntas. Para t grande,
$$
          \delta_4(H)\ge t-2\log b-3\log t-O(1).                    \tag{3}
$$
En particular las fibras de tamaño $2^{o(t)}$ permiten mantener el coeficiente uno. Un homomorfismo arbitrario no basta, como muestra [la comparación con un grafo completo](frontera.md).

Tomar $L=\lceil20\sqrt t\rceil$ y $k=\lceil\log(btL)\rceil$. Queremos probar la cota $t-2k-1$, de modo que podemos suponer $2k+1<t$. Se usan los grupos de §3 sin pasar a la paridad. Considerar todas las familias de descendientes de un mismo ápice en que se fijan las capas salvo en k coordenadas donde se deja variar entre cero y uno. Cada una tiene imagen de tamaño al menos $2^k/b\ge tL$. Elegir de una vez $tL$ vértices de cada imagen. Para grupos iguales hacer la misma elección.

Orientar H independientemente. Para cada par no ordenado de familias con selecciones disjuntas completamente adyacentes, pedir que toda elección de L vértices por lado contenga un ciclo dirigido de cuatro entre ellos. El suceso de fallo tiene probabilidad a lo sumo
$$
                (2tL)^{2L}2^{-L^2}.
$$
Cada vértice de H puede pertenecer a las selecciones de a lo sumo $b\binom tk$ familias. En efecto, dado el descendiente concreto y las k posiciones libres, el resto de las capas queda fijado y el ápice ya está dado. Una arista de H figura por ello en a lo sumo $b^2\binom tk^2$ sucesos. El grado de dependencia más uno está acotado por $(tL)^2 b^2\binom tk^2$. Como $b\le2^t$ y $\binom tk\le2^t$, el logaritmo binario del producto de la probabilidad por esta cota y por $\mathrm e$ es a lo sumo $-400t+4t+o(t)<0$. Se aplica el lema local.

Dos grupos correspondientes a puntos grandes cercanos de signos opuestos son completamente adyacentes por §4. Sus imágenes lo son también, y son disjuntas porque H no tiene lazos. Basta tomar el color más frecuente entre los $tL$ elegidos en cada caso y repetir el argumento de Tucker. Esto demuestra (3). Si $b\le t^C$ con C fijo, en esta misma prueba se puede tomar $L=\lceil 20(C+2)\log t\rceil$. En efecto $k\le(C+1+o(1))\log t$ y $\log\binom tk\le k\log t$. El logaritmo del producto está entonces acotado por
$$
 \big(-400(C+2)^2+40(C+2)+2(C+1)+o(1)\big)(\log t)^2<0.
$$
Se obtiene en ese caso $t-2\log b-2\log t-2\log\log t-O_C(1)$.

## 6. La diferencia logarítmica es necesaria para alturas acotadas

Tomar un prefijo de s pasos cuya cantidad de vértices sea a lo sumo $t-s$. Entonces
$$
                 \operatorname{va}(G_t)\le t-s+1.                 \tag{4}
$$
Para probarlo, distinguir los vértices finales según desciendan de un vértice de $G_s$ o de un ápice posterior a s. En el primer caso se especifican las capas de todos los pasos posteriores a s. En el segundo se especifican las de los pasos posteriores a la creación del ápice. Si alguna capa especificada es impar, dar al vértice el color de uno de esos pasos, con $t-s$ colores disponibles. Cada una de estas clases es independiente, porque para conservar una arista en el paso correspondiente dos capas impares no son compatibles. Agregar a esas clases, a lo sumo uno por clase, los descendientes de vértices de $G_s$ que tienen todas las capas cero. Cada clase sigue induciendo un bosque, pues cualquier arista toca al vértice agregado.

Dar un único color adicional a los restantes, con todas las capas pares. Asignarles como índice de nacimiento s si vienen de $G_s$ y en los demás casos el índice de su ápice. Dos vértices restantes de igual índice no son adyacentes. Para el índice s se retiraron los de capas todas cero, y en los otros índices se parte de un solo ápice. Para conservar una arista a través de dos capas pares se requiere cero en ambas. Si hay una arista entre índices distintos, el vértice de índice menor debe tener en el paso del mayor la última capa, positiva, y en todos los posteriores capa cero. Por tanto sólo puede tener un vecino de índice superior, determinado por su último paso de capa no nula y por las capas cero posteriores de ese vecino. En un ciclo un vértice de índice mínimo tendría dos vecinos de índice superior. Esto prueba (4).

Si todas las alturas son a lo sumo H, la cantidad de vértices tras s pasos es a lo sumo $3(H+1)^s-1$ por la recurrencia $N_j=(h_j+1)N_{j-1}+1$ y $N_0=2$. Tomando $s=\lfloor\log_{H+1}(t/6)\rfloor$ para t grande basta. En particular para las alturas uno,
$$
 t-2\log t-2\log\log t-O(1)\le\delta_4(G_t)\le\delta(G_t)
      \le\operatorname{va}(G_t)\le t-\log t+O(1).
$$
Como la cromaticidad ordinaria es $t+2$ por Stiebitz, la diferencia con cada uno de los tres parámetros es de orden logarítmico para alturas acotadas. La constante principal de esa diferencia no queda determinada.
