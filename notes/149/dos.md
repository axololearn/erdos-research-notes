# Dos aristas extra en grado impar

29 de diciembre de 2026. El [límite previo de Davis y Codex](https://itsdavis.com/solved-conjectures/results/erdos-nesetril/proof/) es $2k+1$ en grado impar. Esta nota usa los [argumentos del caso par](tres.md). Se trabaja con la versión del catálogo $k=\lfloor5d^2/4\rfloor$, no la conjetura de paridad más exigente.

**Proposición.** Si d es impar, $d\ge7$, cada componente de un grafo simple de grado máximo a lo sumo d con hasta $2k+2$ aristas se puede colorear fuertemente con k colores. Como en la [otra nota](tres.md) se puede poner el límite de tamaño sobre los subgrafos inducidos críticos del grafo de conflictos. Así se pasa de 123 a 124 en grado siete.

Usamos la siguiente forma ligeramente más general. Basta $k\ge44$, grado máximo del grafo de conflictos a lo sumo B con $2k-B\ge28$ y $2k-B\ge2k/5$, y la desigualdad estricta de cliques con parámetro $2k+1$. Para grados impares en el enunciado estas hipótesis se cumplen con $B=2d(d-1)$ por [Peng y Wu](https://doi.org/10.5281/zenodo.25143307), pues su parámetro es $2k+1/2$. La revisión de las otras desigualdades es directa.

Sea F un inducido crítico mínimo que requiere más de k colores, con orden a lo sumo $2k+2$. Davis ya cubre todo salvo la igualdad en el orden. Escribir K para su complemento y usar
$$
                p_x=2k-d_F(x)=d_K(x)-1,\qquad \mu_x=1/p_x.
$$
Así $28\le p_x\le k$ y $\omega(F)\le k-1$ por la desigualdad estricta. K no contiene $K_4$, pues retirar un independiente maximal de tamaño al menos cuatro en F deja a lo sumo $2(k-1)$ vértices y parámetro $2k$, suficientes por Davis. Ningún vértice incide en todos los triángulos de K. En efecto, al borrar tal vértice queda un grafo de orden $2k+1$ sin triángulos, en que los grados son al menos $p_x$. Sumar sobre todas sus vecindades la desigualdad de peso estrictamente menor que uno contradice la suma de $p_x\mu_x=1$.

## 1. Triángulos dos a dos secantes

Si no hay dos triángulos disjuntos, hay dos que se cortan en un solo vértice a. De lo contrario tomar dos distintos que compartan una arista y un tercero que evite un extremo de ésta. Para compartir arista con ambos debe unir los otros dos vértices no comunes. Se formaría un $K_4$.

Tomar un tercer triángulo que evite a. Contiene un vértice b del primero y uno c del segundo. No puede contener dos de uno de ellos, pues con a formaría un $K_4$. Tenemos así el triángulo $A=\{a,b,c\}$ con un tercer vértice exterior sobre cada uno de sus lados. Todo triángulo contiene al menos dos miembros de A. En efecto, debe cortar al mismo A. Si sólo contiene uno, para cortar al triángulo del lado opuesto debe enlazar dicho miembro con el vértice exterior de ese lado, dando un $K_4$.

Pongamos $W=\sum_x\mu_x$. Contar la masa de las vecindades en K da
$$
         \sum_x\sum_{y\in N_K(x)}\mu_y
                  = \sum_y (p_y+1)\mu_y=|F|+W .
$$
En cada vecindad borrar un conjunto que cubra sus aristas. La masa restante es menor que uno. Para los vértices de A basta borrar los otros dos, con coste total a lo sumo $6/28$. Para cada x exterior sólo hay que borrar algo si ve a dos vértices i,j de A, en cuyo caso basta el de menor peso, con coste a lo sumo $(\mu_i+\mu_j)/2$. No hay terceros vecinos en A. Como i tiene $p_i-1$ vecinos exteriores, la suma de estos costes es menor que $3/2$. Se deduce $W<3/2+6/28$, imposible pues $W\ge(2k+2)/k$.

## 2. Dos triángulos disjuntos

Retirar dos, $T_1,T_2$, y tomar un inducido crítico J de número cromático $k-1$ en el resto. Es necesario que exista pues de lo contrario F sería coloreable. Su orden n es a lo sumo $2k-4$, su grado máximo a lo sumo $B-2$, y para $b=2(k-1)-n$ se tiene $b\ge2$ y $M_{b+1}(J)<1$. El lema B de [tres, §2](tres.md) sigue dando sólo la clique o el join con el pentágono. En efecto, en $b=2$ el mínimo tamaño de una componente del complemento es ahora $2k-B-2\ge26$. Con una parte positiva puntual se obtiene $h=b+1\ge2k-B\ge28$ y $h\ge 2k/5$. La cota para el número cromático de una parte pasa a $p\le k+1-h$.

Para precisar la última sustitución, se tiene $p-1\le3h/2$. Por tanto $5/(h+p-1)\ge2/h$ en la parte positiva, y $3/(h+p)>1/h$ en una nula. Si una parte positiva carece de una clique de cinco, con independencia a lo sumo tres se obtiene $p\le17$ como antes. Los mismos pasos para $h\ge32$ y para $28\le h\le31$ obligan a un pentágono. Todos los precios de partes y conjuntos independientes se calcularon en función de h sin emplear k. El lema A sigue siendo aplicable.

### Clique C

Ahora $r=|C|=k-1$. Quedan $r-2$ vértices Y fuera de C y de las dos ternas. Para $x_c=d_F(c)-k$ se tiene $p_c=r+1-x_c$ y $\sum_C x_c\le r-1$ exactamente como antes. Los vecinos externos son $2+x_c$. Reservar como color nuevo una terna y tomar como T la que menos incide en C. Las incidencias entre T y C son a lo sumo $r+(r-1)/2$. El par de T con menos incidencias toca a lo sumo $r-1$ colores.

La prueba de Hall de la nota previa descarta todas las obstrucciones salvo dos grupos que tocan a los mismos $r-1$ colores y cuyos $r-1$ excesos correspondientes son uno, con exceso cero en el color restante. El par tampoco participa en esa obstrucción. Si concurriera con el tercer miembro de T, habría al menos $2r-2$ incidencias en T, más de las posibles. Si concurriera con un miembro de Y, éste consumiría todo el presupuesto $r-1$ de excesos, de modo que T tendría exactamente r incidencias y el par no llegaría a $r-1$. Quedan sólo dos grupos puntuales, no adyacentes por la cota de clique, y se funden como en [tres, §3](tres.md). La otra terna consume al menos un vecino por color.

### Clique C de tamaño $s=k-4$ unida a un pentágono P

Quedan $s-1$ vértices Y. Las cotas inferiores de los grados en F siguen siendo $k+2$ en C y k en P. La holgura es ahora
$$
             1-\frac{s}{k-2}-\frac2k =\frac4{(k-2)k}.
$$
Hay a lo sumo tres unidades de exceso en C y cuatro por vértice en P. Entre las dos ternas tomamos T con menos incidencias hacia C, a lo sumo $s+1$ por integridad. Un vértice de T que vea todo C no puede ver a todo P porque $s/(k-2)+3/k>1$. Y contiene un no vecino de todo P. Por tanto se elige la clase de color puntual de P y los s grupos exactamente como en el caso par. Si fallara Hall para j colores de C seguiría valiendo $j(s-j)\le3$, imposible en una parte propia y no vacía. Se completa así el argumento.

## Una consecuencia para el siguiente tamaño par

En grado par $d\ge6$, si un inducido crítico mínimo para la paleta k tuviera $2k+4$ vértices y admitiera cuatro independientes, al retirar un independiente maximal que los contuviera se llegaría a lo sumo a $2(k-1)+2$ vértices, parámetro $2(k-1)+1$ y grado máximo a lo sumo $B-1$. Los requisitos $k-1\ge44$, $2(k-1)-(B-1)\ge28$ y $2(k-1)-(B-1)\ge2(k-1)/5$ se mantienen. La versión general de esta nota excluye ese caso. Queda la independencia a lo sumo tres.
