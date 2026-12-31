# El coste de conservar coordenadas elegidas después de ver el punto

31 de diciembre UTC. [Contexto](frontera.md). En el intento de construir una oscilación para el problema 25 aparece la siguiente cuestión. Tras observar en un entero todos sus restos en una colección de primos, se retiene sólo parte de ellos al elegir un módulo. ¿Hasta qué punto se puede hacer que el conjunto del que se extrajo el entero parezca ahora improbable al volver a sortear lo que no se retuvo? Se da una desigualdad finita para un espacio producto arbitrario. La aritmética de una sola clase por módulo queda fuera del teorema.

## 1. Enunciado

En un espacio producto finito de ley $\mu$ con todas las masas positivas, observar $X\sim\mu$ y elegir un conjunto S de coordenadas. Su ley condicional dado X es arbitraria. Sea $p_i=\Pr(i\in S)$. Para $f>0$ escribir $f_S(x_S)$ para la media de f dejando fijas las posiciones de S en los valores de x y sorteando **todas** las demás según la ley producto sin condicionar en la elección. En nats,
$$
 \mathbb E\log\frac{f(X)}{f_S(X_S)}
      \le \sum_i -(1-p_i)\log(1-p_i)
      \le \mathbb E |S|.                                      \tag{1}
$$
Interpretar $0\log 0=0$. Si $\nu$ es la ley al conservar esas posiciones y volver a sortear las otras,
$$
             D(\mu\Vert\nu)\le \sum_i -(1-p_i)\log(1-p_i).          \tag{2}
$$
En efecto $\nu$ tiene soporte total puesto que cada x puede volver a obtenerse desde sí mismo. Aplicar (1) a $f=d\mu/d\nu$ y Jensen a $\mathbb E\log f_S(X_S)$, pues $\mathbb E f_S(X_S)=\int f\,d\nu=1$. La segunda desigualdad de (1) se sigue de $\log u\le u-1$ con $u=1/(1-p_i)$ y continuidad.

## 2. Envolvente con ruido

Sea $E_i$ el promedio en una posición. Para un conjunto fijo B de coordenadas y $0\le t\le 1$ escribir
$$
   L_B(t,x)=\left(\prod_{i\notin B}(t I+(1-t)E_i)\right) f(x).
$$
Así $L_B(0,x)=f_B(x_B)$ y $L_B(1,x)=f(x)$. Para $t>0$ se tiene
$$
 \partial_t\log L_B(t,x)=
         \sum_{i\notin B}\frac1t\left(1-\frac{E_i L_B(t,x)}{L_B(t,x)}\right).      \tag{3}
$$
Sale de la idempotencia de $E_i$ y la conmutación.

Poner $F_t(a)=a(1-a)/(1-a+ta)$ para $t>0$, $0\le a\le1$. Por ahora suponer $p_i<1$ para todo i. Sean
$$
 c_i(t)=\int_t^1 F'_u(p_i)\,du,\qquad
 M(t,x)=\min_B\left(\log L_B(t,x)+\sum_{i\in B}c_i(t)\right),
$$
con prima para la derivada en a. Las integrales son regulares incluso en cero puesto que $p_i<1$. Como mínimo de una lista finita de funciones con derivadas acotadas, M es absolutamente continua en t. A cada tiempo elegir un minimizador $B(t,x)$, con desempate fijo. Para casi todo t, simultáneamente en todos los puntos, la derivada de M es la del término elegido.

## 3. La cuenta en una fibra

Fijar $0<t<1$, i y las coordenadas salvo i. Sobre la fibra, denotar por a la probabilidad de que el minimizador elija i. Para las opciones que no eligen i definir
$$
 H_B=\exp\left(\sum_{j\in B} c_j(t)\right)L_B,\quad
 G=\min_{B:\ i\notin B} H_B,\quad d=\min_{B:\ i\notin B} E_i H_B.
$$
El factor exponencial es constante en la fibra. Como aún se sortea i con probabilidad $1-t$ para esas opciones, $H_B\ge(1-t)E_i H_B$. Así
$$
                     G\ge(1-t)d,\qquad E_iG\le d.                \tag{4}
