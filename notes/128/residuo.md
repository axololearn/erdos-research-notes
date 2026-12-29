# Cuando el resto casi alcanza Mantel

29 de diciembre de 2026 UTC. Refuerzo de [arista](arista.md) al denominador **94.2** en todos los grafos sin triángulos ni pentágonos. Usar la misma inducción, ahora con $k=23.55$. [Control de antecedentes](frontera.md). Se conservan las interpretaciones de peso y redondeo.

## 1. Cambios

En §1 la cuadrática usada al demostrar $d>1/5$ pasa a $7-35.55p+47.1p^2$, positiva por discriminante. Se vuelve a verificar el certificado en el intervalo de k desde 23.55 hasta 23.56. En la segunda rama sustituir los márgenes de p por $.26<p<.32$ y la cota de $kps-4q$ por .029. Se mantienen $1/2<d<1$ y $.19p<2(q+d)/k<.81p$ por las mismas comparaciones. En particular $a>0$ y $m<a<q$.

Usar (9) de arista **salvo** la última desigualdad, la de $a(1/2-L)$. El programa de §4 justifica las cinco anteriores. Entonces todo es igual hasta el punto en que debemos demostrar que la segunda vecindad de un vértice bueno de grado h en H tiene masa al menos L. Supongamos al contrario que esa segunda vecindad X tiene masa $b<L$. El argumento de arista ya permite suponer $b>p$. Escribimos I para la primera vecindad, R para lo restante y $r=1-h-b$ para su masa. Se conservan las unidades y letras de aquella nota, en particular $B=(q+d)^2/k$.

## 2. Aristas en el resto

Sea E el coste de R y $\alpha$ su masa máxima independiente. La suma de grados de X es $e-E<ub$ por (7) de arista. Así
$$
             r^2/4\ge E>e-ub.
$$
Para $\alpha\ge r/2$ además $E\le\alpha(r-\alpha)$. En efecto, tomar un independiente máximo de masa $\alpha$ y llamar Y a los demás puntos de R. Si $Y$ tiene masa cero es inmediato. En otro caso, para cada arista interior a Y los extremos pierden entre ambos al menos $\alpha$ de masa posible de vecinos del independiente por no tener vecino común. Al sumar sobre esas aristas, cada pareja perdida se cobra a lo sumo $r-\alpha$ veces en unidades de masa. Por tanto las pérdidas cubren el coste interior de Y. En ambos casos de $\alpha$ tenemos
$$
                 \alpha\le r/2+\sqrt{r^2/4-e+ub}.
$$

La estimación se aplica a cada caja del cálculo de intervalos. Para evitar confundir constantes con variables, en esta nota $p_-,p_+$ son los extremos del intervalo de p, $a_-,a_+$ los límites inferior y superior de a, $U$ una cota superior de $\eta$, $m_-$ una inferior de m y $L_+$ una superior de L. Para $p_-\le z\le L_+$ poner
$$
 F(z)=Uz+(1-m_--z)_+^2/4-a_-(1/2-z),\quad
 \gamma=a_--(1-m_--p_-)/2,\quad G=F(L_+).
$$
La derivada de F es al menos $\gamma>0$. Así $0<F(b)\le G-\gamma(L_+-b)$ y se descartan las cajas con $G<0$.

En las demás el programa comprueba $R_0=1-m_--L_+>0$ y $\gamma>H_0$, donde $H_0$ redondea $\sqrt G$ hacia arriba. Las funciones $(1-z)/2+\sqrt{F(z)}$ y $(1-m_--z)/2+\sqrt{F(z)}$ son por tanto crecientes de b a $L_+$. De aquí
$$
 \alpha\le \alpha_0=R_0/2+H_0,\quad h/2+\alpha\le(1-L_+)/2+H_0,\quad
 r-\alpha\ge V=R_0/2-H_0>0.
$$
Para la última usar que $t/2-\sqrt{t^2/4-c}$ decrece en t e incrementa en c cuando $0<c\le t^2/4$. Tomar $c=a_-(1/2-b)-Ub>0$ por $V>0$, aumentar r hasta $1-m_--b$ y después b hasta $L_+$. El término dentro de la raíz al final es G y aumenta durante esos dos pasos.

## 3. Aristas que obligan a un grado pequeño

Marcar en X los puntos con grado hacia I a lo sumo $h/2$. Cada uno tiene grado total en H a lo sumo $h/2+\alpha$, puesto que sus vecinos en R son independientes. Escribir
$$
 g=a_--(1-L_+)/2-H_0>0,\qquad \ell=G/g .
$$
Los marcados tienen grado a lo sumo $u-g$. Cada porción de X de masa p tiene suma de grados menor que $pu$ por (7) de arista, quitándola de H. La masa de marcados es a lo sumo $\ell$. De otro modo se puede apartar una porción marcada de masa $\ell$ y promediar sobre los restantes, pues
$$
                  b>L_+-G/\gamma>p_++\ell.
$$
Esto daría una suma de grados de X menor que $ub-G$, imposible porque
$ub-(e-E)\le F(b)\le G$. Se permiten porciones fraccionarias como en arista.

Los vértices de R adyacentes a algún no marcado de X forman un independiente. Si dos de ellos fueran adyacentes, los no marcados testigos tendrían un vecino común en I porque ambos ven más de la mitad de I. Se cerraría un paseo impar de longitud cinco. Así quedan al menos $r-\alpha\ge V$ puntos en masa que sólo ven marcados de X y que no ven I. Cada uno tiene grado $h'$ en H a lo sumo $\alpha_0+\ell$.

Poner $t=p_--\alpha_0-\ell$, y M una cota superior no negativa de $2p-u-2B/q+2\eta$. El programa comprueba
$$
                 2t>M,\qquad V((a_--p_+)^2+t(t-M))>Ua_+ .
$$
Como $p-h'\ge t>0$, el pago $P(h')$ de arista tiene límite inferior $(a_--p_+)^2+t(t-M)$ por su valor en p, su derivada izquierda allí y su coeficiente cuadrático al menos uno. Por sí solos estos vértices superan el presupuesto (8) de arista. La contradicción concluye la demostración.

## 4. Verificación

[residuo.py](../../experiments/128/residuo.py) reutiliza el certificado de [doble](doble.md) con los cambios indicados en [arista](arista.md) y una traslación de $24/100$ en la rama primera. Da 99 hojas de profundidad máxima 18. En la segunda rama se repiten los intervalos racionales con el nuevo rectángulo y los controles de §§2–3. Los nombres R, H, alpha, B, t, M del programa corresponden a $R_0,H_0,\alpha_0,L_+,t,M$. La segunda salida da 611 hojas y profundidad máxima 15. La prueba sigue siendo asistida por código externo a Lean.

## 5. Alcance

La [lectura de la prueba](../review-128-arista-grafos.md) y la [del programa](../review-128-arista.md) incluyen adendas para este denominador. El módulo [P128Edge](../../lean/Erdos/P128Edge.lean) verifica dos desigualdades del paso nuevo y seis lemas previos, con [alcance preciso](lean.md). La verificación completa de la proposición sigue dependiendo del argumento combinatorio y de la ejecución de Python. Para navegar entre las notas véase la [ruta de lectura](lectura.md).
