"""Cotas aritméticas de notes/644/rango-afin.md. Requiere z3-solver.

Las restricciones dejan libres los enteros en todo su rango. Esto no
formaliza los pasos de álgebra lineal ni la reducción a los parámetros.
"""

from z3 import And, If, Ints, Not, Solver, sat, unsat


def check(label, hypotheses, *conclusions):
    solver = Solver()
    solver.add(*hypotheses)
    if solver.check() != sat:
        raise RuntimeError(f"Hipótesis sin testigo en {label}")
    for i, claim in enumerate(conclusions, start=1):
        result = solver.check(Not(claim))
        if result != unsat:
            evidence = solver.model() if result == sat else solver.reason_unknown()
            raise RuntimeError(f"{label}, {i}: {claim}\n{evidence}")
    print(f"{label}: {len(conclusions)} cotas sin contraejemplo")


def check_threshold():
    k, j = Ints("k j")
    t, w, R = (3*k + 6)/4, k+j, (k-13)/4 + 1
    # 52n <= 93k, n = w + t.
    check("Corte de rango", [k >= 1, j >= 0, 52*(w+t) <= 93*k],
          104*j <= 4*k-78, k >= 20, R >= 1, R <= t,
          w >= R+1, 52*(w+R) <= 67*k, k-15 < 4*R)
    if not (67**67 < 2**15 * 65**65 and 65 > 2 * 2**5):
        raise RuntimeError("Falló el contraste de entropía o de su pendiente")
    print("Tangente de entropía: dos comparaciones enteras verificadas")


def check_packing():
    # Se prueban las desigualdades necesarias para un supuesto primer fallo.
    M, x = Ints("M x")
    check("Pieza pequeña", [M >= 1, x >= 1, 2*x <= M], 6*M-6*x >= 3*M)
    check("Pieza grande", [M >= 1, 2*x > M, x <= M],
          6*x > 3*M, 2*(2*M-2*x)+3*x >= 3*M)


def check_labels():
    k, r, d, j, h, b, p, pp = Ints("k r d j h b p pp")
    t, w, n = (3*k+6)/4, k+j, k+j+(3*k+6)/4
    main = [r >= d, d >= 0, k >= 4*r+13, j >= 0]
    check("Separación y proyección", main,
          t >= 7, r+1 < t, n-r-1 >= 3*(r+1)+1,
          n-5*r-7 > 0, 2*t-5*r-4 > r+1,
          n-5*r+3*d-4 >= 3*(d+2)+1, 3*(r-d)+2*d+6 < t,
          n-3*r+d-4 >= w+d+3, r-d < w)
    u = w-h
    q, qp = u+u%2, (u+3)/4*4
    M = r-d+1
    bounds = main + [h >= 0, b >= h, b <= 3*(r-d), h <= r-d, h <= j,
                     p >= 0, pp >= p, p <= d+1, pp <= d+3,
                     k+p <= q, k+pp <= qp, (k+p)%2 == 0, (k+pp)%4 == 0]
    size = n-b-p-pp
    check("Reservas", bounds, size >= 3*(d+1)+1, u >= k, q >= d,
          qp >= q, qp <= size-d, 4*size >= 7*k-12*r+8*d-16, size >= 6*d+3)
    # Guardar cuatro veces cada multiplicidad para evitar redondear por defecto.
    mult = [4*(n-h)-7*k-2*p-pp, k+pp, k+pp, k+2*p-pp,
            k-2*p-pp, k+pp, k+pp, k+2*p-pp]
    targets = [0, k+p, k+p, k+pp, k, k, k, k]
    check("Etiquetas", bounds,
          *(And(x >= 0, x%4 == 0) for x in mult),
          sum(mult) == 4*(n-h), mult[0] >= pp-9, mult[4] > pp,
          *(sum(mult[c] for c in range(8) if bin(c & a).count("1")%2)
            == 4*targets[a] for a in range(1,8)))
    # La división entera de Z3 redondea hacia abajo incluso con signo negativo.
    ell = If(pp <= 9, 0, (pp-6)/4)
    consumption = [0]*8
    for v, w0, diff, count in [
        (0,2,2,ell), (4,6,2,ell),
        (1,3,2,(d-2*ell+1)/2), (5,7,2,(d-2*ell)/2),
        (6,7,1,(d+1)/2), (2,3,1,d/2),
        (2,5,7,(d+1)/2), (6,1,7,d/2)
    ]:
        if v ^ w0 != diff:
            raise RuntimeError("Diferencia de etiquetas incorrecta")
        consumption[v] += count
        consumption[w0] += count
    charges = [0, 2*pp+4*M, 4*M, 2*p+4*M]*2
    check("Capacidades", bounds, 2*ell <= d, 4*ell <= pp,
          4*ell >= pp-9, k-4*M >= 4*d+9,
          *(consumption[i] == [ell, d-ell, d+ell, d-ell][i%4]
            for i in range(8)),
          *(4*consumption[i]+charges[i] <= mult[i] for i in range(8)))


if __name__ == "__main__":
    check_threshold()
    check_packing()
    check_labels()
