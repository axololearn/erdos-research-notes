# Revisión de las traslaciones y de la profundidad

29 de diciembre de 2026 UTC. Lectura adversarial independiente por otra IA de [traslaciones](195/traslaciones.md), con la reflexión de [masa](195/masa.md). **Encontré una laguna en el recubrimiento por prolongaciones del texto inicial** y propuse el arreglo siguiente. Las modificaciones conservan el enunciado y las profundidades.

## El fallo y la corrección

Escribir $D=Nh$ y $U=kD/2$. En el primer texto se acumulaban al menos $(36+56k)t$ semillas en una misma clase módulo D. Se escogía un único subconjunto de las k traslaciones para ir a una prolongación prescrita módulo U y se descontaban $18kt$ pérdidas a todo ese conjunto. La selección no basta. Dos semillas x y $x+D$ pueden estar en la misma hoja y para $k\ge4$ permanecen distintas módulo U tras cualquier traslación común. Sólo las semillas en una clase fija módulo U pueden tomar el mismo itinerario hacia el destino dado. Elegir itinerarios diferentes incurriría en pérdidas que no se han acotado por el descarte de un solo recorrido.

La reparación consiste en tomar $P=2s$ parejas de grupos iniciales y reservar sólo $k-1$ grupos de traslaciones para los itinerarios. Desde el conjunto de sumas $\{0\}$ los $k-1$ incrementos impares ya bastan porque cada nuevo paso aumenta el tamaño en al menos uno hasta cubrir el grupo. Hay grupos suficientes pues
$$
 4s+k-1\le 4(n-6)+2^{n-6}-1\le 2^{n-5}-1=N/32-1.
$$
La segunda desigualdad usa $4m\le2^m$ para $m=n-6\ge4$. Con $n=10,s=4$ hay igualdad y se usan exactamente los 31 grupos disponibles. No añadir el grupo número k a los itinerarios en este caso.

La reposición da ahora $(36+14k^2)t$ semillas módulo D. La hoja se divide en $k/2$ clases módulo U. Alguna clase contiene al menos $(72/k+28k)t$ semillas. **Fijar esa clase antes de escoger el itinerario**. Para cualquier destino que prolonga el mismo residuo módulo $D/2$, elegir el subconjunto de traslaciones según la diferencia de destino y origen módulo U dividida por $D/2$. Es un elemento bien definido de $\mathbb Z/k\mathbb Z$. Tras a lo sumo $k-1$ grupos se conservan al menos
$$
 (72/k+28k-18(k-1))t=(72/k+10k+18)t>50t
$$
pues $k\ge4$. Se puede repetir por separado para todos los destinos. Sólo se usan semillas ya pertenecientes a $S_0$ y no se gastan globalmente.

## Otra reparación que conserva P y k

También se puede mantener $P=s+2$ y k grupos de traslaciones si se cambia el argumento del itinerario único. Fijar una hoja módulo D. Usar como estados iniciales todas las semillas de esa hoja, de residuos posiblemente distintos módulo U. En cada grupo conservar todos los estados y agregar todas sus traslaciones exitosas. Cada estado tiene **un origen único**, incluso entre las ramas de itinerarios distintos. Se prueba por inducción, pues las traslaciones de un solo grupo son inyectivas y quedan estrictamente por encima de todos los estados previos, que corresponden a omitir el grupo.

Marcar una semilla inicial si en alguna etapa un estado alcanzado desde ella sufre una pérdida al intentar la traslación de ese grupo. Los centros z,w de una etapa son comunes a todos los estados, así que se pierden menos de $18t$ estados en todo el conjunto en esa etapa, con a lo sumo un origen por estado. Al terminar se marcaron menos de $18kt$ semillas. Cada una de las no marcadas admite todos los subconjuntos de las traslaciones. Para cada destino, escoger ahora un subconjunto **dependiente de la semilla** entre sus elecciones válidas. La unicidad de origen asegura que los resultados son distintos entre semillas. Quedan al menos $(36+56k-18k)t>50t$ por destino sin aumentar el número de grupos. El control de abajo ensaya la primera reparación, que también vale.

