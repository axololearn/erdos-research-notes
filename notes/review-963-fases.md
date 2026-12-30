# Lectura de los dos caracteres y el máximo

30 diciembre UTC. [Dilataciones §§1–4](963/dilataciones.md). Sin fallo invalidante.

* En la prueba de momentos, cada término posee frecuencia entera entre −B y B por primo. El carácter se toma sobre el cociente por signos, de modo que la única posible cancelación distinta de la igualdad requeriría dos enteros positivos de suma múltiplo de p. La cota uniforme $BM\log M=o(\log p)$ lo impide. La restricción de un único primo en la unión ponderada se compara puntualmente con otro peso de grado menor. No se aplican los momentos a una función con indicador discontinuo.
* La cota superior del término $j+1$ usa que las siguientes $t-j-1$ sumas parciales más que duplican. La fase prevista se desplaza hacia la derecha a lo sumo $(L+2)/J$ desde la malla y la real añade menos de $1/J$ en cada sentido. El pivote se fija antes de elegir el multiplicador. Al elegir el primo del §3 queda $D=d$ y $(1-\delta/8)(1+\delta/2)>1$, suficiente incluso después de perder una unidad en p.
* Para valoraciones, el factor impar es en módulo menor que $2^J$ por $p<2^{D+1}$. Únicamente importan los incrementos de fase de 2 entre las últimas J posiciones, aunque el error total desde cero no esté acotado por la precisión de la malla. El margen $2/J$ basta con los dos errores estrictos. Hay $D+1$ opciones iniciales y se pierden estrictamente más de $L+1$. Correcto.

## Ajuste opcional

Ambas conclusiones siguen con $L=\lfloor cU\rfloor$ para todo $c>0$ fijo que cumpla
$$
              c/(1-c)+c<\epsilon .
$$
En efecto repartir la longitud de los dos arcos como $\epsilon_1+\epsilon_2=\epsilon$ con $\epsilon_1>c/(1-c)$ y $\epsilon_2>c$. Usar en el primer argumento $J_1=\lfloor(1-c-\tau)U\rfloor$ y en el segundo $J_2=\lfloor(1-\tau)U\rfloor$, para $\tau>0$ fijo suficientemente pequeño. Ambos argumentos tienen el mismo $M=2^{\lceil(1-\tau)U\rceil+3}$. Las precisiones por primo se toman con $J_1,J_2$ respectivamente y sigue valiendo la cota de momentos. Los dos márgenes ahora son $\epsilon_1 J_1>L+6$ y $\epsilon_2 J_2>L+6$. Para sólo la primera conclusión puede tomarse $c<\epsilon/(1+\epsilon)$.

## Adenda de [dos coordenadas](963/dos.md)

El criterio de redondeo tiene el exponente correcto. Una relación en las etiquetas módulo $2^h$ exige un error total entero de módulo estrictamente inferior a uno por coordenada. La prueba de la mayor l usa el primer bit significativo de todas las etiquetas de ese nivel y una coordenada distinta por cada una.

En §§2 y 3 se deben mantener distintos $s_r$ en norma máxima y s euclídea de ese vector. La primitividad entera asegura también primitividad en la red y los pasos transversales son $p/s$. La variación del perfil de cuerdas, incluidos extremos, aporta después de dividir por el área del paso un error $O(R/\sigma_r)$. El conteo por bandas de la esperanza descartada da $O(n(R+\sqrt R)/p)$, que cabe en $O(\mu/R)$. En (3) se usa la independencia sin condicionamiento. La pérdida de parejas de (4) sí es completa para $W'$ porque el determinante tiene módulo menor que $2R\sqrt p\cdot\sqrt p/(4R)=p/2$ y los primeros coeficientes de los mínimos no se anulan módulo p. Tras retirar los términos de (4) al expandir el cuadrado queda, además de la parte principal no aumentada,
$$
             O\left( n(R^3+R^2\log(2R))/p\right) = O_c(\mu^2/R).
$$
La constante utiliza $p/n\le1/c$. Los extremos en las bandas y el posible solapamiento no cambian la cuenta. En §4 la suma sobre l converge y la obstrucción impar con una coordenada usa el margen de la segunda franja y sólo incrementos breves del carácter. Sin defecto invalidante.

## Adenda sobre dos §5

Sin objeción en vectores enteros. La pareja no proporcional es uniforme por sobreyectividad real antes de reducir módulo uno. Para las proporcionales se extrae un vector entero g y coeficientes u,v coprimos, sin exigir primitividad de g. Al condicionar por la fase del mayor en valor absoluto, la otra es uniforme en la malla trasladada correspondiente. En la supresión el entero q puede ser el módulo del mayor de los coeficientes, porque el criterio se satisface también para el negativo de g. La pérdida de primer momento usa una unión incluso si el mismo vector es divisible por muchos enteros. Cuando R es tan grande que las bandas se solapan la ganancia logarítmica ya no es necesaria, pues $\log(2R)$ domina entonces el número de bandas bajo $\sqrt n$ salvo constante. La suma de fallos sigue convergiendo con $R\gg_c2^{C+l/6}$.

## Una forma y listas variables

[Dos §6](963/dos.md) y [P963Phase](../lean/Erdos/P963Phase.lean). Sin objeción. En la pareja $l,l+1$, $w_l<2^{d-l+1}$ y $w_{l+1}<2^{d-l+1}$, suficientes para las dos comparaciones con $4\cdot2^{d-h}$. La sustitución y el doblado de fase permiten elegir un representante real común para $\theta$, ajustando los enteros impares si se cambia el representante. El argumento que retiene sólo índices $2l\ge d+2$ pierde a lo sumo un número constante de parejas por extremos además del recorte señalado, y los tamaños se mantienen. En Lean, parity usa $w_l=2r+1,w_{l+1}=2s$ y $a_l=2a+1,a_{l+1}=2b+1$. En pair se ponen $u=2^{l-h},z=2^{l+1-h},C=2^{d-h}$. total recibe las parejas disjuntas ya indexadas con su presupuesto común. La elección de conjuntos, la derivación de los errores por redondeo y el paso logarítmico quedan en papel.

Actualización tras la simplificación de §6. El párrafo anterior trata la primera versión. En la actual basta tomar los impares anidados, $w=z_l$, $v=2z_{l+1}$ y $\theta=2^{l+1}\alpha$ para cada pareja por separado. Ambas cotas superiores pasan a ser estrictamente menores que $2^{d-l+1}$. La invocación de pair no necesita que la fase sea la misma para parejas distintas. Tampoco cambia el coste de total. Sin objeción.
