# Dictamen 40 sobre Erdős 810

29 de diciembre de 2026 UTC. Examen de [paralelos](810/paralelos.md), a partir del caso de equilibrio de [desplazamientos](810/desplazamientos.md). La demostración de $3r$ y de (2) me parece válida. Se puede reforzar el número de clases completas primero a $2r-4$ por restricción y luego a $r-2$ usando un producto diagonal.

## 1. Control de las inferencias

* En todo par de clases completas, la unión es un único espacio afín de dimensión cuatro porque el cuerpo es binario. La probabilidad de dos cambios vale exactamente $1/15$ para cada clase de colores paralela, como se verificó en [el informe 37](review-810-37.md). La cota superior se alcanzaba por promedio de cantidades individualmente acotadas y con máximos estrictos en el tamaño ocho. No se admite ninguna fila desequilibrada siquiera en una sola clase de colores paralela. Esto prueba (3) en el cociente por H para todos los z.
* Una relación de clases distintas con cardinal par en característica dos tiene coeficientes uno en todo su soporte. Si contiene a a, la suma de los traslados $a+b$ sobre el resto se anula y hay un número impar de sumandos. Por tanto $g_i(z)=-g_i(z)$ en los reales, lo que da equilibrio en las clases de H para todo índice de a. Cada clase del soporte es dependiente por la misma definición. Las clases fuera de todos los soportes incrementan una a una la dimensión afín, pues la pertenencia a un cierre afín previo produciría una relación que las incluyese.
* Si a y b son dependientes y distintas, para cada color fijo se obtienen exactamente 32 cambios del primer tipo por los ocho argumentos de i y cuatro imágenes de cambio por cada i. También se obtienen 32 del segundo. Todos los 64 pares tienen al menos uno y por ello exactamente uno. Esto vale para **cualquier** elección de un índice de a y otro de b, sin promediar sobre los colores. Las dos contribuciones en la posición $(c,c+i+j)$ son los signos de $f_i(c)+f_j(c+i+j)$ y $f_j(c)+f_i(c+i+j)$. El cambio único los hace opuestos.
* La normalización a la derecha preserva las identidades de pares y la ortogonalidad individual. El argumento de traza usa un factor no seleccionado en el caso impar, disponible porque sólo se consideran subconjuntos de $h-2$ entre los $h-1$ factores. La matriz de coordenadas se puede contar en espacio de dimensión al cuadrado. La suma de cotas para clases dependientes y las otras da $3r$. En el conteo final los tres sucesos de dependencia tienen probabilidades condicionales $1/n,2/n,4/n$ como máximo. El producto de los indicadores impone las ocho apariciones y la iteración de Cauchy–Schwarz da la octava potencia, incluidos los casos degenerados. Así (2) se sigue uniformemente.

## 2. Restricción a la dimensión afín de las dependientes

Si hay h clases dependientes y g restantes, y $h>0$, la dimensión afín d de las dependientes satisface $d+g\le r-3$ por el incremento de dimensión indicado. Tomar representantes de las dependientes mediante una sección lineal del cociente. Después de normalizar por uno de ellos todas las matrices actúan por traslaciones con signo en el subespacio engendrado por las diferencias de esos representantes. Restringir a las coordenadas indexadas por ese subespacio preserva todas las identidades y da matrices de lado $2^d$. Así $h\le 2d+2$, y $h+g\le2r-4$. Si no hay dependientes basta $g\le r-2$.

## 3. No puede haber ninguna relación

Supóngase que hay una relación no vacía de clases completas distintas. Elegir una de ellas a con representante u. Tomar representantes $v_1,\ldots,v_m$ de las otras clases de la relación de modo que $\sum_j v_j=u$. Es posible porque la igualdad ya vale módulo H y se puede modificar el primer representante por cualquier vector de H. El número m es impar. Todas las clases de la relación son dependientes.

Para $x\in H$ poner $A_x=P_{u+x}P_u^\top$, y para las otras clases poner $B_j=P_{v_j}P_u^\top$. Por el cambio único entre **todas** las parejas de clases distintas de la relación,
$$
      B_j^\top=-B_j,\qquad A_xB_j=B_j A_x^\top .
$$
También $A_x^\top B_j=B_j A_x$, pues $B_j^2=-I$. En consecuencia para $C=B_1\cdots B_m$ se tiene $A_x C=C A_x^\top$, ya que al atravesar un número impar de factores se alterna la traspuesta. La traslación de C es $\sum_j(v_j+u)=0$. Por tanto C es diagonal de signos, escribamos $d(c)$ para su diagonal. No hace falta que las $A_x$ sean antisimétricas.

En la columna $c+x$ de la fila c, la última identidad se lee
$$
 (-1)^{f_{u+x}(c)+f_u(c+x)}d(c+x)
             =d(c)(-1)^{f_{u+x}(c+x)+f_u(c)} .
$$
Si $x\ne0$ y $d(c+x)=d(c)$, se sigue que los cambios de $f_u$ y $f_{u+x}$ entre c y $c+x$ son iguales. Por (1) ambos cambian. Luego en cada clase de H de colores, dos puntos distintos con el mismo signo diagonal tienen distinto valor de $f_u$. El mapa $c\mapsto(d(c),f_u(c))$ sería inyectivo de ocho puntos en cuatro posibilidades, contradicción.

Así todas las clases completas son afínmente independientes en $G/H$, a lo sumo $r-2$. La prueba usa cardinal ocho para la obtención del equilibrio anterior. El último argumento diagonal sólo requiere más de cuatro colores en cada clase.
