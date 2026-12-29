# Resultados y dependencias del 128

29 de diciembre de 2026 UTC. [Fuentes comparadas](frontera.md). El problema pide para todos los grafos simples sin triángulos una parte de tamaño $\lfloor n/2\rfloor$ de coste a lo sumo $n^2/50$. Sigue abierto en estas notas.

## Sin ciclos de longitud tres ni cinco

El mejor denominador de esta serie es **94.2**, frente al objetivo más fuerte 98 de Bedenknecht y colaboradores. La prueba da una mitad fraccionaria incluso con masas de vértice arbitrarias. Las ampliaciones y el paso a parte entera se explican en [estabilidad §5](estabilidad.md) y [doble §1](doble.md). Para leer directamente la prueba de 94.2 se puede seguir esta ruta.

1. [Doble](doble.md) introduce las dos capas independientes, la normalización y la reducción inductiva. Se conservan las dos primeras secciones hasta el punto en que se estudia el signo de z.
2. Para z no negativo se vuelven a usar las secciones 3 y 4 de doble con el multiplicador de [arista §1](arista.md). Para z negativo se usan las secciones 2 a 4 de arista. En esta segunda rama se fuerza una arista cuyos dos extremos tienen segunda vecindad grande.
3. [Residuo](residuo.md) fija los parámetros definitivos. Sustituye únicamente el paso más débil para acotar la segunda vecindad, estudiando el coste del resto que queda sin cubrir tras dos capas. Su [programa](../../experiments/128/residuo.py) importa [certifica.py](../../experiments/128/certifica.py). No requiere instalar dependencias de Python.
4. [Revisión del argumento](../review-128-arista-grafos.md) y [revisión numérica](../review-128-arista.md). La verificación de los polinomios por intervalos exactos se hizo fuera de Lean.

## Otros resultados

* [Cinco](cinco.md) trata todos los grafos de Cayley sin triángulos en grupos aditivos de espacios sobre cinco elementos. Usa dos preprints externos para la clasificación y la cota espectral.
* [Siete](siete.md) trata hasta densidad de grado .2323 en característica siete, con una mejora en la [revisión](../review-128-siete.md). Incluye una formulación para ciertas particiones equitativas de siete clases.
* [Volumen](volumen.md) estudia simultáneamente las cargas de ambos lados de una partición. Da un censo finito y ejemplos de ampliaciones desiguales.
* [Alcance de Lean](lean.md). Los módulos P128Half, P128Double, P128Five, P128Seven y P128Edge prueban partes de estas deducciones. Ninguno formaliza íntegramente el problema, los resultados estructurales o las comprobaciones de intervalos.
