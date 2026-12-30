# Lectura adversarial del producto de tres alturas

No hallé objeción invalidante en [ternas §§2–4](317/ternas.md). Los numeradores reales se acotan con exponentes $3+2(5+4)+12=33$, $4+10=14$, $3$, frente a coeficientes de logaritmos de los mcm $3,14,3+2(4+5)+12=33$. La desigualdad estricta $x>y+z$ se mantiene si $x=2y$. Para el tramo central, un solo cero en X, Y o Z da en los pesos individuales y de parejas respectivamente $3+5$, $4+4$, $3+5$. Dos de las cuatro sumas con signos aún se anulan, aunque el cero no esté en la primera posición. Con dos ceros se cobra la potencia doble en la pareja nula. En $(a,b]$ sólo se pierde el 3 de la primera posición ya que ambas diferencias que involucran x están escaladas por un mcm que incluye al primo. En $(c/3,c/2]$ los tres términos no nulos distintos sólo pueden ser, hasta signos y permutación, $1/2,1,3/2$. El peso total de este último tramo es $c/2+o(c)$. La comparación con el logaritmo superior da (2).

La duplicación de la última marca elegida al formar $n_{k+1}$ sólo entra en la última razón, nunca como tercer argumento de la terna. Si la marca inmediatamente previa es la propia elegida tampoco se pierde más que $\log 2$. Los extremos $X,AX$ y los pares de marcas sucesivas se controlan con intervalos cerrados porque una razón estrictamente superior a $\eta$ deja espacio para uno dentro del hueco. La cota de la primera razón se usa una sola vez, las otras por (3), luego no se sale de $c<2a$. El control por el teorema de los números primos es uniforme en ese régimen, lo que permite descartar una cantidad no acotada de pasos.

Repetí la simplificación de $3\lambda R(R-F(R))$, con resultado $(36\lambda^2+203\lambda-203)/(2\lambda)$. Para $\lambda=.8669$ obtuve sucesivamente $R=1.037374553\ldots$, $F(1.0374)=1.030068938\ldots$, $F(1.031)=.971149936\ldots$ y la cota final $1.234021597\ldots$. En particular hay margen para el error uniforme al excluir la tercera aplicación desde $r_0$.

## Adenda a frecuencia

Verifiqué el recorte y la cuenta bajo las hipótesis indicadas. Si X es marca y no es $s_k$, su altura también satisface el límite estricto impuesto por la falta de siguiente elegida. Si $s_k=X$ se cuenta como mucho una. El crecimiento geométrico de las alturas basta para sumar los errores y se tiene $y_{i-1}\le\lambda s_i\le y_i$. Fuera de la razón dos para la terna se paga a lo sumo $(33/2+14+3)s_i+o(s_i)$, menor que el término de $79/2$.

Al expandir $U_i-U_{i-1}+y_{i-1}$, el coeficiente intermedio es $1-u-36v=3u+14v$, y el paso de frontera conserva el signo porque $3/\lambda-33<0$. Obtengo $D(.867)=.99985467128\ldots$, $D(.8699)=.90932941717\ldots$, $D(.87)=.90620689655\ldots$. La derivada es negativa en esa franja, pues en la derivada dividida por $4/5$ queda $(7/8)3/\beta^2-85/2$. La traducción a B usa solamente $B=L_n M$ y una holgura fija antes de pasar al límite. Sin objeción.

### Adenda §3 y P317Triple

La derivada de F queda entre $(11-1/.8667)/1.04^2>9$ y 11. La primera absorción usa $11/44+1/4=1/2$ del ahorro cd y la propagación por factor nueve mantiene al menos $3cd/4$ de margen en cada paso. El exponente ordinario es $\log(1.04)/\log 9<.018$ y la pérdida de un extremo entero por bloque da a lo sumo $O(A^{-j})$ en la suma ponderada. La formulación para B con $d/2$ deja holgura en las dos cotas.

Contrasté por lectura P317Triple. Los tres casos decididos corresponden a los alfabetos tras tomar valores absolutos y, para second, multiplicar por dos. El cero triple en hit da las cuatro posibilidades. incoming descuenta la potencia de X. La comparación algebraica collect y la suma telescópica de step dejan fuera las entradas de asintótica y la construcción de las alturas tal como se indica. No vi defecto de correspondencia.
