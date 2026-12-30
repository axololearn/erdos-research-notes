# Lectura de propagación

30 de diciembre UTC. Sin objeción invalidante tras leer cadena §§1–3 y enlaces para la notación. En §1 la intersección triple está dentro de $B\cap F$, ocupa menos de t puntos y se puede ampliar ahí a una t-parte. La cuarta arista evita la triple y añade al menos $2m-|B\cap F|+t$ al exceso. La cancelación con la primera intersección da el valor indicado. Las inclusiones simétricas aprovechan los mismos t puntos ausentes.

En §2 el número de puntos adicionales omitidos es a lo sumo $c_A$, ya que la nueva traza sigue en $L_A$ y tiene al menos m puntos. Una t-parte que minimiza la intersección con T usa a lo sumo $(|P'\cap T|-s)_+$ puntos de T. El primer paso bajó el número de disponibles en T a lo sumo a $|T|-b$. Esto verifica la ganancia. Para la cobertura, el cambio de c a $c_A$ se hace en toda esta prueba de llegada. Es válido porque $|L_A|\ge2t+s$ se obtiene con un paso arbitrario, sin suponer cobertura. Si E tiene menos de m puntos en $L_A$, la t-parte final evita E y §1 obliga a $A\cap E\subseteq L_A$.

En la versión restringida no es necesaria la existencia de un cierre recursivo de buenas respuestas en B. Se usa la familia completa para deducir de la cota local en B que cada E cubre m puntos de $L_B$. Sólo el recorrido que transporta los puntos de Y exige permanecer en la subfamilia indicada alrededor de A. En cada transición se pierde a lo sumo c de los t puntos forzados fuera de A y se añaden a lo sumo $c+d$ puntos nuevos. Al final $|K|\ge2t+s$ permite escoger i puntos anidados hasta $k<t/3$, y $(2D+1)(c+d)<s$ da la contradicción estricta.

Ajuste opcional. La cota de D se puede bajar dos unidades. Para la llegada de §3 el primer b ya cumple $b\ge2m-|L_A|\ge s-c$, y la cobertura de §2 no carga pasos a §3. Se necesita a lo sumo $\lceil t/(s-c)\rceil-1$ pasos dobles antes de la última omisión. La condición (1) puede llevar por tanto $4\lceil t/(s-c)\rceil-1$ como factor de $c+d$.

### Adenda a §§4–5

Con V dentro de A la elección omitida en la traza reducida sigue siendo una t-parte de la intersección original, suficiente para §1. El límite de la intersección triple en V sólo usa el tamaño reducido de la traza y la omisión. Por proximidad se conserva $L_B\cap V=B\cap V$. Así las partes exteriores siguen intersectándose en al menos $t-c$. En la versión restringida la cobertura global de cada B usa la cota más débil con parámetro $c+d<s$, y la de V usa todos los próximos, como se requiere expresamente. El ahorro del primer paso doble se conserva con V. Sin objeciones.
