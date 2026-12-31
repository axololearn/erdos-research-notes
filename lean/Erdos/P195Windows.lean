module
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Data.Finset.Prod
public import Mathlib.Data.Finset.Card
public import Mathlib.Tactic.Ring

/-! A lower bound on edit distance from the set of ordered progressions. -/
@[expose] public section
namespace Erdos.P195.Windows

def edge (p : ℤ × ℤ) (i : ℕ) : ℤ × ℤ :=
  (p.1 + (i:ℤ) * p.2, p.1 + (i+1:ℕ) * p.2)

theorem recover (p q : ℤ × ℤ) (i : ℕ) (e : edge p i = edge q i) : p = q := by
  have diff (v : ℤ × ℤ) : (edge v i).2 - (edge v i).1 = v.2 := by
    simp only [edge, Nat.cast_add, Nat.cast_one]
    ring
  have h : p.2 = q.2 := by rw [← diff p, e, diff]
  have f := congrArg Prod.fst e
  simp only [edge, h, add_left_inj] at f
  exact Prod.ext f h

def runs (f : ℤ → ℕ) (n : ℕ) (p : ℤ × ℤ) : Prop :=
  ∀ i : ℕ, i < n → f (edge p i).1 < f (edge p i).2

/-- Count a changed pair only in its orientation under the old ranks f.
The parameter n is the number of steps, one less than the length. -/
theorem changes (f g : ℤ → ℕ) (n : ℕ) (P E : Finset (ℤ × ℤ))
    (old : ∀ p ∈ P, runs f n p)
    (lost : ∀ p ∈ P, ¬runs g n p)
    (seen : ∀ p ∈ P, ∀ i < n, f (edge p i).1 < f (edge p i).2 →
      g (edge p i).2 ≤ g (edge p i).1 → edge p i ∈ E) :
    P.card ≤ n * E.card := by
  classical
  have witness (p : ↥P) : ∃ i : ℕ, i < n ∧ edge p.val i ∈ E := by
    by_contra missing
    apply lost p.val p.property
    intro i hi
    by_contra bad
    exact missing ⟨i, hi, seen _ p.property i hi (old _ p.property i hi) (le_of_not_gt bad)⟩
  let j (p : ↥P) := Classical.choose (witness p)
  have hj (p : ↥P) : j p < n ∧ edge p.val (j p) ∈ E := Classical.choose_spec (witness p)
  let code (p : ↥P) : Fin n × ↥E := (⟨j p, (hj p).1⟩, ⟨edge p.val (j p), (hj p).2⟩)
  have hinj : Function.Injective code := by
    intro p q eq
    have h : j p = j q := congrArg (fun x => x.1.val) eq
    have h' : edge p.val (j p) = edge q.val (j q) := congrArg (fun x => x.2.val) eq
    rw [h] at h'
    exact Subtype.ext (recover _ _ _ h')
  simpa using Fintype.card_le_of_injective code hinj

end Erdos.P195.Windows
