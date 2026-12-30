module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Product measure on edge sets, for the balanced list argument in #667. -/
@[expose] public section
namespace Erdos.P667.Harris
variable {E : Type*} [DecidableEq E] {p : ℝ}

def avg (p : ℝ) : List E → (Finset E → ℝ) → ℝ
| [], f => f ∅
| e :: es, f => (1-p) * avg p es f + p * avg p es (fun S => f (insert e S))

theorem monotone (lo : 0 ≤ p) (hi : p ≤ 1) (es : List E) {f g : Finset E → ℝ}
    (le : ∀ S, f S ≤ g S) : avg p es f ≤ avg p es g := by
  induction es generalizing f g with
  | nil => exact le ∅
  | cons e es ih =>
    simp only [avg]
    exact add_le_add (mul_le_mul_of_nonneg_left (ih le) (sub_nonneg.mpr hi))
      (mul_le_mul_of_nonneg_left
        (ih (f := fun S => f (insert e S)) (g := fun S => g (insert e S))
          (fun S => le (insert e S))) lo)

theorem const (es : List E) (c : ℝ) : avg p es (fun _ => c) = c := by
  induction es with
  | nil => rfl
  | cons e es ih => simp only [avg, ih]; ring

private theorem mix {f g a b x y : ℝ} (lo : 0 ≤ p) (hi : p ≤ 1)
    (hf : a ≤ f) (hg : b ≤ g) (lx : f*g ≤ x) (ly : a*b ≤ y) :
    ((1-p)*f+p*a)*((1-p)*g+p*b) ≤ (1-p)*x+p*y := by
  calc
    _ = (1-p)*(f*g)+p*(a*b)-p*(1-p)*(f-a)*(g-b) := by ring
    _ ≤ (1-p)*(f*g)+p*(a*b) :=
      sub_le_self _ (mul_nonneg (mul_nonneg (mul_nonneg lo (sub_nonneg.mpr hi))
        (sub_nonneg.mpr hf)) (sub_nonneg.mpr hg))
    _ ≤ _ := add_le_add (mul_le_mul_of_nonneg_left lx (sub_nonneg.mpr hi))
      (mul_le_mul_of_nonneg_left ly lo)

theorem harris (lo : 0 ≤ p) (hi : p ≤ 1) (es : List E)
    {f g : Finset E → ℝ} (hf : Antitone f) (hg : Antitone g) :
    avg p es f * avg p es g ≤ avg p es (fun S => f S * g S) := by
  induction es generalizing f g with
  | nil => exact le_rfl
  | cons e es ih =>
    simp only [avg]
    have inc : Monotone (fun S : Finset E => insert e S) :=
      fun _ _ h => Finset.insert_subset_insert e h
    exact mix lo hi (monotone lo hi es (fun S => hf (Finset.subset_insert e S)))
      (monotone lo hi es (fun S => hg (Finset.subset_insert e S)))
      (ih hf hg) (ih (hf.comp_monotone inc) (hg.comp_monotone inc))

theorem nonneg (lo : 0 ≤ p) (hi : p ≤ 1) (es : List E) {f : Finset E → ℝ}
    (h : ∀ S, 0 ≤ f S) : 0 ≤ avg p es f := by
  rw [← const (p := p) es 0]
  exact monotone lo hi es h

open Finset

theorem family {I : Type*} (lo : 0 ≤ p) (hi : p ≤ 1) (es : List E)
    (s : Finset I) (f : I → Finset E → ℝ)
    (hf : ∀ i, Antitone (f i)) (nf : ∀ i S, 0 ≤ f i S) :
    (∏ i ∈ s, avg p es (f i)) ≤ avg p es (fun S => ∏ i ∈ s, f i S) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [const]
  | @insert i s h ih =>
    simp only [prod_insert h]
    have dec : Antitone (fun S => ∏ j ∈ s, f j S) := by
      intro A B hAB
      have aux (u : Finset I) : (0 : ℝ) ≤ ∏ j ∈ u, f j B ∧ (∏ j ∈ u, f j B) ≤ ∏ j ∈ u, f j A := by
        induction u using Finset.induction_on with
        | empty => simp
        | @insert j u hj hu =>
          simp only [prod_insert hj]
          exact ⟨mul_nonneg (nf j B) hu.1, mul_le_mul (hf j hAB) hu.2 hu.1 (nf j A)⟩
      exact (aux s).2
    exact (mul_le_mul_of_nonneg_left ih (nonneg lo hi es (nf i))).trans
      (harris lo hi es (hf i) dec)

