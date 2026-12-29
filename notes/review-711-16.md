# Revisión de la obstrucción ternaria de 46 primos

29 de diciembre de 2026 UTC. Revisión por IA de [ternaria](711/ternaria.md) y sus tres programas. No encontré fallo en $F(761)\ge1596$. Sin revisión humana ni formalización. La cuenta finita no demuestra optimalidad ni una cota asintótica más fuerte.

## Recálculo independiente desde el texto

Leí directamente el entero a y la lista de primos de los dos bloques de la nota, sin importar los programas de búsqueda. Hay 46 números distintos, el menor 401 y el mayor 761. Comprobé para cada uno la no divisibilidad por todos los enteros desde 2 hasta la raíz cuadrada redondeada hacia abajo. En cada caso formé la progresión de posiciones a partir de $(-a)\bmod p$, de paso p, con límite estricto 1595. Cada progresión tiene tres posiciones. El mayor término previo es −1 y el menor posterior es 1595, por lo que los extremos del intervalo no permiten una posición adicional. La unión ordenada, con posición inicial cero, es

    32 36 44 48 68 72 84 144 180 188 356 360 392 396 404 408
    631 637 655 685 691 703 709 793 799 811 817 847 853 871
    1194 1226 1230 1238 1242 1298 1302 1310 1334 1338 1350 1526 1550 1554 1562

Las multiplicidades dos, tres, cuatro, cinco y siete se dan en 19, 11, 10, 4 y 1 posiciones respectivamente. Suman 45 posiciones y 138 incidencias. Es imposible asignar posiciones distintas a esos 46 primos y por tanto a todos los módulos hasta 761. La convención de F cuenta enteros consecutivos. Una ventana fallida de longitud 1595 exige longitud de garantía al menos 1596.

Como control adicional repetí la búsqueda de emparejamiento suprimiendo por turno uno cualquiera de los 46 primos y comprobé que en los 46 casos se emparejan los 45 restantes. Esto también se deduce del recorrido alternante fallido que origina el testigo. La raíz libre alcanza cada primo visitado por un camino alternante. Invertir ese camino desplaza el único primo sin pareja al primo que se quiera suprimir. Es minimalidad por inclusión para esta lista y ventana.

## Construcción y recorridos

Dada la primera posición z de cada progresión obtuve $u=(z-32)/2$ y $v=p-579+u$. Comprobé por enumeración de las $3^5$ elecciones que las 46 parejas aparecen con los pesos indicados. Las contribuciones por coordenada a las capas son $2u,u+v,2v$ salvo traslaciones fijas. Las tres opciones tienen diferencias distintas, y cada pareja de opciones coincide en una sola de esas tres expresiones. Para la forma sin corte los extremos calculados dan $c=-32$ y término siguiente mínimo 1563. La condición $a\equiv c-2u$ es correcta porque el desplazamiento del primer término en la ventana es $2u-c$. La comprobación por restos no depende de cómo se halló a.

Ejecuté los tres programas con Python y aserciones habilitadas desde la raíz.

    python3 -B experiments/711/ternaria.py
    python3 -B experiments/711/busca_ternaria.py
    python3 -B experiments/711/prueba_ternaria.py

El inicial da 919, 2187, 48 y 47, con base 765 y escala dos. El de signos alcanza primero el techo 773 en el paso 11514 y da 761, 1595, 46 y 45 en el paso 15123 con base 579 y la tercera coordenada negativa. El verificador reproduce a y el corte. Se usa la búsqueda para identificar la lista en ese programa, pero el recálculo anterior comprueba exactamente el testigo impreso sin depender de la selección. El comentario de [coordenadas](711/coordenadas.md) está condicionado a recuperar las observaciones. No encontré que se aplicara sin esa hipótesis a una construcción con acarreos.