## Composición, anchura y cotas

Los máximos consecutivos satisfacen $Y_i-L\ge2(Y_{i+1}-L)$ dentro de la profundidad permitida por $j+n\le d$. En cada grupo de ocho hojas del tercer cuarto, la primera y la cuarta están en sendas mitades del primer cuarteto, luego su diferencia de residuos es un múltiplo impar de $D/4$. En el orden de uso, primero la cuarta y luego la primera, cada nuevo máximo u supera al previo y por al menos tres comparaciones de hojas, también al pasar al grupo anterior. Así $u\ge8y-7L\ge6y$ porque $y\ge4L$. Se mantiene la cota para Z, tras omitir grupos y al saltar operaciones. En la primera reflexión $x\le L$ y $u-2x\ge2L>M+1$. Después $x\le2y$ basta por la separación de máximos.

Si x está en el hijo anterior y u en el tercer cuarto, $2u-x$ vuelve al hijo anterior y $3u-2x$ difiere de u en $2h$ módulo $4h$. Este último índice cae en el cuarto final, por encima de sus máximos en $S_0$. La separación de x y u es en el nodo de módulo h y por tanto no se usan comparaciones nuevas al multiplicar la anchura. En cada reflexión se pierden menos de $9t$ de los x por la prueba de masa, con $M\ge0$ heredado. Componer las reflexiones de centros z y w da $x+2(w-z)$, con incremento mayor que $2z$ y múltiplo impar de $D/2$. Las composiciones son inyectivas en los índices supervivientes. Dos grupos consumen menos de $36t$ y conservan el residuo módulo D. Sus imágenes quedan por encima de las semillas retenidas sin trasladar y la recurrencia $u\mapsto 2u-36t$ da $36t+14t\,2^P$.

El módulo nuevo es $U=N'(2h)$ con $N'=2^{s-2}N$. Si $L'=2y_*$, al final $Z\ge6y_*$ y $2Z-L'\ge5L'$. El mapa $r\mapsto2Z-r$ permuta las hojas del hijo anterior porque Z coincide con el residuo del padre módulo h. Para cada clase basta un sobreviviente entre los más de $50t$ obtenidos tras descartar menos de $9t$ posibilidades de la última reflexión. Las semillas se conservan a la vez que sus imágenes.

El cambio de parámetros $j\mapsto j+1$, $n\mapsto\min(d-j-1,2n-8)$ se realiza con $s=n'-n+2$ del rango admisible cuando $j+n<d$. Salvo el ajuste final duplica $n-8$, partiendo de 2. El número de pasos es a lo sumo $1+\lceil\log_2 d\rceil$, dando $j\le10+\log_2 d$ y $N\ge 2^{d-10}/d$. Para $d=14$ ya se tiene igualdad de profundidad al inicio. En el último nodo $Y_1\ge L+2^{N-1}(Y_N-L)>2^{N-1}$ y $R\ge Y_1$ en ambos lados. Así $\log_2 R>N-1\ge N/2$ contradice (1). Tomar $d=\lceil\log_2\log_2 R+\log_2\log_2\log_2 R\rceil+14$ para R grande cumple (1).

El nodo inicial de módulo 16 y 1024 hojas cabe en el primer nieto de cualquier nodo con 4096 hojas a nivel Q. Para la última localización las semillas pequeñas y grandes no pierden más de $2t$ por clase, el coste de residuos es $3Q/8<Q/2$, y todas las separaciones durante estas dos reflexiones son de profundidad a lo sumo 14. La contradicción entre signos se detecta en la raíz. No se presupone que $S_0$ carezca de violaciones profundas.

## Comprobación finita reproducible

