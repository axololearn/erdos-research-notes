module
public import Mathlib.GroupTheory.Perm.Sign

/-! Signs of padded rows at a clique of the Johnson graph. -/
@[expose] public section
namespace Erdos.P835.Rows
open Equiv Equiv.Perm
variable {X : Type*} [DecidableEq X] [Fintype X]

/-- First padded slot is the omitted block index, second is the row index.
The remaining values depend only on the unordered pair. -/
structure Frame (X : Type*) where
  a : X
  b : X
  ne : a ≠ b
  row : X → X → Perm X
  first : ∀ u v, u ≠ v → row u v a = u
  second : ∀ u v, u ≠ v → row u v b = v
  other : ∀ u v, u ≠ v → ∀ z, z ≠ a → z ≠ b → row u v z = row v u z

variable (F : Frame X)

omit [Fintype X] in
theorem reverse_row {u v : X} (h : u ≠ v) :
    F.row v u = F.row u v * swap F.a F.b := by
  ext z
  rw [mul_apply]
  by_cases hz : z = F.a
  · rw [hz, swap_apply_left, F.first _ _ h.symm, F.second _ _ h]
  by_cases hz' : z = F.b
  · rw [hz', swap_apply_right, F.second _ _ h.symm, F.first _ _ h]
  rw [swap_apply_of_ne_of_ne hz hz', F.other u v h z hz hz']

theorem opposite {u v : X} (h : u ≠ v) :
    sign (F.row v u) = -sign (F.row u v) := by
  rw [reverse_row F h, sign_mul, sign_swap F.ne, mul_neg_one]

def Uniform (u : X) : Prop :=
  ∀ v w, u ≠ v → u ≠ w → sign (F.row u v) = sign (F.row u w)

theorem no_three {u v w : X} (huv : u ≠ v) (huw : u ≠ w) (hvw : v ≠ w)
    (hu : Uniform F u) (hv : Uniform F v) (hw : Uniform F w) : False := by
  have e := hw u v huw.symm hvw.symm
  rw [opposite F huw, opposite F hvw, ← hu v w huv huw,
    ← hv u w huv.symm hvw, opposite F huv, neg_neg] at e
  have m : (-1 : ℤˣ) * sign (F.row u v) = 1 * sign (F.row u v) := by
    rw [neg_one_mul, one_mul]
    exact e
  have bad := mul_right_cancel m
  exact (by decide : (-1 : ℤˣ) ≠ 1) bad

end Erdos.P835.Rows
