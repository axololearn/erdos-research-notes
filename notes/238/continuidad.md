# 238 · Cierre del bloque del 30 de diciembre de 2026

El [objetivo](frontera.md) exige $M_H(x)/\log x\to\infty$ para cada H fijo. Queda abierto. Las referencias a revisiones en estas notas corresponden al control independiente por agentes, sin dictamen humano ni afirmación de prioridad bibliográfica.

| Idea | Qué queda probado aquí | Qué falta |
| --- | --- | --- |
| [Descenso](descenso.md) y [detector](detector.md) | Límite de un cuadrado de pesos en emparejamientos y, para el detector con una marca, techo óptimo interno $1/(4B)$ del certificado | Un tratamiento aritmético del suceso de ausencia fuera de esa familia |
| [Carácter positivo](positiva.md) y [pendientes](pendientes.md) | Una sucesión de ceros reales excepcionales implicaría límite superior infinito | La hipótesis es abierta y se controla una subsucesión |
| [Mínimos](minimos.md) | Basta que en cada escala cuadrática la mejor criba por una clase por primo deje relativamente pocas parejas | No se dispone de tales traslaciones |
| [Dos ventanas](duplicar.md) y [lista](lista.md) | Un fallo obliga a una discrepancia de signo concreto en una de finitas comparaciones entre momentos binomiales | Excluir esas discrepancias para los primos |
| [Inversa](inversa.md) | Un fallo exige muchas parejas a paso acotado en índices en todas las progresiones cortas de una escala menor | No hay contradicción conocida con los recuentos de parejas |
| [Copias](copias.md) | Orden necesario y suficiente de traslaciones afines primitivas para reducir muchas diferencias a una sola, y excepción aritmética con una criba de llegada trasladada | Ni la reducción ni la clase especial aseguran escasez de parejas |

Los cuatro módulos de [Lean](lean.md) verifican pasos auxiliares y se compilan juntos desde lean con la ruta de la instalación del proyecto activa. Se revisaron las dependencias axiomáticas del lema principal de cada uno y el segundo lema de optimización de P238Lower. Los programas [components](../../experiments/238/components.py) y [copies](../../experiments/238/copies.py) comprueban ejemplos pequeños. Las demostraciones analíticas están en papel.

Para continuar elegiría la condición de [lista §1](lista.md). El límite de los mínimos de una criba en la escala cuadrática podría incluso ser positivo. En cambio la segunda alternativa de lista pide sólo el signo de una diferencia entre dos escalas. Una primera meta concreta sería estimar el promedio de esa diferencia al variar t, con un núcleo de prueba simultáneo para todos los órdenes de la lista. Controlar cada orden en un valor diferente de t no daría la conclusión.

Las cotas de [copias §§7–8](copias.md) incluyen una [comprobación adicional](../review-238-traslados.md) de la uniformidad. En components.py ejecutar sin optimización para mantener activas las comprobaciones de la estructura de componentes.
