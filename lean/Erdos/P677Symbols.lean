module
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Tactic.Abel
public import Mathlib.Algebra.Field.Basic
public import Mathlib.Tactic.FieldSimp

/-! Extension of prescribed symbols by a generalized inverse. The last two lemmas
isolate the large-prime cancellation and the local reciprocity identity. -/
@[expose] public section
namespace Erdos.P677Symbols
open Matrix
abbrev F := ZMod 2

theorem twice {ι κ : Type*} (A : Matrix ι κ F) : A + A = 0 := by
  ext i j
  exact (show ∀ z : F, z+z = 0 by decide) (A i j)

section Linear
variable {ι κ : Type*} [Fintype ι] [Fintype κ]
theorem symmetric (L B : Matrix ι κ F) (S : Matrix κ ι F)
    (hb : B * (S * L) = B) (ht : Bᵀ * L = Lᵀ * B) :
    ∃ Y : Matrix ι ι F, Yᵀ = Y ∧ Y * L = B := by
  let Y := B * S + Sᵀ * Bᵀ + Sᵀ * (Lᵀ * B) * S
  refine ⟨Y, ?_, ?_⟩
  · unfold Y
    simp only [transpose_add,transpose_mul,transpose_transpose, ht, Matrix.mul_assoc]
    abel
  · unfold Y
    simp only [Matrix.add_mul, Matrix.mul_assoc,hb,ht]
    rw [add_assoc,twice,add_zero]

theorem extension (L T : Matrix ι κ F) (S : Matrix κ ι F) (X₀ : Matrix ι ι F)
    (hl : L * (S * L) = L) (ht : T * (S * L) = T)
    (he : Lᵀ * T + Tᵀ * L = Lᵀ * (X₀ + X₀ᵀ) * L) :
    ∃ X : Matrix ι ι F, X * L = T ∧ X + Xᵀ = X₀ + X₀ᵀ := by
  let B := T + X₀ * L
  have hb : B * (S * L) = B := by
    unfold B
    rw [Matrix.add_mul,ht,Matrix.mul_assoc,hl]
  have hf : Bᵀ * L = Lᵀ * B := by
    unfold B
    simp only [transpose_add,transpose_mul,Matrix.mul_add,Matrix.add_mul,Matrix.mul_assoc] at he ⊢
    have hr : Tᵀ * L = Lᵀ * (X₀ * L) + Lᵀ * (X₀ᵀ * L) + Lᵀ * T := by
      rw [← he,add_comm,← add_assoc,twice,zero_add]
    rw [hr]
    calc
      _ = Lᵀ * T + Lᵀ * (X₀ * L) + (Lᵀ * (X₀ᵀ * L) + Lᵀ * (X₀ᵀ * L)) := by abel
      _ = _ := by rw [twice,add_zero]
  obtain ⟨Y,hy,hyl⟩ := symmetric L B S hb hf
  refine ⟨X₀ + Y, ?_, ?_⟩
  · rw [Matrix.add_mul,hyl]
    unfold B
    rw [add_comm T,← add_assoc,twice,zero_add]
  · rw [transpose_add,hy,add_add_add_comm,twice,add_zero]

def change (K C : Matrix ι ι F) := K * C + C * K + C

theorem involution (K C : Matrix ι ι F) (hk : K * K = 0) :
    change K (change K C) = C := by
  unfold change
  simp only [Matrix.add_mul,Matrix.mul_add,Matrix.mul_assoc,hk,Matrix.mul_zero]
  rw [← Matrix.mul_assoc K K C,hk,Matrix.zero_mul]
  calc
    _ = (K * (C * K) + K * (C * K)) + (K * C + K * C) + (C * K + C * K) + C := by abel
    _ = C := by simp only [twice,zero_add]
end Linear

variable {K : Type*} [Field K]
theorem symbol (h : K → K → F)
    (sym : ∀ a b, h a b = h b a)
    (bil : ∀ a b c, a ≠ 0 → b ≠ 0 → c ≠ 0 → h a (b*c) = h a b + h a c)
    (norm : ∀ a, a ≠ 0 → h a (-a) = 0)
    (stein : ∀ a, a ≠ 0 → 1-a ≠ 0 → h a (1-a) = 0)
    {s t : K} (hs : s ≠ 0) (ht : t ≠ 0) (hst : s-t ≠ 0) :
    h s (-t) = h (t/s) (s-t) := by
  have hx := div_ne_zero ht hs
  have he : s-t = s*(1-t/s) := by field_simp
  have hy : 1-t/s ≠ 0 := fun e => hst (by rw [he,e,mul_zero])
  have hf : -t = -s*(t/s) := by field_simp
  rw [he,hf,bil _ _ _ hs (neg_ne_zero.mpr hs) hx,norm _ hs,
    bil _ _ _ hx hs hy,stein _ hx hy,zero_add,add_zero,sym]

end Erdos.P677Symbols
