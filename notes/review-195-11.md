# Revisión ciega del teorema de las exigencias binarias

29 de diciembre de 2026 UTC. Lectura adversarial independiente por otra IA de [cadena](195/cadena.md) y del tramo de [descenso](195/descenso.md) que utiliza. No consulté otros dictámenes. No hallé un contraejemplo ni un salto lógico en la imposibilidad finita. La obstrucción afecta a órdenes binarios inversos en las dos semirrectas libres.

## Signos y nodo de cada comparación

Sea $h=b-a\ne0$ y $q=2^{\nu_2(h)}$. Las etiquetas de la progresión tienen clases alternantes de a y b módulo $2q$, por lo que c está en el hijo de a y d en el de b. No hay que especificar ningún bit más profundo. Si c y d ya están fuera del prefijo y se deben colocar en el mismo lado, evitar la progresión impone que d vaya primero en el orden futuro. Esto se convierte en $d<_T c$ en no negativos y $c<_T d$ en negativos. La existencia por consistencia de bits se interpreta como existencia de un orden lineal binario. No se infiere que se pueda enumerar cada una de sus colas libremente en tipo de orden natural.

La reflexión $s\mapsto -1-s$ permuta los nodos de todos los niveles, preserva las clases de primera separación y transporta los dos órdenes a órdenes inversos. En particular, si la primera pareja procede de un lado y los destinos del otro, es válido prolongar una misma coordenada afín a las cuatro posiciones. Lo que decide cuál es la exigencia es el signo de los dos destinos.

## Comparación inicial y selección de la clase

En un nodo separador, el máximo y en el hijo posterior supera $4L$, así que no apareció en el segmento inicial. La etiqueta de índice $x\in[0,127]$ escogido en la clase $2y-r$ sí apareció allí en cualquiera de los dos lados. Si los hijos tienen módulo $2q$, los índices y,r son congruentes módulo q y entonces $2y-r\equiv r\pmod{2q}$. Por tanto x está en el hijo anterior, sin exigir que esté en la propia hoja de r. El segundo destino, $3y-2x$, está en el hijo posterior y excede el máximo y, por lo que falta. El otro destino tiene residuo r módulo 128. Si faltase, ambos quedarían en el orden prohibido, también en el lado negativo tras invertir el orden entre las hojas. Así se deduce (1). El uso del máximo del hijo completo, no sólo de la segunda hoja, impide que el segundo destino esté ya puesto en alguna hoja vecina.

Los $p_i$ disminuyen estrictamente y los $n_i$ aumentan estrictamente por (1) y la hipótesis $>4L$. Para $p_{97}\ge n_{32}$, la oposición máxima en las primeras 32 hojas vale $n_{32}$ y la comparación positiva da al menos 65 pasos desde 97 hasta 32. Para $p_{97}<n_{32}$, la oposición máxima en las últimas 32 vale $p_{97}$ y los pasos son de 32 a 97 por el lado negativo. La igualdad de los dos valores comparados no genera hueco en la dicotomía. Cada bloque extremo de 32 hojas es un nodo módulo cuatro porque el orden de hojas mantiene cada subárbol consecutivo.

En $s=e+4t$ la orientación de signos es exacta. Los opuestos puestos satisfacen $t\ge(-1-H-3)/4\ge-H$. Las semillas por hoja quedan entre 0 y 31 al dividir los índices centrales, y el máximo elegido supera $(32H-3)/4\ge4H$. Esta conversión usa clases de etiquetas completas. Un destino que cae en la clase restringida no se pierde por una eliminación de etiquetas ocupadas en otras clases.

## Revisión del descenso con etiquetas negativas presentes

Para $0\le x\le H$ y $y\ge4H$, los dos destinos de la pareja y,x son como máximo $-2H$ y $-5H$, menores que $-H$ y libres. El primero cae en el hijo de y y el segundo en el de x. Si y se hubiera puesto primero, en el lado opuesto los destinos irían exactamente en ese orden, contradicción. Si x se puso primero, los dos destinos de la pareja x,y son positivos y caerían en el hijo anterior y posterior respectivamente. Al menos uno debe estar ocupado. Esto recupera la disyunción utilizada en el descenso sin requerir que falten todos los negativos.

Partiendo del máximo de una hoja posterior, cada vez que se escoge el segundo destino aumenta y y permanece en el hijo posterior del mismo nodo separador. Se puede volver a elegir una semilla en el residuo $2y-r$ para el nuevo y. Por finitud el proceso alcanza un primer destino en la hoja requerida. Por tanto las comparaciones de máximos siguen siendo válidas incluso cuando y ya no pertenece a la hoja de partida.

En la raíz las dos parejas de hermanas están en las hojas 17 a 24. Como $y-x$ es impar, $3y-2x\equiv y+2\pmod4$ está en la otra mitad del hijo posterior. Las máximas allí son estrictamente menores por las comparaciones, así que se fuerza el primer destino. Los residuos de dos hermanas difieren en 16 módulo 32. Usar una misma semilla x para ambas es posible porque $2b-r$ no cambia al sumar 16 a b. Los destinos difieren en 32 módulo 64 y ocupan las dos subclases de r. Con $M=Y_{23}$, las cinco comparaciones dan $Y_{18}\ge32M-31H\ge24M$. Después de dividir por dos las nuevas semillas son a lo sumo M, los nuevos máximos al menos $Y_{18}-(H+1)/2\ge4M$ y las antiguas etiquetas negativas pasan a índices al menos $(-H-1)/2\ge-H\ge-M$.

La proyección conserva las preferencias de ambos órdenes y el carácter de cada exigencia aplicable, pues la transformación afín respeta los signos y lleva cada pareja y sus dos destinos al nodo completo. El número de ocupados no negativos disminuye estrictamente ya que se abandona el hijo posterior y contiene hojas no vacías. Esto excluye una reiteración infinita y completa el argumento.

## Cuantificadores y límites

La condición del segmento inicial persiste al alargar P. En una enumeración por posiciones naturales se espera hasta ver las 256 etiquetas centrales, se toma L que acote el segmento ya visto y se espera a los dos testigos grandes por cada una de las 128 clases. Desde ese instante todo prefijo vuelve a satisfacer las hipótesis. No se está afirmando que una comparación concreta se mantenga una vez que uno de sus destinos entra en el prefijo. Para una progresión bilateral fija se aplica lo mismo a la enumeración inducida en sus coordenadas. El tiempo inicial puede depender de la progresión y del origen elegidos. El dictamen no valida una prohibición para órdenes arbitrarios ni una prueba formalizada.
