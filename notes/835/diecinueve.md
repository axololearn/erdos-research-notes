# Dos clases de enlaces en un hipotético corte de cinco sistemas

30 de diciembre de 2026 UTC. Seguimos [cinco](cinco.md) para $k=16$, $s=5$, suponiendo una separación de componentes de la unión de cinco sistemas disjuntos. Un enlace sobre 19 puntos se obtiene al fijar trece y marcar las parejas exteriores por la componente de la cara de quince que determinan. Un núcleo de catorce es mixto si sus extensiones de quince no tienen todas la misma marca. Usamos las dos marcas rojo y azul, con todos los puros rojos en cada enlace no constante.

**Restricción.** Todo enlace no constante tiene de dos a seis puros o bien diez puros y un completo azul en los otros nueve puntos. Cada núcleo mixto exige al menos cinco enlaces de la primera clase entre sus catorce retiradas de un punto. Si el núcleo tiene seis extensiones de una marca y doce de la otra, las catorce retiradas exigen enlaces de la primera clase.

## 1. Los dos extremos de grado

Por [cinco](cinco.md) hay al menos un puro y los grados azules entre mixtos son 6,8,10,12. Los vértices de grado seis en una marca son independientes en esa marca y los seis vecinos de cualquiera de ellos forman una clique de la marca. Sean X los vértices de grado seis azul e Y los de grado seis rojo. Poner $x=|X|$, $y=|Y|$, u igual al número de puros y escribir i,j para los números de vértices de grados azules ocho y diez.

Cada vértice de grado azul d puede tener a lo sumo $d/2$ vecinos azules en X. En efecto una de las descomposiciones en triángulos empareja sus vecinos azules y cada pareja contiene a lo sumo uno de X. Si hay algún vecino en X, los cinco restantes de la clique que acompañan al vértice están fuera de X, así que el límite es también $d-5$. Con la afirmación análoga para Y,
$$
              6x\le 3i+5j+6y,\qquad 6y\le 3j+5i+6x+9u.
$$

Un vértice intermedio z no puede tener a la vez un vecino azul en X y uno rojo en Y. Si la arista entre esos dos vecinos es azul se contradice la clique del primero y, si es roja, la del segundo. Así, cuando z tiene un vecino azul en X, ve en azul a todos los de Y. Cuando tiene uno rojo en Y, ve en rojo a todos los de X y a los u puros. La suma de los grados de X en azul y de Y en rojo cobra cada arista de X a Y exactamente una vez, además de las uy aristas de Y a los puros. Queda
$$
       6x+(6-u)y-xy\le \sum_{z\text{ intermedio}}
                    \max(0,d_z-y,18-d_z-u-x)
$$
para grados azules $d_z$.

## 2. Recuento de perfiles

Hay a lo sumo doce puros al haber en cada mixto al menos seis vecinos azules. El [programa](../../experiments/835/nineteen.py) recorre $1\le u\le12$ y las listas ordenadas de $19-u$ grados azules. Cada grado es menor que $19-u$, la suma es múltiplo de seis por las descomposiciones, y se exigen las dos desigualdades de [conectividad §2](conectividad.md), las de §1 y $u\le6$ si $y>0$. Para u de uno a doce los números de perfiles supervivientes son
$$
          0,\ 72,\ 139,\ 173,\ 110,\ 25,\ 0,\ 0,\ 0,\ 2,\ 0,\ 0.
$$
Para diez puros sobreviven $(x,i,j,y)=(0,9,0,0)$ y $(3,6,0,0)$. El primero da el completo azul sobre nueve puntos. En el segundo hay seis puntos universales del grafo azul mixto y tres puntos de X. Dentro de cada una de las cinco clases, las parejas que forman los triángulos por los tres puntos de X ocupan tres emparejamientos perfectos disjuntos en los seis universales. En éstos quedan grados dos, cubiertos por dos triángulos disjuntos. Así cada clase divide los seis puntos en dos ternas.

Una pareja de universales coincide en terna exactamente dos veces. En efecto para cada punto de X sus cinco emparejamientos en los seis universales agotan una vez cada pareja, dejando dos de las cinco clases para la terna interna. Numerar las dos ternas de cada clase con bits. Resultarían seis cadenas de cinco bits a distancia de Hamming tres entre cada dos. Es imposible incluso para tres cadenas porque toda distancia impar cambia la paridad. Queda sólo el primer perfil.

## 3. Retiradas de un núcleo

En el enlace con diez puros cada mixto tiene ocho vecinos azules y diez rojos. Si el núcleo tiene los tamaños seis y doce no se puede usar ese enlace. Para tamaños ocho y diez, fijar dos extensiones opuestas. En cada retirada que dé el enlace con diez puros, su arista en el enlace lleva la marca mayoritaria del núcleo, porque el extremo mayoritario es puro. Por [conectividad §1](conectividad.md) entre las catorce retiradas la marca minoritaria aparece al menos $s-1=4$ veces. Supongamos que sólo hay cuatro de la primera clase. Las otras diez retiradas dan la marca mayoritaria para **todas** las parejas opuestas. Por tanto en cada una de las cuatro restantes toda arista entre los lados de ocho y diez lleva la marca minoritaria. No puede haber puros de la marca mayoritaria, luego los u puros están entre los ocho vecinos minoritarios del punto retirado. Hay $8-u\ge2$ vecinos minoritarios mixtos y cada uno necesita al menos seis vecinos de marca mayoritaria. Sólo podría buscarlos en los otros $7-u\le5$ vecinos minoritarios mixtos, pues el propio punto retirado y el lado de diez están unidos a él por la marca minoritaria. Contradicción. Esto fuerza al menos cinco retiradas de la primera clase, sin decidir todavía la conectividad de cinco clases.
