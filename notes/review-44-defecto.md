# Lectura adversarial del defecto

30 diciembre de 2026 UTC. [Polaridad](44/polaridad.md) §§1–5. No encontré objeción invalidante. La igualdad de sumas no triviales se excluye por unicidad de diferencias, también para una suma con dos términos iguales. Esto justifica los indicadores U y P y su identidad de convolución. La reducción módulo dos conserva F congruente con $J+m$ y la cancelación con $HS^2$ da exactamente (1). Si hay traslación de S sobre U, la ley de F es la de $SS^-$ trasladada. Cada sitio con $m=1$ necesita un cero allí por paridad de k y de Q. Los h desplazamientos en H suman $kh$ incidencias con a lo sumo $h(h-1)$ pares en el segundo momento factorial. El número de sencillas es al menos esa diferencia y a lo sumo h.

En §3 la cuenta mantiene la multiplicidad dos de las parejas no ordenadas en P. Multiplicar $U+2P=S^2$ por $S^-$ confirma los signos en el coste completo de una línea. Con r intersecciones, del conjunto de $k-r$ posiciones válidas se obtiene la cota $2(k-r)m(t)+k(h-m(t))$, de donde al despejar queda $kh-rm(t)$. Para s igual a uno se necesita la paridad de m. Para s igual a dos o más la segunda diferencia de extremos usa $2s\le h(h+1)$. Si $h=2$ y $s=2$ la cota diez basta por imparidad ante la hipótesis estricta. El segundo momento factorial de F usa las diferencias ordenadas de U y S, todas las de U distintas cuando el grupo es impar, y la suma de Q es $(k-1)(h+1)$ como se declara.

Con grupo de orden par el doblado sigue siendo inyectivo sobre S porque una diferencia de orden dos repetiría el par inverso. En el segundo momento de F se requieren diferencias de S en la imagen doblada, con una representación en S para cada pareja admitida. La pérdida es a lo sumo $dh$ al tener fibras de cardinal d. La banda restante se excluye efectivamente porque $k-1-h>h^2$ y $k-1+h<(h+2)^2$, sin cuadrados de impar intermedios.

## Mejora en igualdad

Si h es par y al menos cuatro, también se descarta $k=(h+1)^2$. Hasta obtener $F\le h+1$ las mismas desigualdades del §4 son estrictas, también en este extremo. Por el presupuesto final, la suma de
$$
  Fm+(h+1-F)Q=(h+1)m+(h+1-F)(F-1)
$$
es a lo sumo h. Un punto con $F\ge1$ exige $m=0$, y uno con $F=0$ exige $m=1$. Así $H-H\subseteq H\cup\{0\}=N$ porque toda diferencia que faltase en N tendría representación única en S y crearía una coincidencia en m. Luego N es un subgrupo. En la unión de cosetas $NS$ se tiene $F=S$, pues $F(s)=1$ para $s\in S$ al no haber progresiones no triviales de longitud tres y $F=0$ en $HS$. Fuera de ella $Q=F-1$ toma valores entre 0 y h.

Para $w\in H$ calcular la diferencia cuadrática
$$
    \sum_x (F(x+w)-F(x))^2
    =2(FF^-(0)-FF^-(w))=2k^2
$$
porque $FF^-=(ke+J-N)^2$ ya que el doblado preserva el subgrupo N. En $NS$ hay contribución $2k$ y en el complemento a lo sumo $2\sum Q^2\le2h(k-1)(h+1)$. Se deduce $k\le h(h+1)$, contradicción.

## Correspondencia formal

[P44Defect](../lean/Erdos/P44Defect.lean) por lectura. La propiedad Sidon formulada por sumas es equivalente a la unicidad de diferencias ordenadas no nulas por cancelación en el grupo y permite sumas con términos repetidos. En holes se cuentan sólo los residuos no nulos cuyo número de representaciones por diferencia es cero, por eso size es exactamente la identidad para h sin restricción de paridad. gap pide el grupo abeliano finito con orden impar, cardinal impar y holes no vacío. Deduce la desigualdad no estricta anunciada, sin suponer tamaño mínimo de tres marcas. F y m son up aplicado a U y down aplicado a S con trasladores H, respectivamente. valuebound cubre paridad, no negatividad y el tope de §3 con alternativa de multiplicador. multiplier usa los momentos dados por las identidades de energía. ending implementa el cierre de §4 por las dos estimaciones del segundo momento factorial. No extiende automáticamente el resultado al grupo par de §5 ni trata igualdad. No repetí la compilación.
