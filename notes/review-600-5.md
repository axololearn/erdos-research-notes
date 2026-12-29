# Revisión de los conectores y las dos constantes de extracción

29 de diciembre de 2026 UTC. Lectura adversarial independiente por IA de [conectores.md](600/conectores.md). No hallé un fallo que afecte a (1), (2) o (3). La interpretación necesaria de «grafo no vacío» es $e(G)>0$ como en [la nota inicial](600/extraccion.md), puesto que se divide por su número de aristas. Sin revisión humana ni formalización.

## La construcción

En el levantamiento binario, sobre una arista incidente dada hay una única forma de continuar desde una copia prefijada de un vértice. Así un ciclo simple no puede proyectarse en un recorrido que vuelva inmediatamente por la misma arista, ni siquiera en el empalme. Si la proyección repite internamente un vértice, un tramo cerrado mínimo da un ciclo simple de longitud estrictamente menor. En caso de igualar la cintura anterior la proyección debe por tanto ser un ciclo simple, y los cambios binarios impiden el cierre. El levantamiento puede desconectarse sin afectar a los grados. Con $k\ge2,\ 2d\ge2$ cada grafo finito obtenido tiene algún ciclo y basta iterar un número finito de veces.

Los grupos de cada centro son disjuntos por ausencia de cuadriláteros. Todos los caminos propuestos, internos o de conector, son simples. Dos caminos distintos de longitud a lo sumo cuatro para los mismos extremos darían un ciclo de longitud a lo sumo ocho. El uso de un mismo camino de conector en sentido opuesto no duplica aristas porque la pareja no ordenada de grupos determina un solo emparejamiento.

Para un triángulo, la unión de sus caminos tiene a lo sumo doce aristas, es conexa y no puede contener un ciclo. El subárbol mínimo que une los tres puntos tiene como hojas algunos de ellos. Su diámetro es a lo sumo cuatro y es par por bipartición. Si su centro es un bloque, todos los puntos distan uno de él. Si su centro es un punto, los demás distan dos. Cuando el centro participa en el triángulo, la tercera arista une dos miembros del mismo grupo o de grupos opuestos. Cuando no participa, no hay triángulo entre tres grupos distintos y un miembro de un grupo no puede emparejarse con dos de otro grupo. Tampoco puede haber una arista adicional de otro centro entre esos puntos, por la unicidad del camino corto. Esto confirma la clasificación, incluso para $k=2$.

Cada conector se usa una vez, con su centro único. Cada arista interna interviene en $k-2$ triángulos del bloque y exactamente d triángulos de conector por extremo. El cómputo $dM$ de conectores y las $r=k-2+2d$ incidencias por arista interna son compatibles.

## Cotas inferiores y redondeo

En (4) se usa la identidad $\sum_{uv\in E}(d_u+d_v)=\sum_i d_i^2$ y la cota de Cauchy $4e^2/k$. El subgrafo del completo conserva sus vértices como posibles aislados. La comparación con el máximo $r-j$ da la primera desigualdad de (1). En el ejemplo con conectores, el término $2C$ usa de forma indispensable que cada conector conservado requiera un testigo. Para $D_0$ no sería lícito. La función $2(k-1)v^2-kv$ es convexa incluso en la zona de valores negativos, y promediar por bloques da el primer límite de (5). La segunda parte usa $2(1+d)=r-k+4$, tal como corresponde al conteo de todas las aristas de partida.

Sea $u=k-1$, $\delta=u-\beta r$. La paridad opuesta a r hace entero a d. Si la distancia al entero adecuado más cercano supera uno, se exige paridad par con $\beta r<1$ y se toma $u=2$. Se cumple $u\le r/3+2\le r-1$ desde $r=6$. El denominador de (5) es $(1-\beta)r+3-\delta$ y el numerador sin v es exactamente
$$
        r(1-x+\beta-2\beta v)+3+\delta(1-2v).
$$
El término principal es no negativo pues $1-x\ge\beta$. El error multiplicado por v es a lo sumo cuatro si $|\delta|\le1$. En la excepción $\delta>1$ vale a lo sumo tres para $v\ge1/2$ y a lo sumo $5/2$ para $v<1/2$. Se absorbe por $6/r$ ya que $1-\beta\ge2/3$. El vértice de la parábola está en $(1-x+\beta)/(4\beta)=1-x/2$ y el valor máximo es $(1-x)(1-x/2)$. Para r menor que seis la cota es trivial.

Como comprobación aritmética adicional recorrí $6\le r\le500$, $1\le j<r$, todas las elecciones de u a distancia a lo sumo uno o la excepción si no las había. Para $b=r-j+2+k$, $c=r-k+4$ el máximo racional exacto de la derecha de (5) en $[0,1]$ es $b^2/(8uc)$ si $b\le4u$ y $(b-2u)/c$ en otro caso. Verifiqué por productos cruzados que no supera $[(r-j)(2r-j)+12r]/(2r^2)$ en los 125106 casos, 247 de ellos con redondeo excepcional.

## Cotas superiores y alcance

Dada la conservación inicial de una arista y fijados los colores de sus extremos, los terceros vértices son distintos y los pares de otras aristas son disjuntos. La pérdida por triángulo tiene exactamente probabilidad q. Los ensayos ficticios deben añadirse al número de supervivientes, como se hace en el texto. El paso a la cola de la binomial con r ensayos de pérdida es válido. La desigualdad exponencial se obtiene multiplicando por $e^{tj}$ y minimizando la cuadrática que se indica.

Para conservar al menos un testigo, una arista original puede fijar de antemano un triángulo, sin variar la elección después del sorteo. El riesgo de que cualquiera de sus tres aristas sobreviva inicialmente y exceda el límite es a lo sumo $3P$ por unión. No se condiciona la cola binomial al evento de que haya sobrevivido el triángulo entero. Éste sería un condicionamiento distinto y no está requerido. Si ninguna de esas aristas excede el límite, el triángulo intacto persiste también al limpiar las aristas sin testigos.

En el régimen de (2), $L\sim2r/j$ y $(\mu-j)^2/(2\mu)\ge(25/2+o(1))\log r$. Los errores $P$ y $6/r$ son ambos $o(j/r)$. Para (3), $l\ge3$ asegura $1-a>0$ y para r grande $0<p<1$. Se tiene $\mu-j\ge r^{2/3}$ y $\mu\le r$, por lo que basta el exponente $r^{1/3}/2$. Los límites superiores son $1/l=a/2$ y $1-(1-1/l)(1-2/l)=a(3-a)/2$.

El argumento no fija por sí solo la constante para todas las proporciones límite, ni elimina el requisito de extraer dentro del grafo dado. No se deduce de estas cotas que el máximo de la clase menor se alcance dentro de un grafo extremal de la mayor.
