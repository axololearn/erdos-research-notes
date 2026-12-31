# Comparaciones simultáneas en todos los módulos pequeños

31 diciembre UTC. [1210](frontera.md). En cada escala se permiten pruebas sobre los residuos de $x=n-d$ en todos los módulos hasta $\exp((\log d)^{1/3})$. Con una condición sobre los testigos que faltan, el problema tiene respuesta afirmativa. La ausencia de esa condición exige que un solo miembro de la lista tenga simultáneamente compañeros en todos esos módulos, tras cualquier desplazamiento multiplicativo de sus residuos. No está demostrada la condición en general.

## 1. Enunciado combinatorio

Usar intervalos consecutivos
$$
       J=(X,X+H],\qquad X=\lfloor\exp(\sqrt j)\rfloor,\quad
       X+H=\lfloor\exp(\sqrt{j+1})\rfloor,\qquad
       Q=\lfloor\exp((\log X)^{1/3})\rfloor
$$
para j entero desde una constante inicial grande. Sea S un conjunto de distancias $1\le d<n$ tal que los $x=n-d$ son coprimos dos a dos. En cada J llamar M al mínimo común múltiplo de los enteros de 1 a Q, y tomar una permutación $\tau$ de las unidades módulo M que induzca una permutación $\tau_q$ de las unidades módulo q para cada $q\le Q$. Por ejemplo $x\mapsto b x$ o $x\mapsto b/x$ con b unidad módulo M. La elección se permite después de ver S y por separado en cada J.

Decimos que un d de $S\cap J$ sirve si x es unidad módulo M y para cada $q\le Q$ se puede tomar un $e_q\in S\cap J$, con todos los $e_q$ distintos entre sí y de d, de forma que
$$
                      n-e_q\equiv\tau_q(x)\pmod q .                 \tag{1}
$$

Llamar $m_J$ al **mínimo** en $\tau$ del número de d que sirven en J. Entonces con constante absoluta
$$
               \sum_{d\in S}\frac1d
        \le \log\log n +\sum_J\frac{m_J}X+O(1)\qquad(n\ge3).      \tag{2}
$$
Incluso se puede exigir que por cada q haya al menos $\lfloor X^{1/2}\rfloor$ opciones en la clase requerida antes de elegir los compañeros. Como $Q=o(X^{1/2})$, bastará la elección sucesiva para que sean todos distintos.

La desigualdad (2) resuelve la cota solicitada si en cada J existe alguna $\tau$ sin ningún d que sirva. También si la suma extra está uniformemente acotada. Para una sucesión de contraejemplos con exceso tendente a infinito debe divergir la suma extra con ese mínimo y la exigencia reforzada. En (1) los testigos pueden ser diferentes para diferentes módulos y se toma el **mismo d** en todos.

## 2. Una desigualdad de criba grande

Poner $R=\lfloor\sqrt H/(\log X)^3\rfloor$. Sea $A\subset S\cap J$ tal que $x=n-d$ para $d\in A$ no tiene divisor primo hasta R. Sea $1<T<R$ y sea g una combinación de caracteres multiplicativos de las unidades módulo M, incluidos los constantes, de conductores a lo sumo T. La norma de g se toma en las unidades con probabilidad uniforme. Entonces
$$
       \left|\sum_{d\in A} g(n-d)\right|
              \le \|g\|_2\sqrt{\frac{(H+O(R^2\log R)) |A|}{\log(R/T)}} .   \tag{3}
$$

Es una aplicación de la criba grande aditiva con el paso clásico a caracteres, aprovechando también los caracteres inducidos. Para verlo sumar
$$
 \sum_{m\le R}\sum_{a\bmod m}^{*}
        \left|\sum_{d\in A} e^{2\pi i(n-d)a/m}\right|^2
               \le (H+O(R^2\log R))|A|,
$$
con a reducido, incluida la frecuencia cero por $m=1$. La matriz de Gram de las exponenciales sobre J tiene H en diagonal y las demás entradas están acotadas por la inversa de la distancia circular de frecuencias, sumando $O(R^2\log R)$ por fila por separación $1/R^2$. Aplicar dualidad.

Para cada m el sumando exterior es, por Parseval en las unidades,
$$
           \sum_{\psi\bmod m}
             \frac{|G_m(\psi)|^2}{\varphi(m)}
                 \left|\sum_{d\in A}\psi(n-d)\right|^2,
