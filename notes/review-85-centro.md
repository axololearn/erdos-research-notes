# Lectura del centro y eliminación de los dos casos residuales

De la unicidad de productos ordenados distintos del neutro se deduce la prohibición de conmutación para generadores distintos no inversos. El recuento en las clases centrales usa el redondeo hacia arriba porque q es impar. El múltiplo de T que da $q\pm1$ no puede ser dos o mayor. Incluso al ser $T=q+1$ falla la desigualdad de ocupación si el centro de P tiene orden cuatro o más. La elección de y usa una involución en el centro del cociente y el homomorfismo de conmutación hacia el centro de P. Al sumar un carácter de signo cualquiera, cada producto omitido resta su carácter y el neutro se cuenta q veces. Esto da (1) para todo subgrupo de índice dos.

En §3, la igualdad de (2) es obligada si $d=3m/4$ por la cota inferior de x. El conmutador con un representante central módulo C factoriza por W. Para m igual a ocho, los dos elementos de orden mayor que dos son inversos, por tanto forman el conjunto de generadores de un mismo grupo cíclico de cuatro y su cuadrado común es central. Para el caso elemental, m igual a 16 requiere que para cada elemento ocupado exista una pareja exterior que sume ese elemento. En m igual a ocho se anula el conmutador sobre un plano porque cada vector exterior no nulo de grado dos en dimensión tres se expresa como un producto exterior. La cuenta de los representantes no conmutativos se mantiene en ambos casos. No detecté defecto.

## Adenda de §5

El cierre de los dos casos residuales coincidió independientemente con mi reducción a $H/Z$ en esta revisión. De las tres clases ocupadas de W ninguna puede ser inversa de otra porque sus representantes conmutarían, al diferir uno del inverso del otro por un elemento central de H. De ahí que W sea elemental. El subgrupo derivado de H de orden dos queda fijo punto por punto y $H/Z$ es abeliano de orden ocho. Se verifica $(\alpha-1)^2=0$ pues la doble de cualquier clase está fija por $\alpha$. El núcleo contiene a la imagen, así que tiene orden al menos cuatro. El generador s elegido fuera de C es no central en H. La cuenta final de ocho generadores exteriores como máximo es correcta.

Otra forma de terminar es volver a (1) para el núcleo de $[s,-]$ en G, de índice dos. Debería contener al menos cinco generadores, pero sus únicos posibles generadores son s y su inverso. No detecté objeción.

## P85Center

Las cuatro firmas están sobre enteros, con la hipótesis de carácter como desigualdad cuadrática. En lower se usa la divisibilidad de m para forzar un paso entero de cuatro unidades en caso de fallo. En strict basta $q\ge4m-1\ge127$. En forces_elem la desigualdad de capacidad es exactamente (2). En last se permite incluso $q\ge15$ sin tope superior, con la ocupación a lo sumo seis. El alcance de lean.md es fiel. No repetí compilación.
