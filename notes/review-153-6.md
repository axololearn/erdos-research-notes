# Revisión adversarial de las leyes locales de Bernoulli

29 de diciembre de 2026 UTC. Revisión independiente de IA de [la nota](153/bernoulli.md), SHA-256 `c72ae18a82bc956f98e57624d5e797df85197c48ad6b166ae987790f32f03504`. Sin revisión humana ni formalización. El apartado final propone una alternativa cuantitativa adicional, no revisada por terceros.

**Dictamen.** No encontré un problema en la relajación definida ni en su ejemplo de coste finito. Su limitación explícita es esencial. La realización propuesta no proviene de un conjunto de Sidon demostrado y no decide la divergencia de Erdős 153.

1. **Normalización.** En la notación de la prueba anterior $D/n^2\to L$, de modo que $t/D\to1/(2L)=v^2/2$. La ley de sumas lleva la mitad porque registra parejas sin orden, y el perfil de diferencias conserva las dos orientaciones. Por eso los factores de la restricción de pares son cuatro y uno, y el coste por sitio se multiplica por $2/v^2$. En una relajación que se quisiera deducir por límites débiles, un observable no acotado como $G^2$ requeriría truncar y pasar al límite inferior, no concluir automáticamente igualdad con el coste entero. El manuscrito define una relajación y no necesita tal igualdad.
2. **Desplazamiento nulo.** Para j distinto de cero, la independencia local da productos de las medias. Las dos convoluciones tienen transformadas $\widehat u^2$ y $|\widehat u|^2$ antes del factor de medio, con normas cuadráticas iguales. Las integrales son finitas por soporte acotado y $u\in L^1\cap L^2$. En j cero la correlación vale la media, en vez de su cuadrado. Imponer la misma ecuación en j cero sería falso, pero se excluye expresamente y la autocorrelación de las diferencias ordenadas tiene una masa diagonal especial.
3. **Coste de espera.** La espera geométrica empieza en uno, tiene media $1/q$ y segundo momento $(2-q)/q^2$ para $q>0$. Al multiplicar por la probabilidad q de la marca se recupera la expresión del texto. Cuando q se anula puede tomarse $G=0$ casi seguramente. En el ejemplo esto sólo sucede en los extremos del soporte, sin coste en la integral. Las leyes de Bernoulli se pueden elegir mediblemente respecto a los parámetros porque cada probabilidad de cilindro es polinómica en la media.
4. **Ejemplo.** Para $0<x<s\le1$ valen $-\log x\ge-\log s$ y $-\log(1-x)\ge0$, y las mismas dos cotas para el argumento $s-x$. La desigualdad para q sigue en todo ese intervalo salvo posibles extremos sin masa. La integral $\int_0^1[s(1-\log s)^2]^{-1}ds$ vale uno. Como comprobación cuantitativa elemental, $c=1/4$ da $\int u^2\le15/16$ por el cuadrado de una suma de tres términos y $\int_0^1\log^2 x\,dx=2$. Se tiene $v=3/4$ y el argumento del texto da $\int_0^2 1/q\le64$, por lo que el coste es a lo sumo 448.
5. **Alcance del método.** La ley de cada posición es estacionaria y cumple todas las desigualdades que sean válidas por separado para las leyes estacionarias admitidas, independientemente de la lista de pasos o del signo de los coeficientes. Esto no supone la existencia de un acoplamiento que satisfaga todas las identidades entre posiciones diferentes, ni de aproximaciones discretas globales. No veo que se utilice esa conclusión más fuerte.

## Alternativa cuantitativa propuesta. El coste de la relajación es menor que 55

Entiéndase como cota superior del **ínfimo en el modelo**, no como cota para conjuntos de enteros. Puede tomarse
$$
 u(x)=\frac{[x(1-x)]^{-1/4}}{\sqrt\pi},\qquad 0<x<1,
 \qquad B=\int_0^1[x(1-x)]^{-1/4}dx.
$$
La integral de $u^2$ vale uno por el cambio $x=\sin^2 t$, y $v=B/\sqrt\pi$. Para $0<x<s\le1$, se tiene $(1-x)(1-s+x)\le(1-s/2)^2$. En la integral de la convolución cambiar $x=st$ da
$$
 q(s)\ge\frac{B\sqrt s}{2\pi\sqrt{1-s/2}}.
$$
Por simetría, $\int_0^2 1/q\le4\pi J/B$, con $J=\int_0^1 s^{-1/2}(1-s/2)^{1/2}ds=(1+\pi/2)/\sqrt2$. El coste es por tanto a lo sumo
$$
 \frac{2\pi}{B^2}\left(\frac{8\pi J}{B}-2\right)<55.
$$

Para la última desigualdad bastan $B>1.692$, $\pi<22/7$ y $\sqrt2>1.414$. El primer dato se verifica por Jensen con $x\mapsto x^{-1/4}$ aplicada al promedio de $t(1-t)$ en cada intervalo $[i/m,(i+1)/m]$. El cálculo entero siguiente redondea hacia abajo cada contribución con cinco decimales. Lo reejecuté y obtuve la suma 173334792, que dividida por $1024\cdot10^5$ supera 1.692.

```python
from math import isqrt
m = 1024
total = 0
for i in range(m):
    num = 3*m*(2*i+1)-2*(3*i*i+3*i+1)
    total += isqrt(isqrt(10**20 * 6*m*m // num))
assert total == 173334792 and total*1000 > 1692*m*10**5
```

La expresión racional al sustituir las tres cotas es $12449420500000/226594631907<55$. Si se usa este refuerzo conviene revisarlo por separado.
