# Revisión del paso de la esquina a la pareja uniforme

29 de diciembre de 2026 UTC. Relectura independiente por otro agente de [pareja uniforme](600/pareja-uniforme.md) bajo las entradas de [tercio](600/tercio.md), cuya [revisión](review-600-tercio.md) acompaña esta nota. No encuentro objeción que invalide el corolario. Es una comprobación escrita, sin formalización.

Para $t=r-1$, el clonado y $g=o(d)$ dan $\delta(G)/\Delta(G)\ge1/(1+t/2)-o(1)$ porque $\Delta\ge d$. Cada esquina tiene probabilidad proporcional al número de triángulos en ese vértice, entre medio grado y t medios grados. De ahí el cociente inferior $2/(t(t+2))-o(1)$. Como $\min\pi\le1/n$, la elección $\lambda=\min(\gamma,1/(n\max\pi))$ queda entre $\gamma-o(1)$ y $\gamma$. La resta $U-\lambda\pi$ es punto a punto no negativa y su masa al menos un tercio. Al normalizar queda $\nu(x)\le3/n$.

Para el término mixto, si la esquina elegida tiene dos enlaces con el triángulo, una de sus tres aristas da una incidencia contada en W. Cada arista de G aparece en a lo sumo t triángulos. La cota de $\nu$ y $M\ge m/3$ dan el error indicado aun sin independencia interna entre las tres esquinas del triángulo. El número medio de enlaces de la esquina dividido por tres es $\nu R\pi$.

Para las tres muestras de $\nu$, la razón de densidades frente a las uniformes es a lo sumo 27. Integrar $a(x)+a(y)-1$ sobre parejas adyacentes, con la medida producto sin normalizar por p, da $2\mathbb E_\nu a^2-p$. La desigualdad $2p^2-p\le O_r(\eta^{1/8})$ implica lo querido porque si $p\ge1/2$, $2p^2-p=2p(p-1/2)\ge p-1/2$.

Finalmente los tres coeficientes de la mezcla son $\lambda^2,2\lambda(1-\lambda),(1-\lambda)^2$. El término superior a un tercio cuesta sólo $(1-\lambda)^2/6$, y el margen estricto sobrevive por $\gamma>0$ fijo al reducir las supresiones antes de pasar a n grande. Para $r=2$ la constante sin margen es $2/3-1/54=35/54$. Las parejas iguales y adyacentes originales tienen masa conjunta $(1+d)/n=o(1)$, por lo que tampoco consumen el margen final.
