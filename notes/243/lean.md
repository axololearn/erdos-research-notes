# Alcance formal en el 243

[P243Runs](../../lean/Erdos/P243Runs.lean) formaliza cuatro pasos finitos de [rachas](rachas.md) y el [árbol](arbol.md). log_gap acota la separación logarítmica del primo siguiente y el producto anterior para razón de selección a lo sumo 2.01, dadas las dos desigualdades de §2. second_squares convierte las dos preimágenes en los discriminantes y second_test excluye el positivo por una desigualdad entera explícita en v y u. leaf_bound deduce $q_n\le 2/(n+2)$ de la recurrencia de probabilidades dada como hipótesis. No se formalizan la extracción, el grupo de Galois, los teoremas analíticos ni las conclusiones sobre irracionalidad.

Las cuatro declaraciones se compilaron con lake build. En las cuatro, #print axioms devolvió los tres axiomas usuales.

En [backward.py](../../experiments/243/backward.py) se ensayan por separado las ecuaciones modulares en los primeros diez saltos enteros no nulos consecutivos de tamaño relativo menor que un tercio, desde semillas propias reducidas de denominador hasta 180. Se reconstruyen las ramas hacia atrás sin usar los denominadores efectivos, que sólo sirven de control. Se hicieron 12373 comprobaciones de una generación, 4450 de dos, y en las ventanas que duraron lo suficiente se llegó a ocho. Son 194 aplicaciones de la pareja de discriminantes de §4, sin exigir que sean clases cuadráticas independientes. En cada una sobrevivió el valor real del denominador con el signo indicado. El ensayo no controla órbitas arbitrarias ni el grupo de Galois.

Los argumentos posteriores de [formas](formas.md) y [mínimos](minimos.md) están en papel. [El experimento con los mínimos](../../experiments/243/minima.py) se ejecuta aparte con Python y da [esta salida](../../experiments/243/minima.txt).
