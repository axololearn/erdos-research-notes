module
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.Degree.Lemmas
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Chebyshev.Basic

/-! Finite angle bounds from polynomial interpolation and two elementary counts. -/
@[expose] public section
namespace Erdos.P982Grid
open Polynomial Finset

theorem orbit {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (f : K ≃+* K) (r : K) (p d : ℕ) (hp : 1 < p) (hd : 0 < d)
    (hr : 0 < r) (hu : r ≠ 1) (hf : (⇑f)^[d] r = r) :
    f r ≠ r^p := by
  intro h
  have it (n : ℕ) : (⇑f)^[n] r = r^(p^n) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Function.iterate_succ_apply', ih, map_pow, h, ← pow_mul, pow_succ', Nat.mul_comm]
  have high : 1 < p^d := one_lt_pow₀ hp hd.ne'
  rw [it] at hf
  rcases lt_or_gt_of_ne hu with hl | hg
  · have ht : r^(p^d) < r^1 := pow_right_strictAnti₀ hr hl high
    rw [hf,pow_one] at ht
    exact lt_irrefl _ ht
  · have ht : r^1 < r^(p^d) := pow_lt_pow_right₀ hg high
    rw [hf,pow_one] at ht
    exact lt_irrefl _ ht

theorem interpolate {K : Type*} [Field K] (P : K[X]) (A : Finset K) (r c t b : K)
    (hr : r ≠ 0) (ht : t ≠ 0) (hp : 0 < P.natDegree)
    (hne : t ≠ r^P.natDegree)
    (eq : ∀ x ∈ A, P.eval (r*x+c) = t * P.eval x + b) :
    A.card ≤ P.natDegree := by
  by_contra! h
  have hl : (C r * X + C c).natDegree = 1 := by
    rw [natDegree_add_C,natDegree_C_mul hr,natDegree_X]
  have hL : (C r * X + C c).leadingCoeff = r := by
    rw [leadingCoeff_add_of_degree_lt' (degree_lt_degree (by
      rw [natDegree_C_mul hr,natDegree_X,natDegree_C]; exact Nat.zero_lt_one)),
      leadingCoeff_mul,leadingCoeff_C,leadingCoeff_X,mul_one]
  have hR : (C t * P + C b).leadingCoeff = t * P.leadingCoeff := by
    rw [leadingCoeff_add_of_degree_lt' (degree_lt_degree (by
      rw [natDegree_C_mul ht,natDegree_C]; exact hp)), leadingCoeff_mul, leadingCoeff_C]
  have he : P.comp (C r*X+C c) = C t*P+C b := by
    apply eq_of_natDegree_lt_card_of_eval_eq' _ _ A
    · intro x hx
      simpa only [eval_comp, eval_add, eval_mul, eval_C, eval_X] using eq x hx
    · simpa only [natDegree_comp,hl,mul_one,natDegree_add_C,natDegree_C_mul ht,max_self] using h
  have hh := congrArg leadingCoeff he
  rw [leadingCoeff_comp (by omega : (C r*X+C c).natDegree ≠ 0),hL,hR,mul_comm] at hh
  have hn : P.leadingCoeff ≠ 0 := leadingCoeff_ne_zero.mpr (by
    intro heq; rw [heq,natDegree_zero] at hp; omega)
  exact hne (mul_right_cancel₀ hn hh.symm)

theorem two_directions {ι K : Type*} [DecidableEq K] (S : Finset ι) (u : ι → K)
    (m : ℕ) (h : (S.image u).card ≤ m)
    (h2 : ∀ x ∈ S.image u, (S.filter (fun z => u z = x)).card ≤ 2) :
    S.card ≤ 2*m := by
  classical
  let T := S.image u
  have hs : S ⊆ T.biUnion (fun x => S.filter fun z => u z = x) := by
    intro a ha
    exact mem_biUnion.mpr ⟨u a, mem_image_of_mem u ha, mem_filter.mpr ⟨ha,rfl⟩⟩
  apply le_trans (card_le_card hs)
  apply le_trans card_biUnion_le
  apply le_trans (sum_le_sum h2)
  simp only [sum_const, smul_eq_mul]
  rw [mul_comm]
  exact Nat.mul_le_mul_left _ h

