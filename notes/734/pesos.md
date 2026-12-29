# Cuántos pesos harían falta para corregir las esquinas

29 de diciembre de 2026 UTC. Refuerzo del [teorema de las esquinas](esquinas.md) para distinguir la dispersión continua de unas pocas masas separadas. La [revisión independiente de IA](../review-734-15.md) no encontró errores.

## Enunciado

Mantener los supuestos $b\le K n$, $k_L\le Kq$, $q=\sqrt n$, y las rectas distintas A y B de tamaños al menos $\eta q$ con el rectángulo $I\times J$ de tamaños $a,r$ de [la nota previa](esquinas.md). Elegir **después de ver cada rectángulo** pesos $w_{ij}\in[1,K_0]$ para sus casillas. Se admiten hasta s valores diferentes por rectángulo, sin lista común. Poner
$$
 G(w)_{ij,kl}=w_{il} w_{kj} G_{ij,kl}.
$$
Son los pesos de las dos esquinas cuyas rectas se examinan, no de los dos vértices donde se anota la arista.

Si para al menos $\rho n^2$ parejas ordenadas A,B hay tal elección de pesos y una matriz simétrica E con
$$
 G(w)+E\succeq-Dq\operatorname{Id},\qquad \|E\|_F^2\le\varepsilon n^2,
$$
entonces
$$
 M\gg_{K,K_0,\eta,\rho,D}\frac{q}{s(q^{-1/2}+\sqrt\varepsilon)}.                \tag{1}
$$
En particular, para $M=O(q)$ y $E=0$ hacen falta $s=\Omega(\sqrt q)$ niveles de ponderación. No se afirma que un diseño tenga que admitir tal corrección espectral.

## Un obstáculo a las predicciones por productos

La siguiente propiedad sólo usa los recuentos de incidencia. Los errores permitidos en las entradas son absolutos. Escribir $T_{ij}=k_{L_{ij}}/q$. Si para $\rho' n^2$ rectángulos grandes existen números $u_i,v_j,z_{ij}$ todos positivos con a lo sumo s valores distintos de z por rectángulo y
$$
 \sum_{ij}|T_{ij}-u_i v_j z_{ij}|^2\le \delta^2 ar,                              \tag{2}
