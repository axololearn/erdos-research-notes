# En cada dirección sólo hay un número lineal de cubos binarios de dimensión tres

29 de diciembre de 2026 UTC. Refuerzo de [la obstrucción de quince cuadrados](desplazamientos.md). Aquí el crecimiento lineal se refiere a la dimensión del espacio ambiente.

## Teorema

Sea $G=\mathbb F_2^r$, con $n=2^r$, y sea $D\subset G$. Para cada $i\in D$ suponer dada una función arbitraria $f_i:G\to\{0,1\}$ que cumple
$$
      f_i(c)\ne f_i(c+i+j)
              \quad\text{o}\quad f_j(c)\ne f_j(c+i+j)
              \qquad(i,j\in D,\ i\ne j,\ c\in G).                       \tag{1}
$$
Como se comprueba en [desplazamientos, §2](desplazamientos.md#2-dos-filas-por-desplazamiento-y-todos-los-colores), son exactamente las condiciones para la coloración por traslaciones con dos filas por índice y una aparición de cada color en cada pareja de filas. Para $r\ge3$ y cualquier subespacio H de dimensión tres, D contiene a lo sumo $3r$ clases completas de H. En consecuencia
$$
                         |D|=O\big(n^{7/8}(\log n)^{1/8}\big).          \tag{2}
$$

## 1. Equilibrio forzado por dos clases

En el argumento de [los quince cuadrados](desplazamientos.md#3-una-identidad-de-paridad), cuando $s=16$ la probabilidad de dos cambios es a la vez al menos $1/15$ y a lo sumo $1/15$. Por tanto para cada índice en el subespacio afín de dimensión cuatro, la función correspondiente toma exactamente ocho veces cada valor en **cada** clase de colores paralela a éste. En efecto la cota superior promedia probabilidades de diferencia, cada una acotada por $16/(2\cdot15)$ con igualdad sólo para ocho ceros y ocho unos. La clase de colores era arbitraria.

Escribir $B\subset G/H$ para el conjunto de clases enteras contenidas en D. Para cada $a\in B$ y cada $i\in a$ escribir
$$
           g_i(z)=\frac18\sum_{c\in z}(-1)^{f_i(c)},\qquad z\in G/H .
$$
Si $b\in B$ es distinta de a, las dos clases forman un subespacio afín de dimensión cuatro. El equilibrio anterior da
$$
                           g_i(z+a+b)=-g_i(z)                           \tag{3}
$$
para todo z.

Llamar dependiente a una clase a de B si interviene en alguna relación afín no vacía de B, es decir, si pertenece a un subconjunto de tamaño par de clases distintas con suma cero en $G/H$. Para una clase de este tipo, al sumar los vectores $a+b$ sobre las restantes clases b de la relación se obtiene cero como suma de un número impar de vectores. Iterar (3) da $g_i=0$ para todo $i\in a$. Las clases que no son dependientes forman por sí mismas un conjunto afínmente independiente, así que son a lo sumo $\dim(G/H)+1=r-2$.

## 2. Una desigualdad de rango para las clases dependientes

Tomar dos clases dependientes distintas a y b y un color c fijo. Entre los 64 pares $(i,j)\in a\times b$, hay exactamente 32 donde cambia $f_i$ entre c y $c+i+j$. Para cada i, al variar j, el segundo argumento recorre una clase de H donde $f_i$ está equilibrada. Por el mismo razonamiento hay 32 cambios de $f_j$. Por (1), **cada uno de los 64 pares tiene exactamente un cambio**, y esto vale para todo c.

Elegir un índice de cada clase dependiente. A cada índice i de los elegidos asignar la matriz real de permutación con signos $P_i$ que en la fila c tiene su única entrada no nula $(-1)^{f_i(c)}$ en la columna $c+i$. Para dos índices elegidos distintos,
$$
                         P_i P_j^\top+P_j P_i^\top=0.
$$
Ambas matrices sólo tienen entrada en la columna $c+i+j$ de la fila c y el cambio único da signos opuestos. El argumento de productos de matrices anticomutativas de [ocho, §2](ocho.md#2-por-qué-no-basta-aumentar-el-número-de-bits) se aplica: si hay h índices elegidos, $2^{h-2}\le n^2$. Para verlo directamente, si $h\ge3$ normalizar una de las matrices a la identidad multiplicando a la derecha por su traspuesta. Las restantes son antisimétricas, cuadran en $-I$ y anticonmutan entre sí. Tomar los productos en orden fijo de todos los subconjuntos de las primeras $h-2$ de ellas. La traza de cualquier producto no vacío es cero por conjugación por un factor suyo si el tamaño es par, o por una matriz no usada si es impar. Así los productos son ortogonales entre sí bajo el producto de Frobenius, pues el producto de la traspuesta de uno con otro distinto es salvo signo el de su diferencia simétrica. Esto da la desigualdad, trivial también para $h\le2$.

Se sigue $h\le2r+2$. Sumando las clases no dependientes obtenemos a lo sumo $3r$ clases completas de H.

## 3. Contar todos los cubos

Con $A=\mathbf1_D$, para j de cero a tres sea $Q_j$ la esperanza de
$$
                \prod_{\omega\in\{0,1\}^j}
                  A(x+\omega_1v_1+\cdots+\omega_j v_j)
$$
en x y vectores $v_1,\ldots,v_j$ uniformes independientes en G. Entonces $Q_0=|D|/n$ y $Q_{j+1}\ge Q_j^2$ pues al fijar las j primeras direcciones, x y $x+v_{j+1}$ son independientes y después se usa Cauchy–Schwarz. En particular $Q_3\ge(|D|/n)^8$.

Las tres direcciones son linealmente dependientes con probabilidad a lo sumo $(1+2+4)/n$. Si son independientes, generan un H de dimensión tres y el producto sólo vale uno si x está en una de las a lo sumo $3r$ clases completas. Por tanto
$$
                       (|D|/n)^8\le(7+24r)/n,
$$
que prueba (2). Este argumento usa todas las apariciones por pareja de filas. La [versión con huecos](../review-810-38.md) de la primera obstrucción de paridad no da automáticamente el equilibrio exacto del §1.

