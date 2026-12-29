# Testigos para la rigidez de las dos opciones

La [primera revisión](../review-734-1.md) señaló que exigir una pareja por fibra para **algún** representante en ella no basta. Para los grupos aditivos de órdenes cuatro y dos, la diferencia de etiquetas (0,0,1,1) y las dos filas de soporte (1,0,0,1) tienen una columna activa en cada fibra. La traslación por uno identifica la pareja con los representantes 0 y 2. Con h=1 suma dos ceros. Por ello los textos [inicial](dos-opciones.md) y [reforzado](rigidez.md) exigen la identidad de la fibra para **todo** h. En esa aplicación la traslación debe ser de orden dos.

## La pérdida constante es necesaria

Partimos del ejemplo de la revisión. Sea r potencia de dos, D el grupo aditivo de un campo de orden r y G el producto de los grupos aditivos de órdenes dos y r. Así q=2r. Tomamos las filas i en un subespacio aditivo H del campo de tamaño m≥4 e índice acotado. Para h=(b,x) se define

$$
 a_i(b,x)=ix+bi^2,\qquad t_{ij}=(1,i+j).
$$

Los valores posibles de la diferencia de etiquetas son $(i+j)x+b(i+j)^2$. Para todo h, su única otra preimagen es $h+t_{ij}$, y las traslaciones no se repiten por fila. Con soportes $f_i(b,x)=1-b$ se cumple la identidad de dos opciones y hay r columnas completas. Con H=D es exactamente el ejemplo de la revisión.

Elegir ahora un entero $0\le s\le\min(m,r/m)$ y s filas j distintas. Asignarles elementos $z_j$ en clases laterales distintas de H. Para cada fila elegida retirar la incidencia de esa fila en $u_j=(0,z_j+j)$. Para cada fila elegida j y cada $k\in H$ con $k\ne j$, activar exactamente las filas j y k en la columna

$$
 u_j+t_{jk}=(1,z_j+k).
$$

Estas columnas son distintas entre todos los pares ordenados considerados, por la elección de las clases laterales. Para las filas i y j, cada producto perdido en la mitad b=0 se recupera en su pareja de la mitad b=1. No aparecen otros productos. Quedan exactamente $r-s$ columnas completas. Para s fijo admisible y r grande esto muestra la necesidad de un error constante, dependiente del cociente r/m. En particular, para $r/m=2^a$ con a entero no negativo fijo y m potencia de dos suficientemente grande se puede tomar $s=2^a$. El subespacio H existe porque su dimensión binaria es $\log_2 m$ en dimensión $\log_2 m+a$.

El [programa de comprobación](../../experiments/734/dos_opciones.py) usa sólo la biblioteca estándar de Python. Enumera las fibras, la identidad, los bloques desarrollados y los pares de puntos, añadiendo un bloque por fila. Los [resultados guardados](../../experiments/734/dos_opciones.txt) corresponden a r igual a 4, 8, 16 y 32. Se ejecuta desde la raíz de la investigación con `python3 experiments/734/dos_opciones.py`. No verifica la prueba asintótica.
