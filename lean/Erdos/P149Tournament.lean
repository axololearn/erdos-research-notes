module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Finset.Union
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum

/-! Red incidences in bipartite supports for strong edge colouring. -/
@[expose] public section
namespace Erdos.P149Tournament
open Finset

variable {X Y : Type*} {R S : Y → Finset X}

def covers (A B : Y → Finset X) (i k : X) : Prop :=
  ∀ y, i ∈ A y → k ∈ B y

theorem either_way
    (h : ∀ (i k : X) (y z : Y), i ∈ R y → k ∈ R z → k ∈ S y ∨ i ∈ S z)
    (i k : X) : covers R S i k ∨ covers R S k i := by
  classical
  by_cases hc : covers R S i k
  · exact Or.inl hc
  · right
    simp only [covers, not_forall] at hc
    obtain ⟨y, hi, hk⟩ := hc
    intro z hz
    exact (h i k y z hi hz).resolve_left hk

variable [Fintype X] [LinearOrder X]

noncomputable def closed (A B : Y → Finset X) (i : X) : Finset X := by
  classical
  exact univ.filter (fun k => covers A B i k ∧ (¬covers A B k i ∨ i ≤ k))

theorem mem_closed (i k : X) :
    k ∈ closed R S i ↔ covers R S i k ∧ (¬covers R S k i ∨ i ≤ k) := by
  classical
  simp [closed]

theorem loop (hs : ∀ y, R y ⊆ S y) (i : X) : i ∈ closed R S i :=
  (mem_closed _ _).2 ⟨fun y h => hs y h, Or.inr le_rfl⟩

theorem one_way (h : ∀ i k, covers R S i k ∨ covers R S k i) (i k : X) :
    k ∈ closed R S i ∨ i ∈ closed R S k := by
  rw [mem_closed, mem_closed]
  by_cases a : covers R S i k
  · by_cases b : covers R S k i
    · rcases le_total i k with hik | hki
      · exact Or.inl ⟨a, Or.inr hik⟩
      · exact Or.inr ⟨b, Or.inr hki⟩
    · exact Or.inl ⟨a, Or.inl b⟩
  · exact Or.inr ⟨(h i k).resolve_left a, Or.inl a⟩

theorem only_loop {i k : X} (a : k ∈ closed R S i) (b : i ∈ closed R S k) : i = k := by
  rw [mem_closed] at a b
  exact le_antisymm (a.2.resolve_left (not_not.mpr b.1)) (b.2.resolve_left (not_not.mpr a.1))

theorem closed_subset {i : X} {y : Y} (h : i ∈ R y) : closed R S i ⊆ S y := by
  intro k hk
  exact ((mem_closed _ _).1 hk).1 y h

theorem out_size (active : ∀ i, ∃ y, i ∈ R y) (cap : ∀ y, (S y).card ≤ 6)
    (i : X) : (closed R S i).card ≤ 6 := by
  obtain ⟨y,h⟩ := active i
  exact le_trans (card_le_card (closed_subset h)) (cap y)


theorem eleven (P : X → Finset X) (hle : ∀ i, (P i).card ≤ 6) (hl : ∀ i, i ∈ P i)
    (h : ∀ i k, k ∈ P i ∨ i ∈ P k) : Fintype.card X ≤ 11 := by
  let e : X → X → ℕ := fun i k => if k ∈ P i then 1 else 0
  have s : ∀ i, ∑ k, e i k ≤ 6 := by
    intro i
    dsimp [e]
    rw [← sum_filter]
    simpa using hle i
  have st := sum_le_sum (s:=univ) (fun i _ => s i)
  simp only [sum_const, card_univ, smul_eq_mul] at st
  have p : ∀ i k, 1 + (if i = k then 1 else 0) ≤ e i k + e k i := by
    intro i k
    by_cases heq : i = k
    · subst k
      simp [e, hl]
    · rcases h i k with h1 | h1 <;> simp [e, heq, h1]
  have u := sum_le_sum (s:=univ)
    (fun i _ => sum_le_sum (s:=univ) (fun k _ => p i k))
  simp only [sum_add_distrib, sum_const, card_univ, smul_eq_mul, mul_one,
    sum_ite_eq, mem_univ, ite_true] at u
  have hh : (∑ i, ∑ k, e k i) = ∑ k, ∑ i, e k i := sum_comm
  rw [hh] at u
  by_contra! hbad
  nlinarith

def compress (P : X → Finset X) (I : Finset X) := I.biUnion P

def fill (P : X → Finset X) (S : Finset X) := univ.filter (fun i => P i ⊆ S)

theorem compress_sub (y : Y) : compress (closed R S) (R y) ⊆ S y := by
  intro i hi
  obtain ⟨k,hk,hki⟩ := mem_biUnion.mp hi
  exact closed_subset hk hki

theorem grows (P : X → Finset X) (I : Finset X) : I ⊆ fill P (compress P I) := by
  intro i hi
  exact mem_filter.mpr ⟨mem_univ _,fun x hx => mem_biUnion.mpr ⟨i,hi,hx⟩⟩

theorem fixed_point (P : X → Finset X) (I : Finset X) :
    compress P (fill P (compress P I)) = compress P I := by
  apply Subset.antisymm
  · intro i hi
    obtain ⟨k,hk,hki⟩ := mem_biUnion.mp hi
    exact (mem_filter.mp hk).2 hki
  · intro i hi
    obtain ⟨k,hk,hki⟩ := mem_biUnion.mp hi
    exact mem_biUnion.mpr ⟨k,grows P I hk,hki⟩

