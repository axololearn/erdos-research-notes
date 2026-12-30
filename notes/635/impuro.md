# Un impuro grande no puede quedar absorbido por caminos puros con superior

30 de diciembre de 2026 UTC. [Enunciado y antecedentes](frontera.md), [puros](puros.md) y [caminos](caminos.md). La ruta por un único impuro estudia un caso del problema que permite divisores propios activos. Usamos la clasificación local de marcas de esas dos notas. El umbral de altura se ha hecho grande para separar los casos, sin intento de optimizarlo.

## 1. Enunciado y consecuencias

Sea $t\ge2$ entero, sea N entero positivo y sea S un conjunto independiente de pares de $[1,N]$. Un impar z es vecino de $y=Dw$ (D potencia de dos, w impar) si $z=y\pm d$ para algún $d\mid w$, $d\ge t$, y está en rango. Un puro tiene $w\ge t$ y todos sus divisores propios por debajo de t. Un impuro tiene algún divisor propio $\ge t$. El resto son libres. Decimos que una marca está cubierta si pertenece al vecindario de una componente de puros de altura al menos $300 t^3$ que contiene un superior. Aquí las componentes son las de [caminos](caminos.md), por intersección de vecindarios entre esos puros. Un superior tiene sólo su marca inferior.

**Teorema.** Si $y=Dw\in S$ es impuro y
$$
                          y>(100t)^{48},
$$
entonces al menos uno de sus vecinos impares no está cubierto. Se permiten otros impuros, y se permiten contactos con libres en el sentido de que la elección de S puede impedir elegirlos.

**Corolario.** Supongamos que $|S|-|\Gamma(S)|$ es estrictamente mayor que el valor de la misma expresión en cualquier subconjunto propio. Entonces cada impuro y por encima de esa cota se conecta a otro impuro por una cadena de intersecciones de vecindarios con a lo sumo cuatro puros intermedios. En particular cada componente con un solo impuro tiene su impuro por debajo o a la altura indicada.

En efecto, tomar el conjunto formado por y junto con todas las componentes de puros tocadas por sus vecinos impares. Todas son altas. Una cadena que empiece en y pierde a lo sumo un factor tres por enlace y no puede tener cinco puros consecutivos distintos a continuación, porque estos cinco aún superarían $300t^3$. Si ningún otro impuro toca esta unión, al retirarla se pierde exactamente
$$
  1-\#\{\text{vecinos de y no tocados por esos puros}\}
    -\#\{\text{componentes tocadas sin superior}\}
$$
en la expresión, por el recuento de [caminos](caminos.md). Para que sea positivo todos los vecinos de y tendrían que estar cubiertos. Es imposible por el teorema. La hipótesis estricta vale para el conjunto de pares de un óptimo que minimiza el número de pares.

Para la prueba suponemos que **todos** los vecinos de y están cubiertos. Desde cualquiera de ellos se puede seguir un camino de uno a cuatro puros hasta un superior. Al ingresar por una marca compartida se elige el lado que conduce al superior. En cada paso intermedio se sale por la otra marca. Estudiaremos el camino desde
$$
                         z=(D-1)w .
$$
A todos los miembros del camino se les puede aplicar [puros §1](puros.md) pues tienen tamaño al menos $y/81$. Si dos puros $A p,F q$ se enlazan por $(A+\delta)p=(F+\epsilon)q$, sus partes diádicas son diferentes y
$$
 g=\gcd(A+\delta,F+\epsilon),\qquad
                p=(F+\epsilon)/g,\quad q=(A+\delta)/g.             \tag{1}
$$
La prueba no exige pureza a y. Escribimos $I_F=((F-1)N/(F+1),(F-1)N/F]$ para los intervalos disjuntos y ordenados de las marcas de superiores. La marca inferior de cualquier interior de parte diádica F queda por debajo de $I_F$, admitiendo el extremo abierto. Para y usamos «interior» si $N\ge y+w$ y «superior» en caso contrario, sólo para describir sus dos marcas principales.

## 2. Aritmética de las potencias de dos

Sean $E=2^e$, $A=2^a<E$. Cualquier divisor común de $E\pm1,A\pm1$ divide $2^j-1$ o $2^j+1$, con $j=\gcd(e,a)$, por Bézout aplicado a las potencias de dos módulo el divisor. Para el signo menos en ambas expresiones el mcd es $2^j-1$. Si $e/j$ es impar, el signo del primer coeficiente fuerza el mismo signo en $2^j\pm1$. Estas conclusiones valen para el mcd entero, sin elegir signos por separado en sus divisores primos.

