# Balance de Erdős 616

30 diciembre UTC, 04:30–05:50. El [problema y las fuentes](frontera.md) piden el máximo T(r) de la transversal mínima entre familias r-uniformes con la propiedad local de intersección para uniones de talla hasta $3r-3$. **Permanece abierto**. Con las dependencias indicadas abajo se obtiene, para $r\ge3$,
$$
      1+\lfloor 3r/16\rfloor\le T(r)\le\lceil2700r/13501\rceil .
$$
La construcción inferior es anterior. La cota superior hallada en el último manuscrito de Osorio Oviedo era $\lceil3200r/16001\rceil$. Aquí se reduce en un entero para $r=27002$, de 5401 a 5400. El primer avance de este bloque con factor 3000 aún daba 5401 en ese ejemplo.

## Lectura de la prueba cuantitativa

* [Dobles](dobles.md) da la cota con factor 3000. Introduce la notación que sigue la prueba final, una comparación diagonal y una omisión común que reduce el coste de dos movimientos. Usa de Osorio Oviedo los lemas sobre ternas, listas, comparación de blancos, elección conjunta y compleción.
* [Equilibrio](equilibrio.md) reemplaza los parámetros de la elección conjunta. Se puede usar la selección de §2 por una ley estacionaria o el mínimo determinista de §6. Este último elige primero una terna que da las desigualdades simultáneamente para todos los procedimientos de cambio. [Revisión](../review-616-estados.md).
* [Ajuste](ajuste.md) modifica las estimaciones internas de la compleción contando las coincidencias en los puntos que se recortan al tomar el soporte. [Revisión](../review-616-ajuste.md).
* [Último](ultimo.md) combina los dos resultados, usa de nuevo las diagonales y movimientos de dobles, y añade el primer tanteo por una tercera fila para limitar la coincidencia exterior antes de elegir la fila definitiva. Se debe leer con el original de Osorio Oviedo citado en las primeras dos notas. No es una prueba independiente de ese original. La [guía de Lean](lean.md) recoge lo comprobado, con cuatro módulos parciales. No hay certificación formal completa de las cotas.

## Rutas alternativas y regreso

* [Cadena](cadena.md) y [estrella](estrella.md) fuerzan la cota óptima bajo crecimiento de las intersecciones mínimas en exclusiones sucesivas o un núcleo casi denso. [Medida](medida.md) y [cinco](cinco.md) permiten pesos fraccionarios y separan varias hipótesis con ejemplos.
* [Enlaces](enlaces.md) y [propagación](propagacion.md) obtienen núcleos globales por condiciones locales de cobertura en la vecindad de una fila. Falta probar que en un posible contraejemplo se pueden localizar esas coberturas.
* Un primer rango pendiente es $r=5t+2$ con $t\ge7$, ahora excluido para $t\ge5400$. Aquí $s=\Delta=1$. En un estado con los tres pares de intersección mínima y el único punto triple, una lista sobre cualquier pareja admite a lo sumo una respuesta de coste positivo, por (pair) de Osorio Oviedo y la integridad. Salvo esa posible respuesta, el cambio conserva la condición de los tres pares mínimos. Las listas sobre parejas mínimas tienen al menos dos entradas en esta escala, por lo que tales estados iniciales se obtienen tomando un elemento de coste cero. Sería útil acotar exactamente el aumento de la unión de contactos tras varias sustituciones en ese sistema. La cota de equilibrio utiliza sólo un cambio por posición y no relaciona trayectorias largas. Esta es una barrera concreta de la prueba junto con las pérdidas acumuladas en la compleción y en las cuatro diagonales.
