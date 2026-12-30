# Hasta cinco primos distintos y exponentes arbitrarios

30 de diciembre de 2026 UTC. [Fuentes](frontera.md) y [criterio para ocho primos sin repetir](ocho.md). Esta prueba usa aritmética entera y una enumeración finita que certifica familias infinitas. Comparte con el caso de ocho el cálculo del intervalo central.

**Proposición.** Si n es impar, su suma de divisores propios supera n y tiene a lo sumo cinco primos distintos, entonces n es suma de divisores propios distintos. Se permiten todas las potencias.

Para cada entero m sean $S(m)=\sigma(m)-m$ y $B(m)$ el conjunto de sumas de subconjuntos de los divisores propios. Al incluir el cero, $B(m)$ tiene extremos 0 y $S(m)$ y es simétrico entre ellos. El exceso $S(m)-m$ es representable exactamente cuando m lo es, por complementación. La representación de m implica una de cada múltiplo de m, por dilatación. Un número con representación se llama aquí semiperfecto.

## 1. Aumentar exponentes de una semilla

Usamos el certificado $(L,g)$ de [§1 de ocho](ocho.md) con $1\le L\le m$. El intervalo central de $B(m)$ entre L y $S(m)-L$ tiene longitud $T=S(m)-2L+1\ge1$, y la distancia máxima entre elementos consecutivos de $B(m)$ es a lo sumo g.

Sea $m=uh$, con $u=p^a$, $a\ge1$, p primo y $p\nmid h$. Al multiplicar m por p se añaden a los divisores propios previos m y los números $pu\,d$ con d divisor propio de h. Es suficiente que, en orden creciente de estos d,
$$
 pu\left(d-\sum_{d'<d} d'\right)\le T,\qquad pu S(h)+T\ge m.       \tag{1}
$$
La suma es sobre divisores propios de h. En efecto se parte del intervalo central y se toma cada sumando adicional en ese orden, con m al final. La longitud anterior siempre iguala o supera la nueva traslación, luego en cada paso queda un intervalo de longitud aumentada exactamente en ese sumando. Los valores bajos anteriores de $B(m)$ permanecen. Con la simetría en el nuevo total se conservan L y g.

Lo importante es que las pruebas (1) para varios primos de m sirven simultáneamente para **todos** los aumentos futuros de esos exponentes, sin cota. Al multiplicar m por cualquier primo q ya presente, $\sigma(qm)\ge q\sigma(m)$ y por tanto $T(qm)\ge qT(m)$ para L fijo. Si $q=p$, el lado izquierdo se multiplica por p y el conjunto de d queda igual. Si $q\ne p$, los divisores propios de $qh$ contienen a q veces los de h. Para cada uno de éstos basta multiplicar la cuenta por q. Los demás son divisores de la parte de h coprima con q y valen a lo sumo $h/q$. Podemos tomarlos después de la lista multiplicada por q, pues $S(h)\ge h/q$ por ser $h/q$ un divisor propio. Ese orden basta y asegura también el criterio para la lista ordenada, ya que intercambiar dos sumandos en orden decreciente por su orden creciente conserva las desigualdades. La segunda desigualdad de (1) persiste por $S(qh)\ge qS(h)$. Esto prueba el aserto por inducción simultánea.

## 2. Un último primo

Sea M cualquier producto después de los aumentos en §1 y sea r un primo ausente. Los divisores propios de $Mr^{b+1}$ son los divisores de M, incluido M, y r veces los divisores propios de $Mr^b$, en unión disjunta. Supongamos
$$
                  rg\le T(m),\qquad m\le T(m)+3S(m).               \tag{2}
$$
El mismo par de desigualdades vale con M por el crecimiento indicado en §1. A partir de $b=0$, trasladamos el intervalo central de $B(M)$ por los elementos de $rB(Mr^b)$, en orden. Por la hipótesis inductiva las distancias son a lo sumo $rg$, así que el intervalo obtenido tiene longitud $T(M)+r S(Mr^b)\ge M$ por (2), pues $r\ge3$ y $S(Mr^b)\ge S(M)$. Se le une su traslación por M. Como antes se conservan el extremo inferior L y la cota g de huecos por simetría e inclusión de los valores bajos. Esto vale para cualquier b.

## 3. Recorrido del árbol

El [programa](../../experiments/470/cinco.py) empieza en $m=1$. En cada nodo tenemos algunos primos en orden, con exponente fijo o acotado sólo inferiormente por un entero positivo. Llamamos m al producto mínimo, $a=\sigma(m)$ y $A/B$ a una cota superior de $\sigma(M)/M$ para cualquier realización M. Se multiplica el factor exacto $\sigma(u)/u$ de las potencias fijas y $p/(p-1)$ de las variables. Quedan hasta t primos distintos mayores que los anteriores.

* Si $a\ge2m$ se comprueba directamente que el exceso de m es representable y se termina la rama.
* Si $A/B$ por el producto de $q/(q-1)$ de los t menores primos siguientes no supera dos, no puede haber abundancia estricta. Esto incluye el caso $t=0$ con producto vacío.
* Cuando $t=1$ y $A<2B$, todo último primo r que permite abundancia estricta satisface $r\le U=\lfloor(2B-1)/(2B-A)\rfloor$ por la condición $Ar>2B(r-1)$. Sin ese primo no hay abundancia. Si hay un certificado que cumple (1) para todos los exponentes variables y (2) con $r=U$, aplicamos §2. Cualquier exceso positivo al menos L queda en el intervalo central, porque el número representado es al menos L. Para los menores usamos
$$
                G=\gcd\left(2m,\prod_{u\ {\rm fija}}\sigma(u)\right).
$$
Por multiplicatividad todo exceso es múltiplo de G. Si cada múltiplo positivo inferior a L ya aparece en $B(m)$, se cierra la rama. Si falta alguno, aún podemos eliminar todos los $r\le (a-L)/(2m-a)$. En efecto el exceso de $mr$ es $a-r(2m-a)$ y una vez positivo no disminuye en ningún múltiplo, al ser no decreciente la razón de abundancia.
* Si falta decidir, o se divide un exponente variable en su valor mínimo actual y la cola restante, o se ramifica por el siguiente primo r poniendo su exponente inicialmente variable desde uno. La primera opción no omite ningún valor. La segunda sólo se usa con $A<2B$, de modo que es obligatorio un primo más. Se recorre la franja aún posible después del corte anterior, si lo hubo. Sin corte, se avanza hasta que el producto de los t factores máximos ya no permite abundancia, lo que vale igualmente para todo primer primo mayor.

La decisión entre ramificaciones es de coste. La ejecución completa es la justificación de que el árbol particular termina. La criba hasta 200000 aporta primos para listas contiguas y divisores de prueba. No limita el tamaño de los factores finales, y agotarla sin justificación da error. El cálculo de B usa la máscara y la extensión al intervalo de [§4 de ocho](ocho.md), incluidas sus comprobaciones. La [salida](../../experiments/470/cinco.txt) consta de 35755 nodos, 6507 comprobaciones de semiperfección, 3383 cierres completos en el último primo y 3253 recorridos de la franja final. Se reproduce desde la raíz con `python3 -B experiments/470/cinco.py`. Son recuentos de nodos, no de enteros. El argumento no da un límite uniforme en el número de primos distintos.
