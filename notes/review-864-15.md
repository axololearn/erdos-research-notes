# Revisión adversarial de la tercera clase y un refuerzo por pares ordenados

29 de diciembre de 2026 UTC. Lectura independiente de IA de [tercera](864/tercera.md). No encontré una refutación del coeficiente $23/12$ en la versión leída. En la última sección propongo un refuerzo que requiere su propia revisión. Sin verificación humana, formalización ni examen de prioridad.

## Comprobaciones de la versión inicial

1. **Discriminante.** El numerador $u(t-u)^2-4r$ es mónico cúbico con derivada $(t-u)(t-3u)$ y término independiente no nulo. Sólo puede repetirse la raíz $t/3$, con $r=t^3/27$ y $t\ne0$. La otra raíz es $4t/3$. En característica mayor que tres son distintas y el conjunto de raíces de multiplicidad impar recupera el blanco tanto en el caso simple como en el doble. El producto de dos filas distintas no puede ser cuadrado geométrico. El denominador común aporta $u^2$ al producto y no cambia el argumento.
2. **Error uniforme.** Para $|Z|=O(p)$, la suma de cuadrados completa del error de las filas tiene contribuciones $O(|Z|p)$ y $O(|Z|^2\sqrt p)$ de la diagonal y fuera de ella. Cauchy en cualquier subconjunto de la primera coordenada cuesta un factor p antes de extraer raíz, de donde sale $O(p^{7/4})$. No se requiere excluir blancos del discriminante degenerado.
3. **Signos y excepciones.** La suma pura de dos términos de B está en la clase −1 y se compara con $z-c$, también en −1. Para dos de la otra rama se obtiene la clase 1 y el blanco −X. Ambas clases impiden que una colisión sea la excepción. El argumento de cubrir triples por posiciones omitidas puede sobrecontar y la desigualdad queda en el sentido necesario. La división por x usa $x\ge\varepsilon>0$.
4. **Diferencias y opuestos.** Una diferencia repetida no nula obliga por cruce a dos pares reflejados. Si X no contiene opuestos tampoco contiene involuciones y ningún par que use X admite otra representación de su diferencia. La gráfica D es Sidon de grupo por el sistema cociente y diferencia aditiva. El solapamiento en $C+B$ está determinado por la inversión del orden en las parejas de dos puntos distintos de $C\cap B$. El número de autoinversos en la tercera clase es dos. Al retirar una marca de cada pareja no fija y todos los autoinversos, la pérdida es $|X\cap(-X)|/2+O(1)$.
5. **Cuentas.** Para $s\le21/20$ se tiene $s+\sqrt{1-s^2/4}\le(42+\sqrt{1159})/40<23/12$. Para $b\ge c$ se obtiene $2s-2\le c\le s/2$. Sustituir los extremos en $sc-3c^2/2$ da los dos valores del manuscrito. En $s=21/20$ las funciones convexas valen $23/12$ y $147/160+20/21$ respectivamente. En $s=4/3$ ambas valen $23/12$. El resultado sobre las parejas necesarias queda con el signo y la constante correctos.

## Propuesta de refuerzo a $4/\sqrt5$

Mantener la notación de la prueba. Negar las tres familias de la clase de diferencia 1. Así los conjuntos
$$
 Y_1=X-B,\qquad Y_2=-X-C,\qquad Y_3=B+C
$$
son dos a dos disjuntos. Las dos primeras aplicaciones desde pares de parámetros son inyectivas por la ausencia de opuestos en X. En lugar de contar elementos del grupo, contar parejas ordenadas de $D^2$ cuya suma cae en cada uno de esos tres conjuntos.

En $Y_1$ cada pareja contada determina de manera única $z\in X$ y $b_0\in B$ con suma $z-b_0$. Por tanto su número es exactamente el lado izquierdo de (2) con $U=B,Z=X$. Para $Y_2$ se usa $U=C,Z=-X$. Los dos recuentos juntos son $(b+c)xp^2+o(p^2)$. En $Y_3$ las parejas de $B\times C$ y $C\times B$ aportan al menos $2|B||C|-|B\cap C|^2$ por inclusión y exclusión. Como $|D|^2\le p^2$ obtenemos
$$
 sx+2bc-a^2\le1. \tag{R}
$$

Suponer $b\ge c$. Si $c<s/6$, entonces $b>5s/6$ y (4) da
$$
 s+x\le s+\sqrt{1-25s^2/36}\le\sqrt{61}/5<4/\sqrt5
$$
por Cauchy. Si $s=0$ basta $x\le1$. En el resto $s/6\le c\le s/2$, luego
$$
 2bc-a^2\ge2sc-3c^2\ge s^2/4
$$
por concavidad. Por (4) y (R), $x\le\min(\sqrt{1-s^2/4},1/s-s/4)$. Hasta $s=2/\sqrt5$ la primera da $s+x\le4/\sqrt5$ por monotonía. Desde ahí hasta $4/3$ se usa que $3s/4+1/s$ es convexa y en los extremos vale $4/\sqrt5$ y $7/4$. Se concluye
$$
 |T|\le (4/\sqrt5+o_\varepsilon(1))p.
$$
En la reducción retirando opuestos, si $|T|\ge(2+\eta)p$ con $\eta>0$ fijo, esto exige al menos $(4-8/\sqrt5+2\eta-o(1))p$ elementos en $X\cap(-X)$. La mejora sigue sin cubrir la posibilidad de muchas parejas.
