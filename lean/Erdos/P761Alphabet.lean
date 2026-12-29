module
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Erdos.P761Triple
public import Mathlib.Data.Fintype.Option
public import Mathlib.Data.Fintype.Sigma
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Data.Fintype.Sort

/-! A canonical finite alphabet realizing every Boolean ideal with one
extra symbol for every pair (maximal element, color in that element). -/
@[expose] public section
namespace Erdos.P761.Triple
open Finset

variable (C : Type*) [DecidableEq C] [Fintype C]

def BI := {I : Finset (Finset C) // ∀ A B, A ⊆ B → B ∈ I → A ∈ I}

variable {C}

def Slot (I : BI C) :=
  {p : Finset C × C // p.1 ∈ I.val ∧ p.2 ∈ p.1 ∧
    ∀ A ∈ I.val, p.1 ⊆ A → p.1 = A}

variable (C) in
abbrev Symbol := Σ I : BI C, Option (Slot I)

variable (C) in
noncomputable instance biFinite : Fintype (BI C) := by
  classical
  unfold BI
  infer_instance

noncomputable instance slotsFinite (I : BI C) : Fintype (Slot I) := by
  classical
  unfold Slot
  infer_instance

theorem alphabet_card (C : Type*) [Fintype C] [DecidableEq C] :
    Fintype.card (Symbol C) = Fintype.card (BI C) +
      ∑ I : BI C, Fintype.card (Slot I) := by
  rw [Fintype.card_sigma]
  simp only [Fintype.card_option, sum_add_distrib, sum_const, card_univ, nsmul_eq_mul, mul_one]
  exact Nat.add_comm _ _

def level (x : Symbol C) : ℕ :=
  2 * (Fintype.card (Finset C) - x.1.val.card) + if x.2.isSome then 0 else 1

noncomputable def rank (x : Symbol C) :=
  level x * Fintype.card (Symbol C) + (Fintype.equivFin (Symbol C) x).val

theorem rank_mono {x y : Symbol C} (h : level x < level y) : rank x < rank y := by
  have h' := Nat.mul_le_mul_right (Fintype.card (Symbol C)) (Nat.succ_le_of_lt h)
  rw [Nat.succ_mul] at h'
  have := (Fintype.equivFin (Symbol C) x).isLt
  unfold rank
  omega

theorem rank_inj : Function.Injective (rank (C:=C)) := by
  intro x y h
  have hl : level x = level y :=
    le_antisymm (le_of_not_gt fun h' => (rank_mono h').ne h.symm)
      (le_of_not_gt fun h' => (rank_mono h').ne h)
  apply (Fintype.equivFin (Symbol C)).injective
  apply Fin.ext
  unfold rank at h
  rw [hl] at h
  exact Nat.add_left_cancel h

variable (C) in
noncomputable instance alphabetOrder : LinearOrder (Symbol C) := LinearOrder.lift' rank rank_inj

theorem level_mono {x y : Symbol C} (h : x < y) : level x ≤ level y := by
  change rank x < rank y at h
  exact le_of_not_gt fun h' => (rank_mono h').not_ge h.le

theorem earlier {x y : Symbol C} (h : x < y) (eq : x.1.val = y.1.val) :
    ∃ a, x.2 = some a := by
  obtain ⟨I,s⟩ := x
  obtain ⟨J,t⟩ := y
  have : I = J := Subtype.ext eq
  subst J
  cases s with
  | some a => exact ⟨a,rfl⟩
  | none =>
    cases t with
    | none => exact False.elim (lt_irrefl _ h)
    | some a =>
      have := level_mono h
      simp [level] at this
      omega

variable [Nonempty C]

noncomputable def tag (x : Symbol C) : Finset C × C :=
  match x.2 with
  | some a => a.val
  | none => (∅, Classical.choice inferInstance)

noncomputable def alphabet (C : Type*) [DecidableEq C] [Fintype C] [Nonempty C] :
    Blocks (Symbol C) C where
  ideal := fun x => x.1.val
  slot := tag
  down := fun y => y.1.property
  order := by
    intro x y h sub
    have := level_mono h
    unfold level at this
    have hu := x.1.val.card_le_univ
    have hv := y.1.val.card_le_univ
    apply eq_of_subset_of_card_le sub
    split_ifs at this <;> omega
  active := by
    intro x y h eq
    obtain ⟨a,ha⟩ := earlier h eq
    rw [← eq]
    simp only [tag, ha]
    exact a.property
  distinct := by
    intro x x' y h k eq eq' ht
    obtain ⟨I,s⟩ := x
    obtain ⟨J,t⟩ := x'
    have hIJ : I = J := Subtype.ext (eq.trans eq'.symm)
    subst J
    obtain ⟨a,ha⟩ := earlier h eq
    obtain ⟨b,hb⟩ := earlier k eq'
    change Slot I at a b
    change s = some a at ha
    change t = some b at hb
    subst s
    subst t
    have : a = b := Subtype.ext ht
    rw [this]

variable (C) in
noncomputable def size := Fintype.card (BI C) + ∑ I : BI C, Fintype.card (Slot I)

noncomputable def numbered (C : Type*) [DecidableEq C] [Fintype C] [Nonempty C] :
    Blocks (Fin (size C)) C :=
  let a := alphabet C
  let e := monoEquivOfFin (Symbol C) (alphabet_card C)
  { ideal := fun x => a.ideal (e x)
    slot := fun x => a.slot (e x)
    down := fun x => a.down (e x)
    order := fun _ _ h => a.order _ _ (e.strictMono h)
    active := fun _ _ h => a.active _ _ (e.strictMono h)
    distinct := fun _ _ _ h h' ex ex' ht =>
      e.injective (a.distinct _ _ _ (e.strictMono h) (e.strictMono h') ex ex' ht) }

/-- The lower bound for vertex arboricity thresholds on increasing triples,
using the one-degeneracy characterization of forests. -/
theorem triples (C : Type*) [DecidableEq C] [Fintype C] [Nonempty C] :
    ∃ paint : (Fin (size C) × Fin (size C) × Fin (size C)) → C,
      ∀ S : Finset (Fin (size C) × Fin (size C) × Fin (size C)), S.Nonempty →
      ∀ c, (∀ v ∈ S, valid v ∧ paint v = c) →
      ∃ v ∈ S, ∀ u ∈ S, adj u v → ∀ u' ∈ S, adj u' v → u = u' :=
  ⟨(numbered C).color, fun _ hs c hc => forest _ _ hs c hc⟩

end Erdos.P761.Triple