**Producto.** Si $F=2^f<D=2^d$, $D\ge4$, y
$$
                         D-1\mid (A+\sigma)(F-1),                 \tag{2}
$$
entonces o bien $\sigma=-1$ y $d\mid a$, o bien $F=\sqrt D$, $\sigma=1$ y $a$ es un múltiplo impar de $d/2$. En efecto, si $d\mid a$ el signo positivo es imposible por coprimalidad y $F-1<D-1$. Si no, los dos mcd con $D-1$ están acotados por $\sqrt D+1$ y $\sqrt D-1$. Su producto ha de alcanzar $D-1$. La igualdad da ambos mcd de exponentes iguales a $d/2$, da $f=d/2$, y fuerza el signo positivo.

**Dos lados menores.** Sea $E=2^e>(100t)^{10}$ y $u\ge3$ impar. Supongamos que
$$
 (E-1)u=(A+\delta)p,\qquad (E+1)u=(B+\epsilon)q,\qquad A,B<E,
$$
donde A y B son potencias de dos al menos dos y p,q son puros como partes impares. Entonces $u\in\{3,5\}$, $E-1$ y $(E+1)/3$ son primos, y
$$
 p=E-1,\quad q=(E+1)/3,\quad
 (A+\delta,B+\epsilon)=(3,9)\ \text{o}\ (5,15).
$$
En efecto $g=\gcd(E-1,A+\delta)$ y $h=\gcd(E+1,B+\epsilon)$ son a lo sumo $\sqrt E+1$. Los cocientes $(E-1)/g,(E+1)/h$ dividen a p,q y superan $t^2$. Por pureza son p,q respectivamente y son primos. Por tanto $A+\delta=gu,\ B+\epsilon=hu$.

Si e es par, $C=\sqrt E$ es diádico. El primo p divide a uno de $C\pm1$, y el otro divide a g. Pero para $a<e$ sólo $a=e/2$ puede dar un múltiplo de alguno de $C\pm1$ en $A+\delta$. Se ve reduciendo a módulo $e/2$, pues el residuo j positivo daría $0<2^j\pm1<C-1$. En ese único caso el múltiplo vale el mismo factor, incompatible con $u\ge3$. Así e es impar.

Sea r el menor primo de e y $C=2^{e/r}$. Los mcd anteriores están acotados por $C-1,C+1$ respectivamente. Como $p,q\ge\sqrt E-1>C+1$, se tiene $C-1\mid g$ y $C+1\mid h$. Luego $A+\delta=(C-1)u$, $B+\epsilon=(C+1)u$. Si $C\ge8$, entonces $0<B-A\le2u+2<A$, imposible. Queda $C=2$ y e primo. Para $A\ge8$ se cumple $2A<3A-4\le B\le3A+4<4A$, imposible. En $A=2,4$ se obtienen sólo las dos posibilidades indicadas.

## 3. Dos obstrucciones por una marca de divisor propio

Supondremos aquí $E=2^e>(100t)^{10}$.

**Caso M.** No es posible $y=D(E+1)$ con $4\le D\le E$ cuando $E-1$ es primo. En efecto e es un primo impar grande. Poner $r=(E+1)/3$. Todo primo que divide a r tiene orden de dos exactamente $2e$. La única alternativa sería orden dos para el primo tres, excluido porque $3\nmid r$ al ser $3\nmid e$ (reducir $2^e$ módulo nueve). Considerar
$$
                       y-r=(3D-1)r .
$$
Si un puro $Bv$ usa esa marca, $B+\delta$ divide al lado derecho y $B\le(3D-1)r/3+1<E^2$. Si algún primo de r divide a $B+\delta$, la condición de orden obliga a $B=E,\delta=1$, imposible por el factor tres. Luego $r\mid v$ y por pureza $r=v$. Se requeriría $B+\delta=3D-1$, estrictamente entre $2D+1$ y $4D-1$. No hay tal B.

Una variante que necesitaremos es $y=14r$ con $r=(E+1)/3$. Entonces $y-r=13r$ da la misma contradicción, porque 13 no dista uno de una potencia de dos y no es divisible por tres.

