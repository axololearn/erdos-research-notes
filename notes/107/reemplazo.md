# Borrar un punto y añadir dos con libertad de realización

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Prueba computacional fuera de Lean.

**Proposición.** Sea P la [tabla 2 de Grenfell y colaboradores](https://hexagonmath.org/pdf/2612.08913#page=8), transcrita en [treinta-dos.txt](../../experiments/107/treinta-dos.txt). Si 31 de los 33 puntos de una configuración plana en posición general tienen el tipo de orden de P privado de alguna de sus 32 etiquetas, hay un heptágono convexo. Se admite una reflexión global. Sólo se conservan las orientaciones de las ternas supervivientes, sin necesidad de conservar abscisas, orden de proyección ni pendientes.

En [celdas](celdas.md) se fijaban las coordenadas y se contaban varios heptágonos. [Martini](https://erdosproblemaday.com/submission/bfwk69) fijaba un subconjunto particular de signos al extender una base de 32. Aquí se permite reubicar cualquier punto y añadir otro, con todas las demás etiquetas deformables. No se resuelve el caso general.

## 1. Condiciones necesarias

Numerar las etiquetas antiguas por abscisa inicial y añadir U,V al final. [replace.py](../../experiments/107/replace.py) selecciona exactamente una etiqueta borrada. Para cada terna mixta crea una variable de orientación positiva en orden de etiquetas. La función sym aplica el signo de la permutación. Las cláusulas geométricas se desactivan si falta alguna etiqueta implicada.

Fijar un centro antiguo a superviviente. Multiplicar cada vector hacia otro antiguo b por el signo de b−a. En la realización inicial quedan en el semiplano derecho y se ordenan por pendiente. En la nueva realización el determinante entre dos vectores normalizados conserva su signo pues es el de la terna multiplicado por ambos signos fijados. El primero del orden ve todos los siguientes a ángulos estrictamente entre cero y media vuelta y entre ellos las comparaciones se conservan. Para cada punto nuevo k los signos de los determinantes de estos vectores con el vector hacia k cambian pues a lo sumo una vez. Cada variable dir elige una dirección de monotonía, con ambas permitidas para una secuencia constante.

En cuatro puntos ordenados los cofactores alternados de la matriz de coordenadas homogéneas dan los coeficientes de su dependencia afín. No pueden tener el mismo signo, pues suman cero. El producto de las cuatro orientaciones es negativo si y sólo si uno queda dentro del triángulo de los otros tres. La variable bad se define por esa tabla de verdad. Con dos nuevos se excluyen los dos patrones alternados de orientaciones. Con uno nuevo se exige que éste esté en el semiplano interior de al menos un lado del triángulo antiguo, pues sus coordenadas baricéntricas suman uno.

En cada quíntupla con los dos nuevos se toma como origen cada uno de sus puntos. Para los cuatro vectores restantes vale
$$[a,b][c,d]-[a,c][b,d]+[a,d][b,c]=0,$$
donde los corchetes son determinantes. Los tres sumandos con sus signos no tienen todos el mismo signo. Los productos de signos variables se definen con cuatro cláusulas. Las definiciones de productos y bad incluso en cuaternas con la etiqueta ausente son inocuas, pues se pueden elegir las orientaciones ausentes arbitrariamente y calcular sus auxiliares por esas mismas definiciones.

Finalmente walk añade etiquetas en orden creciente y comprueba todas las cuaternas antiguas al incorporar su última etiqueta. Para cada subconjunto convexo de tamaño cinco o seis se completa hasta siete con los nuevos de todas las formas posibles. Se exige una cuaterna mixta mala o una etiqueta borrada, pues una familia en posición general sin cuaterna mala es convexa por Carathéodory. Toda configuración hipotética sin heptágonos daría por tanto una asignación.

## 2. Certificado

Desde la raíz con CaDiCaL 3.0.1, que devuelve 20 por insatisfacibilidad, ejecutar por separado

```sh
mkdir -p work/107b
python3 experiments/107/replace.py experiments/107/treinta-dos.txt >work/107b/gp.cnf
work/lean-4.37.0-darwin_aarch64/bin/cadical -q --lrat --no-binary work/107b/gp.cnf work/107b/gp.lrat
clang++ -O3 -std=c++17 experiments/107/rup.cpp -o work/107b/rup
work/107b/rup work/107b/gp.cnf work/107b/gp.lrat
```

La fórmula tiene 71 056 variables y 525 622 cláusulas, SHA-256
`23314cb4418e17de3742cca5c1e4d4f45e21db71e9888f332939226d63d167c3`.
La traza local con límite de 40 segundos tiene SHA-256
`71153c1d641fc0453c82ef80e72795f9727411553e9d4a5e3cf3263ec14c00c6`.
El verificador independiente por propagación devuelve `RUP, empty clause at 1821115`. El límite de tiempo no se necesita para repetir la prueba. Sólo el certificado completo es concluyente.
