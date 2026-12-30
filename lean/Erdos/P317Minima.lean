module
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.Finset.Max
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Data.Nat.ModEq

/-! Numerator rows on a prescribed residue class. -/
@[expose] public section
namespace Erdos.P317Minima
open Finset

def values (S : Finset ℕ) (W : ℕ → Finset ℕ) (Y : Finset ℕ) (r : ℕ → ℕ) : Set ℕ :=
  {z | (∃ w : ℕ → ℕ, (∀ p ∈ S, w p ∈ W p) ∧
    ∃ a ∈ Y, z = (∑ p ∈ S, w p) + a) ∧ ∀ p ∈ S, z % p = r p}

def row (W : ℕ → Finset ℕ) (r : ℕ → ℕ) (p : ℕ) :=
  (W p).filter (fun z => z % p = r p)

def minimum (W : ℕ → Finset ℕ) (r : ℕ → ℕ) (p : ℕ) : ℕ :=
  if h : (row W r p).Nonempty then (row W r p).min' h else 0

variable {S : Finset ℕ} {W : ℕ → Finset ℕ} {Y : Finset ℕ} {r : ℕ → ℕ}

def independent (S : Finset ℕ) (W : ℕ → Finset ℕ) (Y : Finset ℕ) : Prop :=
  (∀ p ∈ S, ∀ q ∈ S, q ≠ p → ∀ a ∈ W q, p ∣ a) ∧
  (∀ p ∈ S, ∀ a ∈ Y, p ∣ a)

theorem reduce (h : independent S W Y) {w : ℕ → ℕ} (hw : ∀ p ∈ S, w p ∈ W p)
    {a : ℕ} (ha : a ∈ Y) {p : ℕ} (hp : p ∈ S) :
    ((∑ q ∈ S, w q) + a) % p = w p % p := by
  have he : p ∣ (∑ q ∈ S.erase p, w q) + a := by
    refine dvd_add (dvd_sum fun q hq => ?_) (h.2 p hp a ha)
    obtain ⟨hne,hq⟩ := mem_erase.mp hq
    exact h.1 p hp q hq hne _ (hw q hq)
  rw [← add_sum_erase _ _ hp, Nat.add_assoc, Nat.add_mod, Nat.mod_eq_zero_of_dvd he,
    Nat.add_zero, Nat.mod_mod]

theorem distinct_minima (h : independent S W Y) (h0 : 0 ∈ Y)
    (hR : ∀ p ∈ S, (row W r p).Nonempty) :
    IsLeast (values S W Y r) (∑ p ∈ S, minimum W r p) := by
  have hm : ∀ p ∈ S, minimum W r p ∈ W p ∧ minimum W r p % p = r p := by
    intro p hp
    refine mem_filter.mp (show minimum W r p ∈ row W r p from ?_)
    rw [minimum, dite_eq_left (hR p hp)]
    exact min'_mem _ _
  constructor
  · refine ⟨⟨minimum W r, fun p hp => (hm p hp).1,0,h0,by simp⟩, ?_⟩
    intro p hp
    have step := reduce h (w := minimum W r) (fun q hq => (hm q hq).1) h0 hp
    simpa only [Nat.add_zero] using step.trans (hm p hp).2
  · rintro z ⟨⟨w,hw,a,ha,rfl⟩,hz⟩
    refine le_trans (b := ∑ p ∈ S, w p) (sum_le_sum ?_) (Nat.le_add_right _ _)
    intro p hp
    have hr : w p % p = r p := (reduce h hw ha hp).symm.trans (hz p hp)
    have hw' : w p ∈ row W r p := mem_filter.mpr ⟨hw p hp,hr⟩
    rw [minimum,dite_eq_left (hR p hp)]
    exact min'_le _ _ hw'


theorem occupied_iff (h : independent S W Y) (h0 : 0 ∈ Y) :
    (values S W Y r).Nonempty ↔ ∀ p ∈ S, (row W r p).Nonempty := by
  constructor
  · rintro ⟨z,⟨w,hw,a,ha,rfl⟩,hz⟩ p hp
    exact ⟨w p, mem_filter.mpr ⟨hw p hp, (reduce h hw ha hp).symm.trans (hz p hp)⟩⟩
  · intro hR
    exact ⟨_, (distinct_minima h h0 hR).1⟩

end Erdos.P317Minima
