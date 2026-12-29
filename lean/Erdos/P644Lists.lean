module
public import Erdos.P644Query

/-! Query lists for local two-point transversals, exact integer bound. -/
@[expose] public section
namespace Erdos.P644.Queries
open Finset
variable {X J : Type*} [DecidableEq X] [Fintype X] [Fintype J] {m t h : ℕ}

def successes (P : J → Test X m) (t : ℕ) (T : Finset X) : ℕ :=
  ∑ j, if t ≤ count (fun v => decide (v ∈ T)) (P j) then 1 else 0

theorem successes_zone (P : J → Test X m) (c : X → Row) (i : Row) :
    successes P t (zone c i) = ∑ j, pass (P j) i t c := by
  have e : (fun v => decide (v ∈ zone c i)) = (fun v => omitAt (c v) i) := by
    funext v
    simp [zone]
  unfold successes pass
  rw [e]

/-- Lower bound on the size-to-multiplicity ratio for a family of
    adaptive query trees. The query budget and threshold are arbitrary. -/
theorem list_bound {H : Finset (Finset X)} (localH : localAtMost H 7)
    {P : J → Test X m} (ok : ∀ j, fresh (fun _ => False) (P j))
    (cover : ∀ T, hit H T → h ≤ successes P t T) :
    h * 7^m ≤ 7 * Fintype.card J * tail m t := by
  have point (c : X → Row) : h ≤ ∑ i : Row, ∑ j, pass (P j) i t c := by
    obtain ⟨i,hi⟩ := some_zone localH c
    have step := cover _ hi
    rw [successes_zone] at step
    exact step.trans (single_le_sum (f := fun i => ∑ j, pass (P j) i t c)
      (fun _ _ => Nat.zero_le _) (mem_univ i))
  apply Nat.le_of_mul_le_mul_right _ (Fintype.card_pos (α := X → Row))
  calc
    _ = 7^m * (∑ _c : X → Row, h) := by simp; ring
    _ ≤ 7^m * (∑ c : X → Row, ∑ i : Row, ∑ j, pass (P j) i t c) :=
      Nat.mul_le_mul_left _ (sum_le_sum fun c _ => point c)
    _ = ∑ i : Row, ∑ j, 7^m * ∑ c, pass (P j) i t c := by
      rw [sum_comm, mul_sum]
      apply sum_congr rfl
      intro i _
      rw [sum_comm,mul_sum]
    _ = ∑ _ : Row, ∑ _ : J, tail m t * Fintype.card (X → Row) := by
      apply sum_congr rfl
      intro i _
      apply sum_congr rfl
      intro j _
      exact exact_count (ok j) i t
    _ = _ := by simp [Row]; ring

end Erdos.P644.Queries
