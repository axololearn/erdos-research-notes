# La igualdad también excluye el recubrimiento

29 de diciembre de 2026 UTC. Sugerencia del agente del 153 al revisar de modo independiente [residuos](residuos.md) y su formalización. Ver [dictamen](../review-644-residuos-lean.md). [Revisión independiente de la igualdad](../review-644-igualdad.md). Esta extensión aún no está formalizada.


Con las demás hipótesis basta que
$$
             q(q+1)+q(q-s)u\ge2s(s+1).
$$
Para demostrarlo queda examinar la igualdad. Supongamos que hay cobertura. Entonces las cotas (2), (3) y (4) de [la nota](residuos.md) deben ser igualdades, ya que la diferencia final es cero y el multiplicador de (2) es positivo.

La igualdad en (2) obliga para cada i a $d_i=m-s$ o $d_i=m$. Por tanto, los s puntos excluidos pertenecen todos a los mismos bloques E. El número de tales bloques es $q+2$, pues los elegidos tienen frecuencia $q+1$ y el exceso total es s. Para un elegido x sea $e_x$ el número de bloques de E que lo contienen. La cobertura da $e_x\ge1$. La suma $T_x$ de $z_{xy}-1$ sobre los elegidos y vale
$$
 T_x=qu+s-s(e_x-1).
$$
Si $T_x<qu$, el paso $qT_x\le sT_x+(q-s)qu$ de (3) sería estricto por $s<q$. La igualdad fila por fila exige así $T_x\ge qu$ y $e_x\le2$. Ahora
$$
 \sum_x e_x(e_x-1)=2\sum_x(e_x-1)
   =2\big((q+2)(q+1)u-W\big)
   =2\big((2q+1)u-(q-1)s\big).
$$
La igualdad en (4) exige $p_{ij}\in\{u,u+1\}$ para todo par de bloques distintos. Al restringir ambos índices a E resulta
$$
 \sum_x e_x(e_x-1)\ge(q+2)(q+1)u.
$$
La cota inferior excede el valor previo en $(q-1)(qu+2s)>0$. Esto contradice la cobertura. En particular el rango simultáneo en s se extiende a $u\ge\max(1,q-3)$, porque con $s=q-1$ la diferencia del test vale $q(u-q+3)$ y es mayor si s disminuye. Esta mejora queda fuera de los dos teoremas formales revisados.