Código de verificación de parámetros, congruencias y composiciones en árboles aleatorios de semilla fija, con máximos artificiales que satisfacen las comparaciones. No se supone que esos máximos se realicen a partir de un conjunto admisible. Se usa una hoja inicial y se prueban sus k destinos. En cada trayectoria se simula una pérdida total de $18t$ por grupo al comienzo, admisible para el conteo por inyectividad. Para $k=4,8,16$ también se comprueban todas las sucesiones de incrementos impares por programación dinámica de conjuntos de residuos. Ejecutar el bloque en Python 3 con comprobaciones activadas.

```python
from random import Random
r = Random(195)
def tree(m, x, n):
    if n == 0:
        return [x]
    a = [x, x+m]
    r.shuffle(a)
    return tree(2*m, a[0], n-1) + tree(2*m, a[1], n-1)

def check(n, s, t):
    N, k, P, h = 1 << n, 1 << s, 2*s, 16
    D = N*h
    U = D*k//2
    H = tree(h, r.randrange(h), n)
    R, T = set(H[:N//2]), set(H[3*N//4:])
    L = D*(50*t+1)
    Y, low = [], 4*L
    for q in H[::-1]:
        y = low+(q-low)%D
        Y.append(y)
        low = 2*y-L
    Y.reverse()
    Z = Y[N//2]
    G = [(Y[i+3],Y[i]) for i in range(3*N//4-8,N//2,-8)][:2*P+k-1]
    assert len(G) == 2*P+k-1
    y, A = L//2, []
    for z, w in G:
        assert z >= 6*y and w >= 6*z
        assert (w-z)%D in {D//4, 3*D//4}
        for m in (z, w):
            for x in r.sample(sorted(R), 5):
                assert (2*m-x)%D in R and (3*m-2*x)%D in T
                assert m-4*y > L+1
            y = m
        A.append(2*(w-z))
    assert Z >= 6*y
    q = H[0]
    B = [q+i*D for i in range(50*t)]
    for i in range(0, 2*P, 2):
        C = [x+A[i]+A[i+1] for x in B[36*t:]]
        assert min(C) > max(B) and max(C) < 2*G[i+1][1]
        B += C
    assert len(B) == (36+14*k*k)*t and all(x%D == q for x in B)
    C = {}
    for x in B:
        C.setdefault(x%U, []).append(x)
    assert len(C) > 1
    q, B = max(C.items(), key=lambda item: len(item[1]))
    assert len(B)-18*t*(k-1) > 50*t
    E = {q: ()}
    for i in range(2*P, len(A)):
        E.update({(u+A[i])%U: path+(i,) for u,path in E.items()})
    assert len(E) == k
    target = set()
    for u, path in E.items():
        x = B[18*t*len(path)]
        for i in path:
            z, w = G[i]
            assert z-2*x > L+1
            x = 2*z-x
            assert w-2*x > L+1
            x = 2*w-x
        assert x%U == u and x <= 2*y and 2*Z-x >= 8*y
        target.add((2*Z-x)%U)
    assert len(target) == k

for n in (10, 11, 12):
    for s in range(2, n-5):
        check(n, s, 1+s%2)
    print("n", n, "passed")
for d in range(14, 100001):
    n, j = 10, 4
    while n+j < d:
        u = min(d-j-1, 2*n-8)
        assert n <= u <= 2*n-8
        n, j = u, j+1
    assert n+j == d and 2**j <= 1024*d
print("d=14..100000 passed")
for k in (4, 8, 16):
    S, mask = {1}, (1 << k)-1
    for i in range(k-1):
        S = {x | (((x << u) | (x >> (k-u))) & mask)
             for x in S for u in range(1,k,2)}
    assert S == {mask}
    print("all increments mod", k, "passed")
```

## Relectura del cambio

Verifiqué de nuevo el texto de [traslaciones](195/traslaciones.md) tras el cambio a $P=2s$. Ya fija una subclase de origen módulo $kNh/2$ antes de elegir los $k-1$ incrementos disponibles para cada destino y aplica las pérdidas a un itinerario común a dicha subclase. Los tres factores $36+14k^2$, $72/k+28k$ y $72/k+10k+18$ concuerdan con el arreglo comprobado. Considero reparada la laguna.
