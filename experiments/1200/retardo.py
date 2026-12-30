"""Integer certificate of a supersolution. Floats only propose a mesh."""
H = 2000
D = 10000
U = 19999  # scaled by D
L = 9999   # scaled by D
S = 10**14
Y = [S]*(H+1)


def check(test):
    if not test:
        raise ValueError("failed comparison")


def dominates(num, den, t):
    """num/den ≥ (t/D)^(73/50)/((t-D)/D)^(123/50)."""
    check(num > 0 and den > 0 and t > D)
    return num**50*(t-D)**123 >= (D*den)**50*t**73


check(D % H == 0)
for i in range(H, 10*H):
    t = U + i*(D//H)
    step = 2 + int(Y[i-H] * (t/(t-D))**1.46 * D**2 / ((t-D)*L*H))
    check(dominates(L*step*H, D*Y[i-H], t))
    check(step < Y[i])
    Y.append(Y[i]-step)

T = U + 10*D
check(dominates(2*L*Y[-1]*T**2, (T+D)**3*Y[-1-H], T))
check(2*L*(T-D)**5 >= D*T**5)
print(Y[-1-H], Y[-1], len(Y))
