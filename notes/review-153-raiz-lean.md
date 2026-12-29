# Revisión del hueco de orden raíz para todo tamaño desde 400

29 de diciembre de 2026. Comparé [§5](153/intercalado.md) con [root_gap_all](../lean/Erdos/P153AllGap.lean) y las definiciones importadas. No encuentro objeción invalidante.

- La lista sin repeticiones tiene longitud exactamente \(n\). En el extremo \(n=400\), los parámetros dan \(s=21\) y \(m=358\). En general no hay truncamiento de la resta, pues se prueba \(n=m+2s\). Bertrand llena internamente las dos hipótesis de primalidad de [square_root_gap](../lean/Erdos/P153RootGap.lean).
- [Sidon](../lean/Erdos/P153.lean) permite términos repetidos en una suma y sólo acepta la igualdad de pares salvo intercambio. [sumAt y MaxGap](../lean/Erdos/P153Mesh.lean) también incluyen los dobles y cuantifican sobre dos valores distintos consecutivos en el soporte de sumas. El desplazamiento de las posiciones impares por su propio mínimo, especificado en §1, es necesario para la comparación con \(4pj\).
- Con \(r=\lfloor\sqrt n\rfloor\ge20\) se tiene \(75000(r+1)\le79000r\). El enunciado final no deja hipótesis de distribución de primos, del núcleo ni de las puntas. No da la cota simultánea de colas.

Compilé con Lake y consulté los axiomas de Erdos.P153.root_gap_all. Sólo aparecen propext, Classical.choice y Quot.sound.