**Caso F.** No es posible $y=D(E-1)$ con $4\le D\le E/2$ cuando $E+1$ es primo. Ahora e es una potencia de dos. Poner $C=\sqrt E$, $L=(E-1)/3$. Estudiar el vecino
$$
                       y-L=(3D-1)L=(B+\delta)v
$$
que debería tener un testigo puro $Bv$. Se tiene $B<E^2$. Si el exponente b de B no es $e/2,e,3e/2$, entonces $\gcd(E-1,B+\delta)\le E^{1/4}+1$. Por tanto $L/\gcd(L,B+\delta)$ divide a v, y excede $C+1$ y $t^2$. Sería un primo por pureza, imposible porque todo primo de L es a lo sumo $C+1$.

Para $B=E$ el signo negativo exigiría $3\mid3D-1$ y el positivo es coprimo con L, por lo que se aplica el argumento anterior. Para $B=C,C^3$ el signo negativo también es imposible, porque $C-1$ contiene toda la parte de $E-1$ potencia de tres y $3\nmid3D-1$. Para $B=C$ con signo positivo, $v=(3D-1)(C-1)/3$ tiene el divisor propio $(C-1)/3>t$. Para $B=C^3$ con signo positivo, al cancelar $C+1$ queda $E-C+1\mid 3D-1$ pues $\gcd(E-C+1,C-1)=1$. Pero $3D-1<2(E-C+1)$ y la igualdad $3D=E-C+2$ falla módulo cuatro. Quedan excluidos todos los casos.

## 4. Primer testigo de la marca inferior

Escribir $z=(A+\sigma)p$ con $A p$ el primer puro en el camino elegido.

**Si $A<D$**, entonces $p>w$ (la coincidencia de coeficientes obligaría a $p=w$). Se tiene $p\ge(D-1)/(\sqrt D+1)$ por §2. Si $D\le(100t)^{10}$, w ya excede $t^2$, y en caso contrario lo hace la última cota para p. Así p es primo y $w\mid A+\sigma$, de donde $w\le D/2+1$ y $D>(100t)^{10}$. Si y es interior, otro puro $Bq$ cumple $(D+1)w=(B+\epsilon)q$. Para $B>D$, por resta $\gcd(D+1,B+\epsilon)\le B/D+1$, de modo que
$$
                     w\ge (B-1)/(B/D+1)\ge(2D-1)/3>D/2+1.
$$
Para $B=D$ se necesitaría $q=w$ o $D-1\mid w$, también imposible. Entonces $B<D$ y el lema de los dos lados menores da $w=3,5$, ambos incompatibles con impureza.

Si y es superior, entonces $z\in I_D$ y necesariamente $\sigma=1$, porque $(A-1)p$ queda por debajo de $I_D$. El testigo es interior. Si el camino tuviera longitud dos, $(A-1)p$ quedaría en un $I_F$ con $F<A$. Por (1) se tendría $p\le F-1<A/2$, mientras $w\mid A+1$ y $p=(D-1)w/(A+1)>A/2$ por la cota siguiente. Para justificar esta última desigualdad directamente, $p\ge(D-1)/(D/A+1)\ge(2A-1)/3$ por resta, y $A=2$ no admite $F<A$. Sólo quedaría longitud tres o cuatro.

**Si $A=D$**, la igualdad de partes impares está descartada. Se tiene $w=(D+1)k,\ p=(D-1)k$. Si $D\ge4$ y $k>1$, la pureza de p fuerza $D-1,k<t$, imposible por la altura. Para $k=1$ el caso M de §3 da la contradicción, pues $D-1$ es primo por pureza y altura. Si $D=2$, $p=k$ es primo grande. El testigo $2p$ es interior y su otra marca p no puede tener otro testigo puro, pues el coeficiente ha de ser uno. Esto excluye el camino.

**Si $A>D$**, entonces $p<w$ y se estudiarán los caminos. La longitud uno es imposible porque $z\le (D-1)N/D$ y $I_A$ queda más arriba. En las secciones siguientes sólo se requiere lo demostrado hasta aquí salvo el caso de caminos largos, que se tratará de manera independiente.

## 5. Camino de longitud dos con $A>D$

El segundo puro $Fq$ es superior. Se tiene
$$
 z=(A+\sigma)p,\qquad z'=(A-\sigma)p=(F-1)q\in I_F,\qquad
 p=(F-1)/g,\quad q=(A-\sigma)/g,