theorem on_support (es : List E) {f : Finset E → ℝ}
    (hz : ∀ S, S ⊆ es.toFinset → f S = 0) : avg p es f = 0 := by
  induction es generalizing f with
  | nil => exact hz ∅ (empty_subset _)
  | cons e es ih =>
    simp only [List.toFinset_cons] at hz
    rw [avg, ih (f := f) (fun S h => hz S (h.trans (subset_insert e _))),
      ih (f := fun S => f (insert e S))
        (fun S h => hz _ (insert_subset_insert e h))]
    ring

def full (J S : Finset E) : ℝ := if J ⊆ S then 1 else 0

private theorem erase_subset_iff {s t : Finset E} {a : E} :
    s.erase a ⊆ t ↔ s ⊆ insert a t := by
  constructor
  · intro h x hx
    by_cases e : x = a
    · exact mem_insert.mpr (.inl e)
    · exact mem_insert.mpr (.inr (h (mem_erase.mpr ⟨e, hx⟩)))
  intro h x hx
  obtain ⟨ne,hs⟩ := mem_erase.mp hx
  exact (mem_insert.mp (h hs)).resolve_left ne

theorem presence (es : List E) (nd : es.Nodup) (J : Finset E)
    (sub : J ⊆ es.toFinset) : avg p es (full J) = p ^ J.card := by
  induction es generalizing J with
  | nil =>
    have : J = ∅ := by simpa using sub
    subst J
    simp [avg, full]
  | cons e es ih =>
    simp only [List.toFinset_cons] at sub
    obtain ⟨ne,nd⟩ := List.nodup_cons.mp nd
    rw [avg]
    by_cases he : e ∈ J
    · have z : avg p es (full J) = 0 := by
        apply on_support
        intro S hs
        have no : ¬J ⊆ S := fun h => ne (List.mem_toFinset.mp (hs (h he)))
        simp [full, no]
      have id : (fun S => full J (insert e S)) = full (J.erase e) := by
        funext S
        simp [full, erase_subset_iff]
      rw [z, id, ih nd _ (erase_subset_iff.mpr sub)]
      have card : J.card = (J.erase e).card + 1 := (card_erase_add_one he).symm
      rw [card, pow_succ]
      ring
    · have Eq (S : Finset E) : J ⊆ insert e S ↔ J ⊆ S := by
        have u := erase_subset_iff (s := J) (a := e) (t := S)
        rwa [erase_eq_of_notMem he, iff_comm] at u
      have id : (fun S => full J (insert e S)) = full J := by
        funext S
        simp [full, Eq S]
      rw [id, ih nd J ((Eq _).mp sub)]
      ring

theorem complement (es : List E) (f : Finset E → ℝ) :
    avg p es (fun S => 1 - f S) = 1 - avg p es f := by
  induction es generalizing f with
  | nil => rfl
  | cons e es ih =>
    rw [avg, avg, ih f, ih (fun S => f (insert e S))]
    ring

def absent (J S : Finset E) : ℝ := 1 - full J S

theorem avoid (lo : 0 ≤ p) (hi : p ≤ 1) (es : List E) (nd : es.Nodup)
    (s : Finset (Finset E)) (inc : ∀ J ∈ s, J ⊆ es.toFinset) :
    (∏ J ∈ s, (1-p^J.card)) ≤ avg p es (fun S => ∏ J ∈ s, absent J S) := by
  have anti (J : Finset E) : Antitone (absent J) := by
    intro S T h
    unfold absent full
    by_cases H : J ⊆ S
    · simp [H, H.trans h]
    · simp [H]
      split <;> norm_num
  have nn (J S : Finset E) : 0 ≤ absent J S := by
    unfold absent full
    split <;> norm_num
  have eq (J : Finset E) (h : J ∈ s) :
      1 - p ^ J.card = avg p es (absent J) := by
    unfold absent
    rw [complement, presence es nd J (inc J h)]
  rw [prod_congr (rfl : s = s) eq]
  exact family lo hi es s absent anti nn

end Erdos.P667.Harris