$$
con $G_m(\psi)=\sum_{a\bmod m}^*\psi(a)e^{2\pi i a/m}$, permitiendo conjugar el carácter en la norma de G sin cambio. Sea $\chi$ primitivo de conductor q. En todo $m=qr$ con $r\le R/q$ libre de cuadrados y coprimo con q, el carácter inducido tiene $|G_m|^2=q$. En efecto el resto chino lo reduce a la suma primitiva en q y los factores de norma uno de la suma sobre unidades en cada primo de r. Para comprobar la fórmula primitiva, la transformada aditiva en q (sin normalizar) tiene módulo constante en las unidades y es nula en el resto, pues en una frecuencia no invertible se puede multiplicar por una unidad que preserve la frecuencia y cambie el carácter por primitividad. Aplicar de nuevo Parseval. Estas fórmulas incluyen $q=1$.

La suma del carácter en A sigue siendo la primitiva por la ausencia de factores hasta R. Su cuadrado en módulo lleva por tanto un peso de al menos
$$
  \frac q{\varphi(q)}
            \sum_{\substack{r\le R/q,\ (r,q)=1\\r\ {\rm libre\ de\ cuadrados}}}
                    \frac1{\varphi(r)}
                     \ge \sum_{a\le R/q}\frac1a\ge\log(R/q).
$$
La primera desigualdad se ve agrupando los enteros a según el radical de su parte coprima con q. Cada carácter de las unidades módulo M tiene un conductor único y viene de un único primitivo, como se ve en cada potencia prima del módulo por reducción al menor exponente posible. Para cada m los pares de primitivos y extensiones contados arriba son distintos. Cauchy sobre los coeficientes de g prueba (3).

## 3. Transferencia a cualquier unión de clases

Sea E una unión de cualquier número de clases de unidades en módulos $q\le Q$, vista en las unidades de M con medida uniforme $\mu$. Para
$$
   D=C\log^2 Q,\qquad T=\exp(2D)
$$
con C una constante suficientemente grande, sea $P_D$ la proyección ortogonal de [espectro §§2–3 y 7 del 25](../25/espectro.md) en las coordenadas indicadas abajo. Afirmo que con $K=\sqrt{(H+O(R^2\log R)) |A|/\log(R/T)}$ la estimación uniforme
$$
   \sum_{d\in A}
         \left|1_E(n-d)-(P_D1_E)(n-d)\right| \ll K Q^{-2}          \tag{4}
$$
es válida. Se tiene $T<R$ para X suficientemente grande.

Por el resto chino los bloques de cifras $[2^k,2^{k+1})$ en cada base p son independientes, truncados al máximo exponente en M. Numeramos desde uno y restringimos la primera cifra a los valores no nulos. Usar el peso $2^{k+1}\log p$ por bloque. El soporte de cada clase tiene peso a lo sumo $4\log Q$. Proyectar por las componentes de producto de peso conjunto a lo sumo D. Todo término de la proyección depende de cifras iniciales de potencias cuyo producto es a lo sumo $e^D$, al completar hacia abajo los bloques usados. En consecuencia sólo contiene caracteres de conductor a lo sumo $e^D$. El producto de esta proyección por el indicador de una clase de la unión aún tiene conductores a lo sumo $Qe^D\le T$. La desigualdad (3) controla asimismo la suma de los valores absolutos de cualquier función real de esos conductores por $2K$ veces su norma, separando por signo y pasando a subconjuntos de A.

Enumerar las clases $C_i$ de E sin repetir ninguna dentro de cada módulo, de modo que hay a lo sumo $Q^2$ términos. Con $f=1_E$, sea $h_i$ el indicador del complemento de la unión anterior a i. Para $h=f$ o $h_i$, se tiene
$$
       \|h-P_Dh\|_2\le Q^{-6},\qquad
       \|1_{C_i}(h-P_Dh)\|_2\le Q^{-6}.                          \tag{5}
