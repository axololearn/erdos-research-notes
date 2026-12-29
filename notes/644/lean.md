# Cobertura formal del 644

La rama combinatoria de las demostraciones sobre recubrimientos está en Lean 4.37.0. Usar desde la carpeta lean los comandos siguientes.

    lake build Erdos.P644Complete
    lake env leanchecker -v Erdos.P644Complete

La compilación usa la versión de Mathlib fijada en el manifiesto. La auditoría de todo el proyecto examina las dependencias de las declaraciones y se ejecuta desde la misma carpeta con python3 verify.py.

| Archivo | Conclusión verificada | Fuente escrita |
|---|---|---|
| [P644](../../lean/Erdos/P644.lean) | seven_residue_one. En $7u+2$ puntos, siete filas de $4u+1$ elementos se cortan con dos puntos para $u\ge1$. Se admiten repeticiones. | [Doble recuento](pares.md) |
| [P644Plane](../../lean/Erdos/P644Plane.lean) | Plane.two_point. Generalización a $b=q^2+q+1$ filas de tamaño $q^2u+q-1$ en $bu+q$ puntos con $q\ge2$. | [Primer residuo](planos.md) |
| [P644Residues](../../lean/Erdos/P644Residues.lean) | Plane.residue_transversal. Las b filas de tamaño $k=q^2u+(q-1)s$ en $bu+qs$ puntos tienen transversal de dos para $1\le s<q$ si $q(q+1)+q(q-s)u>2s(s+1)$. | [Varios residuos](residuos.md) |
| [P644Complete](../../lean/Erdos/P644Complete.lean) | witness_residue y witness_all_residues. Existe una familia k-uniforme con la propiedad local para **toda** selección de como máximo b miembros y número transversal **exactamente** $(q+1)u+s+1$. El test anterior vale a la vez para todos esos s si $u\ge\max(1,q-2)$. | [Corolario](residuos.md) |

Los identificadores se leen en el espacio Erdos.P644. El caso del primer módulo tiene dos demostraciones distintas en el proyecto. La matriz de incidencias de los complementos es binaria, de modo que basta la desigualdad entera sobre sumas de cuadrados. La última formalización incluye la conversión de listas a subfamilias y el testigo de la cota inferior. No usa la existencia de un plano proyectivo.

Las [dos](../review-644-lean.md) [revisiones](../review-644-residuos-lean.md) de correspondencia son de IA. El proyecto no certifica la prioridad frente a la literatura, el ejemplo de plano para $s=q$, las afirmaciones asintóticas de otras notas ni una respuesta a la pregunta del límite de f. La variante no estricta requiere otro argumento.
