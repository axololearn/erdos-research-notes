module
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.Data.Int.ModEq
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Integer evaluation determinants at a common center and lattice points. -/
@[expose] public section
namespace Erdos.P677Minor
open Matrix Finset
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem subtract (M : Matrix ι ι ℤ) (g : ι → ℤ) (a : ι) (s : Finset ι)
    (ha : a ∉ s) (hr : ∀ i ∈ s, ∀ j, g i ∣ M i j - M a j) :
    (∏ i ∈ s, g i) ∣ M.det := by
  induction s using Finset.induction_on generalizing M with
  | empty => simp
  | @insert i s hi ih =>
    have hia : i ≠ a := fun e => ha (e ▸ mem_insert_self i s)
    choose w hw using hr i (mem_insert_self i s)
    have he : M i + (-1:ℤ) • M a = g i • w := by
      ext j
      simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul,neg_one_mul,← sub_eq_add_neg]
      exact hw j
    have hd := det_updateRow_add_smul_self M hia (-1)
    rw [he,det_updateRow_smul] at hd
    rw [prod_insert hi,← hd]
    apply mul_dvd_mul (dvd_refl _)
    apply ih _ (fun e => ha (mem_insert_of_mem e))
    intro j hj l
    rw [updateRow_ne (show j ≠ i from fun e => hi (e ▸ hj)),updateRow_ne hia.symm]
    exact hr j (mem_insert_of_mem hj) l

theorem minor (x y g : ι → ℤ) (e f : ι → ℕ) (a : ι) (s : Finset ι)
    (ha : a ∉ s) (hx : ∀ i ∈ s, g i ∣ x i - x a)
    (hy : ∀ i ∈ s, g i ∣ y i - y a) :
    (∏ i ∈ s, g i) ∣ (Matrix.of (fun i j => x i ^ e j * y i ^ f j)).det := by
  apply subtract _ g a s ha
  intro i hi j
  apply Int.modEq_iff_dvd.mp
  exact ((Int.modEq_iff_dvd.mpr (hx i hi)).pow (e j)).mul
    ((Int.modEq_iff_dvd.mpr (hy i hi)).pow (f j))

theorem mass (M : Matrix ι ι ℤ) (B : ι → ℕ)
    (hb : ∀ i j, (M i j).natAbs ≤ B i) :
    M.det.natAbs ≤ (Fintype.card ι).factorial * ∏ i, B i := by
  rw [det_apply']
  suffices he : ∀ (s : Finset (Equiv.Perm ι)),
      (∑ σ ∈ s, (↑(Equiv.Perm.sign σ):ℤ) * ∏ i, M (σ i) i).natAbs ≤
      s.card * ∏ i, B i by simpa [Fintype.card_perm] using he univ
  intro s
  induction s using Finset.induction_on with
  | empty => simp
  | @insert σ s hs ih =>
    rw [sum_insert hs,card_insert_of_notMem hs,add_mul,one_mul,add_comm (s.card * _)]
    apply (Int.natAbs_add_le _ _).trans
    apply Nat.add_le_add _ ih
    rw [Int.natAbs_mul,Int.units_natAbs,one_mul,← Equiv.prod_comp σ B]
    have hh : ∀ (S : Finset ι), (∏ i ∈ S, M (σ i) i).natAbs =
        ∏ i ∈ S, (M (σ i) i).natAbs := by
      intro S
      induction S using Finset.induction_on with
      | empty => simp
      | @insert i S hi ih' => rw [prod_insert hi,prod_insert hi,Int.natAbs_mul,ih']
    rw [hh]
    exact Finset.prod_le_prod fun i _ => hb _ _

end Erdos.P677Minor
