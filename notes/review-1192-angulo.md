# Lectura adversarial de la traslación angular

29 de diciembre de 2026, 19:54 UTC. [Nota](1192/angulo.md), versión con $C=17/10$. No encontré fallo en la implicación para $\rho<1$.

* Los pesos de Abel usan sumas parciales hasta j inclusive sobre $j+1$ posiciones. El límite superior coincide al reemplazar j por $j+1$ en el denominador. La cota de las ternas repetidas sobrecuenta las triples coincidencias, lo que permite la desigualdad. La masa positiva restante vale al menos $1-\rho-o(1)$, y fuerza $m$ acotado inferiormente por una constante positiva. Esto legitima todos los errores tras dividir por m.
* La ortogonalidad da $\int X^3\overline P=S^3/S^{3/2}$ porque la pareja de pesos a frecuencia n es $x^{2n}$. La norma cuadrática exterior de P es $O(\epsilon^{-1/2})$ al cuadrado. Tras Cauchy en el arco y multiplicación por $\sqrt\epsilon$, el error es $O(\epsilon^{1/4})$. Los momentos de orden dos y cuatro se pierden en cantidad $o(1)$ sobre ambos arcos aunque se solapen. No se descuenta dos veces la masa del sexto momento de una misma función.
* La fase sigue de $\int\overline X Y=\lambda R(t)$. En (3), los emparejamientos triviales contribuyen a lo sumo el doble del cuadrado del segundo momento de la diferencia, y la parte restante se domina en módulo término a término por $16e$. En (4) los sumandos de cada frecuencia son no negativos antes de aplicar el factor común de traslación. El término de frecuencia cero desaparece.
* En (5) el discriminante negativo del cuadrático auxiliar se deduce de $3874^2<64\cdot48\cdot17^3$. En el origen no se divide y en $a=b$ se permite igualdad. Al integrar se pierden $4e$ por cada uno de los dos defectos, produciendo $-16Ce$ que cancela la cota superior de (3). El máximo se obtiene en $u=34/39$. El paso al límite sólo necesita que $m^2+(4+25/663)m$ crezca sobre los no negativos y $m\ge m_0-o(1)$.

## Ajuste sugerido

Se puede tomar $C=417/250$. El factor que queda después de extraer z del discriminante cambiado de signo es
$$
 4-2/C+[30-(6+1/C)^2]z+16z^2+z^3.
$$
Sustituir $z^3$ por la tangente inferior $(12/25)z-16/125$. El trinomio resultante tiene discriminante $-2807580027356/18898365200625<0$. Con el nuevo $u=4C/(1+4C)$ se obtiene $1/(2C(1+4C))=15625/399903$ y para bases $K>60.23443$.
