# Control del anexo de la partición

29 dic 2026 UTC. Revisé el [anexo](711/particion.md#control-finito-posterior-a-la-revisión), [particion.py](../experiments/711/particion.py) y la función importada de [saltos.py](../experiments/711/saltos.py). Sin objeción invalidante. Ejecuté desde la raíz de investigación la orden indicada con aserciones activas. Las tres líneas fueron

    151 35 13 aristas 60 particiones 72 cargas 31 recorridos [58, 128, 214]
    401 99 17 aristas 329 particiones 80 cargas 30 recorridos [598, 3820, 17688]
    1009 240 97 aristas 1524 particiones 24 cargas 9 recorridos [3030, 43324, 452599]

1. El test de primalidad exige un entero mayor que uno y comprueba todos los divisores hasta la raíz cuadrada entera inclusive. El diccionario de productos es inyectivo en los tres casos, pues los multiplicadores positivos son menores que todos los primos usados. La orientación inicial exige $pt-qu=z$ y excluye primos iguales y multiplicadores con divisor común mayor que uno.
2. El índice de extremo o también selecciona la etiqueta local y $o\mathbin{\mathrm{xor}}1$ la opuesta. Multiplicar a o b en la copia y dividir la etiqueta correspondiente conserva ambas originales. La condición $2|\mathrm{hits}|\ge|\mathrm{star}|$ admite igualdad. Cada partición añade una copia y los nodos vaciados no vuelven a dividirse.
3. Las aserciones en cada orientación verifican la identidad original y la coprimalidad recuperada. En la rama no cargada se comprueba el representante entre uno y el módulo inclusive, correcto también para módulo uno. La tabla de recuperación exige una única aparición de la clave. En la otra rama se carga el extremo opuesto y se verifica a lo sumo una carga por copia antes de quitar la arista en ambas direcciones. La tabla cuenta cargas orientadas.
4. La recursión empieza con productos uno y suma cero. La actualización de C es $C'=Ct+\sigma B$ con B antiguo. Se verifican la ecuación por extremos, la cota de cancelación, la identidad telescópica y el diccionario de recuperación. El recorrido puede retroceder cuando lo admitan los dos filtros de máximo común divisor. El ensayo cuenta recorridos orientados hasta longitud tres. El alcance del anexo especifica correctamente que no prueba los umbrales asintóticos ni ejecuta la poda por grados.
