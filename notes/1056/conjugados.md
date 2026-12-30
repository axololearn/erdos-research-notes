# Colisiones en una órbita de índices factoriales

30 de diciembre de 2026 UTC. [Fuentes](frontera.md). Este argumento es aritmético y no requiere que las coincidencias sean consecuencias de identidades formales.

## 1. Resultado

Sean d un divisor de $p-1$, p primo, $m=(p-1)/d$, $U=(\mathbb Z/d)^\times$ representado en $[1,d-1]$ y $F(a)=(ma)!\bmod p$. Uniformemente cuando $d\to\infty$,
$$
         \max_w\frac{|\{a\in U:F(a)=w\}|}{\varphi(d)}
               \le (2/3)^{1/4}+o(1).                             \tag{1}
$$
Por tanto una familia que intentase hacer coincidir todos los índices primitivos de denominador d no puede funcionar para d grande, por mucho que se permita crecer a p respecto de d. La cota todavía permite fibras sin tope.

## 2. Dos pares y sus reducciones

Escribir $Q=\{(a,b,c,e)\in U^4:a+b\equiv c+e\bmod d\}$ y $E=|Q|$. Considerar por ahora las cuaternas con suma común no nula módulo d. Sea $\chi$ un carácter de orden d sobre $\mathbb F_p^\times$ con valores en las raíces complejas de la unidad y poner
$$
               J_{a,b}=-\sum_{t\in\mathbb F_p}\chi^a(t)\chi^b(1-t)
$$
extendiendo por cero. Todas sus conjugadas tienen módulo $\sqrt p$ pues ninguno de los dos caracteres ni su producto es trivial, por la fórmula de sumas de Gauss. Los $\varphi(d)$ primos sobre p en $\mathbb Q(\zeta_d)$ corresponden a las reducciones $\chi(t)\mapsto t^{-mh}$ para $h\in U$, por descomposición completa. Sean A y B los representantes de ha y hb en U. En esa reducción
$$
  J_{a,b}\equiv
  \begin{cases}
   0&A+B>d,\\
   \binom{m(A+B)}{mA}&A+B<d .
  \end{cases}                                                       \tag{2}
$$
Basta desarrollar $-t^{p-1-mA}(1-t)^{p-1-mB}$ y sumar sobre t. Sólo el exponente $p-1$ puede contribuir. El coeficiente con el signo resultante es $(-1)^{mA}\binom{p-1-mB}{mA}$, lo que da (2).

Si en alguna reducción uno de los dos pares lleva acarreo y el otro no, las sumas de Jacobi difieren. Por su norma, el número de reducciones en que coinciden, incluidas aquellas en que ambas se anulan, es entonces a lo sumo
$$
                  \varphi(d)(1/2+\log 2/\log p).                   \tag{3}
$$
En efecto cada primo distinto aporta un factor p a la norma de la diferencia, acotada por $(2\sqrt p)^{\varphi(d)}$ en valor absoluto.

## 3. Dos escalas de una cuaterna al azar

Para una cuaterna uniforme en Q el triple $(a,b,c)/d$ converge a la medida uniforme del cubo. Si h también es uniforme en U e independiente, los dos triples $(a,b,c)/d$ y $(ha,hb,hc)/d$ tomados con representantes reducidos convergen conjuntamente a dos copias independientes de esa medida. Damos los detalles para d no necesariamente primo.

La ley del triple entero se factoriza en cada potencia prima que divide d de modo exacto. Localmente se impone sólo que a, b, c y $a+b-c$ sean unidades. Sobre $\ell^\nu$ los dígitos superiores son libres, de modo que cualquier carácter aditivo del triple cuyo orden local exceda $\ell$ tiene media cero. Si el orden es $\ell$, la media tiene módulo $O(1/\ell)$ porque la media sin restricciones sería cero y lo retirado del cubo es a lo sumo $4/\ell$ en proporción. Para los primos pequeños basta módulo uno. En consecuencia la media de un carácter tiende uniformemente a cero cuando su orden tiende a infinito, pues o tiene un factor cuadrado o su mayor primo tiende a infinito.

Para dos frecuencias enteras fijas $u,v\in\mathbb Z^3$, no ambas nulas, la frecuencia efectiva es $u+hv$. Si v es nula el orden tiende a infinito. De otro modo, para un entero fijo t positivo, la condición $t(u+hv)=0\bmod d$ deja a lo sumo $t|v_i|$ valores de h usando una coordenada $v_i\ne0$. Así la probabilidad de orden acotado tiende a cero, lo que da las dos convergencias por Weyl.

