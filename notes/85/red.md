# El grupo crítico de los pares sin vecino común

30 de diciembre de 2026 UTC. [Frontera](frontera.md). Suponer G simple sin cuadrados q-regular sobre $n=q^2$ vértices, con q par. Sean A su matriz y B la adyacencia de los pares distintos sin vecino común. La laplaciana de este último grafo cumple
$$
              L=(q-1)I-B=A^2-J.
$$
Si sus componentes son $C_1,\ldots,C_c$ y $s_i=|C_i|$, se tiene $s_i=q u_i$ con $u_i$ entero positivo y $A1_{C_i}=u_i1$. En efecto $\|A1_{C_i}\|^2=s_i^2$ y la media es $s_i/q$, así que no hay varianza. En particular $\sum_i u_i=q$.

## 1. Enunciado

Llamar $H$ al grupo de vectores enteros de suma cero en cada componente y $K=H/L\mathbb Z^n$ al grupo crítico del grafo B, suma directa de sus grupos críticos por componente. Por el teorema de los árboles de Kirchhoff su orden es $\prod_i\tau_i$ donde $\tau_i$ cuenta los árboles generadores de la componente i. Usar el emparejamiento de K dado por la inversa de L en el subespacio real de H, reducido módulo uno.

**Proposición.** A induce un endomorfismo simétrico $a$ de K con $a^2=0$. Su imagen M es isótropa y se tiene el siguiente isomorfismo con emparejamientos
$$
 \ker a/\operatorname{im} a
   =M^\perp/M\ \cong\
 \frac{\{(t_i)\in\bigoplus_i\mathbb Z/s_i:\ \sum_i t_i=0\bmod q\}}
      {\langle (u_i)_i\rangle},
 \qquad (t,t')\longmapsto-\sum_i\frac{t_it'_i}{s_i}\pmod1.          \tag{1}
$$
Además
$$
     \prod_i\tau_i=q^{c-2}\left(\prod_i u_i\right)|M|^2,
     \qquad \dim_{\mathbb F_2} M/2M\equiv c+1\pmod2.                \tag{2}
$$
En particular si B es conexo, $\ker a=\operatorname{im}a$ y el número de árboles es un cuadrado impar o un múltiplo de dieciséis. Si el grupo crítico conexo tiene parte de orden potencia de dos cíclica, ésta ha de ser trivial. Para dos componentes y q potencia de dos se exige que $\tau_1\tau_2/(u_1u_2)$ sea el cuadrado de un entero par. No se ha supuesto que los $u_i$ sean todos iguales.

## 2. La red intermedia

Sea V el subespacio real de H, $\pi$ la proyección ortogonal sobre V y $P=A-J/q$. Entonces P vale cero en el complemento ortogonal de V y es invertible en V, con $P^2=L$. La red dual $H^*$ es $\pi\mathbb Z^n$. En efecto el emparejamiento entero con las diferencias de vectores unitarios de cada componente implica que dentro de ella las entradas difieren en enteros. Por tanto
$$
 H^*/H=\bigoplus_i\mathbb Z/s_i,\qquad
 \pi v\longmapsto\left(\sum_{j\in C_i}v_j\bmod s_i\right)_i
$$
con emparejamiento el del lado derecho de (1) antes de restringir y dividir.

Para cada vector unitario $e_j$ poner $x_j=P e_j=A e_j-1/q$. Pertenece a $H^*$ y su clase es $(u_i)_i$, de orden q. Usamos la red
$$
 \Lambda=H+\mathbb Z x_j=H+P H^*,\qquad
 \Lambda^*=\{\pi v:v\in\mathbb Z^n,\ q\mid\sum v_j\}.
$$
Esta última expresión se sigue del emparejamiento con $x_j$. Como $\sum u_i=q$, la primera red está contenida en la segunda. Se tiene
$$
                 P H^*\subseteq\Lambda,\qquad P\Lambda^*\subseteq H.
$$
En efecto $P\pi v=P v=A v-(\sum v_j)1/q$. En particular la segunda condición caracteriza exactamente a $\Lambda^*$ dentro de $H^*$.

## 3. El endomorfismo

A preserva H por la condición de los tamaños y conmuta con L. Por ello induce a sobre K, simétrico para el emparejamiento dado. Éste es no degenerado, pues si $L^{-1}h$ empareja integralmente con H entonces pertenece a $H^*$ y $h\in L H^*$. En H se tiene $A=P$, $A^2=L$, de donde $a^2=0$ y $\operatorname{im}a\subseteq\ker a=(\operatorname{im}a)^\perp$.

La preimagen en H de $\operatorname{im}a$ es $P H+L H^*=P\Lambda$. La de $\ker a$ es $H\cap P H^*=P\Lambda^*$ por la invertibilidad en V. Así $M^\perp/M$ se identifica con $\Lambda^*/\Lambda$ mediante P. Al emparejar $Pz,Pz'$ mediante $L^{-1}$ queda el producto escalar de $z,z'$, lo que da (1). El grupo de (1) tiene orden $\prod_i s_i/q^2$ pues la suma en residuos módulo q es sobreyectiva y $(u_i)$ tiene orden q. La primera fórmula de (2) sigue por la fórmula de cardinalidades aplicada a a.

## 4. La restricción de paridad

