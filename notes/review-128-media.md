# Lectura del argumento por grado medio

30 de diciembre de 2026 UTC. [Media §§1–2](128/media.md). No veo un defecto en el intervalo de parámetros ni en el paso posterior al umbral.

La diferencia de las esperanzas se reduce a J por $\mathbb ES=\mathbb Ed^2$. Con d al menos r la pérdida adicional frente a la cota enunciada incluye $(M-m)(1-r/d)/2$ y el cuadrado no negativo. Con d menor que r, escribir $h=r-d$. La pendiente del término a comparar es $-M(1-2r)/(1-r)$, igual a $-M+Mr/(1-r)$. El cuadrático omitido es estrictamente favorable cuando h es positivo. Es también correcto el argumento de igualdad para $M=m$ porque la media de $S-F$ se anula cuando se toma θ cero y no puede haber ningún valor positivo. En la vuelta para plantillas regulares basta retirar masa r dentro de una vecindad, lo cual sigue funcionando si r excede un tercio siempre que no exceda el grado.

Para el corte, $s=1/(2(1-r))$ y $1-s=(1-2r)/(2(1-r))$. El supuesto contrario a la primera cota implica $m\le .16(1-r)^2/(1-2r)$. Esta cota cumple (1) exactamente cuando $4-34r+55r^2$ es no negativo en el rango considerado. El valor menor es .1580613843, correspondiente a t igual a .0938675227. La selección proporcional sobre H con el complemento entero cuesta más de .02 si se supone contraejemplo, y al dividir por $1-t/s=1/(2s)$ se obtiene la segunda desigualdad. No requiere la primera. Para r superior al umbral, usar en H el recorte con el umbral fijo, multiplicar toda la selección por $(1-r)/(1-r_*)$ y volver a multiplicar el coste por $s^2$. Si se usó como M el grado umbral, el resultado es exactamente .02 como máximo. Si se usó m, el fallo obliga a la última desigualdad del texto, con el factor $4s^2/50$.

**Mejora sugerida.** Para θ cero se puede mantener el cuadrático. Poner $q=M(1-2r)/(2(1-r)^2)$ y $u=M-r$. Para h positivo se tiene
$$
               (u+h)^2/h+qh\ge 2u(1+\sqrt{1+q}).
$$
Basta $Mr/(1-r)\le2u(1+\sqrt{1+q})$ para la cota superior de coste. En la aplicación al corte se tiene $q=.08$, de modo que se reemplaza el factor cuatro por 4.07846. En la frontera de esa mejora no basta eliminar el cuadrático para excluir la rama baja en un caso de igualdad.
