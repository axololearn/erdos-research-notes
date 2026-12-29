# Cuántas direcciones deben cambiar para permitir bloqueadores próximos a q

29 de diciembre de 2026 UTC. Deducción de dos teoremas clásicos para [Erdős 1159](fuentes.md), en la vía de [planos de traslación](traslacion.md). No se afirma prioridad. El último apartado da un argumento polinómico alternativo para una versión algo más débil del paso de extracción.

## Enunciado

Sea $q=p^n\ge9$, p primo. En $V=\mathbf F_q^2$ considerar dos planos afines. Uno es el ordinario sobre $\mathbf F_q$. El otro tiene direcciones dadas por un spread de subespacios sobre $\mathbf F_p$, es decir, subespacios aditivos de tamaño q que particionan los vectores no nulos. En ambos se usan las clases laterales como rectas afines. El segundo es el plano real de la construcción y se completa proyectivamente.

Sea S un bloqueador en este plano completo con tope $C\le\sqrt q$. Poner $T=S\cap V$. En el plano ordinario contar el número b de direcciones para las que alguna recta afín queda disjunta de T. Si al menos una dirección ordinaria tiene entre uno y p puntos de T en **cada** una de sus rectas, entonces
$$
                |T|+\max(2,b)\ \ge\ 3(q+1)/2.                         \tag{1}
$$

En particular si se han cambiado m direcciones ordinarias por otras m del spread, con $m\ge1$, y $C\le\min(p,\sqrt q)$, entonces
$$
                      |S|\ge 3(q+1)/2-m.                               \tag{2}
$$
Basta que el tope p valga en una clase común sin punto elegido en el infinito y el tope $\sqrt q$ en todo el plano. Para deducir (2) con la hipótesis global escrita, si $m\ge(q+1)/2$ basta $|S|\ge q+1$ por incidencias. Si $m<(q+1)/2$, hay más de $\sqrt q$ direcciones comunes. Alguna no tiene su punto del infinito en S, y por tanto sirve en (1). Además $b\le m+|S\setminus T|$ y $m+|S\setminus T|\ge2$, por la recta del infinito. Esto prueba la deducción.

El ejemplo de [André](normas.md) con $q=p^2$, torsión uno en una clase de norma y cero en las demás, tiene $m=p+1$. Para p grande da planos no desarguesianos en que todo bloqueador de tope a lo sumo p tiene al menos $3(p^2+1)/2-p-1$ puntos. La restricción se refiere al tamaño, sin excluir un bloqueador de tope absoluto y tamaño mayor.

## 1. Extracción en el plano ordinario

Suponer por contradicción que $|T|+\max(2,b)<3(q+1)/2$. El conjunto T tiene al menos q puntos por la clase distinguida. De hecho $|T|>q$. Si $|T|=q$, en toda clase real cuyo infinito no esté en S cada recta afín tendría exactamente un punto de T. Desde un punto de T, sus $q-1$ compañeros quedarían repartidos en las a lo sumo C direcciones reales con infinito en S, con a lo sumo $C-2$ compañeros por dirección, imposible. En particular
$$
                          |T|-q<q/2 .
$$
En la completación del plano ordinario añadir a T los b puntos al infinito de las clases con alguna vacía. Si $b=0$ añadir el punto de cualquier otra clase que no sea la distinguida. Es un bloqueador ordinario y contiene uno mínimo por inclusión B de tamaño menor que $3(q+1)/2$.

