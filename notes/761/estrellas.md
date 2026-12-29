# Estrellas en Kneser cuando k crece

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Se desarrolla la estrategia de [ToskElCalcetin, pasos 1–6](https://erdosproblemaday.com/submission/w82jzb) para k fijo. Se conservan la partición superior y los estados mínimos. Cambian la propiedad aleatoria, la estructura de las clases sin estrella aproximada y los recuentos uniformes. En esta nota $\ln$ es natural.

Llamar $\delta_4$ al máximo, entre orientaciones, del menor número de colores que impide todo ciclo dirigido monocromático de longitud cuatro, aunque tenga cuerdas. Sea
$$
 m_k(n)=\max\{m\ge0:\ \binom mk+m\le n\}.
$$
**Proposición.** Para cada $\epsilon>0$, si n es suficientemente grande y
$$
      3\le k\le (1/2-\epsilon)\frac{\ln n}{\ln\ln n},
$$
entonces para $G=KG(n,k)$ se cumple
$$
 \delta_4(G)=\delta(G)=\operatorname{va}(G)=n-m_k(n).                 \tag{1}
$$
Se tiene $\delta_4\le\delta\le\operatorname{va}$ por definición. Para la cota superior elegir un conjunto M de $m_k(n)$ símbolos. Cada símbolo exterior y recibe una clase formada por algunos conjuntos que contienen y y a lo sumo una k-parte de M. Basta distribuir las k-partes de M inyectivamente entre los símbolos exteriores y asignar las demás a uno de sus símbolos exteriores. Cada clase induce un bosque.

## 1. Dos propiedades de la orientación

Escribir $\ell=\lceil200 k\ln n\rceil$ y $m_0=10^6(k^3+\ell)$. Orientar independientemente al azar con probabilidades iguales. Las dos propiedades siguientes valen simultáneamente con probabilidad tendiente a uno, de modo uniforme en el rango indicado.

**A.** Si dos familias disjuntas de vértices tienen tamaños $\ell$ y $d\ge\ell$ y cada vértice de la primera es adyacente al menos a $3d/4$ de la segunda, su unión contiene un ciclo dirigido de cuatro.

En efecto, agrupar los vértices de la primera en $\lfloor\ell/2\rfloor$ pares disjuntos. Cada par tiene al menos $d/2$ vecinos comunes en la segunda. Si no hay ciclo, en dichos vecinos falta al menos uno de los dos sentidos de camino dirigido de longitud dos entre los extremos del par. La probabilidad para ese par es a lo sumo $2(3/4)^{d/2}$. Los pares involucran aristas distintas. Para d grande, esa probabilidad es a lo sumo $\exp(-d/8)$. Por tanto para las dos familias la cota es $\exp(-\ell d/24)$. Hay a lo sumo $n^{k(\ell+d)}\le n^{2kd}$ opciones. La suma geométrica sobre todos los d tiende a cero.

**B.** Para cualquier M de m símbolos con $m\ge m_0$, cualquier símbolo y exterior y cualesquiera dos k-partes distintas e y f que no contengan y, hay al menos
$$
                     \tfrac1{16}\binom{m}{k-1}
$$
conjuntos $u=\{y\}\cup T$, $T\subset M$ de tamaño $k-1$, que dan caminos $f\to u\to e$.

Basta usar los T que no tocan $e\cup f$. Por unión se pierde a lo sumo la fracción $2k(k-1)/m\le1/2$. Los sucesos para u distintos son independientes porque e y f no contienen y. La media es al menos $\binom m{k-1}/8$ y la probabilidad de violar B es, por Chernoff, a lo sumo $\exp(-\binom m{k-1}/64)$. Hay a lo sumo $n^{m+1+2k}\le n^{2m}$ elecciones para m dado. Como $\binom m{k-1}\ge\binom m2$ y $m\ge10^6\ell$, la suma sobre m tiende a cero. Fijar una orientación que cumpla A y B.

## 2. Cota para una clase residual

Para dos conjuntos disjuntos M y W de tamaños m y w, sea $\mathcal U(M,W)$ la familia de k-partes de su unión con a lo sumo un elemento de W. Tomar $m\ge m_0$. Poner
$$
 D_j=\binom m{k-j}+w\binom m{k-j-1}\quad (j=2,3),
$$
con cero para índice negativo. A lo sumo $D_j$ miembros contienen j símbolos dados, incluso si uno pertenece a W. Se cumple $D_3\le 2kD_2/m$.

Sea X una clase sin ciclo dirigido de cuatro. Sea V una subfamilia de $X\cap\mathcal U(M,W)$ y suponer que para cada símbolo de $M\cup W$ hay al menos $\ell$ miembros de **X** que no lo contienen. Afirmamos
$$
                            |V|\le 32kD_2.                             \tag{2}
$$

Para cualquier símbolo x, la estrella de x en V contiene a lo sumo $4kD_2$ miembros. En efecto cualquier conjunto de X que no contiene x intersecta a lo sumo $kD_2$ de esos miembros. Una estrella mayor, usada como segunda familia frente a $\ell$ de tales conjuntos, contradice A.

Llamar frecuentes a los pares de símbolos contenidos en más de $J=16kD_3+4\ell$ miembros de V. Dos pares frecuentes no pueden ser disjuntos. Del primero se pueden tomar $\ell$ miembros de V que eviten los dos símbolos del segundo, pues se pierden a lo sumo $2D_3$. Cada uno de los elegidos intersecta a lo sumo $kD_3$ de los miembros que contienen al segundo. Se contradice de nuevo A. Por tanto, fijado un par frecuente, todos los frecuentes tocan uno de sus extremos. A lo sumo $8kD_2$ miembros de V contienen un par frecuente, usando la cota de las dos estrellas.

En la familia restante R todos los pares tienen grado a lo sumo J. Si para algún x menos de $\ell$ miembros de R evitan x, entonces $|R|\le4kD_2+\ell$. En otro caso el argumento de las estrellas aplicado en R con las $\ell$ excepciones de R da grado de cada símbolo a lo sumo $4kJ$. Si $|R|>32k^2J$, tomar $\ell$ miembros cualesquiera frente a los demás. La segunda familia tiene tamaño al menos $|R|/2$ y cada miembro de la primera intersecta a lo sumo $4k^2J<|R|/8$ miembros. Esto contradice A. Finalmente
$$
 32k^2J\le 1024k^4D_2/m+128 k^2\ell\le kD_2.
$$
Para la última cota, si $k=3$ usar $D_2\ge m$, y si $k\ge4$ usar $D_2\ge\binom m2$, junto con $m\ge m_0$. Estas alternativas prueban (2) y permiten que las excepciones iniciales estén fuera de V.

## 3. Extracción de centros y pago de excepciones

Sea q el mínimo número de clases sin ciclo dirigido de cuatro de la orientación fijada y $m'=n-q$. De la cota superior $m'\ge m_k(n)$. En este rango $m_k(n)\ge m_0$ para n grande. En efecto $m_0=O((\ln n)^3)$ y
$$
 \ln\binom{m_0}k\le k\ln(\mathrm e m_0/k)
 \le k(2\ln\ln n+O(1))\le(1-2\epsilon+o(1))\ln n.
$$
La segunda estimación usa $m_0/k=O(k^2+\ln n)$. Así $\binom{m_0}k+m_0\le n$.

Usamos los estados de ToskElCalcetin. Sean M y W conjuntos disjuntos de símbolos. A cada símbolo exterior a M, incluidos los de W, asignar una clase distinta $\phi(y)$. En $\mathcal U(M,W)$ exigir que cada clase asignada tenga menos de $\ell$ miembros sin su centro y, para $y\notin W$, a lo sumo uno sin su centro. Llamar a los miembros sin su centro excepciones de la clase en ese estado. Se puede empezar con todos los símbolos en M. Escoger primero m mínimo y después $|W|$ mínimo. Hay $b=q-(n-m)=m-m'$ clases sin asignar, de modo que $m\ge m'\ge m_0$.

Cada y de W tiene al menos dos excepciones, pues de lo contrario se lo sacaría de W y la familia permitida sólo se reduciría. Para cada clase sin asignar y cada x de M hay al menos $\ell$ miembros de la clase en $\mathcal U(M,W)$ sin x. En caso contrario se mueve x de M a W asignándole dicha clase, y la familia permitida vuelve a reducirse.

Para cada clase sin asignar con menos de $\ell$ excepciones respecto de algún y de W en esa misma familia, elegir un tal y. Llamar $W_0$ al conjunto de símbolos elegidos y $W_1=W\setminus W_0$, $w_1=|W_1|$. Se tiene $|W|\le b+w_1$. Para cada $y\in W_1$ elegir dos excepciones e y f de su clase asignada. No pueden existir en esa clase a la vez caminos $f\to u\to e$ y $e\to v\to f$, pues los intermedios serían distintos y formarían un ciclo dirigido de cuatro. Elegir el orden de e y f para el cual falta el primer camino dentro de la clase. Por B hay al menos $\binom m{k-1}/16$ conjuntos u con ese camino de la forma indicada en B. Ninguno pertenece a $\phi(y)$. Tomar todos ellos como $B_y$.

Contar sólo las k-partes de M y los miembros de cada $B_y$. Son familias disjuntas, todas contenidas en $\mathcal U(M,W_1)$. Este cambio de W a $W_1$ se usa para la cota de pares de §2. Las excepciones certificadas antes pueden seguir en el universo anterior.

* Las $n-m-|W|$ clases con centro fuera de $M\cup W$ cubren a lo sumo un conjunto contado por clase.
* Las $|W|$ clases con centro y en W cubren menos de $\ell$ por clase. Ningún conjunto contado con y puede pertenecer a esa clase por la definición de $B_y$, y si $y\in W_0$ no hay conjunto contado con y.
* Las clases sin asignar que dieron una elección en $W_0$ cubren menos de $\ell$ por clase. Cada una de las restantes cumple la hipótesis de (2) para todos los símbolos de $M\cup W_1$. Su intersección con los conjuntos contados tiene tamaño a lo sumo $32kD_2$ con $w=w_1$. Esta última cota también supera a $\ell$.

Así, escribiendo $C_j=\binom m{k-j}$, se obtiene
$$
 \binom mk+w_1 C_1/16
   \le n-m+\ell (b+w_1)+32kb(C_2+w_1 C_3).                        \tag{3}
$$

## 4. Comparación final

Se tiene $C_2/C_1\le 2k/m$, $C_3/C_2\le 2k/m$, $b\le m$ y $\ell\le C_2$. Por tanto
$$
 \ell+32kb C_3 \le (1+64k^2)C_2\le C_1/16
$$
dado que $m\ge10^6 k^3$. Esto absorbe todo el término con $w_1$. Por otro lado
$$
 \binom mk-\binom{m'}k\ \ge\ \frac b m\binom mk
 \ \ge\ \frac{bm}{4k^2}C_2
 \ \ge\ b(\ell+32kC_2).
$$
La primera desigualdad usa que la fracción de k-partes contenidas en $m'$ símbolos no supera $m'/m$. La segunda se obtiene del cociente de binomiales y $m\ge2k$. Al insertar ambas estimaciones en (3) resulta $\binom{m'}k+m'\le \binom{m'}k+m\le n$. Esto fuerza $m'\le m_k(n)$ y concluye (1).

La fórmula coincide con la del antecedente para k fijo. La prueba no da un umbral comparable para k igual a dos, porque la propiedad B con todo M y cada y necesita al menos el crecimiento cuadrático de $\binom m{k-1}$.

## 5. Rango y comparación con la prueba anterior

La [lectura independiente](../review-761-estrellas.md) permite en (1) el rango algo más amplio
$$
        3\le k\le \frac{\ln n}{2\ln\ln n-2\ln\ln\ln n+16}.          \tag{4}
$$
En efecto, con $u=\ln n$, $v=\ln u$ se tiene uniformemente $k^2\le(1/4+o(1))(u/v)^2$ y $\ell/k=O(u)=o((u/v)^2)$. Así $m_0/k\le 10^6 (u/v)^2$ para n grande. Como $\ln(10^6\mathrm e)<15$, la cota para $\ln\binom{m_0}k$ de §3 es a lo sumo $k(2v-2\ln v+15)\le u-u/(2v-2\ln v+16)$. Queda espacio de sobra para sumar $m_0$.

Para distinguir la mejora cuantitativa de la elección de constantes examinamos [la prueba de ToskElCalcetin](https://erdosproblemaday.com/submission/w82jzb). Los rangos siguientes son cálculos nuestros sobre el argumento publicado, que sólo enuncia k fijo. No afirman límites para cualquier adaptación del método.

**Constantes literales.** Su paso 6 separa en $m'<K\ell^2$ y $m'\ge K\ell^2$ con $\ell=\lceil5k\log_2 n\rceil$. Para que se aplique la última comparación de (4) de ese paso desde $m=K\ell^2$, se pide
$$
               K\ge14k^2(4k)^{k-1}.
$$
Basta $c=1/(32(2k)^{k-1})$ en su propiedad P2 y $K=10^5 k^2(4k)^{k-1}$ en los demás pasos. En efecto, para $m\ge K\ln n$, $\binom{m-2k}{k-1}\ge(m/(2k))^{k-1}$, suficiente aun al retirar dos candidatos por centro. Su exponente negativo de Chernoff es al menos $cK(m+w_1)\ln n/8$ en magnitud, que domina $2(2k+1)(m+w_1)\ln n$. La absorción de $4k^2\ell^2m^{k-2}w_1$ pide $Kc\ge4k^2$. En la rama pequeña se puede usar $\binom{\lceil K\ell^2\rceil}k+\lceil K\ell^2\rceil\le n$. El logaritmo del primer término es
$$
              k^2\ln k+O(k^2+k\ln\ln n)
$$
por las cotas elementales $(M/k)^k\le\binom Mk\le(\mathrm eM/k)^k$. En particular el rango $k\le(\sqrt2-\epsilon)\sqrt{u/v}$ ya se extrae directamente. El mismo cálculo supera u para $k\sim c_0\sqrt{u/v}$ con $c_0>\sqrt2$, de modo que esos cortes numéricos por sí solos dejan de cubrir la rama pequeña.

**Conservando los binomiales.** El lema de su paso 3 da de hecho $3k^2\ell^2D_2$ en vez de $3k^2\ell^2(m^{k-2}+wm^{k-3})$ pues su primera cuenta sobre dos símbolos ya usa los binomiales que forman $D_2$. Aplicado a las clases residuales de §3 aquí, las excepciones de cada símbolo pueden estar fuera de V, ya que sólo se usa que su unión tiene tamaño a lo sumo $k\ell$. En efecto se toman $\ell$ excepciones de X para limitar cada estrella en V por $\ell+k\ell D_2$. Luego se toman $\ell$ miembros de V, si existen, para cubrir salvo $\ell$ elementos de V con $k\ell$ estrellas. La prohibición de dos familias de tamaño $\ell$ completamente adyacentes es exactamente su P1. Para ciclos de cuatro basta la estimación de la prueba de P1, que excluye que las aristas cruzadas por sí solas formen una orientación acíclica. Su enunciado literal sobre la unión de las familias sería insuficiente, pues admite ciclos internos a una familia. La estimación reforzada sirve porque una orientación de un bipartito completo sin ciclo dirigido de cuatro es acíclica, tomando un ciclo mínimo y una cuerda si tiene longitud mayor que cuatro. El argumento de B para un solo y es el caso de una excepción doble de P2 con el binomial sin relajar. La elección del orden de dos excepciones en §3 adapta inmediatamente el paso de obstrucción a la prohibición de ciclos de cuatro.

En general, si en (3) se cambia $32k$ por un factor $D\ge1$, con $D_2=C_2+w_1 C_3$ como allí, bastan $m\ge10^6(\ell+k^2D)$ y $m\ge 2k$. En efecto $(1+2kD)C_2\le C_1/16$ y $mC_2/(4k^2)\ge\ell+DC_2$. La cuenta debida al antecedente con $D=3k^2\ell^2$ permite entonces $m_0=O(k^6u^2)$ y el criterio de §3 cubre $k\le(1/7-\epsilon)u/v$. Esa parte del crecimiento no requiere la técnica de parejas frecuentes.

**Mejoras de esta nota.** Sólo con A, sin parejas frecuentes, la cota de las estrellas $4kD_2$ aplicada a las $\ell$ primeras entradas de una clase contra las demás da $|V|\le32k^2D_2$ como para R en §2. Así $D=32k^2$ lleva a $m_0=O(k^4+\ell)$ y a $k\le(1/3-\epsilon)u/v$. La segunda aplicación sobre el resto tras quitar las parejas frecuentes es la que baja D a $32k$ y lleva a (4).
