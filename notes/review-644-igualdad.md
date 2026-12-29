# Revisión adversarial del caso de igualdad

29 de diciembre de 2026 UTC. Revisión independiente escrita por IA de [igualdad](644/igualdad.md), junto con [residuos](644/residuos.md). No encontré objeciones que invaliden el argumento.

1. Para cada bloque, la holgura de la cuerda es $e_i(s-e_i)$, donde $e_i$ cuenta los omitidos de ese bloque. El factor $s+1$ con que interviene en (3) es positivo. La igualdad global anula todas las holguras y cada bloque contiene a todos los omitidos o a ninguno. El total de sus incidencias es $rs+s$, por lo que la familia E común tiene $q+2$ índices incluso si dos bloques coinciden como conjuntos.
2. Un punto elegido x tiene $e_x\ge1$ porque cubre la pareja que forma con cualquier omitido. Al quitar los s omitidos se restan exactamente $s(e_x-1)$ a la fila completa. Por $s<q$ la cota (3) sería estricta al tener $T_x<qu$. De ahí $e_x\le2$ por $s>0$. El peso de los elegidos en E es $(q+2)(m-s)=(q+2)(q+1)u$.
3. La igualdad en (4) se exige por pareja ordenada de índices distintos. Cada carga entre dos índices de E debe valer u o $u+1$. El recuento de $e_x(e_x-1)$ incluye precisamente esas parejas. La diferencia entre el mínimo y el recuento por puntos es $(q-1)(qu+2s)$, estrictamente positiva. No se necesita igualdad en la cota de cuadrados de todas las filas, aunque también se obtiene.
4. Para $s=q-1$ la condición débil equivale a $u\ge q-3$ y para los demás residuos se vuelve estricta si aquélla se cumple. Se conserva siempre $u\ge1$. La extensión al borde es escrita y no se debe atribuir a la formalización anterior del caso estricto.
