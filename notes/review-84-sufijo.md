# Control del lema de sufijos y el déficit

30 de diciembre de 2026 UTC. No hallé fallo. El primer b excluido por $a+b\ge t$ no se usa en el primer recuento. Si existe es el cero de la nueva lista de B. Todo b anterior satisface $a+b<t$ por la elección del mínimo y $a+b\ge t-m$ por $m\ge t-a$. En la intersección el único posible es a y se da pues $0\in B$. El nuevo C conserva todos los sufijos porque se recorta su prefijo de longitud m. Las partes de A y B consumidas sí son disjuntas incluso si las de C se solapan. La igualdad exige bloques de $k+1$ por la desigualdad del déficit, y fuerza entonces $a=t-k-1$ y dos entradas en total. La lectura inversa desde cada extremo deja precisamente las dos listas de múltiplos. Para $t$ divisible por $k+1$ el recuento de C mínimo en cada sufijo es el piso indicado.

La cota de estabilidad vale y puede reemplazarse el coeficiente $k(k+2)/(k-1)$ por
$$
 \max\{(k+2)/2,(2k+1)/(k-1)\}.
$$
En efecto en un bloque largo escribir $m=k+1+kq+r$ con $0\le r<k$ y $q+r\ge1$. Entonces $s\le2+q$, el déficit parcial es al menos $(k-1)q+2r$, mientras que $m\le(2k+1)q+(k+2)r$. Sumar tras aplicar el máximo. En particular para k igual a dos basta cinco.

## Adenda independiente de correspondencia

En `P84Suffix.lean`, leído sin repetir compilación, `half` demuestra la desigualdad del §1 para $k=2$. No requiere declarar $C\subseteq[0,t)$ pues cobra también los elementos de C desde t en adelante en cada sufijo. Bajo la premisa del texto ambos recuentos coinciden. La hipótesis $t>0$ ya se sigue de $0\in A$ y la cota superior de sus miembros. En `sum_aux`, r es el desplazamiento acumulado en B, sin trasladar el propio C. El m de esa prueba representa $r+m_{texto}$, por lo que $m-r$ es precisamente el tamaño del sufijo consumido. La intersección de las dos imágenes se cobra a lo sumo una vez en $a+r$ y ese valor asegura sufijo no vacío, suficiente junto con la desigualdad estricta. Las listas pasan a la siguiente llamada con $0\in A'$ y $m\in B'$ salvo en la salida $m=t$. Ninguna objeción al alcance. Quedan fuera del módulo la igualdad, el déficit cuantitativo y los demás k.
