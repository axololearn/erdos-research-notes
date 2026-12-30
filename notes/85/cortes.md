# Cortes en el grafo de los pares sin vecino común

30 de diciembre de 2026 UTC. Entrada del problema 85 y comparación en [frontera](frontera.md). Sea G simple q-regular de orden $q^2$ sin ciclos de longitud cuatro, q par al menos ocho. Escribir A para su adyacencia y B para la del grafo de pares distintos sin vecino común en G. Este último tiene grado $q-1$ y laplaciano
$$
                  L=(q-1)I-B=A^2-J.
$$
La componente de cada vértice en B puede ser todo el conjunto. No se supone ninguna aproximación a una polaridad.

## 1. Cota y hueco en el múltiplo

Sea C cualquier parte y b el número de aristas de B de C a su complemento. Poner $|C|=uq+r$ con $0\le r<q$, $w=A1_C-u1$. Entonces
$$
   \sum w_i=qr,\qquad Aw=r1+L1_C,\qquad
   \sum w_i^2=b+r^2,\qquad b\ge r(q-r).                          \tag{1}
$$
La tercera igualdad es la expansión del cuadrado con $A^2=J+L$ y $1_C^tL1_C=b$. La última usa la integralidad de w. En particular se recupera el balance de Walters y colaboradores cuando b es cero.

Si $r=0$ y $b>0$ se tiene
$$
                             b\ge 2(q-2).                        \tag{2}
$$
En efecto, escribir $w=p-m$ con p y m las partes positiva y negativa en valor absoluto, de masa común h. Por (1)
$$
        2h\le b\le 2h^2,\qquad
        b=qh-\sum_i\min((Ap)_i,(Am)_i)\ \ge\ qh-h^2 .
$$
Aquí $Aw=L1_C$ tiene masa positiva b. El mínimo no supera al producto por integralidad. Además $\langle Ap,Am\rangle\le h^2$ porque los soportes son disjuntos y cada par tiene a lo sumo un vecino común. Si $h\ge q-2$ basta la primera cota. Si $2\le h\le q-2$ basta la última por concavidad. El caso $h=1$ daría $q-1\le b\le 2$.

