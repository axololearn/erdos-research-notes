# Tope de contactos en la escala n² sobre log³ n

29 de diciembre de 2026 UTC. Variante de [dos alturas](dos-alturas.md) para [Erdős 778 (i)](https://erdosproblemaday.com/problem/778). Prueba candidata de IA, con [dictamen de IA](../review-778-32.md). Se relaja el tope de contactos de orden $x/\log x$ a orden x para permitir una exposición inicial mayor. Los parámetros que varían respecto de aquella prueba se controlan aquí.

## Resultado

Poner $x=\log n$, $|k-f(n)|\le2$ y $q=k+1$. Fijar $\varepsilon>0$ para el umbral **azul** y tomar
$$
 \delta=\rho=10^{-4},\quad H=\lceil\delta x\rceil,\quad
 t=100,\quad d=1000t,\quad c=\exp(-100/(\rho\delta)).
$$
Para n suficientemente grande y un entero D con
$$
   2d\le D\le H/10,\qquad
   A_k\ge(1/16+\varepsilon)n^2,\qquad
   2^D A_q\le c\,n^2/x^3,                                                \tag{1}
$$
valen las conclusiones de [dos alturas](dos-alturas.md#resultado) con los parámetros de aquí. Se mantiene la transversal azul de orden $n^2/x^2$, se impiden las rojas de tamaño $q+1$ y cada roja q exige más de $D-d$ y menos de $H/2$ aristas señaladas, con certificado de retrocesos.

En particular se puede tomar D igual a $2d$ si $A_q\le c\,2^{-2d} n^2/x^3$. Si $A_q=o(n^2/x^3)$ se puede tomar D tendiendo a infinito, por ejemplo
$$
         D=\min\big\{\lfloor H/10\rfloor,\
                         \lfloor\log_2(c n^2/(x^3 A_q))\rfloor\big\}
$$
para n suficientemente grande. Las constantes de este ajuste son sólo para la prueba asintótica.

## Costes del historial

En [dos alturas, §1](dos-alturas.md#1-historial-de-dos-tamaños) los factores por representante son ahora a lo sumo $2^H\le n^{\delta+o(1)}$. Antes de esos factores, excluir pares con intersección entre cinco y $q-3$ cuesta en total $\le n^{-1+o(1)}$, e igualmente los grupos de hasta cuatro miembros que cubren entre $q+3$ y $q+5$ puntos. Después de ellos el coste conjunto es $\le n^{-1+4\delta+o(1)}$. Para las listas de un bloque y tres especiales que comparten arista con él se usan hasta doce representantes y la cota análoga es $n^{-1+12\delta+o(1)}$.

En los árboles de [huecos, §3](huecos.md#3-árboles-con-varias-extensiones-en-la-misma-arista) usar $r=\lceil20 x/\log x\rceil$. Llamar j al coste entero de cada bloque para no confundirlo con d. La raíz de coste j aporta a lo sumo $n^{2-j+3\delta+o(1)}$. A arista de unión fijada, un bloque posterior de coste positivo j aporta a lo sumo $n^{-j+3\delta+o(1)}$, por las mismas cotas antes de pagar hasta tres representantes. El error es uniforme. El bloque posterior de coste cero usa sólo un representante de tamaño q y cuesta a lo sumo
$$
                 O(2^D A_q q^2/n^2)=O(1/x).
$$
Multiplicar provisionalmente cada coste por $n^{0.98j}$. Un bloque posterior de coste positivo cuesta ahora $\le n^{-0.019}$ para n grande. Las formas de árboles, opciones de j y rótulos de aristas populares cuestan a lo sumo $C^h x^{12+2(h-1)/(t-1)}$ para h bloques. En consecuencia, el coste provisional total con h bloques es
$$
                 \le n^{2.001}x^{-(h-1)/2}.
$$
Para h igual a r resulta $o(n^{-4})$. Para los árboles con suma de j al menos tres, deshacer el cambio provisional disminuye este total por un factor de al menos $n^{2.94}$. Sumando, el potencial estructural cuesta $O(n^{-0.9})$.

## Raíces con muchos señalamientos

Mantener exactamente los testigos de [dos alturas, §2](dos-alturas.md#2-tope-para-los-señalamientos-en-una-clique-cercana) salvo que ahora para $H/2\le m\le\binom{q+1}2$ se toman
$$
                           s=\lceil\rho m\rceil
$$
bloques. Hay al menos $m/21-1\ge s$ opciones antes de elegir la lista, descontado ya el posible bloque demasiado cercano a la raíz. Para cada incorporación con $l=2$ y tamaño q se conserva el cálculo exacto de (2) de aquella nota. Como $q+1\le4x$ para n grande, por (1)
$$
  2^{D+1}\binom{q+1}2\binom n{q-2}2^{-\binom q2}
       \le 2000\,c x.
$$
Aquí se usó $\binom n{q-2}/\binom nq=q(q-1)/((n-q+1)(n-q+2))$.

Para las otras incorporaciones con $l\le0.8q$ se conserva la cota $n^{-1+3\delta+o(1)}$ sumada en l y tamaños. Sólo importa que el número de vértices ya utilizados sea polinómico en x. Con $l>0.8q$ el tope para las aristas repetidas da
$$
      \binom{\lfloor0.75q\rfloor}2+28s
            \le (0.75^2+28\rho+o(1))q^2/2.
$$
Como $1-0.75^2-28\rho>0.4$ se mantienen las ganancias de orden $\exp(-\Omega(x^2))$ al elegir hasta $0.2q+2$ vértices nuevos, incluso pagando $2^{3H}$. Así el coste por incorporación es $\le 10^4 c x$ para n suficientemente grande. No se usa que los términos de orden $n^{-1+3\delta+o(1)}$ sean pequeños **respecto** de c hasta haber fijado c.

La cuenta es independiente del orden y $s\ge\rho\delta x/2$. Descontando las $s!$ ordenaciones, cada m cuesta a lo sumo
$$
  2^{m+H}n^{2+o(1)}(10^4\mathrm e c x/s)^s
           \le 2^{m+H}n^{2+o(1)}\exp(-20s/(\rho\delta)).
$$
Usar $m+H\le3m$, $s\ge\rho m$ y $s\ge\rho\delta x/2$ para absorber el primer factor con la mitad del exponente negativo y ganar al menos $5x$ en la otra mitad. La suma de estos costes sobre los $O(x^2)$ valores de m es $o(n^{-2})$.

## Acoplamiento

Por (1) el contador auxiliar de entradas satisface
$$
 n^{-2}J_0=n^{-2}(2^D A_q+2^H A_{q+1})
                     \le c x^{-3}+n^{-1+\delta+o(1)} .
$$
Con los costes iniciales ya probados se obtiene de nuevo $W_0=o(x^{-2})$ en [turnos, §3](turnos.md#3-mantenimiento-de-los-potenciales). La prueba dinámica y la deducción final de [dos alturas, §3](dos-alturas.md#3-juego-y-conclusión) valen literalmente con los nuevos umbrales. En particular $t=100$ basta por la cota explícita para los árboles, sin que se le exija una dependencia adicional en el margen azul.

El parámetro de longitud de las tuplas del potencial azul de transversal conserva su propia definición y es independiente del umbral de disponibilidad d de esta nota.

El límite inferior de exposición no llega al superior. Sigue sin excluirse una roja de tamaño q.
