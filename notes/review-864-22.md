# Revisión adversarial de los tramos y de su búsqueda

29 de diciembre de 2026 UTC. Revisión de IA del [manuscrito](864/tramos.md), el [buscador](../experiments/864/tramos.cpp), el [registro](../experiments/864/tramos.txt) y el [verificador](../experiments/864/check_tramos.py). Prefijos SHA-256 respectivos `74c04c3dbf1a`, `b8a4fad3c722`, `35e7975d0b2f` y `42c1415f5be2`. Sin formalización.

**Dictamen matemático.** No detecté un fallo de la reducción ni una poda que suprima una mejora admisible. Se distinguen la búsqueda exhaustiva implementada y las comprobaciones mediante otro recorrido.

1. **Signos.** Para magnitudes distintas y signos opuestos, la mayor determina el signo de suma y elimina la separación central. Para signos iguales la suma absoluta es $d+p_i+p_j$, también en la diagonal. Las sumas con cero tienen módulo $d/2+p_i$. Las tres condiciones entre listas son exactamente las de (1). La lista M no puede repetirse dentro de un signo. Las coincidencias de sumas de signo opuesto son imposibles salvo cero, que no se incluye. La exposición presupone alguna magnitud no nula. El vacío y el singleton central pueden señalarse aparte sin efecto en ningún cálculo.
2. **Centro.** Con todos los signos, la expresión $D_s-S_s$ prohíbe los enteros positivos de $P-3P$ porque todo valor positivo obliga al prefijo positivo a ser mayor que cada sumando restado. Las otras dos diferencias en (1) prohíben exactamente el doble de los valores positivos de $P-2P$. Igualdad de diferencias de P equivale a igualdad de pares de sumandos no ordenados, incluida la diagonal. En (3) una diferencia nueva $x-p'$ comparada con $y-p$ para $y>x$ exige $p>p'$, que ya da una diferencia antigua. No hay colisiones entre dos diferencias nuevas con un mismo extremo superior.
3. **Máscaras y fronteras.** En codificación inversa el desplazamiento $126-x$ de P da los bits $x-p$. Los términos nuevos de la suma triple son las dobles antiguas con x, P con dos copias de x, y tres copias de x. Truncar índices de sumas superiores a 126 no afecta una prohibición positiva futura. El corte central a 64 bits retiene incluso el índice 63, que elimina d igual a 126. En los parámetros válidos el extremo x es a lo sumo 124. Los desplazamientos por $2x,3x$ usan la función protegida. Ninguna llamada a contar ceros finales recibe cero.
4. **Poda.** La máscara $2^{126}-2$ deja los índices 1 a 125. Para r marcas pendientes, las $r(r+1)/2$ diferencias de la cola, incluido el último punto conocido, han de ser nuevas. Sus r huecos consecutivos también son distintos y nuevos. El bucle suma exactamente los r primeros libres y toma el máximo con el último índice requerido. Los valores futuros bloqueados siguen prohibidos en cualquier extensión y la lista de candidatos restante anterior a una mejora sólo puede ser demasiado grande. En la hoja el menor d permitido es óptimo para ese prefijo. El tope $126+k(k-1)$ cubre todo d que pueda conseguir un diámetro bajo ese tope y el usuario del programa debe interpretar una cota negativa respecto al tope efectivamente impreso.
5. **Verificador.** Ejecuté `python3 -I -B experiments/864/check_tramos.py`. Dio 55296 comparaciones de signos, 35 testigos y 18 exclusiones directas hasta seis parejas. Si una fila declara sólo una cota inferior, el verificador comprueba el formato y el valor de corte, no la exhaustividad de esa exclusión. El manuscrito ya delimita el alcance. Para siete y ocho parejas repetí además la búsqueda por magnitudes duplicadas mediante enteros binarios en Python tanto hasta el mínimo menos uno como hasta el mínimo. En las seis modalidades no apareció solución por debajo del mínimo y sí justo en él.
6. **Asintótica.** El diámetro d más dos veces L da la equivalencia con la exigencia de (4) si se considera el problema simétrico y se retira el posible centro. Retirarlo cuesta una sola marca y no cambia el diámetro para k positivo. El paso de diámetro a número de posiciones cuesta una unidad absorbible en cualquier margen fijo al crecer k. La tabla no afirma ni comprueba una tasa asintótica.

## Segundo recorrido hasta diez parejas

Para k de 7 a 10 repetí las doce exclusiones de diámetro mínimo menos uno con C++17, sin reutilizar ni d ni las prohibiciones de sumas de prefijos del buscador. Los doce resultados dieron imposibilidad con los diámetros límite $67,68,79,89,84,105,115,118,133,151,154,167$ respectivamente.

Con paridad p, cada magnitud duplicada tiene forma $2y+p$. Los valores absolutos de las sumas positivas en la escala original, al añadir esa pareja, son $y+x+p,y-x$ para los índices anteriores x y $2y+p$ por la diagonal. Si hay centro se añade y porque p es cero. Son distintos dentro del paso porque los índices son crecientes y las magnitudes positivas. Se mantiene un conjunto de sumas positivas usadas. El siguiente pseudocódigo reproduce la recurrencia, con máscaras de 251 bits y el bit 0 como el menos significativo. D es el diámetro por excluir.

~~~
visita(i,x,U,V,S)
    si i=k devolver verdadero
    r = k-i-1
    para y desde x+1 hasta piso((D-p)/2)-r(r+1)/2
        A = (U << (y+p)) OR (V >> (125-y)) OR bit(2y+p)
        si hay centro A = A OR bit(y)
        si (A AND S) es vacío
            si visita(i+1,y,U OR bit(y),V OR bit(125-y),S OR A)
                devolver verdadero
    devolver falso

visita(0,-p,0,0,0)
~~~

El único descuento en el extremo superior es por las $r(r+1)/2$ diferencias distintas de la cola. Esas diferencias deben caber entre y y el mayor índice. El contraste es una implementación de otra búsqueda, no una certificación formal.

## Reproducción completa del registro

Recompilé el buscador con `c++ -std=c++17 -O3` y ejecuté la búsqueda completa con argumentos `12 250`. El contraste por `diff -u` dio coincidencia exacta de las 36 líneas, incluida la exclusión hasta 250 para el tipo 2 con doce parejas. Para k igual a 11 y 12 se trata de reproducir el programa revisado, sin otro recorrido independiente para esos dos tamaños.
