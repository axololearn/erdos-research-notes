# Revisión adversarial de la obstrucción en una semirrecta

29 de diciembre de 2026 UTC. Lectura de IA de [semirrecta](195/semirrecta.md), SHA-256 **c9f707e3b99ead805286f831e2e1422799768cfe11858db1ab997d001e535ceb**, y [check_chains.py](../experiments/195/check_chains.py), SHA-256 **f192871154249a5d43a3042c24ac02084d365f0d2e80f361a3b28ab22180b04c**, incluidos los 33 fragmentos adjuntos. Sin revisión humana ni formalización.

**Dictamen.** No encuentro fallo en la demostración finita, su amplificación o las consecuencias para una sola semirrecta. Tanto el verificador adjunto como una segunda implementación independiente llegan a la cláusula vacía. No se necesita confiar en el programa que encontró el certificado. No he comprobado en esta lectura la prioridad bibliográfica ni el alcance de otros manuscritos externos.

1. **Razón y signos.** Negar que haya un par invertido como el del lema fija a verdadero cada comparación $i<j$ con $2j>7i$. La igualdad no se fija. Esto incluye todas las comparaciones de cero contra enteros positivos. El identificador $301i+j$ es único, no nulo y positivo en el dominio y la tabla interna reserva 0 para la constante verdadera. La negación de esa constante se elimina de la cláusula de tres literales negativos de una progresión, mientras que su aparición positiva descarta la cláusula completa. Los parámetros a,h recorren todas las progresiones positivas una sola vez y la segunda cláusula excluye su lectura inversa. Leer en orden inverso sólo requiere invertir las tres comparaciones consecutivas.
2. **Transitividad.** Dados $i<j<k$, las dos únicas orientaciones cíclicas tienen $A=B\ne C$. Si $2k\le7i$ entonces también $2j\le7i$ y $2k\le7j$. Por eso C variable implica que A y B lo son. Con C fijada a verdadero sólo sobrevive $A\lor B$ cuando ambas son variables. Omitir las demás cláusulas simplificadas no introduce una contradicción ficticia. Las cláusulas excluyen precisamente los ciclos de longitud tres, suficientes porque un torneo no transitivo tendría tres elementos $u\prec v\prec w$ con $w\prec u$.
3. **Resolución.** La primera lista debe ser creciente y completamente consumida. Los índices de cada cadena se exigen válidos, positivos y de entradas ya justificadas. La tabla es independiente del archivo salvo por la selección de axiomas. Las cláusulas de partida no son tautológicas y carecen de duplicados. Si el pivote es el único par opuesto, la unión sin los dos signos tampoco es tautológica y queda implicada por las dos premisas para cualquiera de los dos valores del pivote. Una fila de una sola referencia, de existir, sólo copiaría una consecuencia válida. El verificador impide ejecutar la prueba con aserciones desactivadas mediante la comprobación de __debug__. Terminar en la tupla vacía prueba insatisfacibilidad aun usando sólo una parte de los axiomas válidos.
4. **Ejecución independiente.** Con Python aislado y sin optimización ejecuté el programa original y la variante de abajo, que recorre las progresiones por su segundo término, simplifica un literal cada vez y nunca invoca el módulo original. Obtengo 20 013 063 bytes con la huella publicada, 14 950 progresiones antes de simplificar, 28 088 cláusulas de progresiones tras simplificar, 5 243 072 cláusulas totales y 302 697 seleccionadas, de las que 11 967 corresponden a progresiones. Los índices seleccionados van de 0 a 5 203 220. Con 26 900 cadenas y 3 000 611 pivotes, la entrada 329 597 es la cláusula vacía.
5. **Copia afín.** Para $N/500\le h\le N/400$, $h/100\le r\le h/50$, hay $\gg N$ posibilidades de h y $\gg N$ de r para cada h cuando N es grande. El último valor no excede $300.02N/400<N$. Se tiene $i\le85$ porque $7i<2j\le600$. La paridad sólo mejora $2j-7i\ge1$. Por tanto $y-(701/200)x\ge(0.45-85.02/200)h>0$ y $x\ge h/100\ge N/50000$. El paso absoluto de una progresión es al menos h. Para la generalización, elegir primero $\delta>0$ con $2\delta<1$ y la razón dada estrictamente mayor que el umbral deseado es posible porque $7/2+1/170=298/85$. Ahora sirven $\eta=\delta/500$ y una constante positiva de conteo que puede depender de $\delta$.
6. **Multiplicidad y restricciones.** El paso absoluto o diferencia positiva de la configuración dividida por h da un entero entre 1 y 300. Fijado ese entero se determina h y se recupera el único r en $[0,h)$ congruente a cualquier punto de la configuración. Se puede escoger una configuración de cada copia y dividir por 300. Un orden heredado de cualquier sucesión aritmética infinita de paso no nulo preserva las progresiones aun si el paso original es negativo. Una cota afín con pendiente estrictamente menor que el límite se refuta primero escogiendo una razón intermedia fija y luego N tan grande que la diferencia de pendientes por $\eta N$ supere el término independiente. Esto no elimina las enumeraciones de inversión sin tal cota.

## Segunda verificación reproducible

Desde la raíz del proyecto, en Python con aserciones activas.

~~~python
import base64, lzma, hashlib
from pathlib import Path
from itertools import combinations

parts = sorted(Path('experiments/195/chain350').glob('part*.b64'))
encoded = b''.join(p.read_bytes() for p in parts)
raw = lzma.decompress(base64.b64decode(b''.join(encoded.split()),validate=True))
print(len(raw), hashlib.sha256(raw).hexdigest())
f = iter(raw.splitlines())
need = list(map(int,next(f).split()))
assert need == sorted(set(need)) and need[0] >= 0
print(len(need),need[0],need[-1])
w = frozenset(need)
table = {}
count = ap = 0

def standard(*lits):
    global count
    data = []
    for i,j,z in lits:
        assert 0 <= i < j <= 300
        if 2*j > 7*i:
            if z > 0:
                return
        else:
            data.append(z*(i*301+j))
    if count in w:
        value = frozenset(data)
        assert value and not value.intersection(-u for u in value)
        table[len(table)+1] = value
    count += 1

for a in range(301):
    for b in range(a+1,301):
        c = 2*b-a
        d = 2*c-b
        if d > 300:
            break
        ap += 1
        for z in [-1,1]:
            standard((a,b,z),(b,c,z),(c,d,z))
print(ap,count,len(table))
for a,b,c in combinations(range(301),3):
    for z in [1,-1]:
        standard((a,b,z),(b,c,z),(a,c,-z))
print(count,len(table))
assert len(table) == len(need)
steps = 0
for r in f:
    i,*tail = map(int,r.split())
    cur = table[i]
    for k in tail:
        clause = table[k]
        neg = frozenset(-u for u in clause)
        pivot, = cur & neg
        cur = (cur-{pivot}) | (clause-{-pivot})
        steps += 1
    table[len(table)+1] = cur
print(steps,len(table),len(table)-len(need),table[len(table)])
assert not table[len(table)]
~~~
