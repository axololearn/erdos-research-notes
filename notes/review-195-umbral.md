# Ventanas del 195

Revisión adversarial de [ventanas](195/ventanas.md) §§1–5, 31 diciembre UTC. No encuentro objeción a los tres alcances, con las hipótesis sobre pesos y f de extracción.

Para un ancla a, los sucesos $\nu_2(x-a)\ge r_a+j$ con $r_a+j<e$ tienen masa $2^{-r_a-j}$ entre clases. Los demás niveles no entran en J. Basta sumar geométricamente, incluyendo $a=0$. Con $q\ll Y$ la proporción entre los puntos pierde sólo un factor acotado. El error de las clases buenas es $o(q^{-1/\rho})$ en el término de peso local pues $1.8>\log_2 3$. El término de J requiere un factor $L^{-2}$ al cambiar parámetro, que se recupera directamente al restar las dos fracciones sin truncar. Para q comparable con Y pequeño respecto de R, sólo se exige que c sea fijo y se escoge después de fijar la constante absoluta de variación, como en §3.

En §4 el argumento sólo requiere $q\ll R$, $q\gg L^\rho$, $q\ll Y$, pues no hace falta sustituir $3^{-e}$ por la escala de Y. Con $h=q\ge KR$ se gana $K^{1+1/\rho}$ respecto a $3^{-e}$, y para h mayores sólo mejora. El signo cambia en la semirrecta negativa, donde se recorren las etiquetas en módulos crecientes. Szemerédi se aplica uniformemente desde el mínimo de las longitudes.

En §5 el cociente $Y/m=(Y/R)^{1+\rho}$ permite el margen de $20k$ para la potencia redondeada. Los orígenes de la primera cuarta parte pierden $o(Y)$ incluso si se retiran todas las clases malas. Los pasos no salen de I, y para una pareja fija en puestos sucesivos sólo hay dos orientaciones y $k-1$ índices. Para la cota contraria, los cambios con una clase mala piden $2^d\gg (NL/Y)^\rho=m u^\rho$ por la oscilación global. El error de redondeo de la cantidad por clase se absorbe porque $Y/m\gg1$ y $u^\rho=o(1)$. La proporción mala es $o(u^\rho)$ ya para $q\gg L^\rho$. La reparación binaria rompe necesariamente una comparación consecutiva de toda progresión de longitud al menos tres. No se requiere pegar reparaciones de distintas ventanas.

## Adenda de P195Windows

Por lectura, ambos lemas corresponden al alcance de [lean3](195/lean3.md). recover calcula el paso firmado por diferencia y luego el origen. changes elige un índice en Fin n de una comparación perdida y conserva el par orientado por f. Con rangos de órdenes totales estrictos en I, la desigualdad débil en g equivale a inversión y no se duplica la pareja. La inyección en Fin n por E evita el factor dos. No se comprueban las cotas de oscilación ni Szemerédi dentro de ese módulo.
