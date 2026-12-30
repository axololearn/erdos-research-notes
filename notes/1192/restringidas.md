# Coste óptimo para blancos con restricciones

29 de diciembre de 2026 UTC. Refuerzo de [reparación](reparacion.md). La ampliación del rango de h y la cota inferior proceden de la [primera revisión](../review-1192-reparacion.md). El [teorema 1 de Hong, 25 de diciembre](https://hexagonmath.org/pdf/2612.07915v1) ya cubre las sumas **sin restricciones** para todo m de esta nota, incluidas la cota inferior y la de energía. Presentamos la variante que permite peticiones con restricciones y sin tabla de suma común. La cota inferior de §4 se reproduce como antecedente. [Contraste y límites de prioridad](frontera.md).

Se conserva la notación $N=n^r=|G|$, $L=\log n$ y $E=E_r$.

## 1. Resultado

Fijar $r\ge2$ entero y $0<\delta\le1$. Para $1\le m\le nL$ sea
$$
 W=\frac mL\left(1+\log\frac{nL}m\right).
$$
Para cada uno de m blancos prescritos en G, de las $N^{r-1}$ representaciones ordenadas como suma de r elementos de G se permiten al menos $\delta N^{r-1}$, a elección arbitraria e independiente para cada blanco. Existe $A\subseteq G$ con una representación permitida en $A^r$ de cada blanco y
$$
              |A|\ll_{r,\delta}W,\qquad E(A)\ll_{r,\delta} W^r.
 \tag{1}
$$
Es válido para todo grupo abeliano finito de orden N suficientemente grande en función de $r,\delta$. Ambos órdenes son óptimos en el peor caso incluso si se permiten todas las representaciones.

Se demuestra algo más general. Cada petición es una familia $\mathcal F_t\subseteq G^r$ de al menos $\delta N^{r-1}$ tuplas, tal que fijar cualesquiera $r-1$ coordenadas deja como máximo una elección para la otra. Basta que $A^r$ contenga alguna tupla de cada familia. No se supone relación entre familias. Los sumandos de una suma prescrita cumplen la condición de unicidad. Se sigue midiendo la energía aditiva usual en G.

## 2. Peticiones escasas

Usamos el paso directo de [reparación §2](reparacion.md) tomando una tupla uniforme en cada familia, independientemente entre familias. La ley de una coordenada cualquiera tiene masa puntual a lo sumo $1/(\delta N)$ porque cada valor permite a lo sumo $N^{r-2}$ posibilidades. En cada columna, las variables son independientes pero pueden tener leyes distintas. El argumento del momento centrado de (2) en la nota anterior sigue siendo válido. Para la media de las leyes $\eta$ se tiene
$$
 E(\eta)\le\frac1N\sum_\chi|\widehat\eta(\chi)|^2
 =\sum_x\eta(x)^2\le 1/(\delta N).
$$
Esto da una realización con energía de la unión $O_{r,\delta}(m^r+m^{2r}/N)$ y tamaño a lo sumo $rm$.

Tomamos el mismo h que en la nota anterior, dado por $2^{-h}nL<m\le 2^{1-h}nL$. Para $h>L/(400r)$ basta este paso directo, pues $m\le nL2^{1-L/(400r)}=o(n)$ y $1+\log(nL/m)\gg_r L$.

## 3. Reducción a la mitad en el resto del rango

Para $1\le h\le L/(400r)$ tomamos $d=\lfloor n2^{-h}\rfloor$, $k=\lfloor L/(200rh)\rfloor$ y $u=\lfloor d/k\rfloor$. Se tiene $k\ge2$, $k\gg_r L/h$, $d\ge n^{9/10}$ y $u\gg n^{9/10}/L$ para n grande. Escribimos $a=d^{r-2}$. Como antes tomamos $r-2$ listas independientes de d muestras uniformes, y denotamos por $p_i\in G^{r-2}$ las tuplas por índices $i\in[d]^{r-2}$. Si $r=2$ se usa una sola tupla vacía.

Para cada petición t definimos
$$
 w_t(x)=\frac1a\sum_i\sum_{c\in G} 1_{\mathcal F_t}(p_i,c,x).
$$
El valor está en $[0,1]$ por unicidad de c. El promedio de $w_t$ sobre G tiene esperanza al menos $\delta$, y cambiar una entrada de las listas iniciales lo altera a lo sumo $1/d$. Con probabilidad $1-o(1)$ todos los promedios son al menos $\delta/2$ por McDiarmid y unión. Para $r=2$ esto es determinista.

### Intersecciones de densidad uniforme

Condicionamos en las listas iniciales. Ponemos $b=ma$, entero con $b/N\le L/n$. Construimos una relación entre c y x incluyendo todas las parejas para las que alguna $(p_i,c,x)$ está en alguna familia. Cada x tiene a lo sumo b vecinos c, y cada c a lo sumo b vecinos x, por las dos unicidades. Podemos completar la relación hasta que cada x tenga exactamente b vecinos y cada c tenga a lo sumo $2b$. Al llenar un x incompleto se han usado a lo sumo $Nb$ incidencias, luego a lo sumo $N/2$ valores c están saturados. Hay un valor c no saturado y todavía no vecino, pues $b<N/2$. Las parejas artificiales sólo se usan para generar centros.

Sorteamos $ku$ entradas uniformes independientes $c_{j,l}$ en k grupos de u. Sean $H_j$ los x adyacentes a alguna de las entradas del grupo j, $H=\bigcap_j H_j$ y $H_{-j}=\bigcap_{i\ne j}H_i$. Para cada x,
$$
 \Pr(x\in H_j)=\rho=1-(1-b/N)^u,\qquad
 \tfrac14\min(1,bu/N)\le\rho\le bu/N,\qquad
 \rho^k\ge n^{-1/20}.
$$
La última estimación sigue como en [reparación (4)](reparacion.md) de $bu/N\ge2^{-rh-r}$. Cambiar una entrada altera cualquier intersección en a lo sumo $4b$ puntos. Aplicar McDiarmid a los coeficientes de Fourier normalizados de $1_H$ y a los promedios de $w_t1_{H_{-j}}$. La probabilidad de una desviación mayor que $n^{-1/3}$ por parte real o imaginaria es a lo sumo $2\exp(-n^{1/3}/(8L^2))$. Por unión con probabilidad $1-o(1)$,
$$
 |H|/N=\rho^k+O(n^{-1/3}),\qquad
 E(\mu)\le2/N,\qquad
 N^{-1}\sum_{x\in H_{-j}}w_t(x)\ge\delta\rho^{k-1}/3
$$
para todos t,j, donde $\mu$ es la uniforme en H. Se usa el mismo paso de Parseval de [reparación (5)](reparacion.md) y que cada $x\in G$ pertenece a $H_{-j}$ con probabilidad $\rho^{k-1}$.

### Centros válidos

Condicionando sólo en las listas iniciales y los grupos distintos de j, la cantidad
$$
 \frac1{ua}\sum_{l,i}\sum_{x\in H_{-j}}1_{\mathcal F_t}(p_i,c_{j,l},x)
$$
es la media de u variables independientes en $[0,1]$, por unicidad de x. Su esperanza es exactamente $N^{-1}\sum_{x\in H_{-j}}w_t(x)$. Por Hoeffding el error excede $n^{-1/3}$ con probabilidad a lo sumo $2\exp(-2un^{-2/3})$. Descondicionamos y tomamos unión. Con probabilidad $1-o(1)$ cada petición tiene al menos $\delta kua\rho^{k-1}/4$ índices $(i,j,l)$ que sirven. Sus centros x pertenecen automáticamente también a $H_j$, por definición de la relación.

Controlamos las repeticiones en el experimento **sin condicionar**. Para una petición t consideramos los $K=kua$ índices y su respuesta x, dejando sin respuesta los que carecen de tupla. Sea $Z_t$ el número de respuestas con multiplicidad menos el número de valores distintos. Dos índices distintos tienen probabilidad a lo sumo $1/N$ de dar ambos respuesta y que ésta coincida. En efecto, se fija todo salvo una entrada aleatoria que intervenga sólo en uno de los dos índices. Para igualar la respuesta del otro hay a lo sumo un valor posible por unicidad en la coordenada que cambia. Así $\mathbb E Z_t\le K^2/N\le K/n$ por recuento de parejas. Cambiar una respuesta o eliminarla altera $Z_t$ a lo sumo en uno. Para $Z_t/K$ se suman cuadrados de costes a lo sumo $(r-2)/d+1/(ku)$ por las posiciones de las listas y de los grupos. Por McDiarmid y unión sobre t, con probabilidad $1-o(1)$ todo $Z_t\le K n^{-1/4}$. Las respuestas no dependen del relleno artificial de la relación.

Quedan al menos $\delta K\rho^{k-1}/5$ centros distintos para cada petición. La probabilidad de que un centro de ley $\mu$ sirva es al menos
$$
             \frac{\delta K}{10N\rho}\ \ge\ \frac{\delta k}{10m}.
$$
Se aplica la elección simultánea de [reparación §3](reparacion.md) con $D=\lceil60m/(\delta k)\rceil$ centros. Las listas y los centros tienen en conjunto tamaño $O_{r,\delta}(nh2^{-h})$ y energía elevada a $1/(2r)$ de orden $O_{r,\delta}(\sqrt{nh2^{-h}})$. Quedan como máximo $m/2$ peticiones.

El argumento geométrico de [reparación §4](reparacion.md) da (1). El coste del paso final directo se absorbe porque W es creciente hasta $nL$ y en ese paso el número de peticiones restantes es $O_r(W)$ incluso calculando W con el tamaño restante.

## 4. Cota inferior sin restricciones

Usamos la [sugerencia de la revisión](../review-1192-reparacion.md). Tomar $s=\log(nL/m)$, $c=1/8$ y $D=\lfloor cW\rfloor$. Si $D=0$ hace falta al menos un elemento. En otro caso hay a lo sumo $(N+1)^D$ conjuntos A con $|A|\le D$ por codificación con relleno. Para cada A la fracción de m-subconjuntos contenidos en $rA$ es a lo sumo $(D/n)^{rm}$ por muestreo sin reemplazo y $|rA|\le D^r$. Como $\log(1+s)\le(s+1)/2$,
$$
 \log(n/D)\ge s-\log(1+s)-\log c\ge(1+s)/2,\qquad
 D\log(N+1)\le2rcm(1+s).
$$
La unión de las fracciones no alcanza uno. Algunos blancos exigen $|A|>cW$ y $E(A)\ge |A|^r>(cW)^r$.

## 5. Sumandos distintos

Para $r\ge3$, fijada la suma, cualquier par de posiciones sigue siendo uniforme en $G^2$. La fracción de tuplas con repetición es a lo sumo $\binom r2/N$. Para $r=2$ la repetición exige $2x=t$. Salvo en grupos de exponente dos para $t=0$, esta ecuación tiene a lo sumo $N/2$ soluciones. Se puede aplicar (1) exigiendo sumandos distintos, con la excepción indicada. En los enteros la transferencia de [reparación §5](reparacion.md) admite representantes distintos en cada suma porque los módulos cíclicos son grandes y los desplazamientos no cambian residuos. Esta condición de cobertura no altera que la energía cuente todas las representaciones, con repeticiones incluidas.

## 6. Comparación de hipótesis

El [teorema 6.1 de Okechukwu](https://hexagonmath.org/2612.06158) ya permite restricciones y solapamientos y da una constante óptima para tamaño en un intervalo de m, además de versión ponderada y algorítmica. La diferencia aquí es obtener a la vez la cota de energía en todo el intervalo de §1. Se puede aplicar directamente su lema 6.3 si para cada petición existe una distribución de tuplas admisibles tal que la probabilidad de que dos muestras independientes coincidan tras borrar cualquiera de las coordenadas fijada de antemano sea $\le C/N^{r-1}$, con C fijo. En efecto, tomando una familia maximal con unicidad de completación en cada coordenada, las r líneas por tupla seleccionada cubren el soporte de la distribución. La suma de cuadrados de las masas de todas las líneas en todas las direcciones es a lo sumo $rC/N^{r-1}$. Por Cauchy, si se seleccionaron b tuplas, $1\le rb\cdot rC/N^{r-1}$. Se aplica §1 con $\delta=1/(r^2 C)$. La extracción se atribuye enteramente a ese lema.