$$
por (1). En particular $F\ge4$. Los signos de z y de la colisión son opuestos. Se tiene
$$
          N-z < 2N/(F+1)+2N/(A+1),\qquad N-z\ge N/D            \tag{3}
$$
porque $A p$ es interior.

**Si $F>D$**, entonces $z<z'$ y $\sigma=-1$. Por (3) uno entre A y F debe ser $2D$, pues si ambos fueran al menos $4D$ la cota superior sería menor que $N/D$. Si $A=2D$, se tiene $D-1\mid p$ por coprimalidad con $A-1$. Por (1) y resta $p\ge(2A-1)/3>D-1$. Además p es primo, pues $A p\ge y/3$ y $p\ge(2A-1)/3$ implican $p>t^2$. Por ello $D=2$, pero entonces $y=6p$ y $A p=4p$ se prohíben por diferencia $2p$.

Si $F=2D$, tenemos $D-1\mid A-1$ por coprimalidad con $F-1$. Como
$$
 \frac{(F-1)(A-1)}{(F+1)(A+1)}
        <\frac zN\le 1-\frac2F ,
$$
resulta $A<F^2-F-1$. Esto descarta $D=2$ por la altura, pues $p\le F-1$. Para $D\ge4$ el exponente de D divide al de A. Siendo $A>D$, necesariamente $A=D^2$ (pues $D^3\ge F^2$). Pero $y=D(D+1)p$ y $A p=D^2p$ se prohíben por diferencia $Dp$.

**Si $F=D$**, entonces $g\mid A+\sigma$ por $z=(D-1)w$ y $g\mid A-\sigma$ por la colisión. Así $g=1,\ w=A+\sigma,\ q=A-\sigma$. La altura y $D<A$ implican $A>(100t)^{10}$ y q primo. Se aplica el caso M o F de §3.

**Si $F<D$**, vale (2) por la igualdad de z. En la segunda alternativa de (2), $A=F^{2j+1}$ con $j\ge1$, $\sigma=1$. Entonces $g=\gcd(A-1,F-1)=F-1$, lo que daría $p=1$. En la primera alternativa se tiene
$$
          A=D^k,\quad k\ge2,\quad \sigma=-1,\quad
          L=(A-1)/(D-1),\quad w=Lp,\quad 3\le p\le F-1<D-1.
$$
El caso $k=2$ da el conflicto por diferencia $Dp$ de antes. Para $k\ge3$ tenemos $A>(100t)^{10}$ por $p<D\le A^{1/3}$ y $A p\ge y/3$. Como $z<z'\in I_F$, la marca z queda por debajo de $I_D$ y el par y es interior. En particular los dos vecinos
$$
                        y\pm L=(Dp\pm1)L                       \tag{4}
$$
están en rango y $L>t$. A continuación descartamos que ambos tengan testigos puros.

## 6. Obstrucción simultánea en (4)

Escribir $A=2^a$, $D=2^d$. Para cada signo de (4) un testigo puro $Bv$ exigiría
$$
                 (B+\delta)v=(Dp\pm1)L .
$$
Se tiene $B<A^{4/3}$ ya que $v\ge3$, $p<D/2$, $D\ge8$ y $L=(A-1)/(D-1)$. Poner $b=\log_2 B$. Si $B=A,\delta=-1$, sería necesario $D-1\mid Dp\pm1$, imposible pues $3\le p<D-2$. Si $B=\sqrt A=C$ y $\delta=1$, hay dos casos.

* Para k par, $D-1\mid C-1$, luego $v=(Dp\pm1)(C-1)/(D-1)$. El segundo factor supera t pues $D\le A^{1/4}$ y $C=\sqrt A$. Es un divisor propio.
* Para k impar se requiere $D=H^2$, $C=H^k$. En ese caso
$$
                     v=\frac{Dp\pm1}{H+1}\frac{C-1}{H-1}.
$$
El segundo factor es un entero coprimo con $H+1$ por la suma alternada con k impar. Por tanto el primero es entero y mayor que uno, mientras el segundo supera t por $H\le A^{1/6}$. De nuevo se viola la pureza.