$$
En efecto, [espectro (2) y (3)](../25/espectro.md) da la cota con el cuadrado de la norma a lo sumo
$O(9^{\log Q/\log2}\exp(-c(D-4\log Q)/(4\log Q)))$
con c absoluto positivo, suficiente por elección de C.
La estimación condicionada permite fijar todos los bloques usados en una clase. Si sólo se fija una parte de la última cifra agrupada, basta promediar. Los alfabetos finitos distintos en la primera cifra son admisibles en la estimación, que sólo pide independencia.

Sea $g=P_Df$ y escribir
$$
       G=\sum_i 1_{C_i}P_D h_i .
$$
Por $f=\sum_i1_{C_i}h_i$ y (5) se obtiene $\|G-g\|_2\le2Q^{-4}$. Fuera de E tenemos $G=0$, así que se puede usar (3) sobre $G-g$ para controlar la parte de (4) exterior a E. Dentro de E basta sumar las cotas de (3) para $1_{C_i}(1-g)$, cuya norma es a lo sumo $Q^{-6}$ por (5). Esto prueba (4).

En particular para cualesquiera dos uniones $E\subset F$ del tipo descrito con $n-d\in F\setminus E$ para todo d de A se cumple
$$
          |A|\le K \left(\sqrt{\mu(F)-\mu(E)}+O(Q^{-2})\right) .   \tag{6}
$$
Basta aproximar ambas por (4) y usar (3) con $P_D(1_F-1_E)$ que tiene norma a lo sumo la del indicador de la diferencia. Se conserva así la constante principal sin sumarla por separado en los dos sucesos.

## 4. Aplicación a los testigos

Quitar de $S\cap J$ a lo sumo R d con $n-d$ divisible por algún primo hasta R, por la coprimalidad. En la lista restante, sea E la unión de las clases de unidades de cada $q\le Q$ que aparezcan en $n-d$ menos de $\lfloor X^{1/2}\rfloor$ veces. Descartar los d en esas clases cuesta a lo sumo $Q^2 X^{1/2}$ elementos. No se retiran de la lista donde buscaremos compañeros.

Con la permutación fijada en §1 poner $F=E\cup\tau^{-1}E$. Es una unión del tipo requerido ya que cada clase se transforma en otra del mismo módulo. Por conservación de la medida
$$
             \mu(F)-\mu(E)\le\min(\mu(E),1-\mu(E))\le1/2.
$$
Si uno de los d aún disponibles no sirve en la versión reforzada, necesariamente $n-d\in F\setminus E$. En efecto fuera de esa diferencia sabemos que $\tau(n-d)$ no pertenece a E. Tomar por A esos d que no sirven. Al elevar al cuadrado (6) y dividir por $|A|$ si es positivo, obtenemos
$$
 |A|\le \frac{H}{\log X}\left(1+O((\log X)^{-1/3})\right).
$$
Usamos $H\asymp X/\log X$ y $\log(R/T)=\tfrac12\log X+O((\log X)^{2/3})$. El mismo error absorbe los descartes. Por lo tanto
$$
      |S\cap J|\le m_J+\frac{H}{\log X}\left(1+O((\log X)^{-1/3})\right).
$$
Dividir por X y sumar en j, comparando $H/(X\log X)$ con la integral de $1/(t\log t)$ en J. El error es sumable y el último intervalo se cuenta íntegro. Se obtiene (2).

## 5. Ganar rango midiendo el conductor medio

Se puede tomar en (2) incluso
$$
                    Q=\lfloor\exp(c_0\sqrt{\log X})\rfloor          \tag{7}
$$
con $c_0>0$ absoluto suficientemente pequeño, sin excepción entre los módulos. Aquí y en lo que sigue M, las pruebas y los mínimos se adaptan al nuevo Q. Para (4) conservar $D=C\log^2 Q$ y exigir $T=e^{2D}\le\sqrt R$. En (6), después de aproximar la diferencia, usar la versión de (3) anterior a sustituir los pesos por su mínimo,
$$
  \left|\sum_{d\in A}g(n-d)\right|^2
       \le \frac{(H+O(R^2\log R))|A|}{\log R}
          \sum_{\chi}\frac{|\widehat g(\chi)|^2}{1-\log(q_\chi)/\log R}
$$
donde $g=P_D h$, $h=1_F-1_E$, y $q_\chi$ son los conductores de los caracteres con coeficiente no nulo. La suma de la derecha vale a lo sumo
$$
                       \|h\|_2^2 + O(\log Q/\log R).              \tag{8}
