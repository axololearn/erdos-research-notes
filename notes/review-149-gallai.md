# Lectura de las dos mejoras para joins críticos

29 de diciembre de 2026 UTC. [Tres](149/tres.md), §§1–2. No hallé defecto invalidante. Contrasté las herramientas con [Davis y Codex, lema de pesos de clique](https://itsdavis.com/solved-conjectures/results/erdos-nesetril/proof/) y la formulación del resultado de Gallai en [Stehlík](https://pagesperso.g-scop.grenoble-inp.fr/~stehlikm/papers/Ste03.pdf).

## Hipótesis

En una parte de un join todos los no vecinos son internos. Tanto el número cromático como la máxima suma a h fijo son aditivos y cualquier fallo de criticidad por vértices de una parte se prolongaría al join. Si se usa la versión de Gallai para subgrafos críticos también por aristas, se toma un subgrafo mínimo con el mismo número cromático. Contiene todos los vértices por criticidad y su complemento contiene el complemento conexo previo. Para cromático uno o dos bastan directamente el punto y la arista, esta última con complemento no conexo. Por tanto en cada parte $b_i\le1$.

El peso no crece al subir h en una unidad por vértice borrado. En un independiente maximal de tamaño r se ahorra una unidad, pues todo superviviente tenía al menos un vecino allí. Al colorear de vuelta se usa a lo sumo un color, de donde el incremento mínimo de $r-2$ en b. Todas las aplicaciones tienen $h\ge2$. Para $b_i=1$ y orden mayor que uno, retirar un independiente maximal con $r\ge3$ da al menos $(r-1)/(h+r-1)\ge2/(h+2)$. Sin terna, el no grado de todo punto está acotado por la clique máxima, pues sus no vecinos forman una clique. La parte tiene arista por criticidad.

## Lema A

La contradicción con $M_3<1/2$ obliga a b igual a uno y a independencia a lo sumo tres. Borrar sin pérdida cromática daría $2/4$, y retirar cuatro o más independientes maximales daría al menos $3/6$. Cuando la independencia es a lo sumo dos, los once puntos permiten usar Ramsey y se obtiene $3/(3+3)$. Toda terna independiente es maximal, propiedad heredada por las partes inducidas que se considerarán.

Tras quitar la terna, L tiene $b\ge2$. Con b mayor se alcanzaría $3/5$, y al borrar sin pérdida se alcanzaría $3/6$. Dos partes positivas son necesarias y tres ya cuestan $3/5$, de modo que todas las demás son nulas. Una nula cuesta al menos $1/7$ por borrado o al menos $1/6$ sin terna, imposible al sumar $2/5$. Dos positivas no puntuales cuestan $4/7$. El único residuo es una positiva no puntual P de orden al menos siete con $M_5(P)<3/10$.

Sin terna P cuesta $3/8$. Al quitar la terna se obtiene $M_7(Z)<3/10$, b al menos dos y orden al menos cuatro. Si b excede dos o hay borrado gratuito, las cotas $3/7$ o $3/8$ impiden el caso. Tres partes positivas cuestan $3/7$. Con dos y al menos una no puntual se obtiene $1/7+2/9$. Con dos puntuales queda una nula, que implica al menos $2/7+1/9$. Todas son estrictamente superiores al límite.

## Lema B

Si b vale dos, el orden es $2k-6$ y cada parte tiene tamaño al menos $2k-B-3=d^2/2+2d-3\ge27$, suficiente para aplicar A dos veces. Para b al menos tres, las positivas no puntuales costarían juntas al menos $2b/(b+3)\ge1$. Un punto universal implica orden a lo sumo $B-2$, de donde $h\ge d^2/2+2d-1\ge29$ y $h\ge2k/5$. Más de b positivas es imposible por el coste $1/h$, luego no hay negativas. La cota $p\le k-h\le 3h/2$ y los no grados respectivos $p-1,p$ siguen por sustracción de colores y grado mínimo $p-1$.

Una nula no puede ser independiente por criticidad. Retirar cuatro o más independientes maximales cuesta al menos $2/(h+3)>1/h$. Sin ellos, si $p\le h$ basta la arista y si $p>h$ el orden $2p$ permite usar $R(3,4)\le10$, dando $3/(h+p)>1/h$. Dos positivas no puntuales cuestan $4/(h+2)\ge3/h$, agotando el margen. Para la única posible, retirar cuatro da $3/(h+3)\ge2/h$ y una clique de cinco da $5/(h+p-1)\ge2/h$. Las cotas de Ramsey por recurrencia son $R(4,5)\le35$ y $R(4,4)\le20$. Por tanto $p\le17$, o incluso $p\le10$ si falta la clique de cuatro. Para $h\ge32$ se cumple $h\ge2p-2$ y un triángulo basta. Para los tres valores anteriores o bien hay cuatro completos y $h\ge p-1$, o vuelve a darse $h\ge2p-2$. Así se llega al caso sin triángulos. El grado es a lo sumo tres por independencia y al menos $p-1$, y se excluye la regularidad cúbica impar. Un grafo crítico por vértices con tres colores contiene un ciclo impar mínimo que debe ser inducido y abarcarlo todo. Su orden aquí es cinco.

No extendí este dictamen a los pasos posteriores ni a las condiciones de Peng y Wu usadas desde §3.
