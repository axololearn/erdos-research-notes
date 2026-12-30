# Control de la cantidad de primos grandes en el período

30 de diciembre de 2026 UTC. Leí [soporte](273/soporte.md) y las entradas de escalera y celdas sobre compresión. Repetí bases.py con Python optimizado, obteniendo 49 con máximos 28,27,16,18,9 y 52 con 40,20,24,12,6. La normalización por traslación deja un residuo módulo doce tras fijar la paridad de la clase módulo seis. Los dos ajustes restantes son independientes por coprimalidad de cuatro y tres. El paso de 28 a 31 basta, pues $31-27-16+12=0$. Las demás diferencias mixtas se verifican en los cinco sitios de la tabla. Los divisores pares de éstos no añaden más excepciones.

En (1), el factor anterior de dos y tres contribuye $C(t)$ a la suma sobre múltiplos. Los otros primos aportan la probabilidad de que cada exponente alcance la divisibilidad exigida, exactamente el producto de los factores usados en A. En (2) la etapa de q opera sobre prefijos fijos, con cota de átomo uniforme por unidad de longitud. No se intercambian máximos de clases incompatibles al aplicar escalera. La truncación de frecuencias se justifica en el borde final por suma telescópica y la columna de impares da cero. Aunque se hayan pagado por separado todas las clases iniciales externas a 144, medir (2) sobre todos los sitios que dejó 144 sólo aumenta el gasto. En (3) se descuenta $F\min(z,\delta_q)$ con ambos factores minorados y (4) se obtiene incluso sin los ahorros E porque se vuelven a tomar uniformes todos los primos pendientes.

El redondeo de init favorece la cobertura, incluyendo el truncamiento hacia cero de las dos pequeñas frecuencias. En extend se conserva la tabla completa hasta B por factorización única y cada entrada se redondea por abajo, salvo la cota de masa total que va por arriba. En price, se indexan antes de cada llamada los divisores padres necesarios, que siempre están presentes. La acumulación por un primo visita esos padres antes de los hijos. Los empates en el descuento, la prueba adicional en dos tercios y el sesgo al escoger la opción no introducen una optimización que requiera certificar el máximo. Una sola elección que sobreviva es suficiente. Al agotarse los primos hasta B, done con B es conservador.

Recompilé distinct.cpp con C++17, -O3, -fsanitize=undefined y -fno-sanitize-recover=all. Sin incidencias se obtuvieron las salidas

```
6 5 0 1689 2674 18877136 0
6 5 1 996 1351 8709358 0
6 4 2 907 1327 9189636 0
```

La consecuencia sobre nueve factores distintos requiere incluir el caso en que el tres no divide el período inicial. En esa situación todos los módulos son pares y congruentes a uno módulo tres. En el conjunto P de a lo sumo siete factores mayores que tres, se tiene
$$
 \sum_d1/d=\tfrac12\left(\prod_{p\in P}\frac p{p-1}
 -\tfrac13\prod_{p\in P}\frac p{p-\chi_3(p)}\right)<1,
$$
sumando sobre todos los pares de esa clase de soporte permitido. El primer producto se acota por 2.038 y el segundo por abajo por $1/2$ usando los siete primeros primos desde cinco. La desigualdad excluye la cobertura.

El §5 actualizado también pasa con ocho. Los dos productos extremales son 2.11040958… y .51587789…, dando .96922515 por exceso.

## Adenda sobre siete factores mayores que tres

La versión de cinco filas de bases.py devuelve $(7816,7560,7192,1840)$ y mínimos $(7,6,12,8)$ por orden de índice. El corte en 61 se justifica por las seis bajas máximas y la quinta fila es la cota trivial restante. Las diferencias mixtas son todavía no negativas en las dos filas nuevas, con $39-27-24+12=40-36-16+12=0$. En §1 se debe leer «cinco filas» en lugar de «tres filas» en esa indicación.

El crédito sólo se usa al pasar por cinco con distorsión y recorte triviales, sobre los cuatro módulos $10,30,40,60$ que siguen en la tabla por primalidad de sus sucesores. El descuento cobrado ya estaba previsto a precio de la capacidad $C(d)/5$, de modo que la reducción a $c_d/720$ no se duplicó. En ausencia del cinco no se reclama. Recompilé con los mismos sanitizadores y repetí las cinco entradas de §4, con todas las salidas idénticas a la nota. En la nueva §5 para nueve factores obtuve $1.0070855$ por exceso antes de retirar $1/64$. No encontré objeción de fondo al refuerzo.

## Adenda sobre cubo

La reserva de [cubo](273/cubo.md) conserva el uso de la alineación antes de cubicar y exige paridad a cada cofactor. Así aparece $\nu_2$ en vez de $\nu_2+1$. Recalculé el cúbico de la parte positiva por la factorización indicada, los terceros momentos $13$ y $33/4$, y el coeficiente $2/3$ de $2^{-48}$ en la suma geométrica de §2. El salto descendente con el factor $1+11/p$ sólo grava términos ya procesados.

En cubic.cpp el argumento M parte de $1000\cdot429/4$. factor y reserve redondean por exceso. La poda done cubre cualquier número menor de nuevos primos, pues calcula por exceso cada coste uniforme y el producto de los factores restantes. En particular la reserva en la raíz sola es mucho menor que el saldo inicial, incluso sin primos intermedios. Cada corte justo tras añadir un primo tiene su comparación estricta incluso en la última etapa. Recompilé con C++17, -O3, -fsanitize=undefined y -fno-sanitize-recover=all. Las cinco entradas de §4 dieron literalmente la tabla consignada, con reserve 153101 y sin fallos. No encuentro laguna en la extensión.
