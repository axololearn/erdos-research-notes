# Revisión de contactos y reparación con cinco aristas

29 de diciembre de 2026 UTC. [Contactos](64/contactos.md), versión inicial con hexágonos auxiliares. [Programa](../experiments/64/contactos.py).

## 1. Objeción invalidante en la versión inicial

El argumento de seis contactos en el [original de Martínez, II](https://erdosproblemaday.com/submission/4hyu57) y en la versión inicial local no justifica la cota. En cada vértice del hexágono de palabras las dos aristas comparten la palabra de j bits de ese lado. Su solapamiento adicional es **al menos j**. La separación antes de j sólo se da en el otro lado, donde sus dos palabras difieren. Las uniones dentro de los seis subárboles indicados darían por tanto longitud a lo sumo $6k-12j$, fuera del intervalo alegado. No he deducido de esto la falsedad del teorema.

Al desactivar esa mejora en el código inicial obtuve para las cuatro primeras bandas de la cola 30503968, 6815545, 2896 y 170 milmillonésimas, insuficientes.

## 2. Sustitución propuesta al autor del ensayo

En $65\le d\le85$ trabajar donde $k=d-h=42$, con prefijos de suma h ya fijados. Sea $j=\lfloor(d+5)/8\rfloor$, entre ocho y once. Usar un bipartito con 32 palabras adicionales de **cinco** bits por lado y una arista por contacto, conservando multiplicidad. Un código que ya terminó se rellena de ceros y sólo admite un contacto por ese lado y palabra. Cada par de palabras recibe a lo sumo $U(h+10)$ aristas. Las aristas que por un lado tienen una misma palabra de **j** bits son a lo sumo $U(h+j)$ porque el otro lado mantiene su prefijo inicial.

Podar sucesivamente grados a lo sumo $D=2U(h+10)+U(h+j)$. Si queda algo, construir ávidamente un camino simple de cinco aristas. Al prolongar en un extremo, se descartan dos vértices anteriores del lado opuesto como máximo y, en el lado compartido, la palabra de j bits de la última arista. Su coste total es a lo sumo D. Así los solapamientos adicionales en los cuatro vértices internos se sitúan entre cinco y $j-1$.

Unir los contactos en esos cuatro subárboles y los extremos por la bifurcación original. Las dos conexiones internas de cada lado discurren por subárboles distintos de palabras de cinco bits. El tercer brazo de cada lado asciende por otra palabra y se mantiene disjunto de esas conexiones. Se obtiene un ciclo simple, aun admitiendo uniones de longitud cero. Su longitud está entre $d+4k-8(j-1)$ y $d+4k-40$. El primer extremo excede $512/3$ y el segundo es menor que 256. Es imposible. Luego se puede imponer
$$
                  U(h)\le64(2U(h+10)+U(h+j)).
$$
Con esta única regla en k igual a 42 en reemplazo de todos los usos de seis contactos obtuve 6696692 milmillonésimas en 65 a 85, con la tabla inicial de descuentos. Remití al autor el cálculo y la prueba.

## 3. Resto del código inicial

La tabla de descuentos hasta 85 concuerda con las ramas de allowance. La aproximación por décimas potencias es por exceso. La búsqueda de un umbral entre los cinco siguientes y, si no aparece, usar h+6, es válida por la prueba de las celdas delgadas. En las dos bandas iniciales la normalización a prefijos de suma constante conserva las sumas de solapamientos y sus comparaciones dentro de cada lado. Los tipos de cada pivote siguen entrando como una clique. El techo previo al agotar el presupuesto es válido por la separación de una longitud. La regla de propagación retiene un superconjunto de los tipos todavía posibles al alcanzar el objetivo. La inspección fue de las fórmulas y la lógica de las podas, sin repetir toda la ejecución ni verificar las hipótesis de piezas de Martínez I.

### Comprobación tras la corrección

He releído §2 corregido. El empalme del camino de cinco contactos, los rangos de bits y el término de poda corresponden a la reparación anterior. Para la cola con $Q(d)=\lfloor(8d-76)/15\rfloor$ se usa $(1+t)/t<3$ y $1/2-8/150=67/150$. Al elevar el producto de bases a 600 aparecen exactamente 225 y 268 como exponentes. Reejecuté check_tail y obtuve 6696692, 1773857, 300, 170 y 341 y la comparación estricta final. No veo objeción pendiente al argumento de contactos corregido, con el alcance indicado en §3 de este dictamen.
