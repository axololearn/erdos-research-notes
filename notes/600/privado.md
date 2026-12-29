# Levantamientos para índices mayores cuando cada triángulo tiene lado privado

29 de diciembre de 2026 UTC. Escribimos r para el número **máximo permitido** de testigos de una arista en el grafo de partida. Una arista con un solo testigo es privada y las demás son múltiples.

**Proposición.** Si $r\ge3$, G es admisible para $F_{r+1}(n)$ y cada triángulo de G tiene alguna arista privada, hay sobre $V(G)\times\mathbf F_2$ un grafo admisible para $F_r(2n)$ con al menos
$$
                       \left(2+\frac4{3(r+2)}\right)|E(G)|
$$
aristas, todas proyectadas a aristas de G. El levantamiento es invariante por traslación simultánea de los índices.

No se impone ninguna restricción sobre qué aristas del grafo original pueden estar próximas en vértices. La condición sobre lados privados excluye por ejemplo las superficies trianguladas con todas las aristas en dos caras. Por tanto la proposición no compara máximos arbitrarios.

## Qué triángulos omitir

Construir un grafo auxiliar J cuyos vértices son las aristas múltiples. Dos de ellas están unidas cuando aparecen en el mismo triángulo. Es simple y sus aristas corresponden exactamente a los triángulos con dos lados múltiples. Para cada vértice v de J poner $d_v=\deg_J(v)$ y $u_v$ igual al número de triángulos en que v es el único lado múltiple. Entonces $2\le d_v+u_v\le r$.

Llamar D al conjunto de v con $d_v+u_v=r$ y $u_v\le1$. En $J[D]$ tomar un emparejamiento máximo de tamaño M, dejar U como conjunto de vértices de D sin emparejar y llamar N a los vértices de J fuera de D. Se desea retirar una arista incidente a cada v de D, conservando al menos una cuando $u_v=0$. Primero retirar el emparejamiento. La segunda tanda consiste en retirar una arista más desde cada v de U, que es independiente por maximalidad.

Para justificar la elección, cada vecino w de U dispone de tantas plazas como aristas suyas pueden retirarse todavía. De sus $d_w$ plazas iniciales se descuenta una si ya está emparejado y otra si $u_w=0$. Si $u_w=0$ y w está emparejado, el número de plazas es $r-2\ge (r-1)/2$, y tiene a lo sumo $r-1$ vecinos en U. Si $u_w=0$ y no está emparejado, tiene $d_w-1\ge d_w/2$ plazas. En los demás casos las plazas alcanzan para todos los vecinos en U. Todo subconjunto W de U envía al menos $(r-1)|W|$ aristas hacia sus vecinos, quienes por tanto tienen en conjunto al menos $|W|$ plazas. Por el teorema de Hall aplicado a las copias de cada vecino, existe la asignación. Las aristas retiradas son distintas y su número es $M+|U|$.

Además
$$
         (r-1)|U|\le (r-1)M+r|N|-u_N,\qquad u_N=\sum_{v\in N}u_v.
$$
En efecto, cada pareja emparejada recibe a lo sumo $r-1$ aristas de U. Si los dos extremos reciben alguna, todas proceden de un único vértice de U o se podría aumentar el emparejamiento sustituyendo una arista por dos. En ese caso son dos a lo sumo. Si sólo uno recibe, se usa su cota de grado. El aporte de N se acota por $\sum_{v\in N}(r-u_v)$.

## Listas de signos

En cada arista xy de G, una lista $L_{xy}\subseteq\mathbf F_2$ indica que se unen las copias de índices i y j con $i+j\in L_{xy}$. Cada signo cuenta por dos aristas. Todas las múltiples reciben los dos signos. Los demás signos se fijan triángulo por triángulo.

* En los triángulos con dos lados múltiples se asigna al lado privado la lista vacía si se retiró la arista correspondiente de J, y un solo signo en otro caso. Cada arista levantada sobre la privada tiene dos testigos, admisibles porque $r-1\ge2$. Cada par sobre una múltiple recibe exactamente un testigo en un triángulo conservado de este tipo.
* En un triángulo con un único lado múltiple v dar dos signos a una privada y uno a la otra. Sobre v esto aporta un testigo a cada par y las privadas tienen uno o dos. Si $u_v\ge2$, hacer una excepción en dos de estos triángulos, dando sólo un signo a cada privada. Las dos sumas de signos privados, una por triángulo, se eligen distintas. De ese modo entre ambos triángulos cada par sobre v recibe exactamente un testigo. Las privadas levantadas tienen uno.
* Si los tres lados son privados, usar las tres listas completas. Cada arista levantada tiene dos testigos.

Sobre cada múltiple con $u_v\le1$ se reciben tantos testigos como $d_v+u_v$ menos las retiradas incidentes, entre uno y $r-1$ por construcción. Cuando $u_v\ge2$ se descuenta además uno, y se cumplen los dos topes incluso retirando todas las incidencias de J. Todo triángulo observado se proyecta a uno de los ya contabilizados.

## Cuenta

Poner $h=2M+|U|+|N|$, $u_D=\sum_{v\in D}u_v$, $p=\sum_{v\in N}\max(u_v-2,0)$ y k igual al número de triángulos de tres privadas. Respecto de un signo por arista original, las múltiples aportan h signos adicionales y las retiradas cuestan $M+|U|$. Los triángulos con una sola múltiple aportan al menos $u_D+p$ signos adicionales. Los de tres privadas aportan $3k$. El excedente B de signos cumple por tanto
$$
 B\ge M+|N|+u_D+p+3k.
$$
Por otro lado $m=|E(G)|=h+|E(J)|+2(u_D+u_N)+3k$. Sumando grados en J,
$$
 2m\le(r+2)h+3u_N+3u_D+6k.
$$
De la desigualdad para U se deduce $(r-1)h\le3(r-1)M+(2r-1)|N|-u_N$, luego
$$
 2(r-1)m\le3(r+2)(r-1)M+(r+2)(2r-1)|N|+(2r-5)u_N
                       +3(r-1)u_D+6(r-1)k.
$$
Usar $u_N\le 2|N|+p$. El margen en el coeficiente de $|N|$ es
$$
 3(r+2)(r-1)-(r+2)(2r-1)-2(2r-5)=r^2-4r+6>0.
$$
Cada otro coeficiente queda también dentro del presupuesto $3(r+2)(r-1)B$. Así $2m\le 3(r+2)B$. Hay $2(m+B)$ aristas levantadas, como se quería.
