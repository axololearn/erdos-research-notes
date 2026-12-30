# Discrepancia cúbica en una franja fija próxima al medio

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Se combinan las rutas alternativas de [centros](centros.md) y la [cota de aproximación por pocos tipos](geometria.md#2-aproximación-por-unos-pocos-tipos-de-fila). Esto absorbe la cota de [colisiones](colisiones.md) para paleta de tamaño n. La prueba de primera separación queda como vía alternativa.

**Teorema.** Existen constantes absolutas $\epsilon,c>0$ tales que toda matriz propia de orden n suficientemente grande, con a lo sumo n colores, densidad al menos $1/2-\epsilon$ y cuatro colores distintos en todo rectángulo lleno tiene $D\ge cn^3$ para toda identificación entre los dos lados. D es la suma de discrepancias definida en [paletas](paletas.md).

Si fallase la afirmación habría una sucesión de densidad al menos $1/2-o(1)$ y $D=o(n^3)$. Por la [cota local de un medio](mitad.md), la densidad es $1/2+o(1)$ y todas las filas y columnas salvo $o(n)$ tienen tamaño $n/2+o(n)$, con error uniforme. En efecto, la discrepancia de cada rectángulo respecto al medio es $o(n^2)$ y basta separar las filas por el signo de su desviación, luego las columnas, y aplicar Markov.

Por [centros §2](centros.md) hay $\Omega(n^2)$ caminos $x\to y\to z$ de un mismo color. Cada x y cada z participa en a lo sumo n caminos en su papel por la propiedad de emparejamiento. Así se pueden exigir filas x y columnas z de tamaños típicos. Por [centros §3](centros.md) la suma, sobre esos caminos, del número de w con $A(x,w)A(w,z)=1$ es a lo sumo $D+n^2=o(n^3)$, contando también $w=y$. Quedan $\Omega(n^2)$ caminos en que ese número es $o(n)$ uniformemente. En cada uno la columna z dista $o(n)$ en Hamming del complemento de la fila x por los tamaños típicos y la intersección pequeña.

Hay $\Omega(n)$ columnas z cada una con $\Omega(n)$ de esos caminos, por la cota individual n. Cada x fijo contribuye a lo sumo $o(n)$ caminos en una de esas columnas, por el límite recién impuesto a los intermediarios. Por tanto para cada una hay al menos $k=k(n)\to\infty$ índices x distintos que proporcionan aproximaciones. Elegir $\lceil n/\sqrt k\rceil$ índices uniformes independientes. Cada columna de la familia se queda sin aproximación elegida con probabilidad a lo sumo $e^{-\sqrt k}$. Alguna elección cubre todas salvo $o(n)$.

Conservar sólo las columnas cubiertas y aplicar la cota de geometría tras transponer. Quedan $m=\Omega(n)$ filas de longitud n y densidad $1/2+o(1)$, pero se pueden aproximar cambiando una fracción $\eta=o(1)$ de las celdas con $K=o(n)$ tipos de fila. Con a lo sumo n colores la cota da densidad a lo sumo $\eta+\sqrt{2\eta}+K/m=o(1)$, contradicción.

## Refuerzo a toda densidad mayor que un tercio

Deducción encontrada también de manera independiente por el revisor de [centros](../review-810-centros.md). Para cualquier $\epsilon>0$ fijo, si la matriz propia con rectángulos multicolores tiene densidad al menos $1/3+\epsilon$, entonces $D=\Omega_\epsilon(n^3)$, sin suponer cota sobre el número total de colores.

En caso contrario aplicar [paletas §4](paletas.md) a una sucesión con $D=o(n^3)$ y pasar a una subsucesión del bloque obtenido de orden m con $d/m\to r\ge 1/3+\epsilon$. El bloque usa d colores y salvo $o(m)$ excepciones todas las filas y columnas tienen grado $(r+o(1))m$ porque el déficit respecto de d suma $o(m^2)$. El defecto de conmutación recalculado es $o(m^3)$. Por el mismo argumento de centros dentro del bloque hay $\Omega(m^2)$ caminos de extremos típicos con $o(m)$ intermediarios posibles. Fijar un x con $\Omega(m)$ de esos caminos. Tienen $u\to\infty$ extremos z distintos.

En la transpuesta del bloque considerar el rectángulo con esas u filas z y las $v=(1-r+o(1))m$ columnas correspondientes a las ausencias en la fila x original. Tiene $e=(r+o(1))mu$ unos porque de cada fila sólo se pierden $o(m)$ intermediarios. Los ceros son $f=(1-2r+o(1))mu$. Aplicar [comunicación §2](comunicacion.md#2-un-rectángulo-con-errores) con d colores,
$$
                  (e-d)v\le 2df.
$$
Dividir por $um^2$ y pasar al límite da $r(1-r)\le2r(1-2r)$, es decir $r\le1/3$, contradicción. Este argumento absorbe todas las cotas anteriores de [centros](centros.md) y [colisiones](colisiones.md) en sus franjas de densidad. Para los primeros pasos de la demostración no se usa §5 de paletas ni se completa ningún emparejamiento.
