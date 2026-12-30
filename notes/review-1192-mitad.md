# Lectura independiente del paso a la mitad de la masa

30 de diciembre de 2026 UTC. [Mitad §§4–5](1192/mitad.md), con (2), (5), (6) y las estimaciones de radio como entradas. No encuentro fallo en estas secciones. No he reauditado la prueba de (6).

## 1. Normalización y ecuación

Escribir $r=2b+e$. El coeficiente de $w^{b-j}$ en p es $(-1)^j\binom{b+e}j b!/(b-j)!$, el de la versión mónica de Laguerre. La norma cuadrada $b!(b+e)!$ se obtiene por la integración por partes indicada en [flujo §5](1192/flujo.md), y da $\int\psi_r=1$. Para la ley de $w/r$, a cada longitud fija de camino en la matriz de Jacobi los índices visitados están a distancia acotada de b, incluso alternando las paridades de r. Los tres coeficientes convergen a $1/2,1,1/2$. El momento límite proviene del término constante y es el de $1+\cos\theta$. El paso de momentos a convergencia débil usa tightness por el segundo momento y, para cada momento fijo, integrabilidad uniforme por otro momento par superior. La ley límite compacta es determinada.

En la ecuación de p, el coeficiente de la derivada primera tras dividir por w es $A=(e+1)/w-1$. La eliminación da $q=b/w-A'/2-A^2/4$, exactamente el q indicado. Con $u=q^{-1/4}v$ y $\xi'=\sqrt q$, los dos términos en la derivada primera de v se cancelan y
$$
 u''=q^{3/4}v_{\xi\xi}+\left(5(q')^2q^{-9/4}/16-q''q^{-5/4}/4\right)v.
$$
Esto verifica el signo y las potencias de la perturbación. La fórmula integral con seno tiene norma de error $O_{c,d}(1/r)\sup|v|$ por la longitud $O(r)$. De $\sup|v|\le A_r+O(1/r)\sup|v|$ se obtiene la cota relativa antes de conocer el límite de $A_r$. No se divide por el coseno cerca de sus ceros. El factor $1/(z\sqrt q)=2/\sqrt{z(2-z)}+O(1/r)$ compensa el medio al cuadrar. Para la fase en z se tiene $2r\sqrt q$ y segunda derivada $r^2q'/\sqrt q$. Por partes queda error $O(1/r)$ en un subintervalo fijo. Por consiguiente la masa en ese intervalo es $A_r^2(J+O(1/r))$, con $J>0$ su integral sin la constante del arcoseno. El límite $J/\pi$ justifica dividir y obtener $A_r^2\to1/\pi$ sin hipótesis adicional de acotación.

## 2. Restricción del peso y límites

En (9) los términos de la serie exponencial son no negativos. Sobre el intervalo compacto ampliado, $r\psi_r$ está uniformemente acotada y la pérdida al quitar la condición J es despreciable por el control de todos los términos inferiores en I. Para $k/r\to\alpha$ en el intervalo menor, la probabilidad con peso $W^k/M_k$ se concentra en $W/r\to\alpha$ por los momentos $k,k+1,k+2$, menores que r finalmente. La amplitud truncada es acotada, converge en probabilidad al valor en $\alpha$ y se sustituye también frente al coseno, cuyo módulo es a lo sumo uno. Como $c',d'$ dejan margen, la fase puede prolongarse mediblemente y su derivada tiene el límite no nulo requerido por (6), incluso si $\alpha=c$ o d. El cambio de normalización usa sólo $M_k/k!\to1$.

Si la aproximación no fuese uniforme en los k admitidos se escogería una sucesión de errores separados de cero y una subsucesión con $k/r$ convergente, en contradicción con el límite anterior. La pérdida en extremos de suma por redondeo es $O(1/r)$ para los compactos fijados. Primero se pasa al límite en r, después se agota $(0,1)$ sin requerir uniformidad cuando c tiende a cero. La integral es $1/2$ por simetría. Finalmente $\mathbb E U^2\ge H+(1/2-o(1))L$ y la cota superior de §1 dan el signo y coeficiente escritos.