theorem filled_clique (P : X → Finset X) (ho : ∀ i k, k ∈ P i ∨ i ∈ P k)
    (I J : Finset X) {i k : X} (h : i ∈ fill P I) (g : k ∈ fill P J) :
    k ∈ I ∨ i ∈ J := by
  exact (ho i k).imp (fun t => (mem_filter.mp h).2 t) (fun t => (mem_filter.mp g).2 t)


theorem reduce (hs : ∀ y, R y ⊆ S y)
    (h : ∀ (i k : X) (y z : Y), i ∈ R y → k ∈ R z → k ∈ S y ∨ i ∈ S z)
    (active : ∀ i, ∃ y, i ∈ R y) (cap : ∀ y, (S y).card ≤ 6) :
    Fintype.card X ≤ 11 ∧
    ∃ (P : X → Finset X) (B A : Y → Finset X),
    (∀ i, i ∈ P i ∧ (P i).card ≤ 6) ∧ (∀ i k, k ∈ P i ∨ i ∈ P k) ∧
    (∀ i k, k ∈ P i → i ∈ P k → i = k) ∧
    (∀ y, R y ⊆ A y ∧ A y ⊆ B y ∧ B y ⊆ S y) ∧
    (∀ y, B y = compress P (A y) ∧ A y = fill P (B y)) ∧
    (∀ (i k : X) (y z : Y), i ∈ A y → k ∈ A z → k ∈ B y ∨ i ∈ B z) := by
  let P := closed R S
  have hp : ∀ i, i ∈ P i := loop hs
  have hd : ∀ i, (P i).card ≤ 6 := out_size active cap
  have hc : ∀ i k, k ∈ P i ∨ i ∈ P k := one_way (either_way h)
  let B := fun y => compress P (R y)
  let A := fun y => fill P (B y)
  refine ⟨eleven P hd hp hc, P,B,A, fun i => ⟨hp i,hd i⟩,hc,
    (fun _ _ a b => only_loop a b), ?_, ?_, ?_⟩
  · intro y
    refine ⟨grows P (R y),?_,compress_sub y⟩
    intro i hi
    exact (mem_filter.mp hi).2 (hp i)
  · intro y
    exact ⟨(fixed_point P (R y)).symm,rfl⟩
  · intro i k y z
    exact filled_clique P hc (B y) (B z)

variable [Fintype Y] [DecidableEq Y]

def squares (B : Y → Finset X) (y : Y) (i : X) : ℕ :=
  ∑ z ∈ univ.erase y, if i ∈ B z then ((B y ∩ B z).card - 1) else 0

omit [Fintype X] in
theorem squares_mono {B : Y → Finset X} (h : ∀ y, B y ⊆ S y) (y : Y) (i : X) :
    squares B y i ≤ squares S y i := by
  apply sum_le_sum
  intro z _
  by_cases hi : i ∈ B z
  · rw [ite_eq_left hi, ite_eq_left (h z hi)]
    apply Nat.sub_le_sub_right
    apply card_le_card
    exact inter_subset_inter (h y) (h z)
  · rw [ite_eq_right hi]
    exact Nat.zero_le _


noncomputable def charge (l : ℕ) : ℝ :=
  if l ≤ 15 then 180 / (61*(20+3*(l:ℝ))) else 0

theorem charge_nn (l : ℕ) : 0 ≤ charge l := by
  unfold charge
  split
  · exact div_nonneg (by norm_num) (by have : (0:ℝ) ≤ l := Nat.cast_nonneg _; linarith)
  · exact le_rfl

theorem charge_le {x : ℝ} {l : ℕ} (h : 45 ≤ x) (hd : x+(l:ℝ) ≤ 60) :
    (1-1/61)/(3*22+1-1/3-x) ≤ charge l := by
  have hl : (l:ℝ) ≤ 15 := by linarith
  have hl' : l ≤ 15 := by exact_mod_cast hl
  have hn : (0:ℝ) ≤ l := Nat.cast_nonneg _
  rw [charge, ite_eq_left hl', div_le_div_iff₀ (by linarith) (by linarith)]
  linarith

omit [Fintype X] in
theorem transfer {B A : Y → Finset X} (d : Y → X → ℝ)
    (hs : ∀ y, B y ⊆ S y) (hr : ∀ y, R y ⊆ A y)
    (h : ∀ y, ∀ i ∈ R y, 45 ≤ d y i)
    (hd : ∀ y, ∀ i ∈ R y, d y i + (squares S y i : ℝ) ≤ 60) :
    (∑ y, ∑ i ∈ R y, (1-1/61)/(3*22+1-1/3-d y i)) ≤
       ∑ y, ∑ i ∈ A y, charge (squares B y i) := by
  apply sum_le_sum
  intro y _
  refine le_trans ?_ (sum_le_sum_of_subset_of_nonneg (hr y) (fun _ _ _ => charge_nn _))
  apply sum_le_sum
  intro i hi
  apply charge_le (h y i hi)
  have hx : (squares B y i:ℝ) ≤ (squares S y i:ℝ) := by exact_mod_cast squares_mono hs y i
  linarith only [hd y i hi, hx]

theorem budget (x : ℝ) (h : 10^9*x ≤ 1746227776) : x < 2 := by linarith

end Erdos.P149Tournament
