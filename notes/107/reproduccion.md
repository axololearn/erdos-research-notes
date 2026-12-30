# Índice de reproducción del turno de pendientes

30 de diciembre de 2026 UTC. Para [celdas libres](celdas-libres.md), [grupos](grupos.md) y el refuerzo de [reemplazo](reemplazo.md) al final de esta página. Las trazas son verificaciones computacionales externas, independientes del [alcance de Lean](lean.md).

## 1. Entradas y entorno

* Descargar el archivo ZIP original de [J. Gwon, Zenodo 25493842](https://doi.org/10.5281/zenodo.25493842) a work/gwon.zip. SHA-256 `576de261f2a30eeaf067dc0dd1e71a16d9aaea344a1f4b9b0d453b28dea2a6eb`. Se leen los JSON como datos.
* Python 3.14.7 sin paquetes adicionales y con aserciones habilitadas. Compilador de los lectores Apple clang++ 21.0.0 con C++17 y `-O3` para arm64-apple-darwin27.2.0. No definir NDEBUG.
* CaDiCaL 3.0.1, ejecutable incluido en Lean 4.37.0 para Darwin aarch64, compilado el 14 de diciembre de 2026 con Apple LLVM 17.0.0. SHA-256 `566694b50b519b5b0125850bb5bf7f5a229b1458fc5733f8622a6818ef0b1316`. No se necesita instalar mathlib. En otra plataforma se puede proporcionar otra ruta a CaDiCaL. Una implementación diferente puede dar otra traza válida.
* Comprobar las [huellas de los fuentes, datos y tablas](../../experiments/107/libres.sha256) desde la raíz del proyecto con `shasum -a 256 -c experiments/107/libres.sha256`.

## 2. Los 184 casos y la extensión a 185

El [índice inicial](../../experiments/107/libres.tsv) enumera exactamente 184 casos. El [índice del tamaño 12](../../experiments/107/libres-12.tsv) añade un caso. Cada fila lleva nombre de base e índices de las posiciones de la celda separados por guiones, número de variables, número de cláusulas, índice de cláusula vacía de la ejecución de referencia, huella SHA-256 del DIMACS y huella SHA-256 de la traza LRAT textual sin filtrar. No se versionan las trazas grandes. El [comprobador](../../experiments/107/comprueba-libres.py) las genera bajo demanda, una por vez, en un directorio temporal.

```sh
solver=work/lean-4.37.0-darwin_aarch64/bin/cadical
python3 experiments/107/comprueba-libres.py work/gwon.zip "$solver"
python3 experiments/107/comprueba-libres.py work/gwon.zip "$solver" --large
```

La primera ejecución comprueba los tamaños hasta once. La segunda incluye todos los anteriores y vuelve a hacer la enumeración hasta dieciséis. Basta la segunda para el resultado ampliado.

El programa vuelve a formar las coordenadas, comprueba las dos expansiones equivalentes de veinte bloques sobre todas las ternas, reconstruye la lista exhaustiva de grupos y exige igualdad de nombres y huellas de fórmulas. Compila los lectores, pide a CaDiCaL salida LRAT textual, exige código 20 y comprueba el filtrado a través de rup.cpp. El filtro no se presupone correcto, ya que el segundo lector empieza en la fórmula original y admite sólo pasos RUP. Si la huella coincide se exige además el mismo número final. La primera reconstrucción completa produjo `184 RUP; 184 exact LRAT matches`. Una coincidencia sólo de huellas sin el control de las inferencias no se usa como prueba.

## 3. Sustituciones con pendiente y supresión de una etiqueta

La [prueba por perfiles](grupos.md) tiene sus instrucciones de reproducción en los §§3–4. La salida de realiza.py permite además el siguiente ensayo sin restricción de celda.

**Proposición.** Para cada una de las ocho realizaciones de 32 de grupos §4, después de borrar cualquier punto, el tipo de orden resultante de 31 puntos no aparece en ningún conjunto de 33 sin siete puntos en posición convexa. Se admite rehacer todas las coordenadas. No se exige conservar el orden de las abscisas.

Usar exactamente la demostración y las restricciones de [reemplazo §1](reemplazo.md), con cada una de las siete tablas inequivalentes en lugar de la de Grenfell. Las ocho tablas tienen abscisas distintas dentro de cada ejemplo como exige el generador. La equivalencia orientada de las dos de 20 permite omitir la segunda. No se deduce la afirmación del censo de celdas libres, pues las dos inserciones ahora son arbitrarias.

| Base | Variables | Cláusulas | Cláusula vacía |
|---|---:|---:|---:|
| catorce |71056|518219|1705159|
| k6_n16 |71056|508337|1916345|
| k6_n17 |71056|517957|1737713|
| k6_n18 |71056|502997|1584224|
| k6_n19 |71056|536366|2310386|
| k6_n19_shrink_test |71056|499359|1825550|
| k6_n20 |71056|510724|1674951|

Desde la raíz, para cada q, con la ruta del solucionador definida antes

```sh
D=work/107d
mkdir -p "$D"
python3 experiments/107/realiza.py work/gwon.zip "$D"
clang++ -std=c++17 -O3 experiments/107/filtra.cpp -o "$D/filtra"
clang++ -std=c++17 -O3 experiments/107/rup.cpp -o "$D/rup"
q=k6_n16
python3 experiments/107/replace.py "$D/$q.txt" >"$D/$q-del.cnf"
"$solver" -q --lrat --no-binary "$D/$q-del.cnf" "$D/$q-del.lrat"
set -o pipefail
"$D/filtra" "$D/$q-del.cnf" "$D/$q-del.lrat" | "$D/rup" "$D/$q-del.cnf" /dev/stdin
```

En las siete instancias se comprobó la refutación filtrada. Las primeras ejecuciones con límite de 55 segundos para 17, 19, 20 y catorce quedaron indeterminadas y se repitieron con un límite mayor. Sólo se han tabulado las ejecuciones completas.

[Huella de cada DIMACS y traza](../../experiments/107/borrados.tsv), con el límite de segundos de cada ejecución completa. La versión sin límite evita depender de la velocidad de la máquina.

## 4. Verificación final de la extensión

En la corrida con `--large` se obtuvo `185 RUP; 185 exact LRAT matches`. La enumeración de los grupos hasta dieciséis también se ejecutó aparte y se cotejó la huella de todas las fórmulas con la unión de los dos índices.
