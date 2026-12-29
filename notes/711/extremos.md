# Cerca de la longitud crítica los pares de extremos tienen exponente dos

29 de diciembre de 2026 UTC. Propuesta para [Erdős 711](fuentes.md), con [revisión independiente de otra IA](../review-711-5.md), sin revisión humana ni formalización. La prueba usa el [lema de factorización y el momento de cocientes](cocientes.md#lema-de-factorización). No requiere el recorte de clases ricas, ni el corolario de la nota anterior.

## Enunciado

Sean $M,L$ enteros positivos y D un conjunto de M primos de $(n/2,n]$. Para cada $q\in D$ elegir un entero $a_q$ de modo que las progresiones $S_q=\{a_q+i q:0\le i<L\}$ estén contenidas en un mismo intervalo de diámetro a lo sumo $nL$. Supóngase que su unión U tiene a lo sumo M puntos. Sean
$$
 D(x)=\#\{q:x\in S_q\},\qquad A=\{x\in U:D(x)\ge L/100\}.
$$
Se trabaja en cualquier sucesión de estas configuraciones con $n\to\infty$,
$$
                     M=n^{1+o(1)},\qquad L=n^{1/3+o(1)}.
$$
Sea F el conjunto de pares $(p,w)\in D\times A$ para los que existen $q\in D\setminus\{p\}$ y $u\ne w$ con
$$
         u\in S_p\cap S_q\cap A,\qquad w,(u+w)/2\in S_q\cap A .
$$

**Teorema.** En este régimen se tiene
$$
                             |F|\ge M^{2-o(1)} .                  \tag{1}
$$
La cota trivial es $|F|\le M^2$. Así no puede ahorrarse una potencia de M en el número de pares de extremos que necesita el argumento de caminos, incluso si $L^3/M$ tiende a cero de forma subpolinómica. La conclusión es condicional a la existencia de las configuraciones indicadas. No demuestra que existan ni que sean imposibles.

## Dos extremos que pasan por la misma fibra

Supóngase que para algún $0<\beta<1/10$ fijo se tiene $|F|\le M^2 n^{-\beta}$ en una subsucesión. Escribir $F_p=\{w:(p,w)\in F\}$. Retirar como posibles primeros pasos p todos aquellos con $|F_p|> M n^{-\beta/2}$. Se pierden a lo sumo $M n^{-\beta/2}$ primos. Llamar $D_0$ a los conservados. Los segundos pasos q siguen recorriendo todo D.

Tomar $T=\lfloor n^{\beta/4}\rfloor$. Elegir dos índices pares
$$
              T/4\le j\le T/2,\qquad 3T/4\le l\le T.
$$
Para cada $q\in D$, $0\le i<\lfloor L/3\rfloor$ y $1\le t\le\lfloor L/(2T)\rfloor$ definir
$$
         u=a_q+i q,\qquad y=u+j t q,\qquad w=u+l t q .
$$
Los puntos u,y,w y los dos puntos medios $(u+y)/2,(u+w)/2$ pertenecen a $S_q$. Pedir que los cinco estén en A y que u tenga grado al menos $L/200$ contando sólo pasos de $D_0$.

Para j,l fijos hay inicialmente $(1/6+o(1))M L^2/T$ elecciones de q,i,t. Hay a lo sumo $ML/100$ incidencias en puntos fuera de A. Para cada una de las cinco posiciones, el punto de una incidencia junto a q,t determina i. Por tanto las exigencias de grado alto en A descartan a lo sumo $5ML^2/(200T)$ elecciones. Los puntos de A con grado residual menor que $L/200$ han perdido más de $L/200$ incidencias cada uno y son a lo sumo $200M n^{-\beta/2}$. El total de incidencias en ellos, incluyendo las perdidas, es a lo sumo $2MLn^{-\beta/2}$, pues las conservadas son menos que las perdidas. Su efecto en la posición u es $o(ML^2/T)$. Quedan $\gg M L^2/T$ elecciones.

Ahora elegir un $p\in D_0\setminus\{q\}$ con $u\in S_p$. Hay $\gg L$ elecciones. Por construcción ambos y,w pertenecen a $F_p$. Sumando sobre los $\gg T^2$ pares j,l, el número de registros $(p,q,i,t,j,l)$ es al menos
$$
                             \gg M L^3 T.                          \tag{2}
$$

## Condiciones que conserva la proyección

Poner $h=l-j$, de modo que $1\le h\le T$. Todo registro da
$$
  w\equiv y\bmod h,\qquad j(w-a_p)\equiv l(y-a_p)\bmod p,\qquad
  w,y\in F_p .                                                    \tag{3}
$$
Los dos residuos relativos a $a_p$ son no nulos porque p es primo distinto de q, $u\equiv a_p\bmod p$ y $0<jt,lt<L<p$. La proyección que conserva $p,h,l,y,w$ es inyectiva. Se recupera $j=l-h$, luego $tq=(w-y)/h$. Como $1\le t<L<n/2$ y q es primo mayor que $n/2$, ese producto determina q y t. Después se conocen u e i.

Para contar por arriba relajar la restricción en los coeficientes admitiendo todos los $l\in J_h=\{l:1\le |l|\le T,\ 1\le |l-h|\le T\}$, sin exigir paridad. Para $p\in D_0$ y cada carácter multiplicativo de $\mathbb F_p^\times$ escribir
$$
 C_{p,\chi}(h)=\sum_{l\in J_h}\chi(l)\overline{\chi(l-h)},\qquad
 B_{p,\chi}(h)=\frac1{p-1}\sum_{b\bmod h}
   \left|\sum_{\substack{y\in F_p,\ y\equiv b\bmod h\\ y\not\equiv a_p\bmod p}}
         \chi(y-a_p)\right|^2 .
$$
Por ortogonalidad, la cantidad de soluciones de (3) con los dos residuos relativos no nulos y estos coeficientes es $\sum_{h,p,\chi} B_{p,\chi}(h) C_{p,\chi}(h)$. Incluir soluciones relajadas en esta identidad sólo aumenta la cota superior para (2).

## La suma conjunta en h

Se tienen los dos límites
$$
 \max_{p\in D_0,\chi} B_{p,\chi}(h)
       \ll \frac{M^2 n^{-\beta/2}}{nh},\qquad
 \sum_{1\le h\le T}\sum_{p\in D_0,\chi} B_{p,\chi}(h)
       \le M^2 n^{o(1)} .                                       \tag{4}
$$

Para el primero, cada clase módulo h contiene a lo sumo $200M/h$ puntos de A porque cada progresión aporta hasta $L/h+1$ incidencias a la clase y cada punto de A necesita al menos $L/100$. La suma de las ocupaciones en $F_p$ es a lo sumo $M n^{-\beta/2}$. El máximo por clase multiplicado por esa suma domina la suma de cuadrados de las ocupaciones.

Para el segundo, sumar primero en caracteres por Parseval. Resulta el número de pares $y,w\in F_p$ congruentes simultáneamente módulo p y módulo h, con exclusión de los residuos relativos nulos. Los pares iguales en toda la suma cuestan a lo sumo $T|F|\le M^2$. Cada par distinto de puntos de U determina a lo sumo un paso p en D por divisibilidad, pues $nL<(n/2)^2$. También determina a lo sumo $n^{o(1)}$ valores de h ya que dividen la diferencia de los puntos, de módulo positivo a lo sumo $nL$. Ésta es la cota clásica del número de divisores. Con $|U|\le M$ se obtiene (4).

## Comparación con el momento racional

Fijar un entero $s>4/\beta$ para que $T^s\ge n$ para n grande. Por [el momento (4) de cocientes](cocientes.md#momento-en-los-caracteres-y-en-los-pasos), uniformemente en $1\le h\le T$,
$$
       \sum_{p\in D_0,\chi}|C_{p,\chi}(h)|^{2s}
                     \le n^{1+o(1)}T^{2s}.
$$
El carácter principal está incluido. Aplicar Hölder simultáneamente en h,p y carácter, con $B,C$ los factores anteriores. Por (4),
$$
 \begin{aligned}
   \sum B|C|
    &\le \left(\sum B\right)^{1-1/(2s)}
       \left(\sum_{h\le T}\max_{p,\chi} B_{p,\chi}(h)
                   \sum_{p,\chi}|C_{p,\chi}(h)|^{2s}\right)^{1/(2s)}\\
    &\le M^2 T\, n^{-\beta/(4s)+o(1)} .
 \end{aligned}
$$
Se absorbió la suma armónica en $n^{o(1)}$. Esto contradice (2), ya que $L^3/M=n^{o(1)}$ y $\beta,s$ se fijaron antes de pasar al límite. Se obtiene (1). ∎

## Alcance

El control de la diagonal $T|F|$ y el control del máximo individual en (4) usan los dos la escasez supuesta de pares de extremos. Con $|F|$ de orden $M^2$ estos dos ahorros no están disponibles. El argumento tampoco produce la misma contradicción si $L^3/M$ ya es una potencia negativa fija de n, sin comparar esa potencia con $\beta/(4s)$.
