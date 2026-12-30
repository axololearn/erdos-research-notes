module
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.Int.Interval
public import Mathlib.Data.Finset.Max
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Ordered pairs in shifted annuli, rounding and change of center. -/
@[expose] public section
noncomputable section
namespace Erdos.P749Circle
open Finset

def pos (p : ℕ × ℕ) := 1 ≤ p.1 ∧ 1 ≤ p.2
def T (u : ℝ) (p : ℕ × ℕ) := (p.1+u)^2 + (p.2+u)^2
def b (u : ℝ) (m : ℕ) : ℤ := (m:ℤ)^2 + ⌊2*u*m⌋
def total (u : ℝ) (p : ℕ × ℕ) := b u p.1 + b u p.2

def corona (u : ℝ) (g : ℕ) :=
  ∀ (z : ℝ) (S : Finset (ℕ × ℕ)), (∀ p ∈ S, pos p ∧ z ≤ T u p ∧ T u p ≤ z+1) →
    S.card ≤ g

def cap (u : ℝ) (g : ℕ) :=
  ∀ (s : ℤ) (S : Finset (ℕ × ℕ)), (∀ p ∈ S, pos p ∧ total u p = s) → S.card ≤ g

theorem approx (u : ℝ) (p : ℕ × ℕ) :
    total u p + 2*u^2 ≤ T u p ∧ T u p < total u p + 2*u^2 + 2 := by
  unfold T total b
  push_cast
  constructor
  · linarith [Int.floor_le (2*u*p.1), Int.floor_le (2*u*p.2)]
  · linarith [Int.lt_floor_add_one (2*u*p.1), Int.lt_floor_add_one (2*u*p.2)]

theorem forward {u : ℝ} {g : ℕ} (h : corona u g) : cap u (2*g) := by
  classical
  intro s S hs
  let z : ℝ := s+2*u^2
  let f := fun p => T u p ≤ z+1
  have ha : ∀ p ∈ S, z ≤ T u p ∧ T u p < z+2 := by
    intro p hp
    have e := approx u p
    rw [(hs p hp).2] at e
    exact e
  have h₁ := h z (S.filter f) (by
    intro p hp
    obtain ⟨hm,hf⟩ := mem_filter.mp hp
    exact ⟨(hs p hm).1,(ha p hm).1,hf⟩)
  have h₂ := h (z+1) (S.filter fun p => ¬f p) (by
    intro p hp
    obtain ⟨hm,hf⟩ := mem_filter.mp hp
    exact ⟨(hs p hm).1, le_of_not_ge hf, by linarith [(ha p hm).2]⟩)
  have h₃ := card_filter_add_card_filter_not (s:=S) f
  omega

theorem backward {u : ℝ} {g : ℕ} (h : cap u g) : corona u (3*g) := by
  intro z S hs
  let v := z - 2*u^2
  let J := Icc (⌊v⌋-1) (⌊v⌋+1)
  have hJ : J.card = 3 := by unfold J; rw [Int.card_Icc]; omega
  have hm : Set.MapsTo (total u) (↑S) (↑J) := by
    intro p hp
    have hw := (hs p hp).2
    have ha := approx u p
    have h₁ : ⌊v⌋ < total u p + 2 := by
      rw [Int.floor_lt]
      push_cast
      unfold v
      linarith
    have h₂ : total u p ≤ ⌊v+1⌋ := by
      rw [Int.le_floor]
      unfold v
      linarith
    rw [Int.floor_add_one] at h₂
    exact mem_Icc.mpr ⟨by omega,h₂⟩
  rw [card_eq_sum_card_fiberwise hm]
  calc
    _ ≤ ∑ _s ∈ J, g := sum_le_sum fun s _ => h s _ fun p hp =>
      ⟨(hs p (mem_filter.mp hp).1).1,(mem_filter.mp hp).2⟩
    _ = _ := by simp [hJ]

theorem equivalence (u : ℝ) : (∃ g, corona u g) ↔ ∃ g, cap u g :=
  ⟨fun ⟨g,h⟩ => ⟨2*g, forward h⟩, fun ⟨g,h⟩ => ⟨3*g, backward h⟩⟩

theorem shift {p r : ℕ × ℕ} {u v : ℝ} (h : T v p = T v r) :
    T u p - T u r = 2*(u-v)*((p.1:ℝ)+p.2-r.1-r.2) := by
  unfold T at *
  linarith

theorem transfer {S : Finset (ℕ × ℕ)} {g : ℕ} {u v D : ℝ} (h : corona u g)
    (hp : ∀ p ∈ S, pos p) (he : ∀ p ∈ S, ∀ r ∈ S, T v p = T v r)
    (hd : ∀ p ∈ S, ∀ r ∈ S, (p.1:ℝ)+p.2-r.1-r.2 ≤ D)
    (hv : 2*|u-v| * D ≤ 1) : S.card ≤ g := by
  rcases S.eq_empty_or_nonempty with e|hn
  · simp [e]
  obtain ⟨r,hr,hm⟩ := exists_min_image S (T u) hn
  apply h (T u r)
  intro p hps
  refine ⟨hp p hps, hm p hps, ?_⟩
  have hd' : |(p.1:ℝ)+p.2-r.1-r.2| ≤ D :=
    abs_le.mpr ⟨by linarith [hd r hr p hps], hd p hps r hr⟩
  have hh : |T u p - T u r| ≤ 1 := by
    rw [shift (he p hps r hr),abs_mul,abs_mul,abs_of_pos (show (0:ℝ)<2 by norm_num)]
    exact (mul_le_mul_of_nonneg_left hd' (mul_nonneg (by norm_num) (abs_nonneg _))).trans hv
  linarith [(abs_le.mp hh).2]

end Erdos.P749Circle
