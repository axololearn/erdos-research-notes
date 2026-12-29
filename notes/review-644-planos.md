# Revisión del segundo momento para b bloques

29 de diciembre de 2026 UTC. Lectura independiente por IA de [planos](644/planos.md), huella SHA-256 `5a11740e8583e83ae3fd67d058e276eab4eee28647ca02a31bad231caf84c8b8`, y [P644Plane](../lean/Erdos/P644Plane.lean), huella `294f5a5ecf084a54277b9c8429704ec4c223bd3630c98e0402baea3510d8bcaf`. No encontré una objeción invalidante. El cálculo permite ampliar la familia de residuos finitos.

## Comprobaciones de la candidata

1. Una pareja x,y que no corta la fila i está en el bloque complementario i. La negación de la existencia de una transversal de a lo sumo dos da por tanto cobertura incluso para $x=y$. A la inversa, si sólo se postula cubrir pares distintos, cada punto figura en algún par distinto porque $n>1$. Se permiten filas repetidas y las cargas cuentan índices, sin deduplicarlos.
2. Si x perteneciese a lo sumo a q bloques, la unión de esos bloques tendría tamaño a lo sumo $qm=n-u<n$ y no cubriría alguna pareja con x. Los excesos sobre $q+1$ suman uno por $bm-(q+1)n=1$. De aquí se deduce el único punto excepcional, incluso cuando $u=1$.
3. Las dos diagonales cumplen papeles distintos. La identidad completa de Gram es $\sum_{x,y} z_{xy}^2=\sum_{i,j}p_{ij}^2$, con $p_{ii}=d_i$. La diagonal de **bloques** aporta D, precisamente la suma de todos los $z_{xy}$. Al quitarla queda la segunda identidad escrita. La diagonal de **puntos** sigue presente en los dos momentos. Cada x aporta $q+1$ al primero y $q(q+1)$ al factorial. La cota superior usa $W^2$ términos, y la inferior $b(b-1)$, sin factor de dos. La brecha se reduce a $(q+1)(q-1)(q-2)$ independientemente de u.
4. Para $q=2$ esa brecha desaparece. La igualdad fuerza $z=1$ o 3 en cada entrada, pues el defecto para 2 es uno y ningún defecto es negativo. Para cada x, restar W de la suma de su fila da $2u+2-|T_x\cap Q|$, necesariamente par. La cobertura de la pareja de x con el punto excepcional fuerza $|T_x\cap Q|\ge2$. La suma da $12u<14u+2$, contradicción válida también para $u=1$. No se usa que las ternas sean distintas.
5. Para la aplicación, una transversal con menos de m puntos se podría ampliar hasta m y seguiría siendo transversal. El complemento de ese conjunto lo impide. Para completar cada fila a tamaño K se dan puntos privados distintos por fila. Toda transversal de la ampliación se retrotrae sustituyendo cada punto privado por un elemento de su fila original no vacía, sin aumentar la cardinalidad. Las transversales originales siguen sirviendo. Con $u=\lfloor(K-q+1)/q^2\rfloor$ y q fijo, para K grande se obtiene $f(K,b)\ge(q+1)u+2$. Esto justifica el límite inferior para todos los tamaños. No prueba la existencia de límite ni decide la cota superior para siete.

## Correspondencia formal

Compilé desde la carpeta lean, cargando el entorno local, `lake build Erdos.P644Plane`. Para `Plane.two_point` y `seven_residue_one`, `#print axioms` da únicamente `propext`, `Classical.choice` y `Quot.sound`. Comprobé también la especialización a tipos Fin de las cardinalidades indicadas, sin aportar ninguna condición de diseño, de incidencia ni de intersección.

La prueba calcula la energía completa, con ambas diagonales, en `gram_squares`. Guarda el término diagonal de bloques al aplicar la parábola en cada fila salvo su propia posición en `row_bound` y `energy_floor`. El sumando D aparece por tanto en ambos miembros de la versión de Lean. `energy_ceil` equivale a añadir D a la cota escrita de la energía factorial. `no_cover_aux` construye la excepción en el suelo entero antes de restringir la energía a su complemento. El caso dos se transporta mediante una biyección con Fin 7 y usa la prueba de paridad de [P644](../lean/Erdos/P644.lean). La conclusión formal admite puntos coincidentes e índices repetidos. Se formaliza la parte finita del enunciado escrito. El paso asintótico anterior es una verificación matemática.

## Refuerzo obtenido en la lectura

Con los mismos q, b y u se puede tomar
$$
    n=bu+qs,\qquad m=(q+1)u+s,\qquad 1\le s\le\lfloor q/2\rfloor .
$$
La conclusión sigue siendo válida. Supongamos cobertura. Cada frecuencia es al menos $q+1$ pues $n-qm=u$. El exceso total es s. Hay h puntos excepcionales, de frecuencia estrictamente mayor, con $1\le h\le s$. Para el bloque i sea $e_i$ su número de excepcionales. Entonces
$$
 \sum_i e_i=h(q+1)+s,\quad
 E=\sum_i e_i^2\le h(h(q+1)+s),\quad
 W=n-h,\quad D=bm^2-2m(h(q+1)+s)+E.
$$
Aplicar las dos cotas originales sobre los W puntos ordinarios. La brecha inferior menos superior dividida por $q+1$ es
$$
\begin{aligned}
 &(2u+1)qW-bqu(u+1)-(D-W^2)\\
 &=(q-1)s(q-2s)+(s-h)\big(q-s+q(s+h)\big)+h(h(q+1)+s)-E .
\end{aligned}
$$
Verifiqué esta identidad polinómica por `ring` en Lean. Los tres sumandos de la derecha son no negativos. Como la brecha no puede ser positiva, se exige $q=2s$, $h=s$ y $e_i\in\{0,h\}$ en cada bloque. Todos los excepcionales tienen la misma lista Q de $q+2$ bloques, y cada intersección de dos ordinarios tiene tamaño 1 o $q+1$ por igualdad en el segundo momento.

Fijando x ordinario, $q$ divide
$$
   \sum_y(z_{xy}-1)=(q+1)m-s|T_x\cap Q|-W
                    =qu+2s-s|T_x\cap Q|.
$$
Como $q=2s$, resulta $|T_x\cap Q|$ par y al menos dos por cobertura. Sin embargo
$$
       \sum_x |T_x\cap Q|=(q+2)(q+1)u<2W ,
$$
pues la diferencia es $q(q-1)u+2(q-1)s$. Se obtiene la contradicción también en el borde. Para $k=q^2u+(q-1)s$ esta variante da $f(k,b)\ge(q+1)u+s+1$. Es un resultado escrito adicional. La comprobación de la identidad por Lean no certifica el resto del refuerzo.
