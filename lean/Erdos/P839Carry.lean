module
public import Mathlib.Data.Nat.Basic

/-! Transport of the two state coordinates along adjacent carry relations. -/
@[expose] public section
namespace Erdos.P839.Carry

variable {α β γ : Type*}

/-- The same base fibre and two terminal words give the adjacent relation. -/
theorem adjacent (S : β → γ → Prop) (F : β → α) (G : γ → α)
    (R R' : α → α → Prop) (B B' : α → α)
    (onto : ∀ x y, R x y ↔ ∃ a b, S a b ∧ F a = x ∧ B (G b) = y)
    (onto' : ∀ x y, R' x y ↔ ∃ a b, S a b ∧ F a = x ∧ B' (G b) = y)
    (inj : ∀ u v, B u = B v → u = v)
    (inj' : ∀ u v, B' u = B' v → u = v)
    (x y : α) : R x (B y) ↔ R' x (B' y) := by
  rw [onto, onto']
  constructor
  · rintro ⟨a,b,h,hx,hy⟩
    exact ⟨a,b,h,hx,congrArg B' (inj _ _ hy)⟩
  · rintro ⟨a,b,h,hx,hy⟩
    exact ⟨a,b,h,hx,congrArg B (inj' _ _ hy)⟩

def repeatMap (f : α → α) : ℕ → α → α
  | 0 => id
  | n+1 => fun x => f (repeatMap f n x)

variable (R : ℕ → α → α → Prop) (B : ℕ → α → α) {e M : ℕ}
    (step : ∀ l < e, ∀ j, j+1 < M →
      ∀ x y, R l x (B j y) ↔ R (l+1) x (B (j+1) y))

include step

theorem walk (hM : 1 < M) (zero : ∀ x, B 0 x = x) (x y : α) (l : ℕ) (hl : l ≤ e) :
    R 0 x y ↔ R l x (repeatMap (B 1) l y) := by
  induction l with
  | zero => exact Iff.rfl
  | succ l ih =>
    have a := step l (by omega) 0 hM x (repeatMap (B 1) l y)
    rw [zero] at a
    exact (ih (by omega)).trans a

theorem diagonal (x y : α) (l j : ℕ) (hl : l ≤ e) (hj : j+l < M) :
    R 0 x (B j y) ↔ R l x (B (j+l) y) := by
  induction l with
  | zero => exact Iff.rfl
  | succ l ih =>
    exact (ih (by omega) (by omega)).trans (step l (by omega) (j+l) hj x y)

theorem travel (hM : 1 < M) (zero : ∀ x, B 0 x = x)
    (period : ∀ x, repeatMap (B 1) e x = x)
    (x y : α) (j d : ℕ) (hj : j+d*e < M) :
    R 0 x (B j y) ↔ R 0 x (B (j+d*e) y) := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [Nat.succ_mul, ← Nat.add_assoc] at hj ⊢
    have a := walk R B step hM zero x (B (j+d*e+e) y) e (by omega)
    rw [period] at a
    exact ((ih (by omega)).trans (diagonal R B step x y e (j+d*e) (by omega) hj)).trans a.symm

theorem matchState (hM : 1 < M) (zero : ∀ x, B 0 x = x)
    (period : ∀ x, repeatMap (B 1) e x = x)
    (s : α) (origin : R 0 s s) (j v : ℕ) (hj : j < M) (hv : v < M)
    (same : j % e = v % e) (idj : ∀ x, B j x = x)
    (onto : ∃ y, B v y = s) :
    ∃ y, R 0 s y ∧ B v y = s := by
  obtain ⟨y,hy⟩ := onto
  have h (i : ℕ) (hi : i < M) : R 0 s (B (i%e) y) ↔ R 0 s (B i y) := by
    have decomp : i % e + i / e * e = i := by
      rw [Nat.mul_comm]; exact Nat.mod_add_div i e
    have a := travel R B step hM zero period s y (i%e) (i/e) (by omega)
    rwa [decomp] at a
  have a := h j hj
  rw [same, idj] at a
  have b := h v hv
  rw [hy] at b
  exact ⟨y, a.mp (b.mpr origin), hy⟩

end Erdos.P839.Carry
