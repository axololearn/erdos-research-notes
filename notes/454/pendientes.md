# Concentración modular de los interceptos si falla el 454

30 de diciembre de 2026 UTC. [Fuentes](frontera.md). Sea $P=P(y)=\prod_{p\le y}p$ y para $\lambda>0$ poner
$$
                 B(\lambda)=\min_{j\ge1}(p_j-\lambda j).
$$
El mínimo se alcanza porque $p_j/j\to\infty$. Hay una condición suficiente de dispersión de los valores de B restringidos a las pendientes $P,2P,\ldots$ que daría el 454. Se usa la relación siguiente para **todos** los enteros $\lambda\ge P$ múltiplos de P. No se supone aleatoriedad de B.

## 1. Escalones de coste

Fijar $0<\epsilon<1$ y $C=(\log y)^{1-\epsilon}$. Poner $z_i=C(2^i-1)$ para $i\ge0$ y $t=\lfloor\epsilon\log\log y/\log 2\rfloor$. Para los índices con $e_j=p_j-\lambda j-B(\lambda)\le z_t$ se tiene $j>y$ para y grande. En efecto, $B(\lambda)\le p_{2\lceil y\rceil}-2\lceil y\rceil\lambda$, y $p_{2\lceil y\rceil}=O(y\log y)$ mientras que $\lambda\ge P$ crece exponencialmente y $z_t\le \log y$.

Si en todos esos índices vale $H(j)\le C$ para los primos, cada franja $(z_{i-1},z_i]$, $1\le i\le t$, contiene al menos un coste. Basta tomar el mayor j con $e_j\le z_{i-1}$. Hay un salto simétrico s con $e_{j+s}+e_{j-s}\le2e_j+C$. El primer sumando excede $z_{i-1}$ y por no negatividad no excede $z_i$. Esto permite saltarse huecos de enteros pero no franjas enteras de esa escala.

## 2. Medida de las clases permitidas

Sea S el conjunto de unidades b módulo P para las cuales hay enteros $e_i\in(z_{i-1},z_i]$ tales que $b+e_i$ son unidades para todos los i. Por §1, si todos esos índices tienen $H(j)\le C$, entonces $B(\lambda)$ pertenece a S módulo P. Esto incluye la condición de unidad en el mínimo porque todos los primos de ese tramo superan y y $P\mid\lambda$.

Afirmo que
$$
 \frac{|S|}{\varphi(P)}\le\exp\left[
  -\left(\frac{\epsilon^2}{2\log 2}+o(1)\right)(\log\log y)^2
 \right].
$$
En efecto hay a lo sumo $C^t\,2^{t(t+1)/2}$ listas, usando el extremo superior de cada franja. Para cada primo $p>\log y$ hasta y los t costes son distintos, no nulos módulo p. Por independencia de las coordenadas de una unidad uniforme y por Mertens, para cada lista la probabilidad es a lo sumo
$$
   \prod_{\log y<p\le y}(1-t/(p-1))
     \le \exp\{-t(\log\log y-\log\log\log y+O(1))\}.
$$
Al sumar por listas queda el exponente indicado. Las listas no necesitan ser distintas entre pendientes.

Por tanto, para una respuesta afirmativa bastaría exhibir para algún $\epsilon$ y para y arbitrariamente grandes una fracción de clases reducidas de tamaño relativo $\exp(-o((\log\log y)^2))$ entre los valores de $B(mP)$, $m\ge1$. Incluso una sola clase fuera de S basta en cada una de esas escalas. No he probado esa dispersión. Se refiere a primos seleccionados por minimización, así que no se desprende directamente de la equidistribución de todos los primos en progresiones.

## 3. Por qué la condición no es una contradicción local

Para y grande, S contiene al menos una clase, la que es impar y vale dos módulo todos los primos impares hasta y. Se puede usar una potencia de dos por franja. En el intervalo $(z_{i-1}+2,z_i+2]$ cabe una potencia de dos porque su extremo derecho alcanza al menos el doble del izquierdo para $C\ge2$. Tomar esa potencia menos dos. Para y bastante grande es un número par positivo. Así todos los residuos requeridos son potencias de dos módulo los primos impares.

Más aún, la versión modificada de [edición](edicion.md) debe concentrar también sus interceptos en S. Para comprobar esto, los índices con $e_j\le z_t$ satisfacen ahora $j>\exp(\lambda/2)$ para y grande, comparando en la definición de B con $\lfloor\exp(3\lambda/4)\rfloor$ y usando $a_j\sim j\log j$. Por tanto $(\log j)^{1/3}>y$, suficiente para la misma prueba de unidades. Todos los mínimos simétricos de esos índices son a lo sumo dos. Para probar dispersión en los verdaderos primos haría falta superar el obstáculo de esa modificación.
