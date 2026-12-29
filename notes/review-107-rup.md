# Lectura del verificador de propagación

29 de diciembre de 2026. [Sección 3](107/triangulo.md) y [rup.cpp](../experiments/107/rup.cpp). Regeneré la fórmula con 15 puntos interiores en un fichero independiente. El SHA-256 es 275262a607627691327c76d45be95cd7ad876fe6032a58e9216bc70b16e79d63. Compilé el lector con clang++ -O3 -std=c++17 -Wall -Wextra y le di esa fórmula con la traza local ya existente, sin regenerar la traza.

* La base empieza con un elemento ficticio y las m cláusulas en los índices 1 a m. Sólo se añaden índices consecutivos con referencias estrictamente menores. Una orden de borrado no altera la base. Por inducción conservar las cláusulas probadas es inocuo.
* La marca con índice n más literal registra que ese literal es verdadero para esta derivación. Marcar n menos literal al empezar equivale a negar la nueva cláusula. Las marcas viejas tienen identificadores distintos. Los literales verificados caben en el vector y no pueden desbordar al cambiar el signo. Si la cláusula nueva fuera tautológica la negación inicial sería incoherente, pero esa cláusula es de por sí consecuencia válida.
* En una referencia sólo se ignoran literales ya falsados. Un literal ya verdadero o dos literales desconocidos diferentes obligarían a rechazar. Permitir repeticiones de un único literal libre es correcto. Si no queda ninguno hay contradicción. Las aseveraciones no pueden desactivarse mediante NDEBUG porque el código rehúsa compilar así.
* El analizador no pretende validar LRAT arbitrario. Consume sólo el prefijo que deriva la cláusula vacía, ignora borrados y no permite referencias negativas para pasos RAT. Ninguna de estas limitaciones da una aceptación falsa de insatisfacibilidad para el DIMACS generado. No revisé aquí la equivalencia de la reducción geométrica a esa fórmula.

El lector alcanzó la cláusula vacía de índice 329636, como figura en la nota.
