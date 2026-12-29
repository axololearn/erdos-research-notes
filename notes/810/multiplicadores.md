# Familias infinitas sin igualdad impar mediante multiplicadores

29 de diciembre de 2026 UTC. Continuación de [impares](impares.md) para la [pregunta de coloraciones perfectas](perfectas.md) relacionada con [Erdős 810](fuentes.md). Los [dictámenes 8](../review-810-8.md) y [9](../review-810-9.md) sugirieron explotar una norma ciclotómica. El argumento siguiente utiliza la acción simultánea de varios primos.

**Teorema.** Sean $d=2q-1$ y $q>36$ enteros. Si se alcanza $f(d)=2d+1=4q-1$, hay un entero impar $L\ge5$ a lo sumo $4q-1$ con la siguiente propiedad. Para cada primo p que divide q sea $L_p$ la parte de L coprima con p. Entre las unidades s módulo L que satisfacen
$$
        s\equiv p^{j_p}\pmod {L_p}\quad\text{para cada }p\mid q,
        \qquad j_p\ge0 ,
$$
sólo se encuentra la identidad. Los exponentes se eligen por separado.

Si $q=p^e$ es potencia de un solo primo, se requiere que $L\mid p-1$ y que L tenga al menos dos divisores primos distintos.

**Corolario.** Si p es primo y $p-1$ tiene a lo sumo un divisor primo impar distinto, entonces
$$
                       f(2p^e-1)\ge 4p^e
$$
para cada $e\ge1$ con $p^e>36$. Esto incluye la familia de grados $2^k-1$ para $k\ge7$. El [cálculo finito](impares.md) cubre también los casos menores con grado al menos cinco.

## 1. El entero algebraico asociado

