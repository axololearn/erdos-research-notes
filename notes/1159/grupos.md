# Relojes con varias capacidades y división de los haces

29 de diciembre de 2026 UTC. Ampliación de [relojes](relojes.md) para [un tope con resto acotado](techo.md). Se conservan los símbolos $x,y,z,\Delta,v,h,\gamma,\eta,G_a,\theta_a,\Lambda_a,\lambda_a$ de esa nota. Las funciones se evalúan siempre dentro del intervalo donde $G_a$ tiene inversa. Describimos las modificaciones de la prueba, incluida la concentración cuando las agrupaciones cambian.

## 1. Dos modos de selección

Sea $\mathcal J$ una familia de rectas con capacidades enteras $r_L\le h$. Llamarlas de control. Suponer $|\mathcal J|\le qx^2$. Se admite además una familia auxiliar $\mathcal E$ con $|\mathcal E|\le qx^5$. La salida es una lista de puntos, de la cual $m_L$ cuenta las marcas de L con multiplicidad. En ambos modos $m_L\le r_L$ en las rectas de control y cada punto de la lista pertenece a lo sumo a $x^{20}$ rectas de todas las familias juntas, contando la unión.

**Modo I.** Las capacidades son positivas. Fijar $0<T\le 1-x^{-4}$ y poner $w_L=-\log\theta_{r_L}(T)$. Suponer
$$
        W_*=\sum_{\mathcal J} w_L\le\gamma qx/16,\qquad
                         \sum_{\mathcal J} w_L^2=O(qx).               \tag{1}
$$
Para toda recta L, incluso de control, y toda función convexa no decreciente f de esperanza finita en la derecha,
$$
                        \mathbb E f(m_L)\le \mathbb E f(\operatorname{Pois}(T)).
                                                                        \tag{2}
$$
En las rectas fuera del control hay dominación estocástica ordinaria y
$$
              \Pr(m_L=0)
                  \le \exp\left(-T+O\!\left(\frac{W_*}{qx}
                                               +\frac yx\right)\right). \tag{3}
$$
Con probabilidad $1-o(y^{-3})$ se obtienen $qT+O(q/y)$ puntos distintos fuera de un conjunto dado de tamaño $O(qx)$.

**Modo II.** Las capacidades de control son al menos cuatro. Tomar también una familia $\mathcal H$ de M rectas principales, disjunta de las de control. Para una constante absoluta $\kappa>0$ suficientemente pequeña suponer
$$
        M\le\kappa qx,\qquad
                        \sum_{\mathcal J}4^{-r_L}\le\kappa qx.         \tag{4}
$$
La lista tiene longitud esperada $O(q)$. Salvo en las rectas principales vale (2) con 2 en lugar de T y para las que tampoco son de control hay la correspondiente dominación estocástica. El número de rectas principales sin elegir tiene esperanza
$$
                             O(M/x+\sqrt{qM/x}).                      \tag{5}
$$
Las principales pueden contener varias marcas y en ellas no se exige dominación por Poisson.

## 2. Modo I

Usar exactamente los relojes de [la prueba anterior](relojes.md), ahora hasta T. El máximo peso es $4y$ como cota superior. Excluir con los umbrales de relojes, §2. La primera cota de (6) de esa nota se reemplaza por
$$
                1-\rho_L\ll W_* /(qx)+y/x
$$
por la cuenta en cada recta y las hipótesis de tamaño de las familias. Sigue valiendo $|D|=O(q^2/x)$ para los puntos excluidos, usando (1) en la varianza. Por (1), en la cota de la fracción perdida se puede tomar $1-\rho_L\le1/16+o(1)$ directamente con la cuenta de grados de la nota.

El proceso y la concentración de relojes, §§3 y 4, no requieren otras modificaciones. Las intensidades individuales siguen siendo a lo sumo $x^4$ en los contadores y los productos de inversos de probabilidades de supervivencia no exceden $q^\gamma$. El argumento de la comparación de masas de relojes, §5, daba en realidad (2) para toda función convexa creciente, usando la recta secante entre los dos cambios de signo. La cota para las vacías da (3) con la nueva fracción perdida y el mismo coste despreciable del fallo.

Para el tamaño, se puede usar la media de las pérdidas en las rectas en vez de su máximo. Se tiene $\sum_L(1-\rho_L)=|D|=O(q^2/x)$. Sumando las tasas fuera del control, usando la desviación a lo sumo $\eta$ y dividiendo por $\Delta$, resulta una tasa total de marcas reales de al menos $q(1-O(1/x))$ antes del fallo. Para la cota superior se tiene $v/\Delta+|\mathcal J|x^4/\Delta=q+O(x^6)$. El resto del argumento de tamaño de relojes, §5, con tiempo T, da la afirmación. La comparación con relojes de tasas constantes permite usar Chebyshev al umbral $q/y$ también si T es pequeño.

