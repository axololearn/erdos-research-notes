module
public import Erdos.P644Complete
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Fintype.BigOperators

/-! A Fano colouring forces at least one transversal.  A finite
    resampling identity supplies the independence used in an adaptive test. -/
@[expose] public section
open Finset
namespace Erdos.P644.Queries

variable {X : Type*}

def omitAt (b i : Row) : Bool :=
  decide ((7 + i.val - b.val) % 7 = 0 ∨ (7 + i.val - b.val) % 7 = 1 ∨
    (7 + i.val - b.val) % 7 = 3)

theorem common_index : ∀ b d : Row, ∃ i : Row, omitAt b i = true ∧ omitAt d i = true := by
  decide +kernel

theorem line_degrees : ∀ i : Row,
    (univ.filter (fun b => omitAt b i = true)).card = 3 ∧
    (univ.filter (fun b => ¬ omitAt b i = true)).card = 4 := by
  decide +kernel

def zone [Fintype X] (c : X → Row) (i : Row) : Finset X :=
  univ.filter (fun v => omitAt (c v) i = true)

theorem some_zone [Fintype X] {H : Finset (Finset X)} (localH : localAtMost H 7)
    (c : X → Row) : ∃ i, hit H (zone c i) := by
  classical
  by_contra! fail
  unfold hit at fail
  push Not at fail
  choose E he avoid using fail
  have sub : univ.image E ⊆ H := image_subset_iff.mpr (fun i _ => he i)
  obtain ⟨S,sz,hs⟩ := localH _ sub (card_image_le.trans (by simp [Row]))
  have meets (i : Row) := hs _ (mem_image_of_mem E (mem_univ i))
  obtain ⟨x,hx,_⟩ := meets 0
  have pair : ∃ a b, S ⊆ ({a,b} : Finset X) := by
    by_cases two : S.card = 2
    · obtain ⟨a,b,_,eq⟩ := card_eq_two.mp two
      exact ⟨a,b,eq.subset⟩
    · refine ⟨x,x,fun y hy => ?_⟩
      have e := card_le_one.mp (show S.card ≤ 1 by omega) y hy x hx
      simp [e]
  obtain ⟨a,b,ab⟩ := pair
  obtain ⟨i,ha,hb⟩ := common_index (c a) (c b)
  obtain ⟨y,hy,hyi⟩ := meets i
  apply avoid i y _ hyi
  have e : y = a ∨ y = b := by simpa using ab hy
  rcases e with rfl | rfl
  · exact mem_filter.mpr ⟨mem_univ _,ha⟩
  · exact mem_filter.mpr ⟨mem_univ _,hb⟩

variable [DecidableEq X]

def swapAt (x : X) (p : (X → Row) × Row) : (X → Row) × Row :=
  (Function.update p.1 x p.2,p.1 x)

theorem swap_twice (x : X) (p : (X → Row) × Row) :
    swapAt x (swapAt x p) = p := by
  simp [swapAt]

theorem resample [Fintype X] (x : X) (f : (X → Row) → ℕ) :
    (∑ c : X → Row, ∑ b : Row, f (Function.update c x b)) = 7 * ∑ c, f c := by
  let e : Equiv.Perm ((X → Row) × Row) :=
    ⟨swapAt x,swapAt x,swap_twice x,swap_twice x⟩
  have h := Equiv.sum_comp e (fun p => f p.1)
  rw [Fintype.sum_prod_type,Fintype.sum_prod_type] at h
  simpa [e,swapAt,Row,mul_sum] using h

end Erdos.P644.Queries