Escribir $m=4q-1$ y tomar L como en [impares, §3](impares.md#3-un-test-por-reducción-módulo-un-primo). Usar ahora el cuerpo $F=\mathbb Q(\zeta)$ para una raíz primitiva de orden L. La misma prueba del determinante es válida en característica cero. En efecto los bloques de la forma son de determinante $-l^2$ para cada ciclo de longitud l múltiplo de L. Su número es impar. De ahí, con $a=1-\zeta-\zeta^{-1}$, se obtiene $y\in F$ con
$$
                         y^2=a^2-4q.
$$
En cada inmersión compleja se tiene $|a|\le3$ e y es imaginario puro. Por tanto $x=(a+y)/2$ tiene $x+\bar x=a$ y $x\bar x=q$. Es entero algebraico por la ecuación mónica $x^2-ax+q=0$.

a es una unidad. En efecto,
$$
                    -a=\frac{1+\zeta^3}{\zeta(1+\zeta)} .
$$
Para $j=1,3$ la norma de $1+\zeta^j$ vale uno, pues es el cociente de $1-\zeta^{2j}$ y $1-\zeta^j$, conjugados y no nulos por el orden impar mayor que tres.

Usaremos el hecho usual de que el anillo de enteros de F es $R=\mathbb Z[\zeta]$. Basta el [teorema para potencias de primo](https://virtualmath1.stanford.edu/~conrad/154Page/handouts/cycint.pdf) para deducirlo. En efecto, para cada primo r escribir $L=r^h u$ con $r\nmid u$, y separar raíces primitivas $\eta,\xi$ de los dos órdenes, ambas potencias de $\zeta$. Sobre $\mathbb Q(\eta)$ las potencias de $\xi$ de exponentes desde 0 hasta $\varphi(u)-1$ son una base por la fórmula del grado ciclotómico y la multiplicatividad de $\varphi$. El determinante de trazas de esa base es primo con r porque el polinomio ciclotómico de índice u divide $X^u-1$, separable módulo r. Las trazas relativas de un entero algebraico multiplicado por las potencias de $\xi$ están en $\mathbb Z[\eta]$ por el caso de potencia de primo, o en $\mathbb Z$ si $h=0$. Invertir la matriz de trazas expresa el entero en R con un denominador primo con r. Como esto vale para cada r, los coeficientes en la base de potencias de $\zeta$ son enteros.

## 2. Acción de un multiplicador

Sea s cualquier unidad con las congruencias del teorema, y sea $\sigma$ el automorfismo $\zeta\mapsto\zeta^s$. Afirmamos que $x\mid\sigma(x)$ en R.

En $R/(x)$ se anula q. Por el teorema chino del resto basta probar que $\sigma(x)$ se anula en cada cociente $R/(x,p^b)$, para $p^b$ potencia exacta de p en q. Módulo p, la diferencia $\zeta^s-\zeta^{p^{j_p}}$ es nilpotente. En efecto, al elevar ambos términos a la potencia $L/L_p$ se igualan por hipótesis y esa potencia es de p. Escribiendo x como polinomio entero en $\zeta$ y usando Frobenius, $\sigma(x)-x^{p^{j_p}}$ también es nilpotente módulo p. Lo es por tanto módulo $p^b$, pues una potencia múltiplo de p elevada a b es múltiplo de $p^b$. En $R/(x,p^b)$ se concluye que $\sigma(x)$ es nilpotente. Pero
$$
             \sigma(x)\sigma(\bar x)=0,\qquad
             \sigma(\bar x)=\sigma(a)-\sigma(x)
$$
en este cociente, y el segundo factor es una unidad al ser una unidad menos un nilpotente. Esto demuestra la divisibilidad.

Así $w=\sigma(x)/x$ es un entero algebraico y en todas las inmersiones tiene módulo uno. Usando la conmutatividad de los automorfismos ciclotómicos y la conjugación,
$$
                \sigma(a)-\bar w a=(w-\bar w)x .
$$
Cada conjugado de $w-\bar w$ tiene entonces módulo a lo sumo $6/\sqrt q<1$. Su norma es un entero de valor absoluto menor que uno y, por tanto, nulo. Luego $w=\bar w=\pm1$. No puede ocurrir $\sigma(a)=-a$, pues en alguna inmersión a es mayor que uno al tomar para $\zeta$ el argumento $\pi(1-1/L)$, mientras que todos los conjugados de a son al menos $-1$. Esta potencia es primitiva por ser L impar. Concluimos $w=1$ y $\sigma(a)=a$.

Las dos únicas raíces de $Z^2-(1-a)Z+1$ son $\zeta,\zeta^{-1}$. Queda $s=\pm1$ módulo L. La conjugación no fija x ya que y no es cero. Necesariamente $s=1$, como se afirmaba.

## 3. Una potencia de primo

Si $q=p^e$ y $p\mid L$, la congruencia para $j_p=0$ permite tomar s igual a uno en la parte $L_p$ y a menos uno en la parte potencia de p. Este último módulo es impar y mayor que uno, en contradicción con la sección anterior. Así $p\nmid L$, y tomando $s=p$ obtenemos $p\equiv1\bmod L$.

Falta excluir $L=\ell^h$ para un primo impar $\ell$. Escribir $\pi=\zeta-1$. En $R/(\pi)$ queda el cuerpo $\mathbb F_\ell$, pues $\Phi_{\ell^h}(1)=\ell$. La conjugación actúa trivialmente en este cociente e y es imaginario puro, luego $y=0\bmod\pi$. En la relación $y^2=a^2-4q$ resulta $\ell\mid m$. Como $p\equiv1\bmod L$, se tiene $m=4p^e-1\equiv3\bmod\ell$. Se sigue que $\ell=3$ y $h\ge2$.

Cada factor $1-\zeta^i$ para i coprimo con L es divisible por $\pi$, y el producto de todos ellos, con $1\le i<L$, es tres. Por tanto $\pi^6\mid3$ porque $\varphi(3^h)\ge6$. Usar
$$
  \lambda=\zeta+\zeta^{-1},\qquad
  \lambda-2=\pi^2/\zeta,\qquad
  y^2=-m+2(\lambda-2)+(\lambda-2)^2 .
$$
Al dividir por $\pi^2$ y reducir módulo $\pi$, se obtiene $(y/\pi)^2=2$ en $\mathbb F_3$. Es imposible. Así L tiene al menos dos factores primos distintos, lo que termina la prueba.
