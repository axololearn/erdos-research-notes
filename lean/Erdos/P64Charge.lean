module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith

/-! Budget along all branches of the decomposition in centro.md. -/
@[expose] public section
namespace Erdos.P64.Charge

/-- Input mass, remaining budget per point, terminal mass,
    removed mass, total charges. -/
inductive Tree : ℝ → ℝ → ℝ → ℝ → ℝ → Prop
  | stop (m p : ℝ) (hm : 0 ≤ m) (hp : 0 ≤ p) : Tree m p m 0 0
  | cut {m x y p l l' r r' c c' : ℝ} (mass : m ≤ x + y)
    (left : Tree x p l r c) (right : Tree y p l' r' c') :
    Tree m p (l+l') (r+r') (c+c')
  | restart {m x p q l r c : ℝ} (mass : x ≤ m) (rate : q ≤ p)
    (rest : Tree x q l r c) :
    Tree m p l (r+(m-x)) (c+(p-q)*m)

theorem total {m p l r c : ℝ} (t : Tree m p l r c) :
    0 ≤ p ∧ m ≤ l + r ∧ c ≤ p * (l + r) := by
  induction t with
  | stop m p hm hp =>
    exact ⟨hp, by linarith, by simpa using mul_nonneg hp hm⟩
  | cut h _ _ il ir =>
    refine ⟨il.1, by linarith [il.2.1,ir.2.1], ?_⟩
    linarith [il.2.2,ir.2.2]
  | @restart m x p q l r c hm hq _ ih =>
    refine ⟨le_trans ih.1 hq, by linarith [ih.2.1], ?_⟩
    have a := mul_le_mul_of_nonneg_left ih.2.1 (sub_nonneg.mpr hq)
    have b := mul_le_mul_of_nonneg_left hm ih.1
    linarith [ih.2.2]

theorem good_mass {n l c g b e : ℝ}
    (low : n - c ≤ l) (cost : 100 * c ≤ e * n)
    (hn : 100 ≤ e * n) (he : 0 ≤ e) (he' : e ≤ 1)
    (pot : e * (l-g) / 2 - b * g ≤ 2 + c) :
    e * n ≤ (4*b + 2*e) * g := by
  have ec := mul_le_mul_of_nonneg_left low he
  have cn : 0 ≤ c ∨ c < 0 := le_or_gt 0 c
  rcases cn with h|h
  · have a := mul_le_mul_of_nonneg_right he' h
    linarith
  · have a := mul_nonpos_of_nonneg_of_nonpos he h.le
    linarith

end Erdos.P64.Charge
