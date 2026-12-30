# Revisión de las coincidencias del 1200

30 de diciembre UTC. Lectura adversarial de [perfil](1200/perfil.md) §§1–4.

La partida por el peso de W conserva las varianzas cruzadas completas exactamente. Al sumar por pares ordenados queda el término negativo indicado y se paga $4|S|^2/N$, válido para familias y dimensiones variables. En (2) el cambio de medida incorpora $(W-1)/W\le1$ a esa media. La baja concentración en p fijo también se deduce directamente de la criba sobre el complemento de su clase, de tamaño $(1-1/p)N+O(1)$. Los demás primos allí tienen coste total $\le (1-1/p)^2N+o(N)$ por CRT y redondeos. La suma del segundo momento factorial está por tanto separada de cero. En §3 basta usar que ambos últimos factores de $(U)_3$ superan $U/2$ o lo igualan a partir de U igual a cuatro.

En §4 se presupone cobertura completa. Si (4) falla, elegir una sucesión con cociente tendiendo a cero da $D=o(N^{1-3/e})$ y el doble recuento implica $K=1+D+O(\pi(N)/N)$. Con D en (1), la división por $c^2$ cuesta $O((\log N)^2/B^2)$, así que el término D desaparece y el que viene de la raíz queda $O(B^{-2})$. El error de Mertens se toma uniforme porque $\log Y\ge(\log N)/e$ y b se fija. Primero elegir B, luego b, finalmente $C_b$. La división del momento tercero por $c^3T$ absorbe las tres potencias de logaritmo y el término $K^3$ se hace despreciable por $3/e>1$. (4) controla las repeticiones, sin inferencia de la misma tasa para $K-1$. No veo defecto invalidante.

## Diferencias §§1–3

El argumento con el complemento funciona sin hipótesis de coste. El salto a la masa c cuesta a lo sumo medio. Para d uniforme la probabilidad de divisibilidad por cada producto se redondea hacia abajo. Las cuentas de pares usan $2a<\beta$, el segundo momento de pares sólo usa cotas superiores y la clase del teorema chino está contenida entera en B. El traslado a todas las diferencias mediante multiplicadores no nulos módulo r preserva el inicio y los siguientes términos al levantarlos, pues $r-1+(k-1)D<kr$. El paso a $N^{2\beta-1-o(1)}$ es correcto **bajo (B)** con cada $\beta$ fijado de antemano, incluso sin uniformidad en $\eta$. En §3 el truncamiento en masa uno conserva las cotas sobre la masa inicial hasta Y y la masa distinta de cada p. El reemplazo por la pérdida interna en S se justifica antes de usar Cauchy. La conclusión incondicional da exactamente $3-6/e$. Sin objeción.

## Lean

P1200Profile contiene el gasto cuatro por producto con error acotado por uno en pair. En profile, H son las posiciones de multiplicidad al menos dos, D el número total de repeticiones, y la suma del presupuesto de cuadrados de los indicadores es entonces a lo sumo 2D. El error en los productos cruzados se presupone incluso con H en la suma, válido porque el producto es cero fuera. El resultado es la versión escalar previa a dividir por N, sin CRT, paso a vector ni conclusiones posteriores. Corresponde a la nota.

## Perfil §5 y grandes

La desigualdad local separa los tres casos por $W\le T$, $U\le cW$ y resto, donde se usa $U\ge4$. La suma sobre H, la estimación por (1) y los términos diagonales producen exactamente (5). En Lean localBudget y tail cubren la cota por punto y la suma sobre H, formuladas en reales bajo la hipótesis de no negatividad del factorial tercero. En grandes, la multiplicidad alta permite $I^2/h\le I+b(b-1)$ porque ninguna diferencia inferior a N es divisible por dos primos de R. La cota $I\le4h/3$ es suficiente por $a+t<1$. El producto mixto en la región baja cuesta $2LE$ y en la región media ambas diagonales cuestan $O(E)$. La cota inferior de la masa total usa $3/(2e)<t$ correctamente. Sin objeciones.