Falta considerar $b=a/2$ con signo negativo antes de acotar el mcd. **En este caso** $B=C=\sqrt A$ y se tiene $G=C-1$. Para k par, $v=(Dp\pm1)(C+1)/(D-1)$ y $\gcd(C+1,D-1)=1$, de modo que $D-1\mid Dp\pm1$, imposible. Para k impar, $v=((Dp\pm1)/(H-1))((C+1)/(H+1))$, con H como antes. El segundo factor es entero y coprimo con $H-1$ por sustitución de uno en la suma alternada de k términos. Se contradice la pureza como antes. En todos los casos que quedan se cumple $G=\gcd(A-1,B+\delta)\le A^{1/3}+1$. Para $b=a$ con signo positivo $G=1$. Para el resto de b se tiene $\gcd(a,b)\le a/3$ por $b<4a/3$, lo que justifica la cota.

Ahora $L/\gcd(L,B+\delta)$ divide a v y es al menos $L/(A^{1/3}+1)>t^2$. Por ello v es primo, coincide con ese cociente y divide a L. Si los dos primos v de (4) fueran distintos, L dividiría al mínimo común múltiplo de los dos G. Pero cada G con $\gcd(a,b)=a/3$ divide $2^{a/3}-1$ por §2. En los otros casos $G\le A^{1/4}+1$. Así el mcm es a lo sumo $(A^{1/3}+1)(A^{1/4}+1)<L$, pues $L\ge A^{2/3}$ y $A>(100t)^{10}$. Ambos primos son iguales.

Al dividir (4) por ese mismo primo, los coeficientes $B+\delta$ quedan en razón $(Dp+1)/(Dp-1)$ y el menor es al menos $Dp-1\ge23$. No pueden corresponder a dos potencias distintas, pues para $B\ge16$ se tiene $(2B-1)/(B+1)\ge31/17>25/23$. Con la misma potencia, la diferencia de los coeficientes sólo puede ser dos. Entonces $L=v$ y $B=Dp$, imposible por $p>1$ impar.

## 7. Caminos de tres o cuatro puros

En un camino de tres, tomemos su término central. Como en [caminos](caminos.md), es de tipo I si sus dos vecinos tienen parte diádica mayor y de tipo II si la tienen menor. No hay otro caso.

**Centro de tipo I.** Por [puros §2](puros.md) el centro es $V(E+\eta)$ con $4\le V\le3t+1$, $E+\eta$ primo y vecinos $E(V-1),E(V+1)$. Por altura $E>(100t)^{10}$. Sólo el segundo vecino puede ser superior y eso fuerza $\eta=-1$. Tenemos
$$
 E(V+1)\le N<(E+1)(V+1),\qquad z=(E+1)(V-1)\in I_V.
$$
La inclusión sigue por $V\le E$. Entonces $D\ge V$. Si $D=V$, $w=E+1$ y rige el caso M. Si $D>V$, el lema de producto de §2 con $F=V,A=E,\sigma=1$ exige $E=V^{2j+1}$, $j\ge1$, imposible por la primalidad de $E-1$.

**Centro de tipo II.** Es $E u$ con dos vecinos de partes diádicas menores. Como (1) da $u\le E/2+1$, se tiene $E>(100t)^{10}$. El lema de los dos lados menores se aplica a las dos marcas. Escribir $r=(E+1)/3$. En el caso $u=3$ el vecino de parte impar r tiene coeficiente nueve, necesariamente $8+1$, y no puede ser superior. Por tanto el superior es $4(E-1)$ con coeficiente tres, y $z=7r$. En el caso $u=5$ el vecino de parte impar $E-1$ tiene coeficiente cinco, necesariamente $4+1$. El superior es $16r$ y $z=3(E-1)$.

**Cuatro términos.** Los dos internos son uno de cada tipo. Usando el lema de los dos lados menores en el de tipo II y la clasificación de tipo I en el otro, se tiene como antes $E-1$ y $r=(E+1)/3$ primos, y los tres centrales de la configuración de tipo I son $3E,4(E-1),5E$. En detalle, en $V(E+\eta)$ sólo es admisible el signo negativo pues $E+1$ es compuesto. El vecino común $E(V\pm1)$ tiene parte impar tres o cinco y $V\ge4$, luego $V=4$. Si se prolonga por $3E$ sólo se agrega el extremo $8r$. No es superior porque $N\ge 5E>9r$, luego se termina en $5E$ y $z=7r$. Si se prolonga por $5E$ sólo se agrega $16r$. Como $3E$ no puede ser superior, se termina en $16r$ y $z=3(E+1)=9r$.

