module
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Two distinct starting units, and the finite loss from regular double points. -/
@[expose] public section
namespace Erdos.P1192.Cones
open Finset

theorem two_branches {α : Type*} [Fintype α] [Nonempty α] (f g : α → α) :
    (∃ u v, u ≠ v ∧ f u = f v) ∨ (∃ u v, u ≠ v ∧ g u = g v) ∨
    (∀ z, (∃ u, f u = z) ∧ (∃ v, g v = z)) := by
  by_cases hf : Function.Injective f
  · by_cases hg : Function.Injective g
    · exact Or.inr (Or.inr fun z => ⟨(Finite.surjective_of_injective hf) z,
        (Finite.surjective_of_injective hg) z⟩)
    · unfold Function.Injective at hg
      push Not at hg
      obtain ⟨u, v, huv, hne⟩ := hg
      exact Or.inr (Or.inl ⟨u, v, hne, huv⟩)
  · unfold Function.Injective at hf
    push Not at hf
    obtain ⟨u, v, huv, hne⟩ := hf
    exact Or.inl ⟨u, v, hne, huv⟩

theorem point {d a B : ℕ} (ha : d ≤ a) (hB : d ≤ B) :
    d * (d-1) + B ≤ B * (a+(if a = 0 then 1 else 0)) := by
  by_cases h : a = 0
  · subst a
    simp [Nat.eq_zero_of_le_zero ha]
  · rw [ite_eq_right h, add_zero]
    calc
      _ ≤ B * (a-1) + B := Nat.add_le_add_right
          (Nat.mul_le_mul hB (Nat.sub_le_sub_right ha _)) _
      _ = B*a := by rw [← Nat.mul_succ, Nat.succ_eq_add_one, Nat.sub_add_cancel (Nat.one_le_iff_ne_zero.mpr h)]

theorem lost {β : Type*} (U : Finset β) (a d : β → ℕ) {B L : ℕ}
    (ha : ∀ x ∈ U, d x ≤ a x) (hb : ∀ x ∈ U, d x ≤ B)
    (hl : L ≤ ∑ x ∈ U, d x * (d x-1)) :
    L + U.card * B ≤ B * ((∑ x ∈ U, a x) + (U.filter fun x => a x = 0).card) := by
  have aux := sum_le_sum fun x hx => point (ha x hx) (hb x hx)
  rw [sum_add_distrib, sum_const, nsmul_eq_mul, ← Finset.mul_sum,
      sum_add_distrib, sum_boole] at aux
  exact (Nat.add_le_add_right hl _).trans (by simpa using aux)

/- In a permutation, a unique entrance into S cannot coexist with exits to
two distinct outside vertices. Therefore either one of the first two tails
precedes another outside vertex in reverse, or the third color branches. -/
theorem outside_pred {α : Type*} [DecidableEq α]
    (S : Finset α) (p : α ≃ α) {u v z : α}
    (hu : u ∉ S) (hv : v ∉ S) (hne : v ≠ u)
    (h : ∀ a, a ∉ S → p a ∈ S → a = z) :
    p.symm u ∉ S ∨ p.symm v ∉ S := by
  by_contra! hn
  have hsub : insert v (insert u S) ⊆ (insert z S).map p.toEmbedding := by
    intro a ha
    apply mem_map.mpr
    refine ⟨p.symm a, ?_, p.apply_symm_apply a⟩
    rw [mem_insert]
    rcases mem_insert.mp ha with he | h'
    · subst a
      exact Or.inr hn.2
    rcases mem_insert.mp h' with he | h'
    · subst a
      exact Or.inr hn.1
    by_cases hh : p.symm a ∈ S
    · exact Or.inr hh
    · exact Or.inl (h _ hh (by simpa using h'))
  have hc := card_le_card hsub
  rw [card_map, card_insert_of_notMem (by simp [hne,hv]), card_insert_of_notMem hu] at hc
  have ht := card_insert_le z S
  omega

theorem count_split (r : ℕ) :
    2 ^ ((r + 3 - 1) / 2) = 2 * 2 ^ ((r + 1 - 1) / 2) := by
  rw [show (r+3-1)/2 = (r+1-1)/2+1 by omega, pow_succ, Nat.mul_comm]
end Erdos.P1192.Cones