Las cuaternas de suma cero tienen probabilidad $o(1)$ porque $a/d+b/d=1$ es una frontera nula. En el límite, escribiendo $x,y,z$ para las primeras tres coordenadas y $\{x+y-z\}$ para la cuarta, la probabilidad de que ambos pares lleven acarreo es $1/3$. En efecto para $x+y=t>1$ esto requiere $z>t-1$, y la integral es $\int_1^2 (2-t)^2\,dt$. Sin acarreo en ambos pares la probabilidad es también $1/3$. Sea D la fracción de h con acarreo distinto entre los dos pares de la cuaterna, fijándola en cero para suma nula. Tenemos
$$
                  \mathbb E D\to1/3,\qquad \mathbb E D^2\to1/9.
$$
Para el segundo límite basta que el primer multiplicador se absorbe en la cuaterna uniforme y el segundo queda uniforme e independiente tras dividir por el primero. Las fronteras de todos los sucesos tienen medida nula. Por ello, salvo $o(E)$ cuaternas, la hipótesis de (3) se cumple.

## 4. Recuperar una cota sobre la fibra

Sea $A=\{a\in U:F(a)=w\}$ y $\alpha=|A|/|U|$. Podemos suponer $\alpha>1/2$. Por Wilson
$$
                     F(a)F(d-a)=(-1)^{ma+1}
$$
y el signo es constante en U, pues si m es impar, d es par y a es impar. Por intersección de A con su negativo, A resulta simétrico.

Sumar (3) sobre las cuaternas y dividir por $\varphi(d)$. La parte con ambos acarreos da $(1/3+o(1))E$ por §3 y por invariancia de Q al multiplicar por h. Las cuaternas de A con igualdad de suma en los enteros por debajo de d dan también coincidencia en la reducción sin acarreo, por (2) y el denominador $w^2$. Más precisamente, en cada h se cuentan todas sus preimágenes por la multiplicación por h. Así
$$
     |\{(a,b,c,e)\in A^4:a+b=c+e<d\}|\le (1/6+o(1)) E.             \tag{4}
$$

El número de sumas enteras iguales por encima de d es el mismo por simetría. Para cada suma modular no nula, el cuadrado del número total de representaciones es a lo sumo dos veces la suma de los cuadrados en sus dos posibles elevaciones. Las cuaternas de suma cero son $o(E)$ incluso antes del recorte. Por ello la energía aditiva modular $E(A)$ cumple $E(A)\le (2/3+o(1))E$.

Finalmente $E(A)\ge\alpha^4 E$ por convexidad. Efectivamente la energía de una función real es un múltiplo fijo de la suma de cuartas potencias de los módulos de su transformada de Fourier, luego es convexa. Promediar $1_{hA}$ sobre h en U da $\alpha 1_U$ y cada dilatada tiene la misma energía modular. Esto demuestra (1).

## 5. Refinamiento del recorte por el peso de cada índice

Los dos revisores propusieron usar directamente la energía aditiva entera en (4). Denotarla por J, contando los pares con igualdad exacta de sumas. Por la simetría demostrada y por §3,
$$
 J(A)\le(1/3+o(1))E,\qquad J(U)=(2/3+o(1))E .
$$
El número de cuaternas de suma entera igual con la primera entrada en A y las demás en U no supera $J(A)^{1/4}J(U)^{3/4}$, por Hölder para los polinomios trigonométricos de los indicadores.

Para un a fijo de U, su número de cuaternas modulares es $E/\varphi(d)$ por transitividad. Entre ellas, la proporción de igualdades enteras, poniendo $x=a/d$, es
$$
             \int_0^1 (1-|x+y-1|)\,dy+o(1)
               = 3/4-(x-1/2)^2+o(1)
$$
uniformemente. En efecto la prueba por caracteres de §3 sigue siendo válida para el par $(b,c)/d$ con a fijo. Quedan a excluir a lo sumo tres rectas afines por primo y los dígitos superiores siguen libres. Tomando una subsucesión con x convergente se obtiene la uniformidad por continuidad y por medida nula de las fronteras.

Al retirar la fracción $u=1-\alpha$ de a que no pertenecen a A, se pierde a lo sumo $(3u/4-u^3/12+o(1))E$ cuaternas de igualdad entera. Basta retirar primero la franja central de anchura u entre los residuos normalizados, uniformemente distribuidos por §3. La discrepancia de las funciones de distribución es $o(1)$ por continuidad de la distribución límite, así que se permite u variable. Se concluye
$$
  2/3-3u/4+u^3/12\le(2/3)2^{-1/4}+o(1).
$$
En particular $\alpha\le .8583+o(1)$, sustituyendo $u=.1417$ y usando monotonía del primer miembro.
