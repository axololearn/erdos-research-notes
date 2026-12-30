# Dos coordenadas bastan donde una no alcanza

30 diciembre UTC. Consideramos la [extracción por homomorfismos de Davis, §2](https://itsdavis.com/solved-conjectures/results/erdos-963-dissociated-subsets/dense/) en el caso de un mismo conjunto denso en un grupo de **orden primo**. La conclusión de cardinal ya es conocida por ese trabajo, que usa 32 coordenadas y permite módulos compuestos. Se busca aquí el menor número fijo de coordenadas en este certificado. Las obstrucciones por caracteres de [dilataciones](dilataciones.md) tienen una aplicación directa. Ver [comparación](frontera.md).

## 1. El certificado

Para $A\subseteq\mathbf F_p^*$, primo p impar, fijar $m$ multiplicadores $k_i\in\mathbf F_p$ y etiquetar a cada a por los enteros más próximos a $2^h k_i a/p$, módulo $2^h$. Usamos la distancia en el círculo para las fases y representantes enteros de los elementos del cuerpo. En cada posición $0\le l<h$, $1\le j\le m$ pedir un a tal que
$$
     \left\|2^l k_i a/p - \tfrac12\mathbf1_{i=j}\right\|
                     < 2^{l-h} x_l/2 \quad(1\le i\le m).             \tag{1}
$$
Con $0<x_l<1$ y $m\sum_l x_l/2\le1$, las $mh$ posiciones dan elementos disociados distintos. En efecto las etiquetas son $2^{h-l-1}\mathbf1_{i=j}$ módulo $2^{h-l}$ y el error de redondeo es menor que $x_l/2$. Esto separa las posiciones y transfiere una relación ternaria a las etiquetas módulo $2^h$, donde el mayor l que interviene la impide por la coordenada de un elemento de ese nivel.

**Resultado.** Para todo $c>0$ fijo y $|A|\ge cp$, hay tal certificado con $m=2$ y $2h\ge\log_2 p-O_c(1)$. Con $m=1$ existen conjuntos incluso de densidad $1-\epsilon$ donde se requiere perder $\Omega_\epsilon(\log\log p)$ posiciones. No se obtiene aún la cota sin pérdida para 963.

## 2. Cocientes y rectángulos

Para $r\in\mathbf F_p^*$ considerar la red $\Lambda_r=\{(u,v)\in\mathbb Z^2:v=ru\bmod p\}$ de determinante p. Escribir $s_r$ para la menor norma de máximo de un vector no nulo de la red y $\sigma_r=s_r/\sqrt p$. Tenemos $s_r\le\lceil\sqrt p\rceil$ por dos puntos del cuadrado entero de ese lado con el mismo residuo de $v-ru$. Un vector mínimo es primitivo en $\mathbb Z^2$ pues dividir por un divisor común menor que p preserva la congruencia. Además
$$
                  \#\{r:s_r\le T\}\ll T^2
$$
por contar los vectores posibles, pues si $T<p$ cada uno determina r.

Todo cuadrado de lado $R\sqrt p$ con $R\ge2$ contiene a lo sumo
$$
                         R^2+O(R/\sigma_r)                           \tag{2}
$$
puntos de la red. Usar las líneas paralelas al vector mínimo, de longitud euclídea de paso s entre $s_r$ y $\sqrt2 s_r$. La distancia entre líneas es $p/s$ por primitividad en la red. Contar por longitud de la cuerda dividida por s más uno. Los unos cuestan $O(1+Rs/\sqrt p)=O(R/\sigma_r)$. El perfil de longitud de cuerda, extendido por cero, tiene variación $O(R\sqrt p)$ por unimodalidad. Así la suma de las longitudes multiplicada por $p/s$ difiere del área a lo sumo en $O((p/s)R\sqrt p)$, integrando el error en cada franja de ese ancho. Esto prueba (2), incluido el coeficiente principal.

## 3. Segundo momento con exclusión de direcciones cortas

Elegir $k_1,k_2$ uniformes independientes no nulos. Fijar una posición de (1), poner $R=2^{l-h}x_l\sqrt p\ge2$ y contar por W los elementos admisibles de A. Escribamos $n=|A|$, $\mu=nR^2/p$. Suponer $R<\sqrt p/2$. La esperanza es $\mu(1+O(1/R))$ contando por separado los residuos en cada intervalo de longitud $R\sqrt p$.

Sea $m'=k_2/k_1$. Contar por $W'$ lo mismo que W cuando $\sigma_{m'}\ge R^{-1/2}$ y cero en caso contrario. Para cada a la pareja de coordenadas antes de dividir por p es uniforme en $(\mathbf F_p^*)^2$. Se toman representantes en intervalos centrados en cero o $p/2$ según la posición (1). Luego la pérdida en la esperanza está acotada por
$$
   \frac{n}{(p-1)^2}\sum_{\sigma_r<R^{-1/2}}(R^2+O(R/\sigma_r))
                  \ll \mu/R
$$
por (2) y suma en bandas diádicas desde la cota de recuento de §2.

Para $a,b\in A$ sea $r=b/a$. Sin exclusión de direcciones, por independencia de los multiplicadores, la probabilidad conjunta está acotada por
$$
                    (R^2+O(R/\sigma_r))^2/(p-1)^2 .                 \tag{3}
$$
Se aplica (2) en cada coordenada al cuadrado de los dos intervalos iguales para a y b.

La mejora es que para $W'$ se puede **omitir por completo** el rango
$$
                          R^{3/2}< s_r < \sqrt p/(4R).              \tag{4}
$$
En efecto doblar las dos fases en (1) y reducir al intervalo centrado en cero da, para cada multiplicador, un vector de $\Lambda_r$ con ambas entradas de módulo a lo sumo $R\sqrt p$. Bajo la desigualdad superior en (4) su determinante con un vector mínimo tiene módulo menor que p y es divisible por p. Ambos vectores, de las coordenadas 1 y 2, son por tanto múltiplos enteros de ese mismo vector primitivo, con multiplicadores $v_1,v_2$ no nulos de módulo a lo sumo $R\sqrt p/s_r$. Las primeras entradas representan $2^{l+1}k_i a$ módulo p, así que $(v_1,v_2)\in\Lambda_{m'}$. Resulta $s_{m'}\le R\sqrt p/s_r<\sqrt p/\sqrt R$, excluido.

Al sumar (3) hay a lo sumo n parejas por razón r. Conservar la parte principal $n^2R^4/(p-1)^2$ y usar las dos cotas
$$
           \sum_r 1/\sigma_r\ll p,\qquad
           \sum_{r\ \text{fuera de (4)}} 1/\sigma_r^2\ll p\log(2R).
$$
La primera es una suma geométrica por bandas diádicas. Para la segunda cada banda cuesta $O(p)$ y quedan sólo $O(\log(2R))$ bandas, contando desde 1 hasta $R^{3/2}$ o desde $\sqrt p/(4R)$ hasta $2\sqrt p$ para $s_r$. Funciona también si esos dos intervalos se solapan. En consecuencia
$$
  \mathbb E(W'-\mu)^2\ll_c \mu^2/R ,
$$
y la probabilidad de faltar la posición es $O_c(1/R)$.

## 4. Dos coordenadas y una

Para $m=2$, tomar $h=\lfloor\tfrac12\log_2 p\rfloor-C$ y $x_l=2^{-l/2}/8$. La suma de errores es menor que uno. Con C entero suficientemente grande según c tenemos $R\ge 2^{C+l/2}/8$ y $R<\sqrt p/2$ en todas las posiciones. Por suma geométrica la probabilidad de algún fallo es menor que uno. Se puede permitir un conjunto A diferente en cada posición con la misma densidad mínima c.

Para $m=1$ tomar p grande y el conjunto simétrico de [dilataciones §4](dilataciones.md), con sus parámetros $D,J,L,M,\eta,\psi$ y su segunda franja de longitud $\epsilon/2$. Si $h\ge D-L$ y $0\le l<J$, la condición (1) implica
$$
                2^{l+1}ka\equiv w\pmod p,\qquad
   w\text{ impar},\quad 0<|w|<p2^{l-h}x_l\le M .
$$
En efecto se resta un múltiplo impar de p de un número par. El multiplicador k es no nulo. Por la elección del carácter, $\|\psi(w)\|<1/J$ para todos esos impares, cualquiera que sea su signo. Así $\psi(a)$ está a distancia menor que $1/J$ de
$$
                  -\psi(k)-(l+1)\psi(2).
$$
Para $l=0,\ldots,J-1$ los centros distan menos de $1/J$ de una malla de paso $1/J$ por $J\eta<1/J$. Alguna de las posiciones cae forzosamente en la segunda franja prohibida, incluso tras ambos errores. Se contradice (1). La obstrucción no depende de cómo se reparta el presupuesto de errores.

## 5. Dos coordenadas para vectores enteros

También en el caso de vectores del §2 de Davis se puede tomar dos en lugar de 32, incluyendo la pérdida de densidad que allí se permite. Para $X$ grande poner $h=\lfloor\frac12\log_2 X\rfloor-C$ con C entero suficientemente grande según $c>0$. En cada posición $(l,j)$ se puede elegir un conjunto distinto Z de vectores no nulos de $\mathbb Z^s$, de tamaño $n\ge c X 2^{-l}$. Reemplazar las dos formas $k_i a/p$ en (1) por productos escalares $\alpha_i\cdot a$, con $\alpha_1,\alpha_2$ uniformes independientes en $(\mathbb R/\mathbb Z)^s$. Probaremos que con probabilidad positiva funcionan las dos formas para todas las posiciones. El argumento de redondeo es idéntico.

Para una posición fijar
$$
            x_l=2^{-l/3}/16,\qquad w=2^{l-h}x_l,
            \qquad R=\sqrt n\, w\ge\sqrt c\, 2^{C+l/6}/16.
$$
Entonces $w<1/2$ y $\mu=\mathbb E W=nw^2=R^2$. La suma de errores en cada coordenada es menor que uno. Para esta posición $\gamma_i=2^l\alpha_i$ siguen siendo uniformes independientes. Una pareja de vectores racionalmente independientes aporta exactamente $w^4$ a la esperanza de $W^2$ por uniformidad de las dos fases en cada coordenada (la aplicación al toro bidimensional es sobreyectiva).

Cuando $a=u g, b=v g$, con g vector entero y u,v enteros no nulos coprimos, poner $s'=\max(|u|,|v|)$. Para una forma la probabilidad conjunta es a lo sumo
$$
                             w(w+2/s').
$$
En efecto, condicionar a la fase del vector de coeficiente de mayor módulo deja para la otra una malla uniforme de $s'$ puntos, por coprimalidad. En las dos formas se eleva al cuadrado esta cota. El número de parejas con $s'\le T$ está acotado por $O(nT^2)$ por elección de a y cociente.

Definir $W'$ omitiendo toda contribución de un a para el que exista un entero $q>R$ que divida simultáneamente sus componentes y cumpla
$$
                    \|2\gamma_i\cdot(a/q)\|<w/q,\qquad i=1,2.
$$
Como cada $a/q$ es un vector entero no nulo, la pérdida esperada es a lo sumo
$$
          n\sum_{q>R}(2w/q)^2=O(\mu/R).
$$
Ahora no contribuye ninguna pareja proporcional con
$$
                            R<s'<1/(4w).
$$
En efecto, para cada forma tomar representantes $y_a,y_b$ de $2\gamma_i\cdot a,2\gamma_i\cdot b$ de módulo menor que w. Entonces $v y_a-u y_b$ es entero de módulo menor que uno y vale cero. Los enteros que se restaron para obtener $y_a,y_b$ están en la proporción $u:v$, luego son múltiplos enteros respectivos de u y v con el mismo multiplicador. Así $\|2\gamma_i\cdot g\|< w/s'$ en las dos coordenadas, y queda omitido al menos el vector de coeficiente mayor.

Para las parejas proporcionales restantes, $\sum1/s'\ll n\sqrt n$ cortando en $\sqrt n$, y $\sum1/(s')^2\ll n\log(2R)$ por bandas. En esta última cuenta, debajo de $\sqrt n$ sólo importan $s'\le R$ o $s'\ge\sqrt n/(4R)$, y desde $\sqrt n$ se usa directamente $n^2$ para el número de parejas. Por tanto
$$
 \mathbb E(W'-\mu)^2\ll \mu^2/R+w^3n\sqrt n+w^2n\log(2R)
                    \ll \mu^2/R .
$$
La suma geométrica de las probabilidades de fallo es menor que uno con C grande. No hace falta imponer primitividad ni acotar las componentes de los vectores.

## 6. La pérdida con una forma en la versión variable

Hay una obstrucción elemental para la versión de §5 con una forma. Tomar $X=2^d$ y para $0\le l<d$ usar los conjuntos anidados
$$
      Z_l=\{1,3,\ldots,2^{d-l+1}-1\}.
$$
Tienen exactamente $X 2^{-l}$ elementos y altura menor que $2X2^{-l}$. Para $l\ge d$ se pueden completar por el singleton de uno. Supongamos que (1) funciona para h posiciones, con una forma $z\mapsto\alpha z$. Para cada l par con $l+1<\min(h,d)$, fijar
$$
       \theta=2^{l+1}\alpha,\qquad w=z_l,\qquad v=2z_{l+1},
$$
donde $z_l\in Z_l,z_{l+1}\in Z_{l+1}$ son los elegidos. Hay enteros impares $a,b$ con
$$
       |w\theta-a|<2^{l-h}x_l,\qquad |v\theta-b|<2^{l+1-h}x_{l+1}.
$$
La diferencia $wb-va$ es impar porque w es impar y v es par. Por tanto
$$
  1\le v2^{l-h}x_l+w2^{l+1-h}x_{l+1}
   \le 4\cdot 2^{d-h}(x_l+x_{l+1}).
$$
Sumando por parejas disjuntas, $\lfloor\min(h,d)/2\rfloor\le 8\cdot2^{d-h}$, de donde $h\le d-\log_2 d+O(1)$. Así una forma no basta ni siquiera sobre los impares iniciales con una longitud que se reduce a la mitad en cada nivel. Para conjuntos fijos sigue aplicándose por separado §4 en orden primo.
