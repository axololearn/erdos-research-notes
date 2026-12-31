module
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity

/-! Allowed residue sets and running rounding in the four-type construction. -/
@[expose] public section
namespace Erdos.P839.Types

def D (d : ℤ) := d = 12 ∨ d = 16 ∨ d = 20 ∨ d = 30

def Good (d x : ℤ) := ∀ e : ℤ, D e → (e ∣ x ↔ e = d)

theorem gap {d : ℤ} (hd : D d) (n : ℤ) :
    ∃ x : ℤ, n ≤ x ∧ x < n + 60 ∧ Good d x := by
  rcases hd with rfl|rfl|rfl|rfl
  · let j := (n+11)/12
    have h : ∃ k : ℤ, j ≤ k ∧ k < j+3 ∧ ¬4 ∣ k ∧ ¬5 ∣ k := by
      by_cases h : 4 ∣ j ∨ 5 ∣ j
      · by_cases f : 4 ∣ j+1 ∨ 5 ∣ j+1
        · exact ⟨j+2, by omega⟩
        · exact ⟨j+1, by omega⟩
      · exact ⟨j, by omega⟩
    obtain ⟨k,hk⟩ := h
    refine ⟨12*k, by unfold j at hk; omega, by unfold j at hk; omega, ?_⟩
    intro e he
    rcases he with rfl|rfl|rfl|rfl <;> omega
  · let j := (n+15)/16
    have h : ∃ k : ℤ, j ≤ k ∧ k < j+3 ∧ ¬3 ∣ k ∧ ¬5 ∣ k := by
      by_cases h : 3 ∣ j ∨ 5 ∣ j
      · by_cases f : 3 ∣ j+1 ∨ 5 ∣ j+1
        · exact ⟨j+2, by omega⟩
        · exact ⟨j+1, by omega⟩
      · exact ⟨j, by omega⟩
    obtain ⟨k,hk⟩ := h
    refine ⟨16*k, by unfold j at hk; omega, by unfold j at hk; omega, ?_⟩
    intro e he
    rcases he with rfl|rfl|rfl|rfl <;> omega
  · let j := (n+19)/20
    have h : ∃ k : ℤ, j ≤ k ∧ k < j+3 ∧ ¬3 ∣ k ∧ ¬4 ∣ k := by
      by_cases h : 3 ∣ j ∨ 4 ∣ j
      · by_cases f : 3 ∣ j+1 ∨ 4 ∣ j+1
        · exact ⟨j+2, by omega⟩
        · exact ⟨j+1, by omega⟩
      · exact ⟨j, by omega⟩
    obtain ⟨k,hk⟩ := h
    refine ⟨20*k, by unfold j at hk; omega, by unfold j at hk; omega, ?_⟩
    intro e he
    rcases he with rfl|rfl|rfl|rfl <;> omega
  · let k := (n+29)/60
    refine ⟨60*k+30, by unfold k; omega, by unfold k; omega, ?_⟩
    intro e he
    rcases he with rfl|rfl|rfl|rfl <;> omega


theorem nearest {d : ℤ} (hd : D d) (r : ℝ) :
    ∃ x : ℤ, Good d x ∧ |(x:ℝ)-r| ≤ 30 := by
  obtain ⟨x,l,u,h⟩ := gap hd ⌈r-30⌉
  refine ⟨x,h,abs_le.mpr ⟨?_,?_⟩⟩
  · have a : (⌈r-30⌉:ℝ) ≤ x := by exact_mod_cast l
    linarith [Int.le_ceil (r-30)]
  · have a : (x:ℝ) ≤ (⌈r-30⌉:ℝ)+59 := by
      exact_mod_cast (show x ≤ ⌈r-30⌉ + 59 by omega)
    linarith [Int.ceil_lt_add_one (r-30)]

theorem path {d : ℤ} (hd : D d) (c : ℕ → ℝ) (hc : c 0 = 0) :
    ∃ z : ℕ → ℤ, z 0 = 0 ∧
    (∀ n, Good d (z (n+1)-z n)) ∧
    (∀ i j, |((z j-z i:ℤ):ℝ)-(c j-c i)| ≤ 60) ∧
    (∀ i j, d ∣ z j-z i) := by
  choose pick hgood hdist using nearest hd
  let z : ℕ → ℤ := Nat.rec (motive := fun _ => ℤ) 0 (fun n q => q + pick (c (n+1)-(q:ℝ)))
  have recu (n : ℕ) : z (n+1) = z n + pick (c (n+1)-(@Int.cast ℝ _ (z n))) := by rfl
  have g (n : ℕ) : Good d (z (n+1)-z n) := by
    rw [recu, add_sub_cancel_left]
    exact hgood _
  have close (n : ℕ) : |(@Int.cast ℝ _ (z n))-c n| ≤ 30 := by
    cases n with
    | zero => rw [hc, show z 0 = 0 from rfl]; simp
    | succ n =>
      rw [recu, Int.cast_add, add_comm]; rw [show ∀ a b c : ℝ, a+b-c=a-(c-b) by intros; ring]
      exact hdist _
  have div (n : ℕ) : d ∣ z n := by
    induction n with
    | zero => exact dvd_zero d
    | succ n ih =>
      rw [recu]
      exact Int.dvd_add ih (((hgood _) d hd).mpr rfl)
  refine ⟨z,rfl,g,?_,fun i j => Int.dvd_sub (div j) (div i)⟩
  intro i j
  rw [Int.cast_sub]
  have hi := abs_le.mp (close i)
  have hj := abs_le.mp (close j)
  exact abs_le.mpr ⟨by linarith, by linarith⟩

theorem separate {d e x y : ℤ} (hd : D d) (hne : d ≠ e)
    (hy : Good e y) (hx : d ∣ x) : x ≠ y := by
  intro eq
  exact hne ((hy d hd).mp (eq ▸ hx))

end Erdos.P839.Types
