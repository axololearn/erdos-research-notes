module
public import Erdos.P835Cut

@[expose] public section
namespace Erdos.P835.Line
open Finset

/-- Normalized right side minus left side of the mixed-triangle bound.
Here s/c = 1-d-a, u/c = 1-y and h/c = y+z. -/
noncomputable def gap (a d y z : ℝ) :=
  (1-z)*(d-z)+(y+z)*(y+z-a-max 0 (y-d-a))-(1-z)*(y+z)

theorem bounds (a d y z : ℝ) (ha : 0 < a) (hd : d ≤ 1/6)
    (hl : -y ≤ z) (hlo : -1/6 ≤ z) (hu : z ≤ 1/6) :
    gap a d y z ≤ 1/4-(5/6)*y-2*(1-y)*z ∧
    gap a d y z ≤ 1/6-y/2+y^2-(5/3)*z := by
  have hh : 0 ≤ y+z := by linarith
  have hsmall := mul_le_mul_of_nonneg_left hd (show 0 ≤ 1-z by linarith)
  unfold gap
  constructor
  · have hm := mul_le_mul_of_nonneg_left
      (show y+z-a-max 0 (y-d-a) ≤ z+1/6 by
        linarith [le_max_right (0:ℝ) (y-d-a)]) hh
    have hs := mul_nonneg (show 0 ≤ 1/6-z by linarith) (show 0 ≤ z+1/6 by linarith)
    linarith only [hs,hm,hsmall]
  · have hm := mul_le_mul_of_nonneg_left
      (show y+z-a-max 0 (y-d-a) ≤ y+z by
        linarith [le_max_left (0:ℝ) (y-d-a)]) hh
    have hs := mul_nonneg (show 0 ≤ 1/6-z by linarith) hh
    linarith only [hs,hm,hsmall]

theorem pure (a y μ : ℝ) (ha : 0 < a) (hy : -1/6 ≤ y)
    (h : (1+y+a)*(y+μ) ≥ (1-y)*(2*y+2*a)) :
    L y + 2*a*(1-y)/((1+y+a)*(1+y)) ≤ μ := by
  have h1 : 0 < 1+y := by linarith
  have h2 : 0 < 1+y+a := by linarith
  unfold L
  field_simp
  linarith only [mul_le_mul_of_nonneg_right h h1.le]

theorem average {ι : Type*} (S : Finset ι) (z : ι → ℝ)
    (n : S.Nonempty) (μ : ℝ) (he : ∑ i ∈ S, z i = S.card * μ)
    (g : ℝ → ℝ) (hg : 0 ≤ ∑ i ∈ S, g (z i)) (p q : ℝ)
    (h : ∀ i ∈ S, g (z i) ≤ p-q*z i) : 0 ≤ p-q*μ := by
  have hm := le_trans hg (sum_le_sum h)
  rw [sum_sub_distrib,sum_const,nsmul_eq_mul,← mul_sum,he] at hm
  have hp : 0 < (S.card:ℝ) := Nat.cast_pos.mpr (card_pos.mpr n)
  exact nonneg_of_mul_nonneg_right (by linarith only [hm]) hp


structure Raw {ι : Type*} (S : Finset ι) (z : ι → ℝ) (a d y : ℝ) : Prop where
  nonempty : S.Nonempty
  size : y ≤ 1
  degrees : ∀ i ∈ S, -y ≤ z i ∧ -d ≤ z i ∧ z i ≤ d
  triangles : 0 ≤ ∑ i ∈ S, gap a d y (z i)
  singles : ∃ μ : ℝ, (∑ i ∈ S, z i) = S.card * μ ∧
    (1+y+a)*(y+μ) ≥ (1-y)*(2*y+2*a)

theorem Raw.data {ι : Type*} {S : Finset ι} {z : ι → ℝ} {a d y : ℝ}
    (h : Raw S z a d y) (ha : 0 < a) (hd : d ≤ 1/6) : LinkData S z y a := by
  obtain ⟨μ,hs,hp⟩ := h.singles
  have b (i) (hi : i ∈ S) := bounds a d y (z i) ha hd (h.degrees i hi).1
    (by linarith [(h.degrees i hi).2.1]) (by linarith [(h.degrees i hi).2.2])
  have hlow : -1/6 ≤ μ := by
    have hx : (∑ _i ∈ S, (-1/6:ℝ)) ≤ ∑ i ∈ S, z i := by
      apply sum_le_sum
      intro i hi
      linarith only [hd,(h.degrees i hi).2.1]
    rw [sum_const,nsmul_eq_mul,hs] at hx
    exact le_of_mul_le_mul_left hx (Nat.cast_pos.mpr (card_pos.mpr h.nonempty))
  have hy : -1/6 ≤ y := by
    obtain ⟨i,hi⟩ := h.nonempty
    linarith only [hd,(h.degrees i hi).1,(h.degrees i hi).2.2]
  refine ⟨h.nonempty,h.size,fun i hi => (h.degrees i hi).1,
    fun i hi => le_trans (h.degrees i hi).2.2 hd,μ,hs,hlow,pure a y μ ha hy hp,?_,?_⟩
  · exact average S z h.nonempty μ hs (gap a d y) h.triangles _ _ (fun i hi => (b i hi).1)
  · exact average S z h.nonempty μ hs (gap a d y) h.triangles _ _ (fun i hi => (b i hi).2)

theorem no_raw_cut {α β : Type*} (links : Finset α) (cores : Finset β)
    (E : α → β → Prop) [∀ i j, Decidable (E i j)]
    (hn : links.Nonempty) (y : α → ℝ) (z : α → β → ℝ)
    (a d τ : ℝ) (ha : 0 < a) (hab : a ≤ 1/9) (hd : d ≤ 1/6)
    (ht : τ-1/6 ≤ 3*a/14)
    (hl : ∀ i ∈ links, Raw (cores.filter (E i)) (z i) a d (y i))
    (hc : ∀ j ∈ cores, CoreData (links.filter (fun i => E i j)) y (fun i => z i j) τ) :
    False :=
  no_cut links cores E hn y z a τ ha hab ht (fun i hi => (hl i hi).data ha hd) hc

end Erdos.P835.Line