$$
entonces
$$
 M\gg_{K,\eta,\rho'}\frac{q}{s(q^{-1/2}+\delta)}.                                \tag{3}
$$
Cada factor puede cambiar con el rectángulo. No hay condiciones de regularidad o de separación entre los s valores.

Primero, salvo $\rho'n^2/4$ excepciones, la media de T es mayor que una constante $c>0$ por (3) de [esquinas](esquinas.md). Por tanto al menos una proporción fija $\gamma>0$ de las casillas tiene $T_{ij}\ge\kappa=c/2$. Elegir $P>1+\log(K/\kappa)$ y usar $e(t)=\exp(2\pi\mathrm i t)$. Para $h\in\mathbf Z$ poner
$$
 f_h(t)=\mathbf1_{t\ge\kappa}e(h\log(t)/P)
$$
en los tamaños positivos t medidos en unidades de q. Sea $m_h$ la media de $f_h(k_{xy}/q)$ en pares ordenados distintos de puntos uniformes.

Para cada h se cumple
$$
 \frac1{n^2}\sum_{A,B}
 \sup_{|\alpha_i|,|\beta_j|\le1}
 \left|\frac1{ar}\sum_{ij}(f_h(T_{ij})-m_h)\alpha_i\beta_j\right|^2
 \ll q^{-1/2},                                                                 \tag{4}
$$
sumando sobre todos los rectángulos grandes. En efecto, retirar los puntos pesados como en [haces](haces.md). En promedio con denominador $n^2$ el error absoluto, y por acotación también el cuadrático, es $O(1/q)$ porque los pesados suman $O(q^2)$ incidencias. Para la matriz restante tratar partes real e imaginaria por separado. El cuarto momento de haces da suma $O(q^7)$ de las cuartas potencias de las normas de operador sobre todos los rectángulos. El supremo antes de elevar al cuadrado está acotado por la norma de operador dividida por $\sqrt{ar}$. Aplicar Cauchy con $O(q^4)$ rectángulos y $ar\asymp q^2$ da (4).

Sea $H$ entero entre 1 y $\sqrt q$. La suma triangular de los coeficientes globales cumple
$$
 \sum_{|h|<H}(1-|h|/H)|m_h|^2\ll M/q.                                         \tag{5}
$$
En efecto, al expandir aparece el núcleo no negativo
$$
 F_H(x)=\frac1H\left|\sum_{j=0}^{H-1}e(jx)\right|^2
 \le\min(H,1/(4H\|x\|_{\mathbf R/\mathbf Z}^2)).
$$
Las frecuencias $\log(k/q)/P$ para tamaños distintos en $[\kappa q,K q]$ distan al menos $c_1/q$ en el círculo, por derivación y la elección de P. Cada una tiene masa $O(M/q^2)$. En cada franja de distancias $[j/H,(j+1)/H)$ desde una de ellas hay $O(q/H)$ frecuencias, y el núcleo vale $O(H/(1+j^2))$ allí. Sumando se obtiene (5).

Para cada rectángulo que admite (2) definir
$$
 L_h=\frac1{ar}\sum_{T_{ij}\ge\kappa} e\left(\frac hP(\log T_{ij}-\log u_i-\log v_j)\right).
$$
Por (4), (5) y Markov, salvo $\rho'n^2/4$ pares, cualesquiera que sean los factores elegidos,
$$
 \sum_{|h|<H}(1-|h|/H)|L_h|^2\ll M/q+H/\sqrt q\ll M/q.                           \tag{6}
$$
Aquí basta la cota elemental $M\gg q$ de contar pares y usar que hay $O(q)$ tamaños de orden a lo sumo q con constante K.

Tomar $H=\lfloor c_2/(\delta+q^{-1/2})\rfloor$ para una constante positiva suficientemente pequeña. Si no alcanza dos, (3) se sigue de $M\gg q$. En otro caso al menos $\gamma ar/2$ casillas cumplen simultáneamente $T_{ij}\ge\kappa$ y $|T_{ij}-u_i v_j z_{ij}|\le\sqrt{2/\gamma}\,\delta$. En esas posiciones el logaritmo residual dividido por P dista de $\log z_{ij}/P$ a lo sumo $1/(8H)$, tomando $c_2$ pequeño según $\kappa,\gamma,P$. Por Cauchy, al menos $(\gamma ar/2)^2/s$ parejas ordenadas de estas casillas tienen igual z. Cada una aporta $\gg H$ al núcleo de (6) antes de normalizar, ya que $F_H(x)\gg H$ si $\|x\|\le1/(4H)$ por la fórmula de la suma geométrica. Las restantes aportaciones son no negativas. Así $H/s\ll M/q$, lo que prueba (3).

## De la hipótesis espectral al producto

En la notación de [esquinas](esquinas.md), escribir $W=\operatorname{diag}(w_{ij})$ en el espacio de casillas y $B_{ij}'=w_{ij} T'_{ij}$ en el rectángulo. Usamos aquí B con prima sólo para la matriz, no para un eje. Se tiene
$$
 G(w)=(W F^*F W)^\Gamma+L',\qquad \|L'\|_{\rm op}=O(q).
$$
La corrección de cada punto exterior pesado, tras el intercambio, tiene a lo sumo una entrada por fila de módulo $\le K_0^2$. La corrección diagonal también conserva su orden. El término de rango uno antes del intercambio está generado por $\operatorname{vec}(B')$ y el resto $WRW$ tiene norma de operador $O(q)$.

Por el muestreo de la nota previa, fuera de a lo sumo $\rho n^2/2$ excepciones, la suma $m=\mathbf1^* B'\mathbf1$ es $\gg q^2$ porque $w_{ij}\ge1$. Poner $b_1=B'\mathbf1$, $b_2=(B')^*\mathbf1$ y llamar $P_1,P_2$ a las proyecciones perpendiculares a esos vectores. En la compresión usar ahora $u_i/\sqrt r$ con $u\perp b_1$ y $v_j/\sqrt a$ con $v\perp b_2$. Las dos familias **no tienen por qué ser ortogonales entre sí**. Se toma la matriz de la forma bilineal en sus dos bases juntas, una congruencia que conserva la semidefinitud positiva. El operador que junta ambas bases tiene norma a lo sumo $\sqrt2$.

Las dos compresiones diagonales del rango uno intercambiado se anulan por definición de los proyectores. El bloque cruzado principal es
$$
 \frac{m}{\sqrt{ar}} P_1 B' P_2.
$$
Los errores en los tres bloques tienen norma de operador $O(q)$, al incluir la corrección $Dq\operatorname{Id}$ y antes de añadir E, por el mismo cálculo que en (5) de esquinas. La contribución de E tiene norma de Frobenius $O(\sqrt\varepsilon q^2)$. Aplicar el argumento de los menores principales de orden dos de esa nota da
$$
 \|P_1 B' P_2\|_F\ll \sqrt q+\sqrt\varepsilon q.                                 \tag{7}
$$

Para recuperar una aproximación de rango uno usar exactamente
$$
 B'-\frac{b_1 b_2^*}{m}
 =\left(\operatorname{Id}-\frac{b_1\mathbf1^*}{m}\right)
 P_1 B' P_2
 \left(\operatorname{Id}-\frac{\mathbf1 b_2^*}{m}\right).
$$
En efecto los factores exteriores anulan los complementos de $P_1,P_2$ en los lados correspondientes. Ambos factores tienen norma acotada, pues $m\gg q^2$ y las entradas de $B'$ son acotadas. Sustituir $T'$ por T cuesta $O(\sqrt q)$ en Frobenius. Al dividir entrada por entrada por los pesos, (7) establece (2) con $z_{ij}=1/w_{ij}$, los factores de $b_1 b_2^*/m$ y $\delta=O(q^{-1/2}+\sqrt\varepsilon)$. Si algún factor es cero, se puede aumentar a un valor positivo arbitrariamente pequeño, con coste arbitrariamente pequeño en (2). Quedan al menos $\rho n^2/2$ pares cubiertos por (3), que prueba (1).

El caso $s=1$ recupera la cota de la nota anterior. Esta prueba no establece que ponderar aproximadamente por el recíproco del tamaño baste para controlar todo el espectro.
