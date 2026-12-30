# Ensayo con once órbitas de tres

29 de diciembre de 2026 UTC. [Frontera](frontera.md). Las dos pruebas resultantes están en [cambio](cambio.md) y [tres](tres.md). Se explica cómo se buscaron las configuraciones, sin atribuir conclusiones matemáticas a los límites de tiempo.

## Coordenadas

[turn.cpp](../../experiments/107/turn.cpp) busca configuraciones enteras en la retícula triangular. Con cada punto $(x,y)$ toma también $(-y,x-y)$ y $(y-x,-x)$, sus dos rotados en base de 120 grados. Permite un cambio simultáneo de varias órbitas. Para la propuesta de movimiento elige un vector aleatorio, calcula los primeros cruces con rectas de otras órbitas y usa coma flotante sólo para escoger el paso y aceptar o rechazar la propuesta. El conteo de convexidad se actualiza por las paridades de [mutaciones](mutaciones.md), recalculando también los signos de las ternas que tengan dos o tres puntos móviles. Aquí los índices no siguen el orden de abscisas y no se usa la regla de un único cambio.

```sh
D=work/107b
mkdir -p "$D"
clang++ -O3 -march=native -std=c++20 experiments/107/turn.cpp -o "$D/turn"
"$D/turn" 8 80000 107 >"$D/turn.dat"
python3 experiments/107/rotated.py "$D/turn.dat"
clang++ -O3 -march=native -std=c++20 -DNPOINTS=30 experiments/107/turn.cpp -o "$D/turn30"
"$D/turn30" 30 80000 10711 >"$D/fresh30.dat"
python3 experiments/107/rotated.py "$D/fresh30.dat"
```

En la primera ejecución llegué a 27 heptágonos y en una continuación desde esa base a 18. Para reanudar se da un cuarto argumento y por entrada estándar las coordenadas de los representantes, sin las tres columnas iniciales de ronda, paso y puntuación. En orden treinta apareció una configuración sin heptágonos que se guarda en [treinta-rotacion.txt](../../experiments/107/treinta-rotacion.txt). En ella hay 5955 hexágonos. La muestra de [cambio](cambio.md) es distinta. Apareció en un lote de ochenta reinicios con 60000 pasos y semilla 1556, guardando las primeras soluciones de cada ronda. Se detectó que admitía el centro. Se perturbó dentro de la misma tabla de signos hasta cambiar la orientación de una pareja respecto del origen, y se redondearon las coordenadas de las dos tablas a escala menor. La comprobación de [seam.py](../../experiments/107/seam.py) parte de las tablas finales y no depende del proceso estocástico.

## Ensayo SAT

[orbits.cpp](../../experiments/107/orbits.cpp) contiene dos ensayos sin certificado ni conclusión. El primero ordena las órbitas por radio no creciente. Un punto de radio máximo de cualquier subconjunto es extremo en el mismo, con la tangente como recta de soporte. Se puede suponer que ese punto sea el primer representante de su órbita mediante rotación. Desde él los demás del sufijo están en un semiplano abierto. Una cadena de seis vértices en orden angular, girando siempre a la izquierda desde el primer representante, formaría un heptágono con éste. Las condiciones de cadena usan esta observación, junto con la transitividad de los órdenes radiales normalizados. Se admiten perturbaciones para evitar alineaciones con el centro, aunque éste no sea uno de los 33 puntos.

La segunda prueba experimental añade restricciones de áreas con tres órbitas. En particular la suma de los determinantes orientados de las tres ternas $(A,R^iB,R^{-i}C)$ para i de cero a dos se anula por bilinealidad y $I+R+R^2=0$. El programa incluye filtros adicionales de pares de triángulos que no han sido auditados. Ninguna de las dos fórmulas se usa para una afirmación geométrica. Las ejecuciones de CaDiCaL 3.0.1 sobre las fórmulas generadas por los argumentos `11` y `11 strong`, de 582412 y 597262 cláusulas respectivamente, se detuvieron por tiempo a los 100 y 180 segundos.