$$

En efecto, para una unión U de clases como arriba y $f=1_U$ la varianza en cada bloque i, una vez fijados los demás, tiene esperanza $\frac12\Pr(f(X)\ne f(X^{(i)}))$, donde aquí X designa la muestra uniforme y $X^{(i)}$ la obtenida cambiando sólo ese bloque por una muestra independiente. Es también $\Pr(f(X)=1,\ f(X^{(i)})=0)$.
Sumando esas esperanzas con pesos de los bloques se obtiene a lo sumo $4\log Q$, pues desde un punto positivo hace falta cambiar algún bloque de cualquier clase que lo certifique. Por ortogonalidad la suma es precisamente el coste espectral $\sum_S b(S)\|f_S\|_2^2$ con la notación de espectro. Para h basta multiplicar la cota por cuatro.

Todo componente de producto de peso a lo sumo t tiene conductores hasta $e^t$. En consecuencia la energía de g en conductores mayores que $e^t$ no supera la energía de h en componentes de peso mayor que t, por proyección ortogonal primero a las componentes de producto restantes hasta D y luego a los caracteres de conductores altos. Integrar en t da
$$
             \sum_\chi\log(q_\chi)|\widehat g(\chi)|^2\le16\log Q.
$$
Esto prueba (8) por $1/(1-x)\le1+2x$ en $0\le x\le1/2$. La pérdida de §4 es ahora $O((\log X)^{-1/2})$ dentro del paréntesis, aún sumable. El error de (4) también es admisible.

## 6. Un número limitado de clases excepcionales

Si ya se sabe que para cada $q\le Q$ hay a lo sumo $(\log Q)^B$ clases de unidades con menos de $\lfloor X^{1/2}\rfloor$ representantes de la lista después de quitar los x con divisor primo hasta R, con B fijo, (2) vale también con
$$
            Q=\left\lfloor X^{1/(\log\log X)^{1+\epsilon}}\right\rfloor
                        \quad (\epsilon>0\ {\rm fijo})
$$
y constante según B y $\epsilon$. Se pide la misma hipótesis en cada J suficientemente grande desde un índice fijo según esos parámetros. La situación incluye el caso de pocas clases aunque los módulos no sean coprimos dos a dos.

Para verlo basta establecer (4) para E y F con error $O(K(\log Q)^{-2})$ y $D=C_B\log Q\log\log Q$ con constante grande. El argumento de §5 da después pérdida relativa $O((\log\log X)^{-1-\epsilon})$, sumable con los pesos de §4.

En cualquiera de las dos uniones hay a lo sumo $2(\log Q)^B$ clases por módulo. Con la notación de §3 se tiene
$$
 \sum_{i,j}\mu(C_i\cap C_j)\,9^{|J_i\cup J_j|}
          \ll (\log Q)^{2B+27},
$$
donde $J_i$ son los bloques que toca la clase i. Se usa el [producto de espectro §9](../25/espectro.md), ahora con $1/\varphi(m)$ para la masa de una intersección compatible de mínimo común múltiplo m. En detalle, si $p^a\parallel m$ hay $\le (a+1)^2$ elecciones de los exponentes y el factor de bloques no supera $9a^{\log_2 9}$. Para $a=1$ hay sólo tres elecciones, de modo que tras sumar en a el factor local es $1+27/p+O(1/p^2)$ y basta Mertens.

Sobre cada intersección fijar los bloques involucrados como en (5). La estimación condicionada del 25 con el nuevo D da para $Z=\sum_i 1_{C_i}$,
$$
          \|G-f\|_2^2+\|Z(1-g)\|_2^2
           \ll (\log Q)^{2B+27} \exp(-cD/\log Q).
$$
En efecto para la primera norma al expandir se acotan los productos de dos errores por la semisuma de sus cuadrados, usando $h_i$ o $h_j$ sobre la intersección. Para la segunda usar f en la misma unión.
La misma cota vale para $\|f-g\|_2^2$ por el control sin condicionar. Todas estas normas son $O((\log Q)^{-2})$ para $C_B$ suficiente. Aplicar (3) como al demostrar (4), pero ahora con las funciones $G-g$ y $Z(1-g)$ completas para el exterior y el interior respectivamente. No se pierde el número de sumandos. Esto concluye la extensión.
