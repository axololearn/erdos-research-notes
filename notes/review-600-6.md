# Dictamen sobre la densidad de libros y la extracción sin testigo

29 de diciembre de 2026 UTC. Lectura adversarial independiente por IA de [libros.md](600/libros.md). Sin objeción invalidante. Revisé la fuente del extremo $c=1/6$. Al final se añaden otros valores que se siguen de la misma fuente. Sin revisión humana ni formalización.

## La función B

El [corolario 3 de Bollobás y Nikiforov, página 5](https://arxiv.org/pdf/math/0405080#page=5) se enuncia con $\lfloor m^2/4\rfloor+1$ aristas y conclusión estricta $b(H)>m/6$. La versión usada para toda cantidad mayor que $m^2/4$ se deduce eliminando aristas sobrantes para aplicar el corolario. También se sigue directamente de su corolario 2. Es importante la desigualdad estricta en los libros porque se quiere incluir $c=1/6$. La bipartita equilibrada de orden par da $2e/m^2=1/2$ y libro cero.

Al sustituir cada vértice por h copias independientes cada vecindad común se multiplica exactamente por h. Los aislados no alteran ni los libros ni las aristas y el nuevo tamaño $\lceil hmc/c'\rceil$ hace admisible el grafo para $c'$. El límite para cada H seguido del supremo justifica la desigualdad de las razones de cuadrados sin suponer que el supremo se alcance. Ésta da continuidad por ambas partes en el interior y por la izquierda en uno. En cero se usa la constancia inicial.

## Los dos lados de la comparación

En el grafo inicial completo de orden $r+2$ cada arista tiene exactamente r triángulos. Para un subgrafo válido, transformar la normalización $2e/(r+2)^2$ en la fracción de aristas conservadas multiplica por $(r+2)/(r+1)$, y el exceso se absorbe por $1/(r+1)$ pues $B\le1$. El redondeo de $c(r+2)$ no causa problemas porque sólo se necesita la desigualdad $r-j\le c(r+2)$.

Para el otro sentido, la probabilidad de retención antes de recortar es $(1-\delta)^2 2e(H)/m^2$ incluso si H tiene aislados. No se cuentan etiquetas iguales como adyacentes. Condicionando a las etiquetas concretas adyacentes, los testigos iniciales usan vértices terceros distintos y por ello se conservan de forma independiente con probabilidad $s\le(1-\delta)c$. Subir s a esa cota y añadir ensayos de supervivencia hasta r da la dominación binomial requerida. La media de pérdidas excede j en $rc\delta$, y
$$
        \frac{(rc\delta)^2}{2\mu}\ge \frac{r c^2\delta^2}{2}
                              \ge 2\log r
$$
para $c>1/6$ y el valor indicado de $\delta$. El recorte por exceso cuesta a lo sumo $r^{-2}$ en fracción esperada, sin dependencia del tamaño de H o del grafo inicial. Para r acotado basta ampliar la constante absoluta. Si $c\le1/6$ la retención por corte aleatorio da el límite superior sin error. Esto justifica el paso al supremo, el límite y la uniformidad. No se puede conservar un corte no vacío exigiendo al menos un triángulo por arista.

## Valores adicionales

Según el [corolario 2 de la misma fuente, página 4](https://arxiv.org/pdf/math/0405080#page=4), para $e(H)>m^2/4$ vale $b(H)\ge2e(H)/m-m/3$. Por tanto $B(c)\le c+1/3$ para $c\ge1/6$. Se alcanza igualdad para
$$
              c=\frac{s-2}{3s},\qquad s\ge4\text{ entero}.
$$
Usar el [ejemplo 4 de Erdős, Faudree y Rousseau recogido por Bollobás y Nikiforov](https://arxiv.org/pdf/math/0405080#page=5) con una sola copia por celda. En $[3]\times[s]$ hacer adyacentes los pares que difieren en ambas coordenadas. Cada vértice tiene $2(s-1)$ vecinos y cada arista tiene $s-2$ vecinos comunes, al fijarse la tercera fila y excluirse dos columnas. Esto da exactamente $2e/m^2=2(s-1)/(3s)=c+1/3$. El cálculo directo vale desde $s=4$ aunque el comentario de la fuente tras el ejemplo se limite a un rango más corto. Por consiguiente para $j/r\to a=2/3+2/(3s)$, $D_0(r,j)\to a-1/3$.

Releí el apartado «Otros valores explícitos» incorporado al manuscrito. Confirma el cálculo anterior, con la misma normalización y sin error en el paso de c a a.
