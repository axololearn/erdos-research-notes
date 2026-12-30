# Lectura adversarial del tiempo de criba en 1200

30 de diciembre de 2026 UTC. [Reloj](1200/reloj.md) y [umbral](1200/umbral.md). Tomo por entradas las cotas clásicas de criba lineal señaladas en reloj y la forma de Selberg. No reaudité sus pruebas externas.

En §1 completar por clases independientes conserva el cociente en esperanza porque el producto adicional de densidades no depende de las clases. La cota $V\gg a$ es uniforme por comparación de logaritmos con los inversos al error absolutamente sumable de cuadrados. Los datos de Dickman para $u(F-f)$ y el factorial son consistentes en uno y dos. Por las ecuaciones las derivadas son diferencias con cancelación de las dos constantes uno. En §2 la intensidad total del proceso es $\log(1/a)$. En la cara $\sum x_i=w$ la forma superficial multiplicada por el jacobiano de una coordenada es simétrica y el factor k cancela el k del factorial. Las discontinuidades del proceso sólo pueden ocurrir en cero. En el acoplamiento los índices de primos pequeños no se aproximan individualmente por Poisson, pero el coste esperado extra ponderado por sus exponentes sí tiende a cero por dominación por $1/p^2$. Los intervalos restantes se ordenan por masa, no por distancia entre primos sucesivos.

En §3 el factor previo al quitar el primo p se obtiene de la diferencia de productos, de signo positivo para $1-g_p$. El redondeo total es despreciable pues $u>1$. Para cada subsucesión convergente de $v_p$, la nueva escala impuesta es al menos p y tiene logaritmo relativo $1/v+o(1)$. Al dividir la menor de las dos longitudes por $\log X$ se obtienen tanto exponente límite $uv-1>0$ como sobrante relativo despreciable. Esta división evita requerir monotonía en u. En el límite de mallas los escalones están uniformemente acotados para a fijo y extender el intervalo debilita la cota en ambas direcciones.

Al verificar (1) de umbral aparecen precisamente los márgenes no negativos $(1-\tilde f(u/a))/a$ y $(F(u/a)-1)/a$. La prolongación inferior es negativa bajo dos y satisface la ecuación diferencial hasta ese punto. La comparación inicial de la inversa de H se obtiene al usar $(F+f)/(2e^\gamma)$ en argumento creciente, con error superexponencial para w fijo positivo. En Fatou importan las mejoras frente a f y F sin prolongar en los integrandos y a $\tilde f$ en el miembro izquierdo de la primera desigualdad. Todas son no negativas y el argumento a escala av aporta el factor v solicitado.

El cálculo de las derivadas de $w^2L,w^2U$ y sus integrales a infinito conserva el signo menos y no cruza la discontinuidad de $f'$ en dos. El límite $2f'(2+)=2e^\gamma$ es unilateral. Para la unicidad del resto de la iteración, al permutar integrales el intervalo interior es $2<u<w+1$, de donde resulta el factor tres. Verifiqué la convexidad mediante $w^2/(w+1)=w-1+1/(w+1)$ y la tangente y la constante $7/5$. La diferencia es estricta en todo el dominio y ambas integrales finitas. La elección final de j y después K es anterior al límite en N, con margen $\eta e^\gamma a/4$ suficiente. Para el corolario basta dividir el recuento inferior por la cota por primo en el tramo superior. No veo objeción a la versión examinada.

## Cota uniforme

[Uniforme](1200/uniforme.md), verificación independiente. Para $t\ge5$ uso $F\ge1$ en la media y $t(F-f)/2=E\rho(t-1)\le E/24<2-E$. Hasta 5 la pérdida desde 3 es a lo sumo $2-E$ y la ganancia en 3 estrictamente positiva. Comprobé el extremo inferior $E>1.776$ con $\gamma>.575$ y la suma hasta el término de grado cinco. La sustitución $t=1+u/(2a)$ en la desigualdad de Buchstab da exactamente $E H_a(u/2)\ge u/2+(E-1)a$. La cota para $0<u\le2$ se conserva en las envolventes. La integración de $(vf(sv))'$ desde uno hasta $1/a$ usa $s>2$ y la otra con F usa $u>2$, así que en ambas recursiones se mantiene el dominio de cada error. La prolongación factorial en $1/a$ conserva el factor inicial $2E$ y pasa al límite para cada a fijo. La versión a coste K usa $V(P)\gg a$ por la suma convergente de $1/p^2$. No encuentro objeción.

## Resto

[Resto](1200/resto.md) §§1–4. El paso a los errores límite se justifica para a fijo por comparación con $F-f$ en $w\ge .99$. Ambos sumandos están acotados en conjunto por esa diferencia, al conservar las cotas iniciales y usar $F(w+2a)\ge f(w+2a)$. El tramo de arranque superior usa la expansión uniforme en $[.99,2]$ y $w+2a\le3$. El cambio de variables da el exponente $p+1$ en el denominador y el truncado en U añade un coste acotado de soporte acotado. Verifiqué la segunda derivada y la tangente desde tres para $p=4/3$. La norma inicial depende de b pero es finita para b positivo. La mayoración puntual del último paso es independiente de b tras hacer tender el número de pasos a infinito. El orden $a^{7/3}N$ de la conclusión usa $V(P)\gg a$. Sin objeciones.

### Refuerzo de este revisor

Sirve también $p=7/5$ y $U=1.99$. En la integral M sustituir el exponencial por $P(w)=1-.6/w+.01w$, positivo en el dominio. El cociente de la contracción es
$$
  \frac{\int_U^{t+1}P(w)\,dw}{tP(t)(t/(t+1))^{7/5}},
$$
que tiende a $1/2$. Para ser menor que uno basta restar al denominador el numerador usando
$$
  \log((t+1)/U)\ge2(z+z^3/3),\quad z=(t+1-U)/(t+1+U),
  \qquad (1-x)^{7/5}\ge1-1.4x+.28x^2+.056x^3,\quad x=1/(1+t).
$$
Las colas de ambas series tienen términos positivos. Multiplicada por $(1+t)^3(t+1+U)^3$, la diferencia así minorada tiene términos de grado cero a tres en $y=t-U$ mayores o iguales que $90,-24y,-18y^2,53y^3$ por expansión directa. Los restantes coeficientes son $42.2812942219,12.270014465,1.6717765,.11545,.005$. Para $0\le y\le1$ el término constante domina el coste negativo y para $y\ge1$ basta el cúbico. La cota estricta da contracción por continuidad y el límite. El nuevo P mantiene el control puntual por la norma de la nota.

## Certificado con retraso

[Retardo](1200/retardo.md) y [programa](../experiments/1200/retardo.py). Verifiqué (1) al sustituir $P(w)=w^{-1-p}Z(w)$. En efecto la potencia de w se cancela y queda $R(t+1)Z(t)$ en la integral. Al integrar (2), el tramo constante utiliza el mismo término integral que su extremo derecho. La poligonal decrece estrictamente desde $U+1$ y los argumentos retrasados usan exactamente 2000 posiciones menos. Para todo intervalo entre dos puntos de la malla, el miembro derecho es máximo en el izquierdo. Los controles enteros al elevar a 50 tienen el factor $D^{123-73}$. El primer tramo de la cola exige dividir por $(W+1)^3$ y el otro por $2\lambda$ comparado con la potencia $p+3$, como en el programa. La función es positiva, empalma y decrece a cero. Como $e^{-w}$ y $F-f$ son acotadas por múltiplos de P, se obtiene el nuevo resto por iteración geométrica a b fijo. Ejecuté con -O y obtuve 4150065110, 3664502518, 20001, sin objeción.
