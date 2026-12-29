# Revisión complementaria del operador de 30.5841

29 de diciembre de 2026 UTC. Revisión de IA sobre [cota](153/cota.md), huella SHA-256 inicial `608e610f4136`, y su [verificador](../experiments/153/independent/check_30584.py), huella `b63b090e8c1e`. Continúa la [lectura anterior de 30.584](review-153-7.md). No hay formalización ni lectura humana.

**Dictamen.** El cambio a 30.5841 supera los dos verificadores en aritmética exacta. No encontré un error en la modificación. El operador y su función test son nuevos. La pequeña extensión por incremento constante del núcleo sugerida en el dictamen anterior ya no es el argumento utilizado.

1. **Operador y escalas.** El núcleo correspondiente a $C=305841/10000$ tiene valor base $78+10C=383.841$. Al multiplicar por 1000 se obtiene el entero 383841. El mismo factor se aplica a los pesos de todos los escalones, tanto para los términos con F como para los términos con J. La razón de medias usa $2h\cdot1000D_0 v_i$ en el denominador. En las dos cotas relativas de primitivas no queda factor de escala. En todo el texto el umbral para la razón de medias pasó a 529.0016.
2. **Masa y fronteras.** La masa M proviene de a,d y permanece inalterada. Las contribuciones de radios repetidos se suman en el cálculo alternativo. Hay 888 contribuciones y 885 radios. La cota final que usa el texto es $529.0016(1+1/700000)<5290024888916228480/10^{16}$, con margen mayor que 0.00013. Los argumentos de fronteras y celdas de la revisión anterior siguen siendo aplicables. No se cambió la malla ni el fichero de partición.
3. **Reproducción de la búsqueda.** Recompilé con C++17 y optimización O3, y usé los parámetros `300 30.5841 45` con la salida original de `partition.py`. Obtuve los 126082 bytes de [test_values.txt](../experiments/153/independent/test_values.txt) con SHA-256 `181593dcd8cdc4f3d228a019a296d3751c52ff614d9d5b7b37883b03bcfde61e`. El valor predeterminado en el generador C++ anterior sigue siendo 30.584 cuando se omite el segundo argumento. El comando explícito del texto sí usa 30.5841 y el certificado lee los enteros directamente.
4. **Contraste autónomo.** Incorporé [alternate.py](../experiments/153/independent/alternate.py), huella inicial `5a987fde04d7`. Lee sólo el vector, reconstruye la partición desde las fórmulas y comprueba los grafos locales por cierre de caminos de Floyd–Warshall. Para el operador usa la identidad de momentos primeros y acumulados de la revisión anterior. En cada evaluación usa el intervalo que termina en el nodo si el argumento coincide con un nodo, frente a la elección del intervalo de la derecha en el primer programa. Como las primitivas son continuas ambos métodos deben dar el mismo valor. Se recorren todas las celdas de la primera mitad y se usa la simetría demostrada para el resto. No se emplean paquetes externos ni coma flotante.
5. **Valores extremos.** En índices desde cero, la nueva máxima razón está en la celda 9545 y es
$$
 \frac{28697382928706764922063473312120134105253761}{54248203287061476592640000000000000000000}<529.0016.
$$
La pérdida relativa máxima está en la celda cero y es
$$
 \frac{3903287229884779721612774125}{2994866529106165290319915618385097}<1/700000.
$$
La holgura de M frente al producto correspondiente de los máximos exactos en la forma $\rho(1+\varepsilon)$ supera 0.0002622. Esta holgura no significa que se pueda añadir esa cantidad a C directamente, pues al cambiar C se modifica el operador.

Desde la raíz de la investigación ejecuté con éxito ambas comprobaciones.

```sh
python3 -E -s -B experiments/153/independent/check_30584.py
python3 -E -s -B experiments/153/independent/alternate.py
```