$$
En los puntos donde el minimizador no usa i, su $H_B$ coincide con G, y su promedio propio $E_i H_B$ es al menos d. Al calcular ese promedio se conserva B fijo. Escribir b para la media de G en los puntos sin i seleccionado si $a<1$. Por (4),
$$
                   (1-a)b\le (1-a+ta)d.
$$
Por tanto la contribución media de i en (3) satisface, por Jensen para el recíproco,
$$
  E_i\left[1_{\{i\notin B(t,x)\}}\frac1t
       \left(1-\frac{E_i L_B}{L_B}\right)\right]
      \le\frac{1-a}{t}\left(1-\frac d b\right)
      \le F_t(a).                                                \tag{5}
$$
Cuando $a=1$ el miembro izquierdo y $F_t(a)$ se anulan.

## 4. Integración y optimalidad

La segunda derivada $F_t''(a)=-2t/(1-a+ta)^3$ es negativa. Restando en (5) el precio $a F'_t(p_i)$ debido a la derivada de la penalización, obtenemos la cota
$$
          F_t(a)-a F'_t(p_i)\le F_t(p_i)-p_i F'_t(p_i).
$$
Integrar en las otras posiciones, sumar en i e integrar en t. Como $M(1,x)=\log f(x)$ y
$$
 M(0,X)\le\log f_S(X_S)+\sum_{i\in S}c_i(0),
$$
los términos lineales se cancelan en media y el precio restante es $\sum_i\int_0^1 F_t(p_i)\,dt$. La integral da $-(1-p_i)\log(1-p_i)$, incluido $p_i=0$. Si algún $p_i=1$, basta cambiar S por el vacío con probabilidad independiente positiva y pasar al límite con la continuidad de ambos lados. Se prueba (1).

La primera cota de (1) es óptima para cualquier lista de probabilidades. Elegir espacios binarios independientes con probabilidad $p_i$ de éxito y que S sean los éxitos. Para probabilidades cero o uno se usa una coordenada constante. Tomar $f(x)=\epsilon^{|S(x)|}$ con $\epsilon>0$. Las coordenadas con éxito se conservan y cada fallo aporta al logaritmo $-\log(1-p_i+\epsilon p_i)$. Hacer $\epsilon\downarrow0$. La constante uno en el último miembro de (1) también es óptima cuando los $p_i$ tienden a cero. La afirmación de optimalidad se refiere a (1).

## 5. Coste de los testigos de un sistema finito

Si $A$ es un suceso, se elige S en un subconjunto E de A y se exige $\mu(A\mid X_S)\le\theta$ allí, se puede tomar S vacío en el resto de A. La notación de este condicional tiene el mismo sentido que $f_S$ en §1. Suponer que en el complemento de A se dispone de una regla que exhibe un certificado de pertenencia al complemento, esto es, fija coordenadas tales que no se puede pertenecer a A. Usar esa regla allí para completar la definición de S. Con $f=1_A+\epsilon$ la contribución al lado izquierdo de (1) es no negativa en A y nula fuera de A. Para $0<\theta\le1$, al pasar al límite se obtiene
$$
        \mu(E)\log(1/\theta)
          \le \sum_i -(1-p_i)\log(1-p_i).                         \tag{6}
$$
En un conjunto vacío no hace falta regla. La estimación carga los certificados del complemento en el lado derecho.

En particular, en un sistema finito de congruencias tomar como coordenadas las potencias primas máximas en el período común y como A los restos no excluidos. Fuera de A vale como certificado el conjunto de primos de cualquier módulo que acierte. Dentro de A se puede retener sólo información parcial de una coordenada si se cambia el modelo a dígitos independientes, contando en ese caso los dígitos retenidos. No se asume que la ley de los restos de un intervalo corto sea la ley producto. El problema 25 exige transferir información a los enteros con $n\ge q$, y la desigualdad no realiza por sí sola ese paso.
