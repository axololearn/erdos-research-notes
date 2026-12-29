# Revisión independiente del primer cociente de 600

29 de diciembre de 2026 UTC. Revisé [cociente](600/cociente.md) sin presuponer válida la clasificación. No encontré una objeción invalidante. La [ficha del problema](https://erdosproblemaday.com/problem/600) pregunta primero por las diferencias de umbrales. Este teorema concierne a la variante de cocientes y no prueba la convergencia a uno.

## Intentos de refutación

1. **Triángulos que reaparecen.** Si un triángulo no elegido surge en la unión de elegidos, cada uno de sus lados lo aportó un elegido diferente, ya que dos lados determinan el triángulo. La arista común determina cada adyacencia auxiliar. Tres triángulos adyacentes dos a dos sólo pueden consistir, hasta renombrar, en abc, abd y acd. No puede usarse ab de nuevo. Esto satura un K₄ original que no puede conectarse por aristas a otros triángulos del auxiliar. Las identificaciones por vértices de diferentes piezas no afectan esta argumentación.

2. **Aristas añadidas y marcas.** Comprobé en particular dos activos eliminados que generan la misma arista, así como extremos que recuperan el grado tres. El primer caso sólo disminuye A. El segundo deja al extremo inactivo, como requiere la prueba. Un activo superviviente que perdió un vecino necesariamente perdió uno no seleccionado, aun si la arista perdida no era original. El argumento de que siempre queda un inactivo en cada componente posterior usa sólo aristas originales y conexión inicial. Las aristas añadidas no pueden anularlo.

3. **Pérdidas en un paso.** Con dos vecinos no unidos la contribución mínima de cada uno, descontada la arista que genera, es dos. Unidos no pueden generarla. Con tres vecinos y h igual a 1, 2 o 3 se añaden como máximo 1, 0 o 0 aristas. El coste seis sin ahorro exige un terminal o, inicialmente, grado tres, h cero y tres adiciones diferentes. Un terminal K₄ necesita al menos dos aristas nuevas, aun si se reparten entre diferentes pasos. Los gastos de terminales distintos no comparten ninguna arista.

4. **Ahorro pequeño y clasificación.** En el caso cúbico la variación de la deficiencia es efectivamente 2Sᵥ+3δ−9. La suma se anula y un terminal K₃ resta tres en esta cuenta. Si S positivo, el primer múltiplo de tres, S=3, sólo permite s≤9 por redondeo de 9,5. Para S cero, una componente cúbica inicial libre de triángulos no puede agotarse en la primera eliminación. Queda exactamente un terminal K₄, por tanto 8 triángulos originales y 12 aristas. En cada vecindad de la pieza original el grado interno de cada vecino es dos y no puede haber triángulos. Sigue el grado mínimo cuatro y exactamente seis vértices, con complemento un emparejamiento perfecto. Un intento de elegir tres triángulos disjuntos en aristas en ese octaedro produce tres intersecciones puntuales distintas, que generan el triángulo extra.

5. **Multiplicidades y composición.** En el K₄ duplicado las dos copias del vértice x no están unidas, tampoco b y c. No aparece un tercer triángulo. En el octaedro con cero en una posición original y sin copias adicionales caben dos triángulos usando una sola posición de la parte reducida y un emparejamiento de las otras dos. En el caso de tres pares distintos, cada posición de la primera parte sólo aporta su propio triángulo. Aunque se reutilicen las posiciones de un vértice en otras componentes, la proyección de cualquier triángulo sería uno original y sus tres lados provendrían de la misma componente. No hay hipótesis implícita de independencia entre componentes.

6. **Constantes y umbrales.** El coeficiente cuadrático antes de redondear hacia arriba es 6+6n/(n−1) para K₄ y 45/4+15n/(2(n−1)) para el octaedro, ambos inferiores a 20. La parábola inferior crece en [1/100,31/3000]. Al otro extremo, (9/17)(1−93/3000)=513/1000 exactamente. La prueba incluso entrega F₃/F₂≤1000/513 para n≥3000. Para pasar a e se añade uno simultáneamente al numerador y denominador. La estimación se aplica a cualquier G admisible antes de optimizar, y la realización de multiplicidades que supera la esperanza puede depender de G.

## Control por enumeración, independiente del algoritmo

Ejecuté el siguiente programa de Python sobre todos los grafos etiquetados de orden siete. Hubo 80112 válidos para F₃, incluido el vacío. Por debajo de 9/17 quedaron 35 con seis aristas y óptimo tres, y 175 con doce aristas y óptimo seis. Se contabilizan todos por los 35 K₄ con aislados, los 105 octaedros con aislado y las 70 uniones de dos K₄ que comparten un vértice. El cálculo no se usa en la prueba.

```python
from itertools import combinations
from collections import Counter
E = {e: 1 << j for j,e in enumerate(combinations(range(7), 2))}
T = [sum(E[e] for e in combinations(t,2)) for t in combinations(range(7),3)]
N = 1 << len(E)
g = bytearray(N)
ok = []
for b in range(N):
    a = d = 0
    for t in T:
        if b & t == t:
            if d & t:
                break
            d |= a & t
            a |= t
    else:
        if a == b:
            ok.append(b)
            if not d:
                g[b] = b.bit_count()
for e in E.values():
    for b in range(0,N,2*e):
        for i in range(b,b+e):
            if g[i] > g[i+e]:
                g[i+e] = g[i]
print(len(ok), Counter((b.bit_count(),g[b]) for b in ok if 17*g[b] < 9*b.bit_count()))
```
