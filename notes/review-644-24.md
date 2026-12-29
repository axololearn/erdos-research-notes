# Revisión independiente 24 de Erdős 644

29 de diciembre de 2026 UTC. Examiné [la prueba de Helly](644/helly.md) en su versión de norma mínima con exponente $1/(2h)$. Revisión matemática de IA sin formalización. No encontré un fallo. La conclusión concierne a familias con número de Helly acotado y no da el problema general. Al final doy una mejora cuantitativa por entropía.

## 1. La parte densa sin hipótesis local

El suelo tiene tamaño $m\ge1$ pues la familia es no vacía y sus miembros no vacíos. El producto escalar normalizado convierte la media en producto con la constante uno. La distancia mínima al origen existe por compacidad y la desigualdad variacional tiene el signo correcto. Cada restricción no vacía aumenta la norma al cuadrado en más de $\alpha^{2h}/(4h^2)$, incluso si la prueba g depende de todas las etapas anteriores. Ningún vector permitido supera norma uno. La subfamilia nueva tiene transversal positiva por el umbral estricto, por lo que el proceso termina después de como máximo $N$ restricciones. El cambio de logaritmo inverso de la fracción de transversal está acotado por $x\mapsto hx+\log C_h$. Su iterado N da $h^Nx+(h^N-1)\log C_h/(h-1)$, que justifica la cota empleada.

La condición de parada es simultánea para todos los g. Para $b\ge2$ hay a lo sumo $3m/b+1\le4/\mu$ bloques. Las pruebas en una etapa se indexan por subconjuntos de hasta $h-1$ índices previos. Se pueden codificar en $h-1$ lugares en orden y completar con ceros. Resultan a lo sumo $(1+L)^{h-1}$. El coste de todas las pruebas aun con redondeos es a lo sumo $b/8$ pues se trata de cotas superiores reales sobre transversales enteras. Con el bloque se gasta a lo sumo $5b/8<b$. Al sustituir un factor, el g usado es exactamente el producto de los restantes factores, incluso si se trata de la última sustitución y la potencia es cero. Toda intersección de hasta h filas acaba con media ponderada al menos $\alpha^h/2$. El recubrimiento por bloques impide una intersección global. Los índices repetidos no crean una salida, ya que cualquier testigo entre filas distintas se puede levantar escogiendo una ocurrencia de cada una. Esto obliga a $b=1$ y da la desigualdad finita.

## 2. Transversales locales y restricciones

Si $\tau(\mathcal L)>1$, hay un primer testigo de intersección vacía. Los miembros que evitan B contienen un segundo testigo si no admiten un punto. En una transversal del conjunto de testigos junto con A se puede elegir cualquiera de los puntos que está en A. Según esté en B o fuera de B deja sin tocar uno de los dos testigos completos. Su intersección vacía impide que el punto restante lo cubra. Se reúnen a lo sumo $h+h+1$ miembros aun cuando haya repeticiones. Al tomar $s=T/(4h)$ se gastan $T/4+1\le T/2$. Proyectar sobre A no reduce la transversal mínima de lo restante. El número de Helly de las trazas sigue siendo a lo sumo h. Un testigo original que no use A conserva intersección vacía al proyectar, y si usa A basta quitarla del testigo y tomar trazas de las demás. No puede estar A sola.

Se obtiene $T/2\le m\le k$ y las densidades requeridas. Cuando $T\ge\sqrt k$, $\log m\ge(\log k)/2-\log2$. La estimación tras dos logaritmos es uniforme porque $k/T\ge1/2$. Para el convenio exacto de $2h+1$ y familias menores, elegir un representante por miembro cuesta a lo sumo $2h$. Un árbol que en cada vértice de profundidad hasta b elige una fila que evita los puntos del camino tiene tamaño a lo sumo $1+k+\cdots+k^b$. Una transversal de b puntos de sus etiquetas permitiría prolongar el camino usando un punto nuevo en cada nivel hasta incluir el nivel b, imposible. Esto comprueba también el paso al caso infinito.

## 3. Refuerzo propuesto con entropía

En el lema denso se puede sustituir N por $O_h(\alpha^{1-h})$ y obtener exponente $1/(h-1)$ en el teorema. Denotar la media por E y minimizar en cada envolvente
$$
 \Psi(f)=\mathbb E[f\log(f/\alpha)-f+\alpha],\qquad
 u=(\mathbb E f^h)^{1/h}\ge\alpha .
$$
La función escalar se prolonga en cero y es no negativa. En toda posición donde f es cero, cualquier z de la envolvente vale cero, pues en caso contrario la derivada direccional sería menos infinito. En las restantes posiciones se puede usar el gradiente y el mínimo da
$\mathbb E[(z-f)\log(f/\alpha)]\ge0$ ignorando ceros comunes.

Probar sólo g con $\mathbb E[fg]\ge2^{-h}u^h$ y definir las malas A por $\mathbb E[\mathbf1_A g]<\mathbb E[fg]/2$. Mantener el criterio de restricción por transversal de la nota. En cada restricción, cualquier z en la nueva envolvente satisface
$$
 \Psi(z)-\Psi(f)
 \ge \mathbb E\frac{(f-z)_+^2}{2f}
 \ge \frac{(\mathbb E[g(f-z)_+])^2}{2\mathbb E[fg]}
 \ge \frac{\mathbb E[fg]}8
 \ge 2^{-h-3}u^h.
$$
El primer paso es el resto de Taylor, con segunda derivada $1/x\ge1/f$ para $0<x\le f$, y sólo convexidad para $z>f$. Se prolonga en cero y el cociente en ceros comunes vale cero. El segundo paso es Cauchy y $g^2\le g$. En la etapa final, el producto de índices previos en cualquier prueba requerida ha conservado por inducción al menos $2^{-|J|}u^h$ de media tras completar con factores f hasta h. Por tanto $g_J$ se prueba efectivamente, y una sustitución conserva la mitad de dicha cota. Se llega a la misma contradicción de Helly.

Para contar etapas usar $x\log x\le x^h/(\mathrm e(h-1))$ para todo $x\ge0$, con $x=f/u$. Así
$$
 0\le\Psi(f)\le\alpha+u\log(u/\alpha)+\frac{u}{\mathrm e(h-1)} .
$$
Agrupar los comienzos de los saltos por $2^j\alpha\le u<2^{j+1}\alpha$ para $j\ge0$. El potencial en esa banda es a lo sumo $C'_h(1+j)2^j\alpha$ y cada salto que empieza en ella lo aumenta en al menos $2^{-h-3}(2^j\alpha)^h$. Aun volviendo varias veces a la banda, por monotonía del potencial hay a lo sumo $1+C''_h(1+j)(2^j\alpha)^{1-h}$ saltos que se inician allí. Sólo se usan bandas con $2^j\alpha\le1$, así que el uno se absorbe en la última cota. La serie en j converge tras sacar el factor $\alpha^{1-h}$. El resto del argumento ya comprobado da
$$
 \tau(H)=O_h\left(\frac{k}{(\log\log k)^{1/(h-1)}}\right).
$$
La mejora está propuesta para contraste independiente.
