# Alcance formal del 667

[El módulo P667Lines](../../lean/Erdos/P667Lines.lean) compila y sus tres consultas de axiomas dan únicamente `propext`, `Classical.choice`, `Quot.sound`. Se verifican dos piezas de [banderas §3](banderas.md) y una de [borrados](borrados.md).

Para calcular el número de rectas que dan una ocupación insuficiente, sea N el número de rectas y u el número de rectas por punto. Tomar $A_{ij}=N[\text{el punto i está en la recta j}]-u$, pesos $0\le w_i\le L$ enteros y $K=N^2 u$. Las cotas de producto escalar no positivo en filas distintas y de norma al cuadrado a lo sumo K se toman como hipótesis. El lema `energy` da la cota de suma de cuadrados de los recuentos centrados. Con $t=u\sum_i w_i$, el lema `few` transforma esta cota en un recuento de las rectas con la mitad o menos de la media. La misma interpretación sirve para hiperplanos que contienen la recta en lugar de puntos de ella.

En `deletion` se postula que cada arista rota mata a lo sumo una cantidad fija de certificados y que todo certificado es alcanzado. Se obtiene la desigualdad de cardinales final por unión. Quedan en papel la geometría de las incidencias, la concentración de la muestra, los contenedores, la configuración de los certificados y sus cuentas por arista. Ninguna de las dos notas decide el problema general.

## Costes de retorno

[El módulo P667Return](../../lean/Erdos/P667Return.lean) también compila. Las seis consultas de axiomas de los enunciados indicados a continuación sólo devolvieron para ellos los tres axiomas estándar.

Se lleva una lista de costes reales, uno por vértice con sus aristas ya acreditadas. `Cost` acota la suma de todos y la de **cada prefijo**. Se verifican las cuentas para pasar de una lista inicial a la siguiente (`start_next`), transferir las peticiones por camino y por reserva (`ask_next`, `ask_reserve`), descontar la arista final de cada sufijo de peso a lo sumo uno (`suffix`) y controlar el prefijo de p vértices en los dos finales (`collision`, `star`). En `Path` cada letra ya tiene descontada su arista al padre, como permite `Cost.last`. En `collision` los bloques descontados entran como hipótesis. En `star` se exige peso total de hojas a lo sumo dos. Los lemas no afirman que se hayan incorporado p vértices distintos.

Por tanto [retorno](retorno.md) conserva en papel todas las condiciones de realización en el grafo, la poda y partición, los recuentos de niveles y la verificación de los pesos a partir de la palabra. Quedan también en papel la conclusión de medida de [dígitos](digitos.md) y la cota de [saltos](saltos.md).

## Cuentas de dos dígitos

[P667Digits](../../lean/Erdos/P667Digits.lean) compila. Las consultas de los cuatro lemas siguientes devuelven sólo los tres axiomas estándar. `distortion` verifica la dilatación mínima del cociente entre dos puntos en lugar de usar derivadas. `choose` toma los dos enteros vistos como reales y la condición de error en el punto bueno. Concluye su orden y los límites para el primer dígito y la suma escalada. `band` verifica que en todo el trozo se conserva la nueva banda, y `width` comprueba que el ancho imagen alcanza la cuota para la siguiente etapa. Las entradas están en [dígitos §§2–4](digitos.md). La búsqueda de enteros por aproximación de Dirichlet, las longitudes excluidas y el argumento infinito no están en el módulo.
