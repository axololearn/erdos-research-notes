# Carga de los terminales, comparación con Liu

29 de diciembre de 2026 UTC. Contrasté [órdenes](580/ordenes.md) con [Liu, teorema 1.2, §§2 y 7](https://hexagonmath.org/pdf/2612.05424v1). Sin objeciones invalidantes. En particular el k de la aplicación cuenta vértices del árbol y al usar el teorema 1.2 se añade una arista y una hoja. En el caso sin padre no hoja de la clase menor se trata de un árbol trivial o de una estrella.

* La poda del huésped mantiene todos sus vértices. Si hubiera k+1 altos, borrar cualquier arista debe bajar a dos de ellos de grado k, de modo que los altos sólo pueden inducir una clique de orden k+1. En el otro caso O es independiente y cada alto tiene vecino en O. El supuesto numérico implica que el árbol de no hojas tiene diámetro al menos tres, permitiendo la raíz de B no terminal.
* El argumento de Liu 2.1 usa sólo la inyección por rotación a las marcas contadas por el prefijo. Si se pide el complemento de los saltos la misma rotación es sobreyectiva, pues el prefijo **estricto** anterior a la marca fallida corresponde al sufijo desde el hijo en el orden inicial. La inversión posterior de la cola que deja el prefijo mínimo fijo es la misma que en Liu. Esto conserva en (2) el ahorro indicado. En la suma sobre hijos se aplica 2.2 a cada rama, sin contar dos veces aristas de un fragmento ni deducir el ahorro en la raíz de la desigualdad en sentido inverso.
* Recalculando (3) con la fórmula de Liu 2.3 y $|R|=k$, el coeficiente tras quitar D es $I_B-1+2(I_A-1)+M_B-k=a-3-\ell$. Retirar un y baja el margen en $\tau-d_y$, con el signo correcto. La cuenta de fallos de (5) usa cero saltos y $b=d^*+1$ al fallar. En el primer prefijo exitoso, si la última posición no es marca válida las marcas contadas hasta entonces son inválidas y queda un crédito de una unidad.
* En §3 los dos rangos de y son disjuntos y cada uno garantiza éxito por un alto anterior. En el evento adicional de carga uno todavía quedan los u vértices altos ajenos a la vecindad cerrada de x. Ninguno es marca, y las marcas restantes son a lo sumo k−1. El primer punto de esa unión es uniforme condicionalmente al prefijo hasta y. Si cae en u, el éxito se da antes de la siguiente marca, por lo que sólo una de estas y puede necesitar la unidad adicional. Para d cero no se divide dentro de una suma no vacía.
* En (6) R es elegible después de escoger el huésped. Las estimaciones inferiores son simultáneas para cada elección de R, independientemente del recuento de permutaciones que la pruebe. Elegir el óptimo punto a punto da el máximo escrito.

## Refuerzo

Se puede reemplazar la segunda condición de (1) por $p(d_0-1)>\sigma(k+d_0-2)$. En efecto, para $d\ge d_0$, sea $q_x=u/(k-1+u)\in[0,1]$. Como $P\ge p$,
\[
 P\beta_y+p\nu_y
 \ge p\sum_{x\in A_y}\frac{b/d+q_x}{d+b}
 \ge \frac p d\sum_{x\in A_y}q_x
 \ge p\frac{d-1}{k+d-2}(1-\delta_y).
\]
El segundo paso equivale a $b(1-q_x)\ge0$. El tercero usa $\sum u=d(d-1)(1-\delta_y)$. La nueva fracción sigue creciendo en d. El primer requisito sobre X se mantiene.

## Adenda, terminales de carga múltiple

Revisé [excesos](580/excesos.md) con el mismo original. No encontré objeción invalidante.

* La primera parte de (7) añade a U, dejando W entero, de modo que se cobra exactamente $\rho-d_y$ por el cambio. La desigualdad interna para S se obtiene con $|N|-1=M+1$ aristas obligatorias y restando la raíz de la cuenta. Los cruces en la desigualdad de L se cuentan dos veces y las internas de L hasta cuatro, una sobrecuenta segura.
* En (8), en ausencia de una marca alta anterior, ninguna hoja posible antes de la siguiente marca es vecina alta de x. Si hay menos de t de las restantes, y ya era inválida. Por tanto el suceso descontado ya incluye la invalidez. La reducción de u es por inclusión para cada permutación fija y no cambia ni la marca siguiente ni su conjunto de candidatos. Para $h<d-1$ se toma como nueva lista a y, todos los h vecinos altos y exactamente $d-1-h$ de los u. En esta lista ficticia de d puntos son aplicables las mismas cuentas, pues para la parte descontada sólo interesan los puntos retenidos y la ausencia de marcas altas previas. Para $h\ge d-1$ basta la probabilidad $1/(h+1)$.
* Para $t\ge3$, al menos la mitad de las unidades por encima de uno provienen de rangos de tres en adelante o del exceso sobre d, y el muestreo sin reposición da el sentido correcto. Con $t=2$, condicionar al prefijo de rango dos deja al menos $d-2-h$ hojas no marcadas y a lo sumo k−1 marcas. El extremo $d=2$ no interviene porque $\mu\ge40$. En (9) comprobé $7/12>29/50$ y que en $[0,1/2]$ se tiene $\theta+(1-\theta)/6\ge29\theta/25$.
* Usando $\mu\ge10k/21$, $\mu-1\ge13k/28$ y $\sigma\le E/2$, el promedio perdido suma a lo sumo $(147/65+7/13)E=14E/5$. La diferencia final tras dividir por $\sigma$ es al menos $.16k-6.496E>0$.

## Adenda, igualdad en §5

Se sostiene la igualdad del nuevo criterio. Una sola incidencia con $b>0$ da holgura estricta ya que $p>0$. El caso $u=d-1$ fuerza un alto aislado en H, que toca a todos los ordinarios. En cada vecindad ordinaria la densidad entonces es menor que uno y la cota creciente en d debe ser exacta. Al borrar el aislado queda un conjunto de tamaño k−1 con suma de grados interna $k(|N|-2)>(k-1)(|N|-2)$, imposible por la estimación de Liu. Con $u=b=0$ cada vecindad es una componente completa de H y cada componente aparece como vecindad porque cada alto toca algún ordinario. Aunque haya aislados ordinarios en principio, ya se probó $d_y\ge d_0>0$. Por tanto no sobran vértices fuera de las componentes de tamaño k+1.

## Adenda, 31E y alcance formal

Releí [la mejora de la otra revisión](review-580-cargas.md) y los módulos [P580Charges](../lean/Erdos/P580Charges.lean) y [P580Sum](../lean/Erdos/P580Sum.lean). La nueva cuenta en rango uno de la lista reducida de (8) es disjunta de la de rango dos. Bajo el prefijo que termina en y hay $d-1-h$ candidatos y a lo sumo k−1 marcas. Si se usa un primer candidato quedan $d-2-h$ y no aumentan las marcas, luego cada una de las dos probabilidades condicionales es al menos q cuando $h\le d-2$. Se cobra como éxito previo a la siguiente marca, bajo la misma razón de simultaneidad de (8).

En two, $D=d-1$ satisface $28k\le62D$ y la ecuación para q se obtiene al multiplicar por su denominador y despejar. El caso $h\ge d-1$ se hace por separado, usando $f\ge t-1$. En three la variable t representa $\theta$, no la carga del terminal. La tasa es exactamente $1/2+(13/75)/2+(13/75)^2$. Las hipótesis high de no_budget se deducen de la suma en todo H por no negatividad. La pérdida omite el truncamiento superior de $\theta$ porque al exceder uno el cociente su contribución es cero igualmente. Para $d<\mu$ se asigna pérdida cero y el cobro de $2\sigma$ basta para el término reducido $2\sigma r$. Se reproduce el factor $4743/1624$ y la comparación final es estricta. Verifiqué la correspondencia de los enunciados, no la compilación. Los sucesos de orden, sus probabilidades y los argumentos de inmersión no son parte de estos dos módulos.

[P580Threshold](../lean/Erdos/P580Threshold.lean) compone los dos módulos anteriores con $w=t-1$, f el pago multiplicado por d y c el pago asignado a y. La primera alternativa de RankBound contiene $h\ge d-1$ y los terminales de carga uno por no negatividad. La suma de w alcanza X, y la media usa d exactamente una vez. En $d<\mu$ se usa la cláusula small. No se presupone el mismo d inferior para ordinarios sin incidencias. El alcance de threshold representa fielmente el paso condicionado desde las estimaciones locales al conflicto con el presupuesto.
