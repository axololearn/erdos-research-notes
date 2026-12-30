# Altura de los intercambios puros a umbral fijo

30 diciembre 2026 UTC. [Problema 635](frontera.md). Como en [Ibáñez Sánchez](https://doi.org/10.5281/zenodo.25507641), escribimos un par $y=Dw$ con D potencia de dos al menos dos y w impar. Lo llamamos puro si $w\ge t$ y todos los divisores propios de w son menores que t. Aquí **también se permiten** los puros que impiden elegir algún libre (par de parte impar menor que t). Para los puros los únicos vecinos impares son las marcas $(D-1)w$ y $(D+1)w$ que no excedan N. Si sólo existe la primera, el par es superior. Los demás son interiores. t es un entero al menos dos.

**Proposición.** Sea S un conjunto independiente de pares puros de $[1,N]$. Si cada marca de cada miembro de S pertenece también a otro miembro de S, entonces
$$
                       \max(S\cup\{0\})\le 2700 t^3 .
$$
Se permite cualquier N. La afirmación sólo acota los elementos de S y no afirma que existan intercambios positivos a esa altura. No necesita que S evite a los libres.

[Ibáñez Sánchez, §§2 y 3](https://zenodo.org/records/25507641/files/Pure_635.pdf?download=1) ya usa retirar marcas privadas y la división por el mcd para las partes primitivas. Acota el máximo exponente en su problema de umbrales pequeños aprovechando que no se toca a libres. Aquí se busca una cota de altura para todo umbral sin esa hipótesis. Se conserva su reducción por el mcd.

## 1. Colisiones altas

Pongamos $H=100t^3$. Toda parte impar pura de tamaño al menos $t^2$ es prima, pues el mayor divisor propio de un compuesto m es al menos $\sqrt m$.

Consideremos una marca $z\ge H/2$ común a dos miembros diferentes. Si sus partes diádicas coinciden y valen D, las partes impares son $(D-1)k,(D+1)k$ porque los dos coeficientes son coprimos. Si $k>1$, tanto $D+1$ como k son divisores propios de la mayor parte impar y por tanto son menores que t. Esto daría $z=(D-1)(D+1)k<t^3$. Si $k=1$, uno de los dos enteros $D-1,D+1$ es múltiplo de tres. Si es mayor que tres, su tercio es un divisor propio menor que t. También si es tres resulta $D\le 3t+1$. Luego $z\le(3t+1)^2<H/2$, imposible.

Escribamos entonces
$$
 z=(D+\epsilon)w=(E+\eta)q,\qquad D<E,\qquad \epsilon,\eta\in\{-1,1\}.
$$
Los coeficientes sólo podrían coincidir para $D=2,E=4$, cuando los dos pares estarían prohibidos entre sí. Luego el primero es menor. Para $g=\gcd(D+\epsilon,E+\eta)$ se tiene $g\le E/D+1$ por resta. Así
$$
   w\ge (E+\eta)/g\ge (E-1)/(E/D+1)\ge(2D-1)/3 .
$$
Tenemos $w=((E+\eta)/g)k$ y $q=((D+\epsilon)/g)k$. El factor $(E+\eta)/g$ excede uno. Si $k>1$, ambos factores del producto w son menores que t por pureza. Así $(2D-1)/3<t$, $D<2t$, $w<t^2$ y $z=(D+\epsilon)w\le 2t^3$, imposible. Obtenemos, sin necesidad de primalidad,
$$
        w=(E+\eta)/g,\qquad q=(D+\epsilon)/g,\qquad q\le D+1.    \tag{1}
$$

Un mismo miembro $Dw\ge H$ no puede figurar a ambos lados de la ordenación por partes diádicas en dos colisiones. En efecto, eso exigiría $(2D-1)/3\le w\le D/2+1$, con lo que $D\le 8$ y $Dw<H$. Diremos que un miembro de tamaño al menos H es de tipo I si en sus colisiones se compara con partes diádicas mayores y de tipo II en caso contrario. Todas sus marcas están compartidas por hipótesis. Para miembros menores puede seguir usándose (1) en colisiones altas, sin asignarles un tipo global.

## 2. Los interiores de tipo I

Sea $Dp\ge H$ interior de tipo I. Para las dos marcas elijamos testigos de partes diádicas $E_1,E_2>D$. Aquí p designa la parte impar, aún sin asumir que sea prima. Ambos coeficientes $E_i+\eta_i$ son divisibles por p. Si $E_1<E_2$ entonces
$$
 p\le E_2/E_1+1
 \le ((D+1)p/3+1)/(2D)+1 < p ,
$$
pues la otra parte impar de cada testigo es al menos tres. Lo mismo al invertir los índices. Los signos coinciden porque p es impar. El coeficiente común divide a la vez a $(D-1)p$ y $(D+1)p$, de modo que es p. Escribiendo E para la parte diádica común,
$$
       p=E+\eta,\qquad E(D-1), E(D+1)\in S .
$$
En particular $D\ge4$ y $D\le3t+1$, puesto que entre $D-1,D+1$ uno es divisible por tres y si excede tres su tercio es un divisor propio menor que t.

Supongamos ahora $Dp\ge 3H$. Entonces $p\ge3H/(3t+1)>\max(18,t^2)$, así que p es primo. El miembro $E(D-1)\ge Dp/3\ge H$ (por compartir marca) es de tipo II y es interior porque $E(D+1)\le N$ y $D-1<2E$. Su segunda marca
$$
                          z'=(E-\eta)(D-1)
$$
requiere un testigo $D'p'$ con $D'<E$. Aplicando (1),
$$
       p'=(E-\eta)/g',\qquad D'+\epsilon'=g'(D-1).
$$
Como $E+\eta$ es primo grande, $E-\eta$ es divisible por tres y compuesto. Si $g'=1$, la parte pura $p'=E-\eta\ge p-2>t^2$ sería ese compuesto, imposible. Así $g'\ge3$, y $D'\ge 3D-4\ge 2D$. También $p'\le(E+1)/3$. El testigo es interior porque toda marca suya es a lo sumo
$$
       z'+2p'\le(E+1)(D-1+2/3)<E(D+1)\le N.
$$
Finalmente $D'p'\ge z'/2\ge Dp/3$ porque $D\ge4$ y $(E-1)/(E+1)\ge 8/9$. Tenemos otro interior de tipo I de altura al menos H. Aplicamos la primera parte de esta sección a sus dos marcas, escogiendo precisamente el testigo $E(D-1)$ en $z'$. La igualdad del coeficiente común con la parte impar obliga a $p'=E-\eta$, contrario a $g'\ge3$. **No existe interior de tipo I de altura al menos $3H$.**

## 3. Las dos marcas de un interior de tipo II

Una marca de un superior $Av$ pertenece a
$$
            I_A=((A-1)N/(A+1),(A-1)N/A].
$$
Estos intervalos son disjuntos y ordenados para potencias de dos A, por lo que dos superiores nunca comparten marca. Esta observación sobre reservas es de [Volokitin](https://github.com/jeckside/erdos-635/blob/102e7f237264d8af61888486222612282bebdc93/paper/main.tex).

Un interior $E q\ge H$ de tipo II no puede compartir ambas marcas sólo con superiores. Si así fuera, escribir
$$
          (E-1)q=(A-1)v,\qquad (E+1)q=(B-1)u
$$
con $A\le B<E$ por el orden y el tipo. Si $A=B$, se tendría $q=(A-1)/g_1=(A-1)/g_2$, luego el mismo g divide $E-1,E+1$ y vale uno. Así $v=E-1$, $u=E+1$ y por pureza $E\le3t+1$, como en §1. Esto contradice $Eq\ge H$ porque $q=A-1$. Si $B>A$, (1) da $q\mid A-1,B-1$ y en consecuencia $q\mid B/A-1$, así $B\ge4A$. Al restar las marcas,
$$
            2q\ge N/A-(N-(E+1)q)>N/A-2N/(B+1)>N/(2A).
$$
Resulta $E\le N/q<4A$, imposible.

## 4. Conclusión y máximo restringido

Dos miembros que comparten marca tienen tamaños en razón a lo sumo tres, por $y/2\le z\le 3y/2$. Si existe un miembro de tamaño al menos $27H$, él o un vecino en esta relación es interior de tamaño al menos $9H$, pues los superiores no se tocan. Si ese interior es de tipo II, por la sección 3 comparte una marca con un interior de tipo I. En todos los casos se obtiene un interior de tipo I de altura al menos $3H$, contradicción.

Para maximizar sobre los impares, libres y puros, elegir un óptimo con el menor número de puros. Si un puro tiene una marca privada, puede sustituirse por ella, pues ningún libre bloquea impares. Luego sólo es necesario probar subconjuntos de puros en $[1,2700t^3]$. Para $N\ge 2\cdot2700t^3$ sus marcas y las prohibiciones que imponen a los libres están todas en rango, ya que el mayor de dos números adyacentes es como máximo el doble del menor. El problema sobre los libres con estas condiciones iniciales fijas se puede tratar por el mismo autómata finito que en [Soriano, proposición 8](https://github.com/juankysoriano/erdos-635-thresholds/blob/991006880866fde36660a009b8f895698c5cd8b5/paper/profile.tex). Si se prohíben desde el principio los puros que chocan con libres, en ese rango el exceso sobre impares y libres óptimos es constante para cada t. En particular esto incluye la clase restringida estudiada por Ibáñez Sánchez.

La proposición no se puede aplicar al subconjunto puro de un óptimo sin restringir. Una de sus marcas podría estar ocupada por un par impuro. Falta decidir si tal interacción permite ganancias no acotadas en altura.

## 5. Alcance formal

[P635Pure](../../lean/Erdos/P635Pure.lean) verifica ocho pasos del cálculo de la altura. Incluyen la desigualdad del mcd una vez dada la cota por resta, el caso de dos factores pequeños, la incompatibilidad de los tipos, la imposibilidad de dos partes diádicas distintas para los testigos, las dos comparaciones para la segunda marca, la exclusión de dos extremos separados, la pérdida por un enlace y la cota final. La reducción de las colisiones a esas hipótesis, la existencia de los testigos y el razonamiento sobre el máximo siguen en papel. El módulo también contiene dos comprobaciones del [ejemplo de longitud óptima](caminos.md).