De aquí toda componente de B tiene conectividad por aristas exactamente $q-1$. En particular un conjunto de **q vértices** tiene al menos $q-2$ pares con vecino común. Para ver que su corte es positivo basta la exclusión de [Davis](https://itsdavis.com/solved-conjectures/results/erdos-85-four-cycle-threshold/leave/). Si fuera nulo, C sería un clique de B y cada vértice tendría un vecino de G en C. En el vecindario de G de un punto de C ese vecino estaría aislado. Los otros $q-1$ tendrían todos pareja porque se sitúan fuera de C y G no tiene cuadrados. Es imposible por paridad. Ahora aplicar (2) y dividir por dos, pues B es regular de grado $q-1$.

## 2. Rectángulo forzado en la igualdad de (2)

Si $b=2(q-2)$, necesariamente $h=q-2$. En efecto $h=2$ daría $b\le8$ y para $2<h<q-2$ hay desigualdad estricta en la concavidad. La igualdad $b=2h$ deja todos los valores no nulos de w en $\{1,-1\}$. Sean P y Q los soportes positivo y negativo. Cada pareja de $P\times Q$ tiene un vecino común, y son $(q-2)^2$ vértices distintos. Esto se debe a que la igualdad del mínimo con el producto exige que en cada posición de coincidencia ambos valores sean uno.

Cada p de P y cada punto de Q emplean así $q-2$ de sus q vecinos. Los dos vecinos restantes están ambos en C para p y ambos fuera para Q, por el signo de $L1_C$. Si $|C|=q$, son exactamente los dos vecinos en C de p. Por tanto el rectángulo en este caso está fuera de C y las $q-2$ parejas de C con vecino común son las obtenidas al tomar la pareja restante de cada p.

## 3. Cortes mínimos no triviales

Considerar ahora $b=q-1$ y ambas partes de al menos dos vértices. Cambiando de lado si hace falta, (1) y (2) dan $r=1$. Entonces w es el indicador de un conjunto S de q vértices. Poner $t_x$ igual al número de aristas salientes de B en x hacia la otra parte. Se tiene
$$
                  |N_G(x)\cap S|=
                   \begin{cases}1+t_x&x\in C,\\1-t_x&x\notin C.\end{cases}
$$
Todos los $t_x$ exteriores son cero o uno. Sean Y los $q-1$ extremos exteriores. Para $x\in C$ se tiene $t_x\le(q-1)/2$ porque mover x al otro lado no puede reducir el corte a uno positivo menor. Si lo anulara, todas las aristas del corte procederían de x y no habría aristas de x a $C\setminus\{x\}$ en B. En este caso el corte ya aísla un solo punto en su propia componente y lo consideramos trivial. En adelante excluimos este caso. El mismo convenio se aplica si el corte aísla un punto del otro lado.

Por conmutación $A L1_C=L1_S$. Cada vecino z en G de x que no pertenece a S satisface $(L1_S)_z\le0$ y necesita por ello al menos $t_x$ vecinos en Y. Ningún punto de Y tiene dos vecinos comunes con x. Luego
$$
                  (q-1-t_x)t_x\le q-1.
$$
En el intervalo de 2 a $(q-1)/2$ el mínimo del lado izquierdo es $2(q-3)>q-1$. Así el corte es un emparejamiento entre Y y un conjunto $X\subset C$ de tamaño $q-1$.

Cada $x_i\in X$ tiene $q-2$ vecinos fuera de S en G. Acabamos de ver que cada uno de ellos ve en G al menos un punto de Y. No pueden ver al compañero $y_i$ del corte, ni dos de ellos al mismo $y_j$. Por tanto ven exactamente a uno y se usan todos los índices $j\ne i$. A su vez cada uno ve a un solo punto de X por la misma desigualdad $(L1_S)_z\le0$. Se obtienen $(q-1)(q-2)$ vértices distintos indexados por los pares ordenados $i\ne j$. Los dos vecinos de cada x en S dan exactamente los $q-1$ pares dentro de S que comparten un vecino. Por tanto $b(S)=2(q-1)$.

## 4. Restricción del tamaño

Sea $s=|C\cap S|$. Contar grados en G dentro de C da $s\equiv u\pmod2$. Hay $s(q-s)$ pares de S que cruzan el corte. Como mucho $\min(s,q-s)$ están en B y sólo $q-1$ pares de S tienen un vecino común en total. Así $s\in\{0,1,q-1,q\}$, pues para $2\le\min(s,q-s)\le q/2$ se tendría $2(q-3)\le q-1$.

Si u es impar, un lado aporta un único punto de S y el otro aporta $q-1$. El punto único comparte vecino con al menos $q-2$ de los demás, mediante otros tantos testigos distintos de X. Pero cada punto de S tiene $u+1$ vecinos en C, luego $u\ge q-3$. El valor $u=q-1$ también se excluye.

En efecto, en ese extremo el complemento sería Y y todos sus pares pertenecerían a B. Un vértice de S no ve a Y en G y cualquier vértice fuera de S tiene un único vecino en Y. Si $s=1$, todo Y está en S. El único elemento de $C\cap S$ requiere al menos un vecino de G en S y no puede tenerlo. Si $s=q-1$, sea $y_0$ el único punto de $Y\cap S$. En $G[S]$ está aislado, y los restantes tienen grado uno o dos según estén fuera de X o en X. Por paridad hay al menos un punto de X en S. Pero $y_0$ tiene al menos $q-2$ vecinos de G en X, todos fuera de S. Luego hay exactamente un punto de X en S, y $y_0$ ve a todos los demás puntos de X. Para $y_i\in Y\setminus\{y_0\}$ hay un único vecino de G en Y y este par no tiene vecino común. El número de aristas de G incidentes en $y_i$ sin vecino común es par porque las demás se emparejan en triángulos. Así $y_i$ debe ser también vecino en G del único punto $x_i$ del corte que le corresponde. Este $x_i$ queda fuera de S porque es vecino de un punto de Y. Pero entonces $x_i$ es vecino común de $y_i,y_0$, imposible.

Por tanto el lado de tamaño $1$ módulo q de cualquier corte mínimo no trivial tiene tamaño $1$ módulo $2q$, con la única excepción posible de tamaño $q^2-3q+1$.

Estas condiciones no descartan un grafo B conexo ni uno sin cortes mínimos no triviales. No resuelven el 85.

## 5. Orientación de la única excepción

Si $u=q-3$ y $q\ge14$, debe ser $s=q-1$. Para probarlo suponer $s=1$. Sea $F=V\setminus C$, de tamaño $3q-1$, y $T=S\cap F$, de tamaño $q-1$. Escribir $t=|T\cap Y|$. Llamar centro al único punto de S en C. Necesita $q-2$ vecinos en X y tiene exactamente $q-2$ vecinos en C. Como las parejas de S que se encuentran a través de X son distintas, la que falta entre el centro y T es del corte. Así el centro es un $x_0$ y T contiene su compañero $y_0$. Las parejas restantes dentro de T que comparten vecino son exactamente una, por lo que $b(T)=q+1$.

Calculando directamente, las aristas de T a $F\setminus T$ son $q+1-t$, y las de $F\setminus T$ a C son $q-1-t$. Así el valor de $b(F\setminus T)$ es $2q-2t$. Esta parte tiene tamaño $2q$ y su corte es positivo. Por (2) obliga $t\le2$.

Por otra parte los $q-2$ puntos de $X\setminus\{x_0\}$ tienen cada uno tres vecinos en F. Uno pertenece a T porque cada uno ve en S al centro y un punto de T. Sus otros dos vecinos en F son vértices distintos del rectángulo de §3 y ven cada uno a un solo punto de Y. En $F\setminus T$ quedan sólo cuatro puntos más, cada uno con tres vecinos de G en F. T no ve a Y. Contando en F los vecinos de los puntos de Y se obtiene
$$
                 3(q-1)-t\le 2(q-2)+12,\qquad t\ge q-11,
$$
contradicción para $q\ge14$.

## 6. Eliminación de la excepción y congruencia final

Para $s=1$ la [prueba alternativa de la revisión](../review-85-minimo.md) da la contradicción para todo $q\ge8$. En efecto cada vecino de G del centro en $X\setminus\{x_0\}$ es del rectángulo y por tanto no tiene vecinos de B en S porque $L1_S$ se anula allí. Se debe emparejar en la vecindad del centro. Esos vecinos sólo ven al propio centro en X y fuera de X sólo hay dos posiciones.

Queda $s=q-1$, $u=q-3$. Sea $F=V\setminus C$. El único punto de S en F necesita al menos $q-2$ vecinos en X y tiene exactamente $q-2$ vecinos en C. Así falta exactamente una de sus parejas con $T=C\cap S$ en la lista de pares con vecino común. Es por tanto un $y_0$, emparejado en el corte con $x_0\in T$. Como $y_0$ no ve a S en G, todos los $q-2$ puntos de $X\setminus\{x_0\}$ están fuera de S y ven a $y_0$. La única pareja no perteneciente a B dentro de T es la de los dos vecinos de $x_0$ en S.

Por la sugerencia de la revisión de órdenes, cada $t\in T\setminus\{x_0\}$ tiene un único vecino en $G[T]$ y esta arista pertenece a B. En efecto la única pareja excepcional ya tiene como vecino común a $x_0$ en T y sus extremos tienen grado uno allí. Cada t necesita por paridad otra arista simultánea en G y B y sólo puede ser a un $z_t\in C\setminus T$ porque t no está en X. Estos $q-2$ puntos son distintos porque ningún vértice diferente de $x_0$ ve dos puntos de T en G.

Para $z\notin S$ se tiene
$$
          d_Y^G(z)-d_X^G(z)=d_S^B(z).
$$
Si ve a X en G es del rectángulo y ve exactamente un punto de Y. Para el resto $d_Y^G(z)=d_S^B(z)$. En F el lado derecho es a lo sumo uno porque fuera de $y_0$ nadie de F tiene vecino en T en B. En $C\setminus T$ el lado derecho suma exactamente q, pues sólo llegan aristas de B desde T, con $b(T)=q+1$ y una arista del corte hacia $y_0$. Los $q-2$ puntos $z_t$ ya consumen al menos una unidad cada uno. Así en total
$$
                    \sum_z\binom{d_Y^G(z)}2\le3
$$
porque en S no se ve Y y quedan sólo dos unidades libres. Por tanto a lo sumo tres parejas de Y no pertenecen a B. Restando del corte de Y sus $q-1$ aristas hacia C, quedan a lo sumo seis entre Y y $F\setminus Y$. Son todo el corte de $F\setminus Y$, de modo que (2) lo fuerza a cero ya que $|F\setminus Y|=2q$. Así Y es un clique de B.

Finalmente $y_i\in Y\setminus\{y_0\}$ no ve a X en G. No ve a $x_0$ por estar éste en S, ni a los demás porque compartiría vecino con $y_0$. Por la identidad anterior tiene exactamente un vecino en Y en G, pues está unido a $y_0$ en B. Ese vecino da una arista simultánea que por paridad requiere otra. La única posibilidad es $x_i$, contradicción.

En conclusión, en todo corte no trivial de $q-1$ aristas, el lado de orden uno módulo q tiene orden uno módulo $2q$.

**Consecuencia.** No hay $q-1$ vértices con vecindarios de G mutuamente disjuntos. Si los hubiera formarían un clique en B con corte de $q-1$ aristas, exactamente una por vértice del clique. El corte no puede aislar un único punto exterior en su componente porque entonces el clique junto a ese punto sería una componente de orden q. Se contradice §4 con $u=q-1$. Es una restricción distinta de (2), aplicable incluso a los conjuntos que aún no llegan a q vértices.

## Control pequeño

El [programa](../../experiments/85/minimo.py) obtiene un grafo 4-regular sin cuadrados de orden 16 por búsqueda de vecindarios, fuera del rango del enunciado. No se reivindica su existencia, ya registrada por Walters y colaboradores. Verifica con Python 3 y -O la identidad cuadrática de (1) en los 32767 cortes con lado no vacío que evita al vértice 15, un representante por corte propio. Los mínimos por tamaño del lado de 1 a 8 fueron $3,4,5,4,5,4,3,0$, con simetría en el resto de la tabla. En particular la cota de (2) se cumple con igualdad para algún conjunto de cuatro y se puede tener una componente de tamaño $2q$. Este control no prueba la existencia de ejemplos con $q\ge8$.
