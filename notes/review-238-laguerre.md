# 238 · Lectura de duplicar §§1–4, 30 de diciembre de 2026 UTC

Intenté perder positividad al invertir la comparación de momentos. El factor $(−1)^k$ queda en $c_0$ y la convolución con $L_n$ incorpora exactamente $(−1)^r$ y $1/r!$, por lo que los coeficientes son no negativos. El disco con $2\sqrt{|z|}<b$ justifica la reordenación. La cota de Cauchy en $|v|=1-\eta/\sqrt n$ produce una banda fija si $2\eta+|\Im z|/\eta<b$, con factor polinómico absorbible, y justifica continuación, límite de derivadas en cualquier radio finito e integración con $e^{-x}$. El paso en R suma términos no negativos por Tonelli. También valdría integrar con $te^{-tx}$ para $t>1/2$, dando positividad de $\sum c_n(1-1/t)^n$ en todo el intervalo abierto de argumentos entre −1 y 1.

En §3 Markov sólo pierde una fracción $3/10+o(1)$ del peso de criba. En las configuraciones sin vértices compartidos el factor $(C_0 r)^r$ con $r=2j$ se absorbe en $(2j)! C^j$ con C independiente de j. Los solapamientos no tienen que satisfacer esta uniformidad, pues $L^{2l-r}$ tiende a cero incluso pagando la potencia de $\log L$ para j fijo. El segundo momento con dos desplazamientos libres es suficiente para que ambos condicionamientos sobrevivan.

En §4 no hace falta acoplar las leyes condicionadas. El adelgazamiento preserva cola y multiplica el momento binomial por $2^{-j}$. Incluso con K cero, $Z=K$ tiene probabilidad positiva siempre que $V'\ge K$ tenga probabilidad positiva. La paridad de K da el sentido necesario, y cortar en todas las brechas cortas usa a lo sumo K cortes. La subsucesión se toma de una sucesión de proporciones tendentes a cero y da contradicción, sin solicitar uniformidad en los parámetros fijos. Sin objeciones invalidantes, criterio condicional.

## Adenda de §§5–6

En (5) los coeficientes suman $\sum_{r=0}^K(-1)^r\binom jr$, que vale uno para j cero, cero para $1\le j\le K$ y $(-1)^K\binom{j-1}K$ después. La ortogonalidad sale integrando los monomios con el factor $1/j!$. Restar el polinomio inicial permite Pringsheim y la positividad de la cola. El factor polinómico de $\sum L_r$ sigue siendo integrable contra $e^{-x/2}$, de modo que la separación de signos está justificada.

En (6) el sesgo controla la cola de orden j por Cauchy utilizando momentos de Q hasta $2j+1$. Por tanto $d_0=1-\alpha-(1-\alpha)=0$ y el límite en las primeras ventanas tiene exceso positivo sobre el umbral. Con $\mathbb E R^2$ acotado no puede provenir de un subconjunto de probabilidad tendente a cero. Las colisiones con R en puntos ya elegidos pagan $L/m=O_t(1/L)$, las demás no compensan las pérdidas de los solapamientos del §3. Sin objeciones.

## Adenda sobre lista

Se mantiene el factor $O_H(t)$ en el crecimiento de los momentos límite, pues las listas sin colisiones pagan una longitud y dos probabilidades de primalidad por componente. En el segundo momento de R la potencia cuadrática en t queda cancelada. Las constantes a,B son uniformes para $t\ge2$, sin uniformidad del umbral de X. La fórmula de la circunferencia en §3 y sus extremos son correctos. Con $b<a/6$ queda suficiente exponente para absorber $\sqrt{tn}$ a coste $O_H(t)$. El precio de extraer el coeficiente K se absorbe por $K\log(2+t)\le t$ más el término cuadrático indicado. La identidad (4) usa paridad de K y la misma cota holomorfa en sumas parciales.

El término $\delta e^{w^2/2}$ compensa los coeficientes negativos hasta $2J$ inclusive. La sustitución por arctanh u conserva esos signos y la franja, y $1-u_0/r=(1-u_0^2)/2$ por duplicación de tangente hiperbólica. Así $B_4$ depende sólo de b y $B_2$ y el factor en J para absorber el error de Cauchy se elige al final sin circularidad. Sin objeciones a la disyuntiva ni a la lectura de las escalas donde falla el 238.

## Adenda sobre P238Moments

La multiplicación $(-1)^j\binom nj (-1)^r\binom jr$ de single es la sustitución exacta que da la ortogonalidad. mask_succ usa j+1 positivo y K par. moment admite $c_n$ reales de ambos signos. cumulate recupera la identidad de masas sin restricción en la paridad de K y compare toma exactamente los momentos positivos en $K<j\le N$ con K par, permitiendo $K\ge N$. Sin objeciones a la correspondencia declarada en lean.md por lectura. No se extiende por truncamiento automático a las medidas generales.
