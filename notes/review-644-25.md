# Revisión de testigos acotados de intersección vacía

29 dic 2026 UTC. Lectura independiente de [helly](644/helly.md), versión con exponente $1/(2h)$. No vi una objeción que invalide el teorema. Al final propongo un refuerzo.

1. **Subfamilia y norma.** En cada paso se trabaja en un mismo suelo de m puntos. Si la familia de violaciones tiene transversal mayor que el límite positivo, es no vacía. En su envolvente todos los puntos z mantienen la desigualdad estricta que define las violaciones. El vector $z-f$ tiene norma mayor que $\delta$ porque su producto escalar con g es menor que $-\delta$ y la norma de g no supera uno. La otra contribución $2\langle z-f,f\rangle$ es no negativa por minimización en una envolvente que aún contiene a z. Por tanto el aumento de la norma cuadrada está justificado, incluido el cambio del minimizador. La iteración logarítmica para $\mu$ sobreestima correctamente la pérdida.
2. **Filas simultáneas.** Para $b\ge2$, redondear en los bloques funciona también con $b=2,3$. La cantidad de subconjuntos de hasta $h-1$ índices se acota codificando cada uno por su lista creciente rellenada con símbolos vacíos. La familia excluida por su unión tiene por subaditividad transversal de tamaño hasta $b/8$. Añadir un bloque deja un tamaño menor que b. La fila escogida evita entonces el bloque y no puede estar en ninguna familia excluida. Para cada sublista de hasta h filas, los testigos $g_J$ usados en las sustituciones sucesivas son precisamente los que se habían examinado al tomar la nueva fila. La cota media estrictamente positiva asegura un punto común, incluso si se repiten filas. Los bloques cubren U, así que toda la selección tiene intersección vacía, contradiciendo el número de Helly.
3. **Paso local.** Si $\tau(\mathcal L)>1$ hay un primer testigo de intersección vacía. No se exige que las filas de los dos testigos sean todas distintas. Cuando ambos existen, cualquier punto en A deja intacto uno de los dos testigos completos, de modo que no basta con dos puntos. Esto deja una transversal de $\mathcal L$ de tamaño a lo sumo $hs+1$. Para $T\ge4$ se tiene $T-(T/4+1)\ge T/2$. El paso a trazas no disminuye la transversal mínima porque el punto que corta una traza corta la fila correspondiente. Para verificar Helly en las trazas, si las filas originales ya tienen intersección vacía, un testigo de ellas basta. Si sólo la pierden al añadir A, el testigo contiene A y las demás trazas del testigo no pueden tener un punto común. No puede quedar el testigo vacío al retirar A porque A es no vacío.
4. **Escalas.** Se obtiene $m\ge T/2$, de modo que $T\le2k$ y $0<\alpha\le1$. El caso $T\ge\sqrt k$ da $\log\log m\ge\log\log k-O(1)$ para k grande. El resto tras tomar el logaritmo en (2) queda absorbido por la misma potencia del cociente $k/T$. En la extensión infinita, el árbol finitamente ramificado contiene un testigo finito a cada cota entera que falla. El argumento de tamaño exacto para menos de siete miembros debe mantenerse separado de la convención $P_s$.

## Variante con entropía y exponente $1/(h-1)$

En el lema de familias densas, propongo reemplazar N por $O_h(\alpha^{1-h})$. Con la aplicación final sin otros cambios esto da
$$
 \tau(H)=O_h\left(\frac{k}{(\log\log k)^{1/(h-1)}}\right).
$$
Denotar por $\mathbb E$ la media uniforme en U. Normalizar cada vector como $z_A=(\alpha m/|A|)\mathbf1_A$. Conserva el soporte, toma valores entre cero y uno y tiene media $\alpha$. En la envolvente de la subfamilia actual minimizar
$$
 \Psi(f)=\mathbb E f\log(f/\alpha),\qquad 0\log0=0.
$$
El minimizador f es positivo en la unión de los soportes de la subfamilia. Si una coordenada que algún z hace positiva tuviera f nulo, la derivada a la derecha hacia z sería $-\infty$, imposible. Omitir las coordenadas idénticamente nulas en las expresiones con logaritmos. Los demás vectores z de la envolvente tienen la misma media y satisfacen
$$
 \Psi(z)-\Psi(f)\ge\mathbb E\big[z\log(z/f)-z+f\big].
$$
En efecto, se resta la derivada a la derecha en f hacia z, que es no negativa. Escribir $F=\mathbb E f^h$. Jensen con la probabilidad de pesos $f/(m\alpha)$ da
$$
 \log(F/\alpha^h)\ge(h-1)\Psi(f)/\alpha .
$$

Para $0\le g\le1$ considerar sólo los tests con $P=\mathbb E fg\ge F/2$ y declarar malas las filas con $\mathbb E z_A g<(1-1/(2h))P$. Usar la misma regla de restricción por transversal. Si z está en la nueva envolvente se tiene $Q=\mathbb E zg\le(1-1/(2h))P$. El integrando de la divergencia es no negativo. Multiplicarlo por g y aplicar Jensen con pesos $fg/(mP)$ para la función $\varphi(t)=t\log t-t+1$ da
$$
 \Psi(z)-\Psi(f)\ge P\varphi(Q/P)\ge F/(16h^2).
$$
En la última desigualdad se usa $\varphi(t)\ge(1-t)^2/2$ para $0\le t\le1$, por la segunda derivada o continuidad en cero. Así, al comienzo de una restricción con $j\le\Psi(f)/\alpha<j+1$ el incremento de $\Psi/\alpha$ es al menos $\alpha^{h-1}e^{(h-1)j}/(16h^2)$. Como $0\le\Psi/\alpha\le\log(1/\alpha)$, sumar sobre franjas enteras no negativas da a lo sumo
$$
 1+\log(1/\alpha)+16h^2\alpha^{1-h}\sum_{j\ge0}e^{-(h-1)j}
 =O_h(\alpha^{1-h})
$$
restricciones, contando una última salida en cada franja.

Al escoger las filas finales usar $g_J=f^{h-1-|J|}\prod_{i\in J}z_{A_i}$. Sólo se excluyen familias malas si $\mathbb E fg_J\ge F/2$. El recuento de pruebas sigue siendo válido. En cualquier sustitución de hasta h factores se parte de F y cada sustitución conserva el factor $1-1/(2h)$ como mínimo. El test fue admitido en cada paso por inducción, pues $(1-1/(2h))^s\ge1-s/(2h)\ge1/2$ para $s\le h$. El soporte del producto final sigue teniendo intersección no vacía. Se obtiene la misma contradicción y el mismo paso de las proyecciones con la potencia nueva. Esta variante es una propuesta de revisión, sin verificación humana.
