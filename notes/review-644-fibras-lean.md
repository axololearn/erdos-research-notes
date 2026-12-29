# Revisión de la selección y la sustitución de puntos

29 de diciembre de 2026. Comparé [§§1 y 2](644/proyeccion.md) con [lists](../lean/Erdos/P644Hard.lean) y [projection](../lean/Erdos/P644Project.lean). No encuentro objeción invalidante en esos dos pasos.

- Allowed exige simetría, ausencia de lazos y las tres cotas sobre los pesos reales. El conjunto vacío mantiene la masa total estrictamente positiva aun cuando todos los pesos sean cero. Una lista vacía impediría la hipótesis de suma estrictamente menor que uno. La cota de ausencia de thin se aplica sucesivamente con el conjunto de prohibiciones actualizado.
- En projection el tipo X debe indexar las filas **tras** descartar las contenidas en Z. Se pide traza no vacía para todos esos índices. El grafo puede contener aristas adicionales siempre que conserve Allowed. Repetir una lista de índices por dos conjuntos S distintos no crea un problema al tomar la imagen finita. Cada S sigue recibiendo un testigo.
- El mismo I sirve para todo J contenido en I. En transfer un punto compartido fuera de Z se conserva. Dentro de Z, el punto sólo puede tener una fila de J que lo use. Si ninguna lo usa, la imagen puede conservar el punto inútil. La conclusión formal es una transversal de tamaño no mayor, sin exigir que toda ella evite Z. Puede quitarse cualquier punto superfluo. Así también se admiten proyecciones repetidas.

Compilé ambos módulos. Los dos teoremas sólo usan propext, Classical.choice y Quot.sound. La elección numérica de listas y pesos, la traducción de tamaños de transversales y las pérdidas del redondeo quedan fuera de este dictamen.