## 3. Modo II, división en grupos

Empleamos la idea de [empaquetamiento, §2](empaquetamiento.md#2-rondas-y-probabilidades) de separar las rectas principales de un punto en cada vez más grupos y exigir los mismos controles para todos ellos. En tiempo $0\le u\le 4y$ poner
$$
            s(u)=1+\lfloor u\rfloor,\qquad
            t(u)=\int_0^u s(w)e^{-w}\,dw\le2 .
$$
Para cada punto P y cada entero s usado, dividir las rectas de $\mathcal H$ por P en s partes de tamaños lo más cercanos posible, permitiendo vacías. Quedan fijadas antes del proceso. En cada grupo del punto poner una de esas partes y **todas** las rectas de $\mathcal J$ por P. Si no pasan principales por P, sigue habiendo s grupos, todos con los mismos controles.

La intensidad total buscada en cada contador activo principal es uno y su capacidad es uno. La supervivencia prescrita es $e^{-u}$. Para un control L se desea
$$
     t'(u)\lambda_{r_L}(t(u)),\qquad
     \text{con supervivencia }\theta_{r_L}(t(u)).
$$
Aquí y en los saltos de s se puede tomar la derivada lateral derecha. Todas las intensidades prescritas son acotadas absolutamente. En efecto $r_L\ge4$ y $G_4(4)>2$, luego $\Lambda_{r_L}(t(u))\le4$. Por ello, con $w_L=-\log\theta_{r_L}(2)$,
$$
         w_L\le4,\qquad w_L\le e^4\,4^{r_L}/r_L!\le C_0\,4^{-r_L}   \tag{6}
$$
para una constante absoluta $C_0$.

Retener los puntos P con a lo sumo $\gamma x/4$ incidencias principales, suma de pesos incidentes de control a lo sumo $\gamma x/4$ y grado en la unión $\mathcal H\cup\mathcal J\cup\mathcal E$ a lo sumo $x^{20}$. Elegir $\kappa$ de modo que $\max(1,C_0)\kappa\le\gamma/32$. Cada uno de los dos primeros grados tiene media menor que $\gamma x/8$ para q grande, y suma de cuadrados de las desviaciones $O(q^2 x)$ por (4), (6) y la identidad de varianza de relojes. Como antes hay $|D|=O(q^2/x)$ puntos excluidos y sigue siendo válida (7) de relojes con $\rho_L=1-|D\cap L|/\Delta$. El producto de los inversos de las supervivencias en un grupo de un punto retenido se limita por
$$
        \exp\big(u(1+\gamma x/(4s(u)))+\gamma x/4\big)\le q^\gamma,
                                                                         \tag{7}
$$
pues $u/s(u)\le1$ y $4y=o(x)$.

Cada grupo de un punto retenido en que todos los contadores estén activos emite una marca real con intensidad
$$
       \frac{e^{-u}}{\Delta(1+\eta)}
             \prod_{K\ \text{en el grupo}}
                     \big(\text{supervivencia prescrita de K en }u\big)^{-1}.
                                                                         \tag{8}
$$
Una marca real elige P y sube en uno todos los contadores de ese grupo. La marca de un grupo no afecta a las principales de otro grupo del mismo punto, aunque la elección de P las cubra también.

Para cada L definir $A_L(u)$ como la suma en $P\in L$ retenidos, dividida por $\Delta$, de los siguientes productos. Cada factor es la indicadora de contador activo dividida por la supervivencia prescrita. Siempre se omite el factor de L. Si L es principal usar, en cada P, el producto del único grupo que contiene L. Si no es principal usar el promedio de los s productos de P. Así, mientras L siga activa, las tasas reales de incremento de su contador son

* $A_L(u)/(1+\eta)$ para una principal,
* $t'(u)\lambda_{r_L}(t(u))A_L(u)/(1+\eta)$ para un control.

Para L sin contador, la tasa de marcas reales en ella es $t'(u) A_L(u)/(1+\eta)$. Detener por fallo si alguna desviación $|A_L-\rho_L|$ alcanza $\eta$, también al cambiar las divisiones de los grupos. En caso de fallo devolver la lista vacía. Antes de la parada completar hasta la tasa prescrita de cada contador activo por marcas ficticias individuales como en relojes.

## 4. Concentración con cambios de grupos

Verificamos los cambios en la prueba de [relojes, §4](relojes.md#4-concentración-uniforme-de-las-tasas). Para cada recta y tiempo final determinista $u_0$, fijar los grupos que se usarán en el cálculo de $A_L(u_0)$, diferentes en general de los usados al emitir marcas en tiempos previos. Construir el observable Z con esos productos y promedios fijos. Usar los denominadores en $u_0$ y como numeradores las probabilidades Poisson futuras hasta $u_0$ a partir del contador actual, con intensidad acumulada u en las principales y $\Lambda_{r_L}(t(u))$ en los controles. Vale $Z(0)=\rho_L$. Las derivadas se compensan por las intensidades individuales exactas de los contadores incluso si se usa otra división para las marcas. Las funciones de supervivencia son continuas, con derivadas a trozos. No hay saltos del observable al cambiar de agrupación, pues se calcula siempre con la división prefijada para $u_0$.

Como todo factor en un producto de P procede de una recta por P y L está omitida, una marca real simultánea en dos factores requiere marcar al propio P, ahora con tasa total a lo sumo $(1+4y)q^\gamma/\Delta$. El límite (10) de relojes para la deriva se multiplica por a lo sumo $1+4y$. Cada salto sigue acotado por $x^{20} q^\gamma/\Delta$, pues afecta a lo sumo a $x^{20}$ puntos de L en los promedios. Por (7) y los tamaños de las familias la tasa global sigue a lo sumo $q^{1+2\gamma}$ para q grande. El horizonte $4y$ sólo introduce un factor $O(y)$ en la deriva integrada y la cota del exponente de la desigualdad exponencial. La probabilidad en (11) de relojes sigue a lo sumo $2\exp(-q^{1/3})$.

Hacer la malla por separado en cada intervalo de constancia de s, incluyendo ambos valores laterales en los extremos. En cada intervalo, la comparación entre el observable detenido y $A_L$ al tiempo de fallo es la misma pues los productos usan la misma agrupación, el tiempo futuro es a lo sumo $q^{-2}$ y las intensidades son acotadas. En un extremo se usa el valor lateral infractor y se puede vigilar ambos. La unión sobre $O(vq^2 y)$ ensayos deterministas acota la probabilidad de fallo por $\exp(-q^{1/4})$.

## 5. Cobertura y coste

Un contador principal continuado artificialmente si hay fallo queda sin marca con probabilidad $e^{-4y}=x^{-4}$. Antes del fallo la fracción ficticia de tasa es a lo sumo $1-\rho_L+2\eta$. Todo incremento real en él cubre la recta, aunque también puede quedar cubierta por grupos ajenos. La estimación (7) de relojes da, por tanto, (5). Los controles tienen distribución marginal dominada por el Poisson truncado en la capacidad, de media tras truncar $t(4y)\le2$. El argumento de orden convexo de relojes se aplica de nuevo. En las rectas sin contador, la tasa no excede $t'(u)$ y se obtiene la dominación estocástica por Poisson de media dos.

Para la longitud esperada, cada marca real pertenece como punto del plano a $\Delta$ rectas. Se puede cobrar en las rectas no principales, con la siguiente precisión. Por la retención cada punto marcado está en a lo sumo $\gamma x/4$ principales, de modo que al sumar las cargas en las demás se paga cada marca al menos $\Delta-\gamma x/4$ veces. La esperanza de la suma es a lo sumo $2v$ por lo anterior. Esto da longitud esperada $O(q)$ y concluye el lema. $\square$

## 6. Marcas en una recta principal

Hay una versión del modo II en la que además, en cada principal L,
$$
                          m_L\le_{\rm st}1+\operatorname{Pois}(2).
$$
Usar un segundo observable $A'_L$ construido igual que $A_L$ pero tomando el promedio de los s grupos de cada punto retenido, omitiendo de nuevo el factor de L en el grupo donde figura. Imponer también la parada para estos observables. La prueba de concentración de §4 se aplica literalmente, pues los nuevos productos usan sólo contadores por P diferentes de L. Esto duplica a lo sumo el número de ensayos y mantiene todas las conclusiones. Las marcas en los grupos que incluyen L son a lo sumo una en total por su contador. La tasa de las demás marcas de L está acotada antes de parar por
$$
                 t'(u)A'_L(u)/(1+\eta)\le t'(u).
$$
La comparación con un Poisson de media $t(4y)\le2$ da el resultado incluso si se desecha la lista al parar.
