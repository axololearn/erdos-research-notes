module
public import Erdos.P600Count
public import Mathlib.Data.Fintype.Prod

/-! Criterio exacto de levantamiento para un grupo finito, sin exigir conmutatividad. -/

@[expose] public section
open Finset
namespace Erdos.P600
open Classical
noncomputable section

theorem atMost_equiv {α β : Type} {P : α → Prop} {Q : β → Prop} (k : ℕ)
    (e : α ≃ β) (h : ∀ u, P u ↔ Q (e u)) : AtMost k P → AtMost k Q := by
  induction k generalizing P Q with
  | zero =>
    intro H v hv
    exact H (e.symm v) ((h _).2 (by simpa using hv))
  | succ k ih =>
    intro H v hv
    have hu : P (e.symm v) := (h _).2 (by simpa using hv)
    apply ih _ (H _ hu)
    intro u
    rw [h]
    simp [Equiv.eq_symm_apply]

abbrev Labels (n : ℕ) (B : Type) := Vertex n → Vertex n → B → Prop

variable {n r m a : ℕ} {B : Type} [Group B] {L : Labels n B}

def Solution (L : Labels n B) (x y : Vertex n) (d : B) (u : Vertex n × B) :=
  L x u.1 u.2 ∧ L y u.1 (d⁻¹ * u.2)

structure LiftLaw (r : ℕ) (L : Labels n B) : Prop where
  rev : ∀ ⦃x y d⦄, L x y d → L y x d⁻¹
  diag : ∀ x, ¬L x x 1
  covered : ∀ ⦃x y d⦄, L x y d → ∃ u, Solution L x y d u
  bound : ∀ ⦃x y d⦄, L x y d → AtMost (r-1) (Solution L x y d)

variable [Fintype B]

def fiberEquiv (n : ℕ) (B : Type) [Fintype B] :
    Vertex n × B ≃ Vertex (n * Fintype.card B) :=
  Fintype.equivFinOfCardEq (by simp [Fintype.card_prod, Vertex])

def glift (L : Labels n B) : Graph (n * Fintype.card B) := fun v w =>
  let e := (fiberEquiv n B).symm
  L (e v).1 (e w).1 ((e v).2⁻¹ * (e w).2)

@[simp] theorem glift_at (x y : Vertex n) (i j : B) :
    glift L (fiberEquiv n B (x,i)) (fiberEquiv n B (y,j)) ↔ L x y (i⁻¹ * j) := by
  simp [glift]

def translate (n : ℕ) (i : B) : Vertex n × B ≃ Vertex (n * Fintype.card B) :=
  ((Equiv.refl _).prodCongr (Equiv.mulLeft i)).trans (fiberEquiv n B)

theorem lift_common (x y : Vertex n) (i j : B) (u : Vertex n × B) :
    Solution L x y (i⁻¹*j) u ↔ Common (glift L)
      (fiberEquiv n B (x,i)) (fiberEquiv n B (y,j)) (translate n i u) := by
  change _ ↔ glift L _ (fiberEquiv n B (u.1,i*u.2)) ∧ glift L _ (fiberEquiv n B (u.1,i*u.2))
  rw [glift_at,glift_at]
  simp [Solution,mul_assoc]

theorem LiftLaw.admissible (T : LiftLaw r L) : Admissible r (glift L) := by
  let e := fiberEquiv n B
  constructor
  · constructor
    · intro v w h
      obtain ⟨⟨x,i⟩,rfl⟩ := e.surjective v
      obtain ⟨⟨y,j⟩,rfl⟩ := e.surjective w
      apply (glift_at _ _ _ _).2
      simpa using T.rev ((glift_at _ _ _ _).1 h)
    · intro v h
      obtain ⟨⟨x,i⟩,rfl⟩ := e.surjective v
      exact T.diag x (by simpa using (glift_at _ _ _ _).1 h)
  · intro v w h
    obtain ⟨⟨x,i⟩,rfl⟩ := e.surjective v
    obtain ⟨⟨y,j⟩,rfl⟩ := e.surjective w
    obtain ⟨u,hu⟩ := T.covered ((glift_at _ _ _ _).1 h)
    exact ⟨_,(lift_common x y i j u).1 hu⟩
  · intro v w h
    obtain ⟨⟨x,i⟩,rfl⟩ := e.surjective v
    obtain ⟨⟨y,j⟩,rfl⟩ := e.surjective w
    exact atMost_equiv _ (translate n i) (lift_common x y i j) (T.bound ((glift_at _ _ _ _).1 h))

theorem law_of_admissible (A : Admissible r (glift L)) : LiftLaw r L := by
  have edge (x y : Vertex n) (d : B) (h : L x y d) :
      glift L (fiberEquiv n B (x,1)) (fiberEquiv n B (y,d)) := by simpa using h
  have eq (x y : Vertex n) (d : B) (v : Vertex (n * Fintype.card B)) :
      Common (glift L) (fiberEquiv n B (x,1)) (fiberEquiv n B (y,d)) v ↔
        Solution L x y d ((translate n 1).symm v) := by
    simpa using (lift_common (L:=L) x y 1 d ((translate n 1).symm v)).symm
  constructor
  · intro x y d h
    simpa using A.sym (edge x y d h)
  · exact fun x h => A.loopless _ (edge x x 1 h)
  · intro x y d h
    obtain ⟨v,hv⟩ := A.covered (edge x y d h)
    exact ⟨_,(eq x y d v).1 hv⟩
  · intro x y d h
    exact atMost_equiv _ (translate n 1).symm (eq x y d) (A.bound (edge x y d h))

def labelMass (L : Labels n B) := ∑ x, ∑ y, ∑ d, valP (L x y d)

theorem glift_mass (L : Labels n B) : mass (glift L) = Fintype.card B * labelMass L := by
  let e := fiberEquiv n B
  have sums (f : Vertex (n * Fintype.card B) → ℕ) :
      ∑ v, f v = ∑ x, ∑ i, f (e (x,i)) := by
    rw [← e.sum_comp f]
    exact sum_product _ _ _
  have inside (x y : Vertex n) (i : B) :
      ∑ j, valP (glift L (e (x,i)) (e (y,j))) = ∑ d, valP (L x y d) := by
    apply Fintype.sum_equiv (Equiv.mulLeft i⁻¹)
    intro j
    simp [e,Equiv.mulLeft]
  unfold mass labelMass
  rw [sums]
  simp_rw [sums,inside]
  simp [← mul_sum]

theorem lift_bound (T : LiftLaw r L) (top : Maximum (n * Fintype.card B) r a)
    (count : 2 * m ≤ Fintype.card B * labelMass L) : m ≤ a := by
  rw [← glift_mass] at count
  exact top.2 _ _ T.admissible (mass_enough.mp count)

end
end Erdos.P600
