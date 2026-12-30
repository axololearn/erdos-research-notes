# Revisión adversarial de la cota métrica del 810

30 de diciembre de 2026 UTC. Lectura con IA de [la propuesta](810/error-metrico.md), §§2–5, con los lemas de [escala](810/escala.md) y [Hamming](810/hamming.md) como entradas.

* Intenté forzar una pérdida de tipo torre en el umbral del error. Las coberturas sólo usan potencias de longitud acotada por 2001. El número de escalas a evitar es polinómico en $1/\delta$, y la razón 1000 entre escalas cuesta una exponencial. Las pérdidas no explícitas de estructura y de Hales–Jewett se aplican una vez fijada la densidad, sólo al umbral de n. De ahí la importancia del orden de límites.
* Un par de filas no repite par de colores por la separación de columnas. Dos centros a distancia mayor que $4/b$ no pueden compartir un par. El cociente entre el cuadrado de $\delta^2n^2/8$ y $8n/\delta^2$ sí da $\delta^6 n^3/512$. Incluso si la métrica admite infinito, cada uso de la desigualdad triangular para acotar un error tiene dos sumandos finitos.
* La intersección de listas da $v_y=u_xu_{x'}^{-1}$ en este orden. El error tras eliminar los traslados es $3/b$. Coincidir en clase implica distancia a lo sumo r por la escala vacía, sin pérdida por la longitud de una cadena. El argumento de Hamming §3 sobre el conjunto E sólo necesita que dos productos iguales den el mismo color en esas casillas. No hace falta elegir de antemano una etiqueta para cada color fuera de ellas.
* Para el último traslado al caso de permutaciones el número de pasos malos es a lo sumo $rn^3$. Se puede elegir r menor que la mitad de la cota inferior normalizada de pasos, polinómica en la densidad a $\eta$ fijo. Tomar $\delta=(2A'/\log b)^{1/B'}$ en el primer argumento permite el supremo por aproximación.

Sin objeciones pendientes en el alcance revisado. No se verificaron en Lean los teoremas de estructura usados, ni se obtiene una cota subcuadrática para el problema general.
