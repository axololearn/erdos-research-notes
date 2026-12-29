# Cuántas compresiones pueden ser excepcionales para un Sidon dado

29 de diciembre de 2026 UTC. La [lectura adversarial por otra IA](../review-864-5.md) no encontró un fallo. Sin revisión humana ni formal. Se utiliza la [ponderación de cuatro posiciones](singer.md) pero no se presupone que D sea algebraico ni siquiera modular. No se deduce una cota para todos los desplazamientos.

## Resultado

Sean v→∞ y D⊂{0,…,v−1} un conjunto de Sidon **entero** de tamaño k∼√v. Si D se da en [0,v], se suprime el extremo v si está presente y se usa la tolerancia α/2 en el conjunto reducido. La pérdida de un elemento o dos signos queda absorbida en αk para v grande y M cambia a lo sumo en uno. Para cada w entero entre 1 y v−1, se consideran las relaciones

    d₁+d₂+d₃−d₄=w−v,     dⱼ en D.

Sea α>0 fijo. Para todos los w excepto o_α(√v) de ellos, cada conjunto R⊂D que toca todas las relaciones satisface

    |R| ≥ (w/(5v)−α) k.                                      (A)

Asimismo si T⊂{±((v−w)/2+d) : d∈D} sólo puede repetir la suma cero, entonces

    2k−|T| ≥ 2(w/(5v)−α) k.                                  (B)

Los recortes pueden depender arbitrariamente de w. El conjunto D se fija antes de contar desplazamientos. Si la mayor amplitud de Fourier no principal de D módulo v es O(v^(1/4)), el número de excepciones es O_α(1), con dependencia también en la constante de Fourier. Más precisamente, si esa amplitud es M, obtenemos O_α(M²/k) excepciones.

En particular, para cualquier ε₀>0 fijo sólo o(√v) de los w≥ε₀v podrían mejorar el coeficiente 2/√3 en la escala de longitud 3v−w, y sólo O(1) en el caso de Fourier indicado. Esto usa la separación estricta y uniforme entre 1−x/5 y √(1−x/3) en ε₀≤x≤1. No se excluye una sola excepción para cada v.

## Dos propiedades de los residuos

Pongamos e_v(x)=exp(2πix/v) y F(j)=Σ_{d∈D} e_v(jd). Sea M=max_{j≠0}|F(j)| en ℤ/v. Cada diferencia no nula módulo v aparece a lo sumo dos veces en D−D, pues sólo puede provenir de dos diferencias enteras distintas. La diferencia cero aparece k veces. Por ortogonalidad,

    Σ_j |F(j)|⁴ ≤ v(k²+2k(k−1)) = O(v²).                     (C)