Por el [teorema de Szőnyi, reproducido como teorema 1.4 en p. 2](https://real.mtak.hu/16785/1/fsszwadv.pdf#page=2), toda recta ordinaria contiene un número de puntos de B congruente con uno módulo p. Si B es una recta esto también es inmediato. En la clase distinguida no se añadió punto al infinito y la hipótesis da a lo sumo p puntos por recta. Por tanto cada una tiene exactamente uno y $T_0=B\cap V$ tiene q puntos.

Toda dirección determinada por dos puntos de $T_0$ tiene menos de q clases laterales ocupadas y, por tanto, su punto al infinito está en B. El número de tales direcciones es a lo sumo $\max(1,b)<(q+1)/2$ porque $|T|\ge q+1$. Tras un cambio lineal que haga vertical la clase distinguida y una traslación al origen, $T_0$ es el grafo de una función que pasa por el origen. Por [Ball, teorema 1.1, p. 2](https://web.mat.upc.edu/simeon.michael.ball/hassedirection.pdf#page=2), su parámetro s no es uno ni dos. El primero requiere al menos $(q+3)/2$ direcciones, el segundo al menos $q/2+1$. Por tanto el grafo es lineal sobre un subcampo. En consecuencia $T_0$ es una traslación de un subespacio aditivo W de tamaño q.

## 2. Regreso al spread

Cuando $T_0=v+W$ es aditivo trasladado, cada dirección real U con $|U\cap W|>1$ tiene a lo sumo $q/2$ rectas afines ocupadas por $T_0$. Quedan al menos $q/2$ vacías, imposibles de llenar con los $|T|-q<q/2$ puntos afines restantes. Así el punto al infinito real de U debe estar en S. En particular $|U\cap W|\le C-1$ por la recta $v+U$ ampliada. El número de estas U es a lo sumo C. Particionando los vectores no nulos de W se obtiene
$$
                 q-1=\sum_U(|U\cap W|-1)\le C(C-2),
$$
contradictorio con $C\le\sqrt q$.

Esto prueba (1) y (2). $\square$

## 3. Otra prueba de la extracción cuando todas las clases buenas tienen tope p

Esta parte es independiente de la prueba anterior. Suponer que T tiene $q+h$ puntos, que todas las direcciones ordinarias con cobertura completa tienen máximo p en sus rectas afines y que $h+b<q/2$. Probaremos directamente la existencia de un subconjunto de q puntos que cubre todas las direcciones completas salvo a lo sumo una de ellas. Se podrá aplicar de nuevo el teorema de Ball.

Por cambio de coordenadas suponer que una clase completa es vertical. Sean Y la variable de pendiente y A el polinomio mónico cuyas raíces simples son las pendientes completas, en número $q-b$ o mayor. Poner
$$
 H(X,Y)=\prod_{(u,v)\in T}(X-v+Yu)=(X^q-X)G(X,Y)+A(Y)B(X,Y).
$$
La identidad se obtiene al dividir por $X^q-X$ en X. En toda pendiente completa a el dividendo contiene las q raíces, de modo que los coeficientes del resto son divisibles por A. Así G es mónico de grado h en X y grado total h, y B tiene grado total a lo sumo $h+b$. Si $h=0$ no se necesita retirar nada.

Sea F un factor irreducible de G, mónico de grado t en X, que es también su grado total por aditividad de ambos grados en productos. En cada pendiente completa a, G se especializa a un producto de factores lineales de multiplicidades a lo sumo $p-1$, pues en H cada multiplicidad es de uno a p. En particular F es separable en X sobre $\mathbf F_q(Y)$, ya que su derivada no puede ser idénticamente nula. Para cada raíz x de $F(X,a)$, al menos dos factores de H se anulan en $(x,a)$. Por ello $H_Y(x,a)=0$ y al derivar la identidad resulta $A'(a)B(x,a)=0$, de modo que $B(x,a)=0$.

El discriminante de F en X es un polinomio no nulo en Y de grado a lo sumo $t(t-1)$. En cada a se anula al menos al orden t menos el número de raíces distintas de $F(X,a)$. Por tanto hay al menos $t(q-b)-t(t-1)$ puntos comunes distintos de F y B. Si F no dividiese B, el resultante en X sería no nulo de grado a lo sumo $t(h+b)$, menor que ese recuento por $t\le h$ y $2(h+b)<q$. Es imposible.

Para precisar las dos cuentas de resultantes, para cualquier P de grado total u se toma el determinante de multiplicar por P en la base $1,X,\ldots,X^{t-1}$ módulo F. La entrada de fila j y columna i (desde cero) tiene grado en Y a lo sumo $u+i-j$, pues reducir por F conserva la cota de grado total. El determinante tiene grado a lo sumo tu. En $Y=a$, su nulidad es el grado del máximo común divisor de $P(X,a)$ con $F(X,a)$, por el cociente del anillo por la imagen. Un determinante se anula al menos a ese orden, como se ve anulando esas filas en la especialización mediante operaciones constantes. Usar primero $P=F_X$ y después $P=B$. Si B es nulo, F lo divide directamente.

Se sigue que $F\mid B$ y por tanto $F\mid H$. Debe ser uno de los factores lineales de H. Al quitar el punto correspondiente, la proyección en cada pendiente completa sigue cubriendo las q clases porque su factor también estaba en G. Además la identidad puede dividirse entera por F, conservando los mismos a y disminuyendo en uno los grados de G y la cota de B. Iterar hasta $h=0$. Para la vertical se puede tener una dirección determinada adicional, con lo que se obtienen a lo sumo $b+1$ direcciones determinadas en total. Si $h\ge1$ inicialmente, $b+1<q/2$, suficiente para aplicar Ball. Si $h=0$ inicialmente se conserva también la vertical.
