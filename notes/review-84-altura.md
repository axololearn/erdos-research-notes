# Lectura de ápice §§2–5

30 de diciembre de 2026 UTC. Tomadas las entradas de rayos y el transporte de §1, no veo defecto en los tres presupuestos ni en la unión final. En el contenedor las parejas excepcionales son las que producen distancias en su tercer soporte. Se incluyen necesariamente las distancias ausentes y pueden entrar presentes. Usar el primer h con pocos pares de ese soporte sólo paga $O(n^{7/8})$ bits anteriores no forzados y la misma cantidad como suma de coincidencias de los rayos. No se presupone que h esté realmente ausente. El límite de $O(n^{7/8})$ posiciones eliminadas de U,V por exceso de ternas deja la otra proyección controlada por §1, incluso con ramales omitidos de altura repetida. El intervalo de origen se conserva como dato habitual cerca de las uniones.

En (2) el máximo de V' sirve aunque no sea una posición efectivamente elegida porque las parejas las cuentan los soportes. La no negatividad de las alturas obliga a que toda s restante no supere ese máximo, y a la inversa para t frente al mínimo. En (3) el máximo positivo utilizado en cada sitio cobra un tramo distinto de las aristas omitidas. Elegir las alturas menores libremente sólo amplía la cuenta. Las medias ponderadas de §4 cancelan j de forma exacta y el segundo caso da a lo sumo .6286825 n antes de términos menores. En el bosque hay a lo sumo $O(\sqrt n)$ tamaños grandes que describir y es válida la uniformidad del error por la hipótesis de tamaño mínimo creciente. Las componentes pequeñas requieren sólo un registro de la unión.

## Refuerzo de (3)

Tras retirar excepcionales, en cada sitio x con alguna altura positiva restante usar g para el máximo de éstas. La clave $(s=x-g,g)$ determina x. Para g fijo hay a lo sumo $j+o(n)$ posibilidades de s por (2), uniformemente para todos los g. Para cada clave usada se pueden indicar las restantes alturas positivas de ese sitio por $g-1$ bits. Ignorar que dos claves no pueden especificar un mismo x sólo aumenta la cota. Por tanto en lugar de la potencia de base $(1-z)/(1-2z)$ con exponente $d+1$ basta
$$
   \prod_{g\ge1}(1+2^{g-1}z^g)^{j+o(n)}
       \le \exp((j+o(n))z/(1-2z)).
$$
Las excepcionales se guardan por separado. Se puede promediar así el nuevo (3) con $1+z/((1-2z)\log 2)$ copias de (1) para eliminar j.

Adenda 01:55 UTC. La sustitución en (3) con $z=1/8$ da en efecto $1+1/(6\ln2)<1.241$ como factor de j y 3 como factor de q. El primer umbral produce .615 exacto y en el otro la fracción tope es $1.3773225/2.241<.615$. La nueva redacción mantiene el criterio de claves para las altas positivas después de retirar las excepcionales. Sin objeción.
