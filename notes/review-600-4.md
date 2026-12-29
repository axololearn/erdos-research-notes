# Revisión de los testigos de orden lineal y las reducciones múltiples

29 de diciembre de 2026 UTC. Lectura adversarial independiente por IA de las secciones 6 a 8 de [extraccion.md](600/extraccion.md), con contraste contra la construcción y el recuento de las secciones previas. No encontré una objeción invalidante. Incluyo al final una extensión para combinar las dos exigencias en un solo grafo. Sin revisión humana ni formalización.

## 6. Testigos reutilizados

Con $a=\lfloor\log_2(r)/48\rfloor$, incluso si el logaritmo se acerca al múltiplo siguiente de 48, $p>a$ entero obliga a $p>\log_2(r)/48$. La cota superior de Bertrand da $p\le2a$. Por tanto los extremos $m>(\log_2 r)/16$ y $m\le(\log_2 r)/8$ valen simultáneamente. Se mantienen $N=2^{3m}$ y $b=2^{2m}$.

En el grafo ampliado todo triángulo debe tener un vértice en cada una de las partes A, B y testigos. En particular su arista central fija una copia. Un testigo privado puede ver otros extremos en otras copias pero ninguna pareja de extremos de copias distintas es adyacente. En cada copia sólo ve los dos extremos fijados en el patrón. Para cada arista de testigo común hay exactamente $b\binom{m-1}{t-1}$ triángulos, ya que un vecino opuesto del extremo A o B debe estar en su misma copia. Las aristas de los testigos, incluidos los privados, tienen un único dueño porque uno de sus extremos identifica la copia. Por tanto los conjuntos de aristas son disjuntos y los triángulos no se mezclan ni siquiera tras borrar aristas. Así se puede requerir el pago de la sección 3 por separado en cada copia.

Los dos recuentos son correctos. $2mu=3(r-s)\le3r$, mientras que los privados son $sNb\binom mt\le sN^2$. La cota $kN\ge r-N$ y $mu=3(r-s)/2\ge3r/2-m$ da el mínimo citado de aristas, incluyendo el caso $s=0$. Añadir aislados preserva todos los números de triángulos por arista.

## 7. Un límite de r menos j

La barrera de j igual a uno se aplica a todo j mayor incluso sin imponer triángulo alguno como mínimo. En el tripartito, tras el borrado quedan a lo sumo $3r^2(r-j)/3$ triángulos porque sus tres aristas cuentan cada uno tres veces. El número destruido es al menos $jr^2$ y cada arista contribuye a lo sumo r, de donde la fracción $j/(3r)$. La unión disjunta da constantes independientes de los dos parámetros por los tamaños comparables de las partes para r grande.

Para la cota superior el caso $16(j+\log r)\ge r$ admite el grafo sin aristas. En otro caso $j<r/16$, así que $b>r-j$ sí implica $b>r/2$. Los pares de otras aristas de los b triángulos son disjuntos entre sí. Sus pérdidas son independientes, de probabilidad $2z-z^2$, y no dependen del borrado de la arista fijada. Que tras la primera etapa aún exceda el nuevo máximo requiere $X<b-r+j\le j$. Por tanto se puede usar
$$
  2^j\mathbb E 2^{-X}=2^j(1-(2z-z^2)/2)^b
       \le e^{j\log2-4j-4\log r}\le r^{-4}.
$$
Todo último testigo que desaparezca a causa de la segunda etapa involucra alguna de las aristas retiradas en ella, a lo sumo $2r$ aristas vecinas por retiro. La limpieza final no destruye triángulos. La cota esperada y la reducción uniforme se siguen como se indican. Incluyen $j=r-1$, que cae en el primer caso.

## 8. Comprobación del umbral explícito

El tripartito con aislados tiene $6r$ vértices y $3r^2$ aristas. En el rango pequeño $4800/512000<1/3$. En el rango grande $m>300$ y $r\ge2^{8m}$, por lo que $sN^2\le m2^{6m}\le r$, $(1+2s)N\le(1+2m)2^{3m}\le r$, $N\le r/2$ y $m\le r/2$. Esto aporta simultáneamente el máximo de $6r$ vértices antes de añadir aislados, la cota (2) de aristas por copia y el mínimo de $r^2$ aristas resultantes. El factor $b^2/(Nm)=2^m/m>1$ contradice la hipótesis de a lo sumo $Nm/8000$ borrados por copia. El producto decimal $0.973539$ es exacto y las dos desigualdades de partida dan la inducción para el conteo de palabras marcadas. La fracción mínima del apartado 3 supera $m/(32000r)>(\log_2 r)/(512000r)$.

Ejecuté el [control](../experiments/600/check_extraction.py) en modo normal y comprobé los bucles y el guardián de aserciones. Se obtienen las 924 y 48620 parejas de palabras descritas. Para los cuatro casos pequeños de restos distintos hay 23040, 38400, 53760 y 69120 aristas, comprobadas individualmente con los dueños de los triángulos. Los parámetros reducidos verifican el ensamblaje, sin sustituir la prueba en el rango exponencial.

## Extensión propuesta por el revisor

Se puede exigir un único grafo de exactamente $6r$ vértices, al menos $r^2$ aristas y para todo $1\le j<r$ una fracción mínima de borrado de
$$
             \frac j{4r}+\frac{\log_2 r}{4096000\,r}.                 \tag{A}
$$
Para $r\le2^{4800}$ basta el tripartito con aislados porque $4800/4096000<1/12$.

Para r mayor usar la sección 6 con $k=\lfloor r/(4N)\rfloor$. Se tiene $N\le r/8$, $sN^2\le r/2$ y $r/8\le kN\le r/4$ por $m>300,\ r\ge2^{8m}$. Así el patrón ensamblado ocupa a lo sumo $2kN+3r+sN^2\le4r$ vértices, y tiene a lo sumo $4kNr\le r^2$ aristas. Hay $2mu=3(r-s)\ge r$ testigos comunes, independientes. Identificar r de ellos con una parte de un nuevo $K_{r,r,r}$, aportando sólo $2r$ vértices nuevos. No se identifican aristas porque la intersección es independiente en los dos grafos. No hay triángulos mixtos, pues exigirían una arista entre partes exclusivas de los dos grafos o una arista interna a la intersección. Añadir aislados hasta $6r$.

El total de aristas está entre $3r^2$ y $4r^2$. Las exigencias de borrado se suman. Se pagan al menos $jr$ aristas del tripartito y más de $kNm/8000\ge rm/64000$ del patrón. Dividir por $4r^2$ y usar $m>(\log_2 r)/16$ da (A). Esta extensión es posterior al manuscrito y no ha recibido una segunda lectura.
