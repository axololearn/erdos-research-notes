# Verificación del intercambio y la cuenta de escalas

El [módulo P295](../../lean/Erdos/P295.lean) comprueba la comparación de cardinalidades en un intercambio de prefijos de igual suma, la separación con dos denominadores acotados y una escala entera, el pago por banda, la suma telescópica en una sucesión de bandas malas y el recuento con multiplicidad dos.

La deducción de las hipótesis a partir del primer cruce, la elección de la subfamilia de multiplicidad dos, las estimaciones de altura y el uso del teorema de los números primos siguen en la [demostración escrita](cortes.md). El módulo no enuncia la divergencia pedida en el problema 295.

El [módulo P295Excess](../../lean/Erdos/P295Excess.lean) da una cota para una familia finita por recubrimiento, la solución explícita $f(n+1)\le(n+2) W L^n$ de la recurrencia si $L f(0)\le W$, y la aritmética de los umbrales para el segundo denominador. No deduce las hipótesis de diámetro o altura de los núcleos, ni el teorema de Davis y Codex o el corolario de Gao y Yuan. El argumento analítico de [excepciones](excepciones.md) queda en el manuscrito.

[El módulo P295Packing](../../lean/Erdos/P295Packing.lean) trata la identidad de la parametrización, la divisibilidad del determinante, el coste de una coordenada nula y la combinación numérica de los dos segundos momentos. Comprueba el paso a multiplicidad 10030 a partir de la desigualdad de distancia media y la cota de cardinal por incidencias. No formaliza el corte en Y, la codificación por exponentes, la estimación de entropía ni sus dependencias analíticas. Los cinco controles racionales se reproducen con el [programa](../../experiments/295/ternario.py).
