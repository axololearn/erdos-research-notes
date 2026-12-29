# Revisión de las secantes de tamaños dos y tres

29 de diciembre de 2026 UTC. Revisión adversarial por IA de [secantes](1159/secantes.md), versión de SHA-256 78d83849e454d6fae5990a791dbde9b42482eb7b0e329dca73f8b9be80c9f88c. **Sin objeción matemática**, condicionada a la [proposición sobre huecos](1159/huecos.md), cuya prueba corresponde a otra revisión. En (1) falta una segunda barra inversa tras $c=0$ para producir el salto de línea de cases en LaTeX.

## Momentos, congruencias y ajuste de la constante

Poner $N=p^2+p+1$. Rehice la cuenta en la forma $2t=4(p+1)s-s(s-1)-4N$. Completar el cuadrado da $6p+9/4$, y al sustraer $2(4p-1)/3$ o $3(p+1)$ quedan respectivamente $10p/3+35/12$ y $3p-3/4$. Para cada haz hay exactamente $s+p{\bf1}_{P\in S}$ incidencias y descontar $p+1$ da el residuo de la nota. Si la familia fuera vacía éste se anularía simultáneamente en S y en el complemento, imposible para $3\nmid p$ y p grande por el tamaño obligado de S.

Con $c=0$, en una positiva el peso de las otras en un punto es $a_P-1+2b_P$, congruente a $-1$ fuera y a $p-1$ dentro. Los $p-1$ puntos exteriores aportan como mínimo $2p-2$, a lo que se añade uno por la propia recta al escribir $A+2B$. Para una negativa son $p-2$ puntos exteriores y el residuo interior de $2a_P+b_P-1$ es $-p-1$. Las cotas para $(A+2B,2A+B)$ si existen ambos signos son $(2p-1,2p)$ para $p\equiv1$ y $(2p+1,2p-3)$ para $p\equiv2$. Si falta un signo se usa sólo la fórmula del existente y se obtiene al menos $2p-3$.

Para $p\equiv2$, la aparente pérdida de una unidad en $3t$ sólo importa en caso de igualdad simultánea. Ello fuerza en cada punto de S uno de $(2,0),(0,1)$, porque el residuo no permite $(0,0)$. Se deduce $s=A+3B=(8/3)p+O(1)$, incompatible con (3). Para $p\equiv1$ se obtienen $(1,0),(0,2)$ y $s=2A+3B/2=(7/3)p+O(1)$. Ambos argumentos usan sólo axiomas de plano. Funcionan para el orden suficientemente grande indicado.

## Dualidad y posible haz completo

En $c\ne0$ todos los puntos exteriores están cubiertos. Si falta cobertura en S, basta exactamente la especialización $C=4$ de la proposición de huecos, pues (3) ya da $s=2p+O(\sqrt p)$ y $5p/3-O(\sqrt p)>3(p+1)/2$ para p suficientemente grande.

Si hay cobertura completa, en el dual desarguesiano de orden primo se obtiene un bloqueador. Verifiqué en [Szőnyi y Weiner, p. 2, resultado 1.2(1)](https://real.mtak.hu/10771/1/szonyiweinerstabblset4revised.pdf#page=2) que el enunciado de Blokhuis sí se refiere a conjuntos minimales pequeños en el caso primo. El bloqueador inicial admite un subconjunto minimal cuyo tamaño sigue estrictamente bajo $3(p+1)/2$, por lo que contiene una recta dual completa. No se necesita minimalidad de S ni de la familia inicial.

Si quedan $e<(p+1)/2$ rectas fuera del haz, cada recta del haz, suprimiendo O, hasta cuatro posiciones de S y sus incidencias con las adicionales, conserva al menos $p-4-e>0$ puntos testigo. En ellos su signo es necesariamente c. Cada adicional, si existe, no contiene O y conserva al menos $p+1-4-(e-1)>0$ puntos exteriores sólo en una recta del haz y en ella misma. Su signo debería ser cero. Si no hay adicionales, existe un punto de S distinto de O por el tamaño de S y allí el signo del haz contradice $p\ne0\bmod3$. Esto valida la reducción dual y el argumento de los haces.

## Observación adicional

En $p\equiv2$ se puede excluir incluso $3t=4p+1$ para p grande y $c=0$. Cada exceso en las cotas para $A+2B,2A+B$ es un múltiplo de tres por las congruencias punto a punto sobre cada recta. Luego uno de los dos excesos sería cero y el otro tres, con ambos $A,B=2p/3+O(1)$. Si es exacta la negativa, $b_P>0$ en S exige $(0,1)$, y en los restantes $a_P\le5$ por el exceso máximo de la positiva. Así $s\ge3B+2A/5$ excede $2p+O(\sqrt p)$. Si es exacta la positiva, sus puntos interiores tienen $(2,0)$, y los restantes tienen $(0,1)$ o $(0,4)$. Cada negativa contiene a lo sumo un punto de tipo $(0,4)$ por el mismo presupuesto de tres. Hay a lo sumo $B/4$ de esos puntos, luego $s\ge A+3B-3B/4=(13/6)p+O(1)$, también imposible. En consecuencia $3t\ge4p+4$ en esa clase. Esta observación es independiente del dictamen solicitado.
