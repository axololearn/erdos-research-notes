# Una sola enumeración, incidencias finitas en cada etiqueta

31 de diciembre UTC. [Antecedentes](frontera3.md). A diferencia de [la construcción para un intervalo inicial](anclas.md), no fijamos de antemano las etiquetas a proteger. Se usa un orden binario como referencia, con preferencias que dependen del nodo.

## 1. Enunciado

Hay una biyección de los naturales a los enteros tal que **cada entero pertenece a lo sumo a finitas progresiones aritméticas de cuatro términos en orden**, contando los dos signos del paso no nulo. Es decir, el hipergrafo de esas progresiones es localmente finito. El número de progresiones no se acota uniformemente. La pregunta del [195](https://erdosproblemaday.com/problem/195) pide decidir si se pueden suprimir todas a la vez.

## 2. Orden binario y contribuciones

En cada nodo, una clase módulo $2^e$ con $e\ge0$, elegir el entero de menor módulo (el positivo en caso de empate). El hijo que contiene ese entero viene **después** del otro hijo. Comparar dos enteros distintos x,y en el nodo con $e=\nu_2(x-y)$ donde se separan. Es un orden lexicográfico $\triangleleft$ sobre sus itinerarios. Para cada x escribir
$$
        G(x)=\sum_{e\ge0}\frac{2 b_e(x)}{3^{e+1}},
$$
donde $b_e(x)$ vale uno si pertenece al hijo tardío de su nodo a nivel e y cero si pertenece al primero. Si $x\triangleleft y$ se tiene $G(y)-G(x)\ge3^{-e-1}$ en el nivel de separación e.

Para cada entero a poner $r_a=\lceil\log_2(2|a|+2)\rceil$. Dentro de su clase $C_a$ módulo $2^{r_a}$, a es el último elemento en $\triangleleft$ y la función $\nu_2(x-a)$, con valor infinito en a, es no decreciente. En efecto a es el representante elegido en cada nodo de esa rama.

Dado un parámetro real $L\ge2$, definir $U_a(x,L)$ igual a cero antes de $C_a$, uno después, y en la propia clase
$$
       U_a(x,L)=\min\biggl(1,\frac{\nu_2(x-a)-r_a}{L}\biggr).
$$
Es no decreciente en el orden binario, no creciente en L y
$$
  |U_a(x,L')-U_a(x,L)|\le\frac{|L'-L|}{\min(L,L')}.
$$
Sea $w_a=(1+|a|)^{-2}$. Para $L(x)=\log_2(4+|x|)$ usar la clave
$$
  Q(x)=\log\log L(x)+G(x)+\sum_{a\in\mathbb Z}w_a U_a(x,L(x)).       \tag{1}
$$
Los logaritmos no marcados son naturales. La serie converge uniformemente y la clave tiende a infinito con el módulo, por lo que ordenar por Q creciente, y por valor entero en caso de empate, da la enumeración requerida.

## 3. Una cuarta etiqueta distante

Fijar a y considerar
$$
              a,\quad b=a+h,\quad c=a+2h,\quad d=a+3h
$$
con $|h|$ grande. Los módulos de b,c,d crecen en ese orden y sus L sólo difieren en $O(1)$. Poner $e=\nu_2(h)$. Si $e<r_a$, en el nivel e las tres etiquetas alternan entre los dos hijos de un nodo, de modo que hay una inversión en G de tamaño al menos $3^{-r_a}$. La comparación se mantiene en Q. En efecto, al igualar los parámetros L en las dos claves todos los sumandos de la serie favorecen débilmente el mismo sentido que G. Reponer los valores reales sólo cuesta $O(1/L(b))$ por la cota uniforme y la derivada de $\log\log L$.

Si $e\ge r_a$, en ese nodo c queda en el hijo tardío de a y d en el primero. Así $d\triangleleft c$. Como $L(d)>L(c)$, **todos** los sumandos de la serie en (1) favorecen débilmente a d para ir antes que c, incluso con los dos parámetros distintos. Además
$$
      U_a(c,L(c))-U_a(d,L(d))\ge\frac1{L(c)}
$$
pues $e+1-r_a\le\log_2 |h|\le L(c)$, sin truncación. La pérdida de $\log\log L$ es $O(1/(L(c)\log L(c)))$, inferior a $w_a/L(c)$ para todo paso suficientemente grande según a. Se deduce $Q(d)<Q(c)$.

Luego cada a inicia sólo finitas progresiones en orden. Cualquier progresión que toque x empieza en x o en uno de sus finitos predecesores. Esto prueba la afirmación.

## 4. Regular el retraso

La finitud local sola se deduce ya de [Ledesma Márquez](frontera3.md#3-protección-de-anclas-02180227-utc). Para cada función no decreciente $g(n)\to\infty$ hay una enumeración con la finitud local y las siguientes propiedades. Para todo x de módulo suficientemente grande,
$$
                    y\prec x \quad\Longrightarrow\quad |y|\le |x|^{g(|x|)}.
$$
Al mismo tiempo las ternas en orden en $[-N,N]$ son $o(N^2)$.

Sustituir $\log\log L$ en (1) por $f(\log L)$ con f creciente no acotada y constante de Lipschitz en cada cola tendiendo a cero. En la prueba del §3 basta precisamente que el cambio sea $o(1/L(c))$. Escribir $C=1+\sum_a w_a$. Existe $u(s)$ no decreciente con $u(s)\to\infty$ tal que para $n=|x|$ grande y $s=\log L(x)$,
$$
            \log L(\lceil n^{g(n)}\rceil)\ge s+u(s).
$$
Basta tomar $u(s)=\frac12\log g(n)$ en esos argumentos grandes y prolongar por escalones. Para s grande poner
$$
       h(s)=\min_{0\le z\le s}\big(u(z)+s-z\big),
$$
usando ínfimo si no se alcanza y tomando $u\ge1$ también al inicio. Entonces h es no decreciente, positiva, no acotada y 1-Lipschitz. Tomar $f(s)=3C\int_0^s dt/h(t)$, que diverge porque $h(t)\le h(0)+t$. En $[s,s+u(s)]$ la ganancia de f domina $3C\log 2>C$ integrando hasta $s+h(s)$. Esto obliga a y con tales módulos grandes a ir después de x.

Para las ternas fijar $\epsilon>0$ y j positivo. Apartar los puntos de módulo inferior a $\epsilon N$ y los pasos divisibles por $2^j$ deja un coste de $O((\epsilon+2^{-j})N^2+N)$ ternas. En las restantes los tres valores L difieren en $O_\epsilon(1)$ y hay una inversión de G de salto al menos $3^{-j}$. La misma comparación de §3 excluye entonces el orden para N suficientemente grande. Hacer tender a cero ambas proporciones. El ejemplo de pocas ternas en [Montero, Two nested cuts](https://raw.githubusercontent.com/mocca95/erdos-195-inversions/main/nested.tex) logra un retraso mejor, aunque allí cero sigue iniciando infinitas cuaternas.

Lecturas de [§§1–3](../review-195-rama.md) y [segunda lectura](../review-195-radios.md).