theorem overlap {α : Type*} [DecidableEq α] {A B C : Finset α} (h : B ⊆ A) (g : C ⊆ A) :
    B.card+C.card ≤ A.card+(B∩C).card := by
  have := card_le_card (union_subset h g)
  have := card_inter_add_card_union B C
  omega

theorem first {α : Type*} [DecidableEq α] {A B C : Finset α}
    (h : B ⊆ A) (g : C ⊆ A) (ha : A.card=16) (hb : 11 ≤ B.card) (hc : 11 ≤ C.card) :
    6 ≤ (B∩C).card := by
  have := overlap h g
  omega

theorem missing {a s J H R N : ℤ}
    (h : H+N+R=a*s) (hn : N ≤ J) (hr : R ≤ s*(s-1)) (ht : 2*R ≤ s*(s-1)+N) :
    a*s-J-min (s*(s-1)) ((s*(s-1)+J)/2) ≤ H := by
  omega

theorem mean {a s H J : ℤ} (ha : 4*(s-1)<a) (hs : 0<s) (hj : 2*J ≤ a*(s-1))
    (h : a*s-J-s*(s-1) ≤ H) : a*s < 4*H := by
  have := mul_lt_mul_of_pos_left ha hs
  nlinarith

theorem grid {a M L : ℤ} (ha : 0<a) (h : a<2*L) (hl : L≤a) (hM : 0<M)
    (he : M*L ≤ a^2+(a-L)^2) : 2*M < 5*a := by
  have h₁ := mul_lt_mul_of_pos_left h hM
  have h₂ := mul_self_le_mul_self (by linarith : 0 ≤ 2*(a-L)) (by linarith : 2*(a-L) ≤ a)
  apply lt_of_mul_lt_mul_left _ ha.le
  nlinarith


theorem angular_bound {ι K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    [DecidableEq K] (f : K ≃+* K) (S : Finset ι) (u : ι → K)
    (r c : K) (p d : ℕ) (hp : 1 < p) (hd : 0 < d)
    (hr : 0 < r) (hu : r ≠ 1) (hf : (⇑f)^[d] r = r)
    (h2 : ∀ x ∈ S.image u, (S.filter (fun z => u z = x)).card ≤ 2)
    (hx : ∀ i ∈ S, f (u i) = (Chebyshev.T K (p : ℤ)).eval (u i))
    (hy : ∀ i ∈ S, f (r * u i+c) = (Chebyshev.T K (p : ℤ)).eval (r * u i+c)) :
    S.card ≤ 2*p := by
  let P := Chebyshev.T K (p : ℤ)
  have hg : P.natDegree = p := by simp [P]
  have hf0 : f r ≠ 0 := (map_ne_zero f).mpr hr.ne'
  have neq : f r ≠ r^P.natDegree := by
    rw [hg]
    exact orbit f r p d hp hd hr hu hf
  apply two_directions S u p _ h2
  have le := interpolate P (S.image u) r c (f r) (f c) hr.ne' hf0
    (by omega) neq
  rw [← hg]
  apply le
  intro x h
  obtain ⟨i,hi,rfl⟩ := mem_image.mp h
  change (Chebyshev.T K (p : ℤ)).eval _ = _ * (Chebyshev.T K (p : ℤ)).eval _ + _
  rw [← hy i hi,← hx i hi,map_add,map_mul]

theorem cosine (p : ℕ) (u : ℝ) :
    (Chebyshev.T ℝ (p : ℤ)).eval (Real.cos u) = Real.cos ((p:ℝ)*u) := by
  rw [Chebyshev.T_real_cos]; norm_cast

end Erdos.P982Grid
