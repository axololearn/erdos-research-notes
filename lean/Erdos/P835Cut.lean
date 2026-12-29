module
public import Erdos.P835Line

@[expose] public section
namespace Erdos.P835.Line
open Finset

/-- Numerical link constraints derived from the pure vertices and the two
counts of mixed triangles. Each incidence of a link and a mixed core is
represented once. -/
structure LinkData {β : Type*} (S : Finset β) (z : β → ℝ) (y a : ℝ) : Prop where
  nonempty : S.Nonempty
  size : y ≤ 1
  mixed : ∀ i ∈ S, -y ≤ z i
  degree : ∀ i ∈ S, z i ≤ 1/6
  counts : ∃ μ : ℝ, (∑ i ∈ S, z i) = S.card * μ ∧ -1/6 ≤ μ ∧
    L y + 2*a*(1-y)/((1+y+a)*(1+y)) ≤ μ ∧
    0 ≤ 1/4 - (5/6)*y - 2*(1-y)*μ ∧
    0 ≤ 1/6 - y/2 + y^2 - (5/3)*μ

/-- Numerical core constraints. The absolute imbalance is constant over the
links through a given mixed core. -/
structure CoreData {α : Type*} (S : Finset α) (y z : α → ℝ) (τ : ℝ) : Prop where
  counts : ∃ t : ℝ, 0 ≤ t ∧ t ≤ 1/6 ∧ (∀ i ∈ S, |z i| = t) ∧
      (0 < t → 2*(∑ i ∈ S, major (y i) (z i)) ≤ S.card * (1+τ))

theorem no_cut {α β : Type*} (links : Finset α) (cores : Finset β)
    (E : α → β → Prop) [∀ i j, Decidable (E i j)]
    (hn : links.Nonempty) (y : α → ℝ) (z : α → β → ℝ)
    (a τ : ℝ) (ha : 0 < a) (hab : a ≤ 1/9) (ht : τ-1/6 ≤ 3*a/14)
    (hl : ∀ i ∈ links, LinkData (cores.filter (E i)) (z i) (y i) a)
    (hc : ∀ j ∈ cores, CoreData (links.filter (fun i => E i j)) y (fun i => z i j) τ) :
    False := by
  let cost := fun i j => if E i j then Q (y i) τ (z i j) else (0:ℝ)
  have pos : 0 < ∑ i ∈ links, ∑ j ∈ cores, cost i j := by
    refine sum_pos (fun i hi => ?_) hn
    unfold cost
    rw [← sum_filter]
    obtain ⟨hs,hsize,hmin,hmax,μ,he,hm,h0,h1,h2⟩ := hl i hi
    exact link _ _ hs _ _ _ ha hab ht hsize hmin hmax μ he hm h0 h1 h2
  rw [sum_comm] at pos
  apply (not_le.mpr pos)
  refine sum_nonpos (fun j hj => ?_)
  unfold cost
  rw [← sum_filter]
  obtain ⟨t,hp,hb,he,hm⟩ := (hc j hj).counts
  exact core _ y (fun i => z i j) t τ hp hb he hm

end Erdos.P835.Line