**Tres valores finales.** Cuando $z=7r$ se tiene $N<6E$ por las posibilidades anteriores, y $D\le y/3<2E$. Como el orden de dos módulo r es $2e$, no se tiene $r\mid D-1$. Así $D-1\mid7$. Con $D=8$ se recupera el puro $8r$, y con $D=2$ el caso $14r$ de §3.

Para $z=3(E-1)$ o $9r$ se tiene $16r\le N<17r$. En ambos casos $z>N/2$, luego $D>2$, y $D<2E$ como antes. Para $z=3(E-1)$, si $D-1$ contiene al primo $E-1$, por orden e sólo es posible $D=E$, lo que da $w=3$. Si no, $D-1\mid 3$, luego $D=4$ y $w=E-1$. Ninguna de estas partes impares es impura. Para $z=9r$ se tiene $D-1\mid9$ por el orden $2e$, luego $D=4$ y $w=E+1$. Es el caso M. Se agotan las posibilidades y queda probado el teorema.

Esta reducción no descarta que dos impuros tengan una marca en común fuera de los caminos con superior. Para aplicar el resultado al máximo sin restringir falta excluir o clasificar esas interacciones.

## 8. Una versión con varios impuros

Retengamos la hipótesis estricta del corolario. Dado un conjunto no vacío Y de impuros por encima del umbral, consideremos los siguientes objetos, cada uno con un conjunto de marcas.

1. Cada impar que es vecino de Y y no toca a ningún puro forma un objeto por sí solo, con una marca.
2. Cada componente de puros sin superior que toca a Y es un objeto con todas sus marcas. Por altura todas esas componentes son caminos de tamaño a lo sumo cuatro.

Las marcas de objetos diferentes son disjuntas. Seleccionar sólo objetos cuyas marcas no tocan **ningún impuro fuera de Y**. Si hay m seleccionados, se tiene $m<|Y|$. En efecto, quitar Y y los puros de esos objetos, digamos s puros. El conjunto de vecinos perdidos incluye todas sus $m+s$ marcas por [caminos](caminos.md), pues otros puros no pueden tocarlas y los libres no tocan a ningún impar. La hipótesis estricta da $m+s<|Y|+s$. En particular **cada** objeto alcanzado al elegir $Y=\{y\}$ para un impuro alto tiene que tocar a otro impuro. El teorema garantiza que se alcanza alguno.

[P635Mixed](../../lean/Erdos/P635Mixed.lean) verifica la comparación de cardinales para objetos con marcas disjuntas y su consecuencia unitaria, la separación de dos potencias en §2, la congruencia final del caso F, el límite en A y el conflicto en el caso cuadrado de §5 y la separación de la pareja final en §6. La descomposición, los mcd, las condiciones de altura y la clasificación completa no se formalizaron.

**Experimento.** El [programa](../../experiments/635/residual.cpp) relaja el conjunto independiente a todos los puros, de cualquier altura, y recorre sus marcas desde los superiores sin limitar la longitud del camino. El número de vecinos que deja sin alcanzar es una cota inferior para el número sin cubrir en cualquier elección independiente. El histograma da las cantidades de impuros con cero, uno, dos o al menos tres vecinos sin alcanzar. La columna de repeticiones cuenta las reapariciones de un mismo vecino entre los casos con un único vecino sin alcanzar. No distingue dos marcas de un mismo camino sin superior ni verifica que la cobertura relajada pueda realizarse. [Salida](../../experiments/635/residual.txt). Para $N=360,t=20$ incluso aparecen cero vecinos sin alcanzar. Para $N=10^6$ en las tres muestras el mínimo es al menos dos. No se deduce un resultado uniforme de estas cuentas.

Reproducir desde la raíz, con un compilador C++17.

```sh
c++ -std=c++17 -O3 experiments/635/residual.cpp -o residual635
for n in 360 4096 65536 1000000; do
  for t in 2 6 20; do ./residual635 "$n" "$t"; done
done
```

Lecturas adversariales de los [casos iniciales](../review-635-dos-lados.md), el [camino de dos](../review-635-dos.md) y los [caminos largos](../review-635-largos.md). No constituyen una revisión humana.
