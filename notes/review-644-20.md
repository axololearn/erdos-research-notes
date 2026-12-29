# Revisión adversarial de los predicados de paridad en 644

29 de diciembre de 2026 UTC. Contrasté [predicados](644/predicados.md) con el lema de intercambios de [paridad](644/paridad.md) y el acortamiento de [rango afín](644/rango-afin.md). En la versión revisada $k\ge8r+16$. No hallé objeciones invalidantes. Al final propongo un refuerzo de la cota de rango.

## Trazas y sumas

1. La negación del límite transversal fuerza $w\ge k$ y que cada w-subconjunto contenga una fila. No se está aplicando esa cobertura a una familia recortada. Maximizar $|O|-3\operatorname{rk}(O)$ da el margen de la unión de matroides y tres bases disjuntas. No es necesario que U siga generando P. El máximo I deja T independiente en el cociente por P, así que $h\le r-d$.
2. Hay filas contenidas en U porque $|U|\ge w$. Las dos trazas iniciales se eligen entre todas las que aparecen en $U\cup T$. Para la primera, al pedir una fila en T junto con $w-h$ puntos de U se fuerza $a\ge h-j$. Para la segunda, $v\le|C\setminus A|\le|B\setminus A|$. Esta comparación vale también si A y B coinciden.
3. La suma $Y_A+Y_B$ pertenece al espacio generado por las columnas de U por las filas testigo, incluso si ese espacio es menor que P. La paridad de q coincide con su primera coordenada. Los $q+h-i$ puntos candidatos a contener la tercera fila son al menos w. Así existe la traza C y el conjunto de borrados cuya suma vale $Y_A+Y_B+Y_C$. La reducción al mínimo da independencia y $p\le d+1$. El soporte de C excluye la intersección de A y B.
4. Para la cuarta selección basta una suma cero, que sigue siendo alcanzable en el espacio generado tras retirar D. La paridad y el residuo del tamaño son compatibles. En $W_E$ ya existe un representante de suma $Y_E$ y tamaño congruente con $e-k$ módulo cuatro, tomando todos los borrados. Sólo hace falta el acortamiento de rango afín, que no exige la hipótesis de tener $3m+1$ columnas una vez garantizada la existencia. Confirma $p'\le d+3$ aun para rango inferior. E es disjunta de las otras trazas.

## Etiquetas y capacidad

Los índices 1,5,2,6,3,7,4 corresponden a las cuatro sumas de la tabla porque la cuarta dirección se envía a cero. La paridad de $m_C$ sale de la primera coordenada de la suma de D. Las multiplicidades son enteras y la identidad para cuatro veces el número usado es exacta. La holgura $4t-3k+j-h+u-v-5$ puede ser negativa, pero es al menos $-2$. Como $2m_A+2m_B+2m_C+m_E$ es múltiplo de cuatro, basta ese margen.

La partición de I en piezas de suma cero en el cociente usa su suma total en P. Una pieza minimal no vacía tiene tamaño hasta $r-d+1$ por independencia tras retirar un elemento. El argumento de seis etiquetas del texto es válido. De necesitar otra etiqueta, en cada par consecutivo la primera carga más la primera pieza de la segunda superan M, así que los tres pares disjuntos ya superarían $3M$. Tras el reparto de D y $D'$ y la reserva para I la desigualdad de capacidad tiene margen al menos $r-h-3d/4+5/4\ge d/4+5/4$. El espacio disponible para ampliar las tres bases es suficiente y no se cambian etiquetas prescritas a D, $D'$ o I. Las diferencias de etiquetas 5,7,1 son independientes en el espacio binario. Como las contribuciones de I están en P por etiqueta, los errores sí son corregibles por el subespacio de primera coordenada nula.

Al final se recupera el tamaño y la suma de una fila testigo en cada grupo. El uso de un predicado arbitrario es legítimo por inclusión de todas las soluciones admitidas. Para el punto de E basta la etiqueta 4, que puede cubrir incidencias adicionales sin perjuicio. Los demás puntos de T están en a lo sumo dos grupos entre A,B,C. Las omisiones de los dos puntos de cualquier pareja contienen un índice no nulo, y si alguna fila se repite la hipótesis inicial permite ampliar a siete distintas.

## Refuerzo propuesto para $3k\ge20r+22$

Bajo esta hipótesis $t\ge5r+7$, de modo que $|U|-w\ge2r+4\ge2d+4$. Basta este último margen en las dos selecciones porque $q\le w+1$, $q'\le w+3$ y $p\le d+1$. La presencia de más de siete filas sigue garantizada ya para $r=0$ porque entonces $k\ge8$ y $t\ge7$. Para ampliar las bases a los grupos basta $n\ge3r+8d+7$, garantizado por $n\ge7k/4$.

Reservar d unidades en las etiquetas 1,2 y en las cuatro altas. Las dos primeras admiten la reserva por $k\ge4h+5d+3$. La etiqueta 3 sigue teniendo multiplicidad no negativa porque $k\ge4h+3d+5$. Poner D en 1 y 2 sin exigir mitades. Entre ambas se tiene
$$
           \lambda_1+\lambda_2=m_C-m_E/2\ge k/2-h+p-(d+3)/2
                                           \ge 2d+p,
$$
por $k\ge 2h+5d+3$. En las altas colocar $D'$ tras la reserva, pues su capacidad total inicial menos $4d$ es $k-e+p'-4d\ge p'$.

Usar ahora **sólo las cuatro etiquetas altas** para las piezas de I. Les queda en total $k-e-4d$ de capacidad. Al llenar en orden, pasando a la siguiente si no cabe una pieza, cada una de las tres primeras deja a lo sumo $r-d$ lugares sin usar. Si una pieza de tamaño s no cabe en la última, ésta deja menos de s lugares y
$$
                  |I|>k-e-4d-3(r-d).
$$
Es imposible porque $|I|\le3(r-d)-h$, $e\le h$ y $k\ge6r$. Los demás pasos son iguales. Este refuerzo no requiere modificar el lema de representantes.

## Relectura de la versión reforzada y del corolario para 177k/100

Verifiqué la incorporación del caso $3k\ge20r+22$ y la distribución de las piezas de I únicamente entre las etiquetas altas. No encuentro objeciones. Con $n\le177k/100$ se tiene $0\le j\le k/50-3/4$ bajo la contradicción y por tanto $k\ge38$. El valor $R=\lfloor(3k-22)/20\rfloor+1$ satisface $R\le t$, $w\ge R+1$ y $w+R\le117k/100$. En la proyección basta extender una base de rango aumentado $R+1$ hasta $w+R$ puntos. Los $2^R$ valores alcanzables en w-subconjuntos deben proceder de la suma de una fila permitida y los j puntos omitidos, con el factor adicional $|\mathcal S|$ aunque dos sumas tengan igual proyección.

Para $j=0$, $k/500<3k/20-11/10<R$ desde $k=38$. Para $j>0$, $117e/2<161$ y $161^5=108175616801<137438953472=2^{37}$. Por tanto $f(k/50)<37k/250$. El desplazamiento de al menos $3/4$ a la izquierda cuesta más de $15/4$ en el valor de f por la derivada en el extremo derecho y la concavidad. Sumando $k/500$ resulta $3k/20-15/4<R$. Esto verifica el corolario sin necesidad de redondear hacia arriba el número de sumas.
