# Verificaciones del argumento por franjas

30 de diciembre UTC. Para [bloques](bloques.md) el módulo [P1146Blocks](../../lean/Erdos/P1146Blocks.lean) demuestra tres hechos. Una permutación con desigualdad unilateral de frontera y error da la cota bilateral al sumar. La desviación respecto de la media se domina por el promedio de las diferencias por parejas. El coste total al refinar una partición es a lo sumo la suma de las cotas de los cambios medios en cada nivel. La elección de los generadores, los cilindros y su unión, el uso de las formas lineales en logaritmos y los resultados previos de expansión quedan en papel.

Desde la raíz se puede ejecutar

```sh
python3 experiments/1146/blocks.py
```

El [programa](../../experiments/1146/blocks.py) calcula la frontera por rotaciones de una máscara. En cada dirección de lectura usa la altura mínima real de los representantes disponibles o el error de los desplazamientos más próximos, con las proporciones calculadas por enteros. Para $2\le k\le4$ recorre todos los subconjuntos del grupo y todas las elecciones de posición, longitud positiva de franja, longitud auxiliar positiva y subconjunto de posiciones fijadas fuera de la palabra. Una consulta con espacio libre encima sólo entra al contar con todos los representantes requeridos. Con espacio debajo, la estimación se comprueba sumando sobre todos los valores de los bits fijados.

Los tamaños pares de 6 a 14 sólo llevan pruebas muestrales con semilla fija. El último ensayo comprueba la distancia entre el mayor generador no trivial y el tamaño del grupo para el ejemplo de §5. Véase la [salida](../../experiments/1146/blocks.txt). Estas cuentas comprueban los factores de las estimaciones finitas. No verifican el paso asintótico.