Considerar en la red $\Lambda^*$ la forma $z^tP z'$, entera por las inclusiones de §2. Es par, pues para $z=\pi v$ y $\sum v_j=q k$,
$$
                        z^tP z=v^t A v-q k^2\equiv0\pmod2.
$$
Su matriz en una base entera de $\Lambda^*$ es la del homomorfismo $P:\Lambda^*\to\Lambda$ en las bases duales. De aquí que su conúcleo sea
$$
            \Lambda/P\Lambda^*
            \ \cong\ \mathbb Z/q\ \oplus\ H/P\Lambda^*
            \ \cong\ \mathbb Z/q\ \oplus\ M .                       \tag{3}
$$
La primera descomposición se obtiene levantando el generador de $\Lambda/H$ por $x_j$. En efecto $q x_j=P(q\pi e_j)\in P\Lambda^*$, de modo que el elemento levantado sigue teniendo orden q. Para la segunda usar el núcleo ya identificado en §3.

Módulo dos la matriz es alternada, de rango par. La dimensión de su conúcleo tiene por tanto la misma paridad que $n-c$. En (3) la parte cíclica aporta uno. Esto prueba la segunda afirmación de (2). Si B es conexo, el orden de K es $|M|^2$ y la parte de orden potencia de dos de M tiene rango par. Si ese orden es par, M contiene al menos dos factores cíclicos pares y $16\mid |K|$. En particular K no puede tener parte de orden potencia de dos cíclica no trivial.

## 5. Una condición sobre todos los tamaños de bloques

Con los mismos datos hay una prueba complementaria en característica dos que prescinde de todo cálculo de grupos finitos. Usar la forma de Jordan de L sobre una clausura algebraica de $\mathbb F_2$. Para un autovalor no nulo sea $b_j$ la multiplicidad de bloques de tamaño j en ese autovalor. Para el autovalor cero corregir las multiplicidades como sigue, llamando $b'_j$ a las verdaderas y $\epsilon$ al rango de L módulo dos reducido a cero o uno según su paridad:
$$
                b_1=b'_1+2\epsilon,\quad b_2=b'_2-\epsilon,\quad
                b_j=b'_j\ (j\ge3).
$$

En todos los casos los $b_j$ son pares no negativos. Además en cada intervalo maximal de tamaños consecutivos con $b_j>0$ que **no contenga el tamaño uno**, la suma de los $b_j$ es múltiplo de cuatro.

En efecto toda potencia positiva de A es alternada sobre ese cuerpo. Para exponente impar se usa $x^t A x=0$ aplicado a una potencia de A por x. Para exponente par positivo se utiliza que las imágenes por A tienen suma cero y su suma de cuadrados es el cuadrado de la suma. Así el rango de cada potencia es par. Además en el subespacio propio generalizado para un autovalor $\alpha\ne0$ el producto escalar es no degenerado por ortogonalidad entre subespacios distintos y es alternado porque todos sus vectores pertenecen a la imagen de A. Todas las potencias de $A-\alpha I$, incluida la de orden cero, dan formas alternadas por restricción. Así todas las nulidades de las potencias de esa diferencia en ese espacio son pares. Para el autovalor cero se deduce lo mismo de los rangos globales y la paridad de n. Por segundas diferencias, cada tamaño de bloque de A figura un número par de veces en su propio autovalor.

Al elevar A al cuadrado, cada bloque de tamaño j da los dos tamaños $\lfloor j/2\rfloor,\lceil j/2\rceil$ por separación de la cadena en los dos pasos de paridad, omitiendo el tamaño cero. Los bloques no triviales de cada par de bloques iguales contribuyen por tanto cuatro en un mismo intervalo de tamaños consecutivos.

Finalmente $L=A^2+J$ en este cuerpo, con $L^m=A^{2m}$ para todo $m\ge2$, por $AJ=JA=J^2=0$. En la imagen estable de las potencias ambas matrices coinciden, pues ésta está en el núcleo de J. El rango de L es el de $A^2$ más $\epsilon$. En efecto la suma a una matriz alternada de $11^t$ aumenta en uno el rango si $1$ está fuera de su imagen, pues se impone suma cero en el núcleo. Si está en la imagen, toda preimagen v de 1 tiene suma cero por $v^t A^2 v=0$. El núcleo no cambia en ese caso. De aquí la corrección anunciada para recuperar las multiplicidades de $A^2$, por segundas diferencias de las nulidades en el autovalor cero.

Por ejemplo, para una B circulante sobre $n=q^2$ potencia de dos con una cantidad impar de parejas de desplazamientos impares $\pm s$, la condición falla. En la base de potencias módulo $(X+1)^n$ la convolución por L tiene orden exactamente dos en uno. En efecto cada pareja aporta $X^s+X^{-s}=X^{-s}(X^s+1)^2$ y los términos restantes $1+X^{n/2}$ tienen orden $n/2>2$. Las potencias de L tienen por tanto nulidad $\min(n,2m)$ en exponente m y la forma de Jordan tiene exactamente dos bloques de tamaño $n/2$, sin corrección de paridad. Esto último ya se excluye por [la condición más fuerte para el caso circulante](circulante.md), con una prueba diferente.

La restricción sobre intervalos es necesaria, sin pretensión de suficiencia. Las operaciones con potencias y rangos alternados son elementales, sin afirmación de prioridad para ellas por separado.
