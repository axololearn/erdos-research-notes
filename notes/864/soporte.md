# Ganancia al separar los dos semiejes en la energía centrada

29 de diciembre de 2026 UTC. Refinamiento de la [nota de energía](energia.md) con idénticas hipótesis, normalizaciones y limitaciones. Con [lectura adversarial de otra IA](../review-864-24.md), sin revisión humana ni formal. En esa lectura se propone también un ajuste opcional de las constantes, que no se necesita para la cota aquí escrita.

Con su notación, la conclusión se puede reforzar a
$$
 \liminf E\ge \frac{11}6+\frac{13}{500}=\frac{2789}{1500}.
$$

En efecto, $QA$ está soportada en las posiciones estrictamente positivas, puesto que $f$ sólo está soportada allí. Descomponer el complemento de D por signos, llamando $u,v,w$ a las normas al cuadrado de $QD$ en las posiciones positivas, negativas y en cero, divididas por $k^3$. Poner $d=u+v+w=E-p_{DD}$. Por Cauchy sobre los semiejes,
$$
 k^{-3}|\langle QA,QD\rangle|\le\sqrt{(E-p_{AA})u},
 \qquad
 k^{-3}|\langle QD,QR\rangle|\le 2\sqrt{uv}+w.
$$
La segunda estimación usa que R es el reflejo de D y que Q conmuta con reflejar. Como $2\sqrt{uv}\le u/4+4v$, en lugar de (3) de la nota previa se puede usar
$$
 |p_{AD}-p_{DR}|\le
 \sqrt{(E-p_{AA})u}+4d-15u/4.
$$
Si el límite inferior de E fuera a lo sumo $11/6+13/500$, pasar a una subsucesión que tienda a él y en la cual u también converja. Reutilizando las letras para los límites, se obtiene
$$
 9/40\le\sqrt{(107/60+d)u}+4d-15u/4,\qquad
 0\le u\le d\le L=13/500.
$$
Para d fijo el lado derecho crece con u en este intervalo, pues $(107/60)/(4L)=2675/156>(15/4)^2$. Sustituir $u=d$ da una expresión creciente en d. Su máximo es $\sqrt{(107/60+L)L}+L/4<9/40$, ya que
$$
 (9/40-L/4)^2-(107/60+L)L=1679/2400000>0.
$$
Esto contradice la hipótesis. Se ha probado incluso una desigualdad estricta para la constante indicada. El procedimiento no acota superiormente E.
