# Positividad aproximada al truncar los soportes de Fourier

30 de diciembre UTC. Véase [la comparación](frontera.md). El multiplicador de [escalas](escalas.md) recorta los soportes de un testigo. Aquí hace falta comparar funciones puntualmente ordenadas **después** del recorte. No suponemos que el multiplicador sea positivo en el espacio de puntos.

## 1. Enunciado

Sea $\Omega$ un producto finito de espacios de probabilidad finitos de soporte pleno con su ley producto $\mu$. Denotar por $g_T$ la componente ortogonal en el soporte T como en [diferencias §1](diferencias.md). Dar a las coordenadas pesos $u_j>0$ y poner
$$
        u(T)=\sum_{j\in T}u_j,\qquad v(T)=\sum_{j\in T}\sqrt{u_j}.
$$
Sea $\nu$ una medida positiva tal que para toda h con soportes $u(T)\le 2$ se tenga
$$
               \|h\|_{L^2(\nu)}\le 2\|h\|_2,                     \tag{1}
$$
usando a la derecha y por defecto la norma de $\mu$.

Sea $\psi$ el corte de [escalas §2](escalas.md) a escala 1, usando ahora la suma **infinita** de uniformes. Concretamente es la cola de $1/2+\sum_{j\ge1}U_j$, con $U_j$ independientes uniformes en $[0,1/(16j^{6/5})]$. Es uno hasta $1/2$ y cero desde 1. Escribir
$$
                  P f=\sum_T\psi(u(T))f_T.
$$
Para un indicador f sea g su proyección ortogonal en $v(T)\le1/4$. Entonces
$$
               \int |P f-g^2|\,d\nu\ll\|f-g\|_2 .                \tag{2}
$$
Probaremos una variante útil en la que se integra sólo sobre un subconjunto A de $\Omega$. Para el primer término del error se puede pagar $\sqrt{\nu(A)}\|f-g\|_2$ y para el otro $\|g\|_2\|f-g\|_2$. Así,
$$
         \int_A (P f)_-\,d\nu
             \ll (\sqrt{\nu(A)}+\|f\|_2)\|f-g\|_2,               \tag{3}
$$
donde $a_-=\max(0,-a)$. Es una estimación sobre el polinomio recortado, no compara directamente $\nu(f)$ con $\mu(f)$.

## 2. Lema bilineal

Si g tiene sólo soportes con $v(T)\le1/4$, para cualquier h se tiene
$$
               \int |P(gh)|\,d\nu\ll\|g\|_2\|h\|_2.              \tag{4}
$$
Podemos truncar h a $u(T)\le 2$ sin alterar el primer miembro. En efecto, el producto de un soporte B de h por un soporte A de g conserva como mínimo las coordenadas de $B\setminus A$, y $u(A)\le1/16$.

Usamos una extensión compacta $\varphi$ de $\psi|_{[0,\infty)}$, por ejemplo $\varphi(t)=\psi(t)-\psi(t+2)$. Con la convención de Fourier de fase $e^{it\xi}$,
$$
                 \int |\widehat\varphi(\xi)|\,|\xi|^j\,d\xi
                           \le C^{j+1}(j!)^{6/5}.                \tag{5}
$$
En efecto, es la convolución de un indicador de longitud dos con la ley de la suma. Usar en las primeras $j+2$ variables el límite $32i^{6/5}/|\xi|$ para el factor i y acotar por uno las demás, integrando por separado $|\xi|<1$. Se puede invertir puntualmente por continuidad y convergencia absoluta.

Fijada la frecuencia $\xi$, al multiplicar $g_A h_B$ la fase inicial es $e^{i\xi u(A)}e^{i\xi u(B)}$. En $A\cap B$ se ha contado dos veces cada coordenada. El corrector en la coordenada l es
$$
       I+(e^{-i\xi u_l}-1)I+
                      (e^{-2i\xi u_l}-e^{-i\xi u_l})E_l,          \tag{6}
$$
siendo $E_l$ la media en esa coordenada. Esto da exactamente el multiplicador exponencial de los soportes de salida, ya que en l el producto se descompone en su parte constante y su parte centrada. En la diferencia simétrica no se necesita corrección.

Expandir en el conjunto R donde no se elige el primer término de (6) y en $J\subset R$ donde se elige la media. Tras sumar en A y B los factores que quedan son, salvo el escalar,
$$
 E_J\left[\left(\sum_{A\supset R}e^{i\xi u(A)}g_A\right)
          \left(\sum_{B\supset R}e^{i\xi u(B)}h_B\right)\right],
 \qquad E_J=\prod_{l\in J}E_l .
$$
Aquí y en lo sucesivo $\supset$ admite igualdad. Cada escalar tiene módulo a lo sumo $|\xi|^{|R|}u_R$ con $u_R=\prod_{l\in R}u_l$.
Para cualesquiera dos factores G,H como los anteriores,
$$
           \int|E_J(GH)|\,d\nu\le4\|G\|_2\|H\|_2.
$$
En efecto, al fijar J por valores independientes uniformes según su ley original, cada factor en las variables restantes conserva la restricción de peso de (1). Aplicar (1) y Cauchy para esos valores fijos, luego integrar en ellos y aplicar Cauchy de nuevo.

Por ortogonalidad, para $j=|R|$ la suma de los costes, antes de incluir los $2^j$ patrones, el factor $4|\xi|^j$ y la integral, está acotada por
$$
 \left(\sum_A\|g_A\|_2^2\sum_{R\subseteq A,\, |R|=j} u_R\right)^{1/2}
 \left(\sum_B\|h_B\|_2^2\sum_{R\subseteq B,\, |R|=j} u_R\right)^{1/2}.
$$
La primera suma interior es a lo sumo $(v(A)^j/j!)^2$ por mayoración de la suma de cuadrados por el cuadrado de la suma. La segunda no supera $u(B)^j/j!$. Por (5) queda
$$
         \|g\|_2\|h\|_2\sum_{j\ge0} C_1^{j+1}(j!)^{-3/10},
$$
finita. Esto prueba (4).

## 3. Prueba de la positividad

El producto $g^2$ sólo tiene soportes de peso u a lo sumo $1/8$ y por tanto $P(g^2)=g^2$. Por $f=f^2$,
$$
                P f-g^2=P(f(f-g))+P(g(f-g)).
$$
El primer sumando tiene norma cuadrática en $\nu$ a lo sumo $2\|f-g\|_2$ por (1) y la contracción de P en la ley producto. El segundo tiene norma en $L^1(\nu)$ a lo sumo $C\|g\|_2\|f-g\|_2$ por (4). Integrar sobre A da la variante indicada. Para A total, $\nu(\Omega)\le4$, y se obtiene (2).