Se cumple M=o(k), como en los resultados de [Ortega y Prendiville sobre uniformidad de conjuntos de Sidon extremales](https://arxiv.org/abs/2110.13447). Incluimos la justificación elemental en esta normalización. Para una frecuencia no principal j, sea H=⌊v^(3/4)⌋. Entre 0,…,H−1 elegimos un conjunto B de b≥H/6 términos cuyas fases e_v(jx) estén en un arco de longitud angular π/3. Entonces |Σ_{x∈B}e_v(jx)|≥(√3/2)b. Si r(n) cuenta las representaciones enteras en D+B,

    Σ_n r(n)² ≤ kb + b(b−1),

por unicidad de diferencias enteras no nulas de D. En el intervalo de longitud v+H que contiene D+B, la suma de desviaciones cuadráticas de r respecto de kb/(v+H) es o(b²), pues k²∼v y k=o(b). La suma de e_v(jn) en el mismo intervalo tiene módulo a lo sumo H. Por Cauchy,

    |F(j)| · |Σ_{x∈B}e_v(jx)| ≤ o(√v b) + kbH/(v+H) = o(kb),

uniformemente en j. Esto demuestra la afirmación. En particular las posiciones d/v están equidistribuidas.

## Estimación de cortes de tres posiciones

Fijemos una de las cuatro posiciones de la relación modular d₁+d₂+d₃−d₄≡w y llamemos τ el valor exigido de la suma firmada de las otras tres. Para signos σⱼ determinados y frecuencias enteras fijas m₁,m₂, pongamos

    A_m(τ)=Σ e_v(m₁d₁+m₂d₂),

sumando sobre las tres posiciones libres renumeradas que cumplen Σσⱼdⱼ≡τ. Para picos no simultáneos, al menos un factor de la transformada

    F(σ₁j+m₁) F(σ₂j+m₂) F(σ₃j)

es de módulo ≤M. El único pico simultáneo, para v suficientemente grande, ocurre si j=m₁=m₂=0. Denotemos por a_m la constante k³/v en ese caso de frecuencias (m₁,m₂)=(0,0), y cero en las demás. Por Parseval y Cauchy usando (C),

    Σ_τ |A_m(τ)−a_m|² = O(M² v).                               (D)

En detalle, se considera cada una de las tres elecciones posibles del factor menor y se suma el producto de los cuadrados de los dos restantes. Cada una de esas sumas es O(v²) por (C), y Parseval divide entre v.

Para una tolerancia fija η>0 y una lista finita de frecuencias, sea H₀ el conjunto de τ donde alguna desviación de (D) supera ηk. Se incluyen en la lista ambas elecciones de signos necesarias y la frecuencia cero. Se sigue que |H₀|=O_η(M²)=o(v), con dependencia en la lista. Fuera de H₀, los cortes tienen masa k³/v+O(ηk) y sus dos coordenadas libres se pueden integrar contra cualquier familia compacta de funciones continuas con error arbitrariamente pequeño en unidades de k. Se eligen primero aproximaciones trigonométricas finitas y después η. Dentro de H₀, cada corte tiene masa O(k) porque fijar una de las tres posiciones deja una suma o diferencia de otras dos. Para tres signos positivos quedan a lo sumo cuatro parejas ordenadas por suma modular, usando unicidad de sumas enteras. Si hay dos positivos y uno negativo, se fija la posición negativa y se aplica la misma cota.

## Contar desplazamientos malos

Para cada valor fijado d de la posición de signo σ, el corte se evalúa en τ=w−σd. Para γ>0 fijo contamos los w con al menos γk valores de d que envían el corte a H₀. Sean W el número de esos w y E_w la intersección de H₀ con w−σD. Si w y w' son distintos, |E_w∩E_w'|≤2 por el control de diferencias. Por Cauchy para las multiplicidades sobre H₀,

    (Wγk)² ≤ |H₀| (Wk + 2W²).

Como |H₀|=o(k²), resulta W=O_γ(|H₀|/k) para v suficientemente grande. Se hace esto para los dos signos y se unen los conjuntos de excepción. La cota final es O(M²/k)=o(k). Para M=O(v^(1/4)) se obtiene O(1).

## Transferencia al coste de un recorte

Si w/v≤5α, las cotas (A) y (B) son automáticas. En otro caso fijamos ρ pequeño respecto de α y usamos el peso W de la [nota sobre Singer](singer.md), con densidades marginales de cotas 5/(3(1−ρ)) para cada entrada y 5/(1−ρ) para la salida. El soporte compacto y w/v≥5α proporcionan la familia compacta de funciones continuas de dos ángulos que se usa en (D). Los errores que siguen admiten cualquier tolerancia fija θ>0 si la lista de frecuencias y η se eligen en función de θ,ρ,α.

Para cada w no excepcional, salvo γk valores por posición, las cuatro estimaciones de incidencia de esa nota siguen siendo válidas en la forma

    (w/v)² k gⱼ(xⱼ) + O(θk),

para v suficientemente grande. Los valores restantes cuestan en conjunto O_ρ(γk²) por el control trivial de cada corte. La equidistribución uniforme de las posiciones d/v da una masa total ((w/v)³+O(θ)+O_ρ(γ)+o(1))k². Al repartir esa masa, la cota por punto de D en todas las posiciones buenas juntas es [5(w/v)²/(1−ρ)+O(θ)]k, pues las franjas de entrada y salida en el soporte del peso son disjuntas. Eligiendo primero ρ, después θ y γ suficientemente pequeños según α, se deduce (A). Para (B) cada relación exige al menos dos supresiones de signos contando las posiciones con multiplicidad, igual que en la nota de Singer. No se requiere uniformidad de los errores al hacer tender α a cero con v.

## Límite del argumento

Una misma traslación w−σD puede quedar contenida en el conjunto de cortes excepcionales H₀ sin contradecir (D). Incluso una cota O(1) para los w excepcionales no garantiza que ninguno sirva. Para Singer la geometría de las fibras de la ecuación modular descarta esa concentración. Esta prueba por sí sola no suministra tal geometría para conjuntos de Sidon arbitrarios.
