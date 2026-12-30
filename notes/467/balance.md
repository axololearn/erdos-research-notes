# 467, balance de resultados parciales

30 de diciembre de 2026 UTC. El [enunciado del portal](https://www.erdosproblems.com/467) permite cambiar la partición y las clases libremente para cada tamaño. Continúa abierto en ese régimen. [Fuentes y comparación](frontera.md).

## Resultados principales

1. [Clases libres hasta casi la raíz cuarta](cuarto.md), independiente del resto. Se extiende el teorema de Cinna Davis para dos formas afines a la franja con corte inferior $X^\theta$ para **todo** $0<\theta<1/4$ fijo. Las particiones, centros y clases pueden depender de X. En §5 caben además excepciones de masa recíproca suficientemente pequeña hasta $X^\gamma$ para $\theta<\gamma<1/2$ fijo. El orden de las omisiones se mantiene en $X\log\log X/(\log X\log\log\log X)$. Se usa una segunda criba con nivel casi de raíz cuadrada. [Revisión de la criba](../review-467-producto.md) y [revisión de parámetros](../review-467-criba.md).
2. [Propagación de la masa](propagacion.md). Si la misma partición sirve en todos los tamaños grandes, aunque las clases sean completamente libres en cada uno, el error respecto de la mitad de $\log\log X$ en la suma de recíprocos de cada color **converge a una constante** con la tasa de §1. Se fuerza la restricción de Davis para el diámetro de las tuplas admisibles en todos los tamaños grandes en el sentido de (2). También hay una conclusión para particiones que cambian por ventanas. [Lectura de la propagación](../review-467-desfase.md) y [lectura de la recurrencia](../review-467-cotas.md).
## Lectura y comprobación

La segunda ruta depende de [tercio](tercio.md), [colas](colas.md), [fijos](fijos.md), [record](record.md), [potencia](potencia.md), [perfil](perfil.md), [mixta](mixta.md), [memoria](memoria.md) y [propagación](propagacion.md), en ese orden. [Sesgo](sesgo.md) es una restricción adicional de equilibrio local. Los enlaces a [reloj](../1200/reloj.md) citan el antecedente de la comparación por masa. Los controles por resultado se encuentran en las fichas 0467-002 a 0467-011 y los archivos `notes/review-467-*.md`.

La verificación [Lean](lean.md) es parcial y no prueba el teorema de criba ni los teoremas finales. Los seis ficheros de `lean/Erdos/P467*.lean` son independientes entre sí, con la versión de mathlib fijada por el proyecto. Desde el directorio raíz y con el entorno Lean configurado se compilan con

```sh
cd lean
LEAN_NUM_THREADS=1 lake build Erdos.P467 Erdos.P467Clock Erdos.P467Record Erdos.P467Pair Erdos.P467Spread Erdos.P467Moduli
```

Para auditar los lemas individuales se importa el módulo en un archivo Lean y se aplica `#print axioms` a la declaración cualificada, por ejemplo `#print axioms Erdos.P467Moduli.cost`. No hay experimentos numéricos necesarios para estos resultados.
