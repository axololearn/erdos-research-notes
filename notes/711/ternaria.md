# Una ventana con tres múltiplos de cada uno de 46 primos y sólo 45 posiciones

29 de diciembre de 2026 UTC. Ensayo finito relacionado con [Erdős 711](fuentes.md). [Revisión adversarial de IA](../review-711-16.md) sin objeción invalidante. Se construyó una obstrucción a Hall con $n=761$ y $H=1595$, que da $F(761)\ge1596$. No se afirma optimalidad ni mejora de una cota publicada. Se buscaban colisiones en **todas** las capas de una ventana completa, aunque el número de capas en esta prueba queda fijo.

## Testigo

Tomar los 1595 enteros consecutivos a partir de
~~~
2816134227920149090593658294914023666771666730243949518119783139291668871203348134696461567532516987900626622102263509397684196
~~~
y los primos siguientes.
~~~
401 409 419 421 433 439 443 449 457 463 467 479 487 491 503 521
523 541 547 563 571 587 593 599 601 607 613 617 619 631 641 643
647 653 659 673 683 691 709 727 733 739 743 751 757 761
~~~
Cada uno de estos 46 primos tiene tres múltiplos allí. La unión de sus posiciones tiene tamaño 45. Basta verificarlo tomando los restos de los 1595 enteros al dividirlos por cada primo.

## Cómo se obtuvo

Usar pesos $g=2,6,-18,54,162$. En cada uno poner $h=|g|$ y sumar una de tres opciones a la pareja $(u,v)$ que comienza en cero. Siempre se permiten $(0,h),(h,0)$. La opción restante es $(0,0)$ para g positivo y $(h,h)$ para g negativo. Con $t=579$ corresponde a cada elección la terna
$$
           (2u,\ t+u+v,\ 2t+2v), \qquad p=t+v-u .
$$
Las tres posiciones tienen paso p. Para cada peso hay tres diferencias posibles y sólo dos contribuciones distintas en cada posición. Esto favorece las coincidencias. Se filtran los pasos primos y se intenta emparejar cada uno con una de sus posiciones mediante caminos de aumento. El primer fallo da una colección con una posición menos que pasos. En efecto, desde el paso libre se visitan sus posiciones y los pasos ya emparejados con ellas, y así sucesivamente. Todas las posiciones visitadas estaban ocupadas y corresponden biyectivamente a los demás pasos visitados.

Como verificó la revisión, el testigo es minimal por inclusión. Al retirar cualquier paso visitado se pueden emparejar los restantes. Para retirar la raíz libre basta el emparejamiento existente. En otro caso se invierte el camino alternante desde esa raíz hasta el paso que se retira, ocupando las mismas posiciones y dejando libre sólo ese último paso.

En la búsqueda se usó techo 773 y el mayor primo superviviente fue 761. El corte $c=1+\max(2u-p)=-32$ excluye todos los términos anteriores. El menor término siguiente es $c+1595$. Tras restar c a todas las posiciones se aplica el teorema chino de los restos con inicio $a\equiv c-2u\pmod p$.

La [búsqueda inicial](../../experiments/711/ternaria.py) sin cambios de signo encontró también $n=919,H=2187$, 48 pasos y 47 posiciones. La [variante con signos](../../experiments/711/busca_ternaria.py) usa una semilla fija. La [verificación](../../experiments/711/prueba_ternaria.py) reproduce directamente los parámetros del testigo de 761 sin ejecutar toda la búsqueda, comprueba primalidad por división y vuelve a recorrer la ventana para cada primo.

    python3 -B experiments/711/prueba_ternaria.py

## Límite de esta idea

Cada pareja distinta de opciones coincide en una de las tres capas y en ninguna otra. Añadir más índices ya no produce nuevas coincidencias de esas opciones dentro de cada coordenada. La [cota para proyecciones por coordenadas](coordenadas.md) impide alargar a una potencia de n sólo mediante ese mecanismo con multiplicidad local acotada y recuperación de las observaciones. No se ha descartado recurrir a acarreos o a colisiones entre capas.
