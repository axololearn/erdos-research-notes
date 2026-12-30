# Componentes esenciales y expansión por 2 y 3

30 de diciembre UTC. La [pregunta 1146](https://erdosproblemaday.com/problem/1146) es si para $H=\{2^a3^b:a,b\ge0\}$ y todo conjunto B de enteros positivos con $0<\sigma(B)<1$ vale
$$
    \sigma((H\cup\{0\})+(B\cup\{0\}))>\sigma(B),
     \qquad \sigma(B)=\inf_{N\ge1}\frac{|B\cap[1,N]|}{N}.
$$
Se usa la convención de añadir cero a ambos conjuntos, también en [la formalización corregida](https://github.com/google-deepmind/formal-conjectures/blob/dac603cc93fba249d6e9dbeba3e131ec8b79ac13/FormalConjectures/ErdosProblems/1146.lean). La [página del artículo de Ruzsa](https://www.sciencedirect.com/science/article/pii/S0022314X99923958) confirma los metadatos. La definición en p. 146 y la pregunta en p. 147 se consultaron mediante la [transcripción de esas páginas](https://erdosproblems.ai/wiki/library/additive_combinatorics/ruzsa_1999_erdos_integers/question_p147), pues el PDF del editor devolvió 403. En teorth30.yaml figura abierta sin formalizar, con fecha enero, anterior a esa corrección. Los catálogos general60, aiXiv y Plasma no bastan para hacer una afirmación de prioridad.

## Consultas y frontera efectiva

Se examinaron las diez fichas y dictámenes del portal, por número, autores y términos essential component, Schnirelmann, 3-smooth, uniform expansion, binary digit changes, Fourier, triangle y December. [El informe](https://www.erdosproblemaday.com/report/1146) y el registro de [Davis](https://itsdavis.com/solved-conjectures/results/erdos-1146-expansion/) tienen prioridad sobre una formulación cíclica como tal.

* [Criterio](https://erdosproblemaday.com/submission/pc3dr9), [mejoras logarítmicas](https://erdosproblemaday.com/submission/5z2cpt), [rango de Korobov y casi recíproco](https://erdosproblemaday.com/submission/v3v2tm), [ejemplos y dirección gaussiana](https://erdosproblemaday.com/submission/mgb9u4), [corrección numérica](https://erdosproblemaday.com/submission/rghuu9), [tres esquinas](https://erdosproblemaday.com/submission/qde39u), [reducción por dígitos y reformulación cíclica](https://erdosproblemaday.com/submission/fdjqpt), [consentimiento](https://erdosproblemaday.com/submission/bje3f8). Se contrastaron con la actualización de [machbel](https://github.com/machbel/erdos-1146/tree/e957d34e9a51a6f660a0cec86cba18e356e8bee6) del 23 de diciembre sobre el solapamiento con la investigación de Davis y con sus correcciones a O1 y O4.
* [Clases periódicas](https://erdosproblemaday.com/submission/k4f669) trabaja en módulos $2^a3^b$ con **todos** los residuos de H. La pregunta esencial en su versión cíclica necesita sólo los de $H\cap[1,2^k]$ módulo $2^k$ y el cero. Para $|X|=2^{k-1}$ se necesita una cota inferior positiva independiente de k para $(|X+(H\cup\{0\})_{\le2^k}|-|X|)/2^k$ o exhibir una sucesión con cocientes tendentes a cero. Véase [O1 con la nota de correcciones al comienzo](https://github.com/machbel/erdos-1146/blob/e957d34e9a51a6f660a0cec86cba18e356e8bee6/notes/cyclic_reformulation.md).
* [Davis](https://itsdavis.com/solved-conjectures/results/erdos-1146-expansion/subspace/) logra $m^{2-o(1)}$ cambios binarios en m potencias consecutivas de tres multiplicadas por un mismo impar. [Javi Lopez](https://erdosproblemaday.com/submission/n5g6n5), en los [teoremas 1–2](https://github.com/Javilop/erdos-1146-digit-changes/tree/838096717f84f80472f8470f37ebc675e400031f) del 22 de diciembre, da una expansión efectiva de al menos $\beta(1-\beta)\exp(-(\log2+\delta)\log k/\log\log\log k)$ para densidad $\beta$, con cualquier $\delta>0$ fijo y k grande. El factor tiende a cero. No se encontró un cierre en estas consultas.

## Primer enfoque

Buscar una ganancia independiente del tamaño por un argumento de conjuntos sobre las fibras, con el error de frontera común a todas las traslaciones. Una pérdida acumulativa por cada escala no sirve. Una frecuencia aislada sin detección uniforme tampoco constituye un contraejemplo.
