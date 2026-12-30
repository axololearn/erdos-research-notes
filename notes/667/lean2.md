# Comprobación formal después de la primera edición

30 diciembre UTC. [P667Harris](../../lean/Erdos/P667Harris.lean) compila. Las consultas de axiomas de harris, family, presence y avoid sólo devuelven propext, Classical.choice y Quot.sound.

El módulo formaliza la estimación por correlación positiva de [equilibrio §2](equilibrio.md). Para elementos de tipo E, interpretados como aristas, y una lista es, la función avg define recursivamente la esperanza de una función real de un subconjunto, incluyendo cada elemento de la lista con la misma probabilidad p. Para harris y family se admiten incluso repeticiones y en la aplicación a la nota la lista no tiene duplicados. El primer lema es para cualesquiera dos funciones decrecientes y el segundo para familias finitas de funciones decrecientes no negativas.

El indicador full vale uno si el conjunto de aristas J está presente en su totalidad. El lema presence calcula su esperanza $p^{|J|}$ cuando J está contenido en es y ésta no repite elementos. La función absent es el complemento del indicador. El lema avoid, con las mismas condiciones sobre todos los J y $0\le p\le1$, da
$$
              \prod_J(1-p^{|J|})\le
                      \mathbb E\prod_J \mathbf1_{J\not\subseteq S}.
$$
Con $p=1/t$ y la familia de conjuntos saturados queda el paso requerido. No se exige independencia entre los sucesos de J distintos.

La maximalidad de la sublista, la estimación del gasto de subconjuntos saturados, las coloraciones, la transformación exponencial, el argumento posterior de la ley condicionada y la transferencia a los exponentes permanecen en papel. [Matrices](matrices.md) y [multiplicadores](multiplicadores.md) no tienen formalización.
