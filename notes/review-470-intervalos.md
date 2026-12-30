# Lectura de la extensión a todo sufijo

30 de diciembre de 2026 UTC. [Propuesta](470/ocho.md). Revisé la reducción matemática y las dos traslaciones. No repetí la ejecución ni audité la criba. No encontré objeción invalidante.

## 1. Extensión

Para p nuevo el sistema de divisores propios del producto es la unión disjunta del antiguo, su múltiplo por p y el propio m. En §1 los intervalos poseen exactamente T enteros. Dos traslaciones separadas por T dejan extremos adyacentes, por lo que las desigualdades pueden ser no estrictas. En el segundo criterio se tiene $D+2L-1=m-T$. Si $m>T$ y falta un tramo entre las dos copias de x, entonces $p\le T<m$ y $0<m-p\le T$. Si el vecino es $x+1$, la primera copia de éste empieza a distancia p de la primera de x y a distancia m−p de la segunda. Si es $x-1$, su segunda copia está en la posición m−p medida desde la primera de x. Basta cualquiera, incluso en los dos extremos de B. Es un argumento simultáneo sobre copias originales ya presentes, sin dependencia circular en los huecos rellenados. Si $m\le T$ no hace falta el vecino. El intervalo reunido para cada x tiene $m+T$ enteros y el siguiente queda al alcance por la última desigualdad.

Para la persistencia auxiliar, de $m\le T+3S$, $p\le T\le S+1$ y $L\ge0$ se obtiene
$$
 (T'+3S')-mp\ \ge\ 4m+4S+(p-1)(2L-1)>0.
$$
Aquí la última comparación incluye $L=0$ usando $p\le S+1$. En el primer método $g\ge1$ por las sumas cero y uno. Los huecos bajos no aumentan al incluirse todas las sumas antiguas y el nuevo intervalo tiene el mismo extremo inferior. El caso de prefijo perfecto se resuelve directamente y los múltiplos son válidos al dilatar también las desigualdades estrictas de divisor propio.

## 2. Rama completa y dos últimos primos

G divide a los nuevos productos por dos y a sus sumas totales de divisores. La congruencia módulo cuatro se conserva porque el nuevo producto es impar y hay suficientes factores pares en la suma. Se mantienen G y t constantes. La razón $T/(S+G)$ no disminuye por $2L+G-1\ge0$ y para $(S+T)/(S+G)$ se usa $2L+2G-1\ge0$.

El límite de p se deduce de $1-t/p\le\prod q/(q+1)<1-D/(2m)$ para cualquier sufijo de a lo sumo t factores desde p que termine en abundancia estricta. Si $pg>T$, por integridad de p se tiene $p\ge2t(2g+1)+2L$. Entonces $S/p<2g$ y $p/(p-2t)\le(2g+1)/(2g)$. Esto da la cota de D y el margen para $m-T\le p$. Los dos controles restantes usan $D\ge G$ y $S<m$. Todo exceso cubierto antes por debajo de L sigue representado, y en la llegada $E=S-m\le S-L$.

Con dos primos aún disponibles, $r<4m/D$ es necesario para abundancia y junto con $4mg\le DT$ valida la primera extensión. La desigualdad $A(r+1)\le2Mr$ equivale a que $\sigma(m)/m$ multiplicado por $(1+1/r)^2$ no supere dos, cota que sólo empeora al aumentar r. Si J es positivo, el último exceso es $A-Jq$, y $q<A/J$ da $qg\le A-M-2L+1$ bajo la condición indicada. Rechazar incluso un cociente compuesto mayor que r puede impedir el atajo, pero nunca validar una rama errónea. Basta la sobrelista de huecos H de la raíz local.
