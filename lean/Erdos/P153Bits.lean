module
public import Erdos.P153Witness
public import Mathlib.Tactic.Ring

/-! Finite exponential tail and simultaneous tests in arcos.md §5.
Instead of using Chernoff as a black box, count 2^(number of failures).
A sample space may encode arbitrary repeated or dependent bit words. -/
@[expose] public section
namespace Erdos.P153
open Finset

variable {W E X I : Type}

def Quarter (space : Finset W) (U : Finset E) (pass : W → E → Bool) : Prop :=
  ∀ A ⊆ U, 4^A.card * (space.filter fun w => ∀ e ∈ A, pass w e = true).card =
    space.card

def UniformBits (space : Finset W) (bits : W → X → Bool) (d : ℕ) : Prop :=
  ∀ T : Finset X, T.card ≤ d → ∀ b : X → Bool,
    2^T.card * (space.filter fun w => ∀ x ∈ T, bits w x = b x).card = space.card

def pairCheck (bits : W → X → Bool) (b : X → Bool) (L : E → Finset X)
    (w : W) (e : E) : Bool := decide (∀ x ∈ L e, bits w x = b x)

theorem quarter_of_uniform [DecidableEq X] {space : Finset W} {U : Finset E}
    {bits : W → X → Bool} {d : ℕ} {L : E → Finset X}
    (hu : UniformBits space bits d) (hs : 2*U.card ≤ d)
    (hm : Matching U L) (hL : ∀ e ∈ U, (L e).card = 2) (b : X → Bool) :
    Quarter space U (pairCheck bits b L) := by
  classical
  intro A ha
  have ca : (A.biUnion L).card = 2 * A.card := by
    rw [card_biUnion (fun e he f hf ne => hm (ha he) (ha hf) ne)]
    rw [sum_const_nat (m:=2) (fun e he => hL e (ha he)), Nat.mul_comm]
  have eq := hu (A.biUnion L) (by rw [ca]; have := card_le_card ha; omega) b
  have ev : (space.filter fun w => ∀ e ∈ A, pairCheck bits b L w e = true) =
      (space.filter fun w => ∀ x ∈ A.biUnion L, bits w x = b x) := by
    ext w
    simp only [mem_filter, pairCheck, decide_eq_true_eq]
    constructor
    · rintro ⟨hw, he⟩
      refine ⟨hw, fun x hx => ?_⟩
      obtain ⟨e, ha', hx'⟩ := mem_biUnion.mp hx
      exact he e ha' x hx'
    · rintro ⟨hw, he⟩
      exact ⟨hw, fun e ha' x hx => he x (mem_biUnion.mpr ⟨e,ha',hx⟩)⟩
  rw [ev]
  rw [ca, pow_mul] at eq
  exact eq

def wt (pass : W → E → Bool) (U : Finset E) (w : W) : ℕ :=
  ∏ e ∈ U, if pass w e then 1 else 2

theorem exact_weight {space : Finset W} {U : Finset E} {pass : W → E → Bool}
    (hq : Quarter space U pass) :
    4^U.card * (∑ w ∈ space, wt pass U w) = 7^U.card * space.card := by
  classical
  induction U using Finset.induction_on generalizing space with
  | empty => simp [wt]
  | @insert e U he ih =>
    let sub := space.filter fun w => pass w e = true
    have subcnt : 4 * sub.card = space.card := by
      have h := hq {e} (by simp)
      simpa [sub] using h
    have subq : Quarter sub U pass := by
      intro A ha
      have nea : e ∉ A := fun h => he (ha h)
      have idx := hq (insert e A) (insert_subset_insert e ha)
      have eq : (space.filter fun w => ∀ f ∈ insert e A, pass w f = true) =
          (sub.filter fun w => ∀ f ∈ A, pass w f = true) := by
        ext w
        simp [sub, and_assoc]
      rw [eq, card_insert_of_notMem nea, pow_succ, ← subcnt] at idx
      apply Nat.eq_of_mul_eq_mul_left (show 0 < 4 by decide)
      rw [← mul_assoc, mul_comm 4]
      exact idx
    have hU := ih (space:=space) (fun A ha => hq A (Subset.trans ha (subset_insert _ _)))
    have hS := ih subq
    have recU :
        (∑ w ∈ space, wt pass (insert e U) w) + (∑ w ∈ sub, wt pass U w) =
         2 * (∑ w ∈ space, wt pass U w) := by
      unfold sub
      rw [sum_filter, ← sum_add_distrib, mul_sum]
      apply sum_congr rfl
      intro w _
      unfold wt
      rw [prod_insert he]
      cases hv : pass w e <;> simp [two_mul]
    have rec₄ := congrArg (fun z : ℕ => 4 * (4^U.card * z)) recU
    simp only [mul_add] at rec₄
    rw [hS, mul_left_comm (4^U.card) 2, hU, mul_left_comm 4 (7^U.card),
      subcnt] at rec₄
    rw [card_insert_of_notMem he, pow_succ, pow_succ, mul_comm (4^U.card) 4,
      mul_comm (7^U.card) 7, mul_assoc, mul_assoc 7]
    omega

def failures (pass : W → E → Bool) (U : Finset E) (space : Finset W) : Finset W :=
  space.filter fun w => 8 * (U.filter fun e => pass w e = true).card < U.card

theorem few_pass {space : Finset W} {U : Finset E} {pass : W → E → Bool}
    (hq : Quarter space U pass) :
    4^U.card * ((failures pass U space).card * 2^(U.card - U.card/8)) ≤
      7^U.card * space.card := by
  rw [← exact_weight hq]
  apply Nat.mul_le_mul_left
  calc
    _ = ∑ _ ∈ failures pass U space, 2^(U.card - U.card/8) := by simp
    _ ≤ ∑ w ∈ failures pass U space, wt pass U w := by
      refine sum_le_sum fun w hw => ?_
      have h := (mem_filter.mp hw).2
      have he := card_filter_add_card_filter_not (s:=U) (fun e => pass w e = true)
      unfold wt
      rw [prod_ite, prod_const, prod_const, one_pow, one_mul]
      exact Nat.pow_le_pow_right (by decide) (by omega)
    _ ≤ ∑ w ∈ space, wt pass U w := sum_le_sum_of_subset (filter_subset _ _)

/-- Arbitrarily overlapping systems of tests, with no assumptions about
dependence between systems. -/
theorem union_tests [DecidableEq W] {space : Finset W} {family : Finset I}
    (tests : I → Finset E) (pass : I → W → E → Bool)
    (hq : ∀ i ∈ family, Quarter space (tests i) (pass i))
    {A B : ℕ}
    (htail : ∀ i ∈ family, 7^(tests i).card * A ≤
        4^(tests i).card * 2^((tests i).card - (tests i).card/8) * B) :
    A * (family.biUnion fun i => failures (pass i) (tests i) space).card ≤
       family.card * (B * space.card) := by
  calc
    _ ≤ A * ∑ i ∈ family, (failures (pass i) (tests i) space).card :=
      Nat.mul_le_mul_left _ card_biUnion_le
    _ ≤ ∑ _ ∈ family, B * space.card := by
      rw [mul_sum]
      refine sum_le_sum fun i hi => ?_
      let m := (tests i).card
      let C := 4^m * 2^(m-m/8)
      have hC : 0 < C := Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide))
      apply Nat.le_of_mul_le_mul_left _ hC
      have hf := few_pass (hq i hi)
      calc
        _ = A * (4^m * ((failures (pass i) (tests i) space).card * 2^(m-m/8))) := by
            unfold C; ring
        _ ≤ A * (7^m * space.card) := Nat.mul_le_mul_left _ hf
        _ = 7^m * A * space.card := by ring
        _ ≤ C * B * space.card := Nat.mul_le_mul_right _ (htail i hi)
        _ = _ := by ring
    _ = _ := by simp


/-- Each group of sixteen disjoint two-bit tests yields a factor of two. -/
theorem tail_num (m t : ℕ) (h : 16*t ≤ m) :
    7^m * 2^t ≤ 4^m * 2^(m-m/8) * 1 := by
  suffices 7^m * 2^(m/16) ≤ 4^m * 2^(m-m/8) by
    rw [mul_one]
    exact le_trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide) (by omega))) this
  clear h t
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    by_cases h : m < 16
    · exact (show ∀ n : Fin 16, 7^n.val * 2^(n.val/16) ≤
        4^n.val * 2^(n.val - n.val/8) by decide) ⟨m,h⟩
    let n := m-16
    have hn : m = n+16 := by unfold n; omega
    have hint := ih n (by omega)
    have shift : m-m/8 = n-n/8+14 := by omega
    have sh : m/16 = n/16+1 := by omega
    rw [shift, sh, hn, pow_add, pow_add, pow_add, pow_add]
    calc
      _ = (7^n * 2^(n/16)) * (7^16 * 2) := by ring
      _ ≤ (4^n * 2^(n-n/8)) * (4^16 * 2^14) := Nat.mul_le_mul hint (by decide)
      _ = _ := by ring

theorem uniform_all_words [DecidableEq X] [Fintype X] (d : ℕ) :
    UniformBits (univ : Finset X).powerset
      (fun T x => decide (x ∈ T)) d := by
  classical
  intro T _ b
  let R := T.filter fun x => b x = true
  have eq :
      ((univ : Finset X).powerset.filter
        (fun S => ∀ x ∈ T, decide (x ∈ S) = b x)).card =
          ((univ \ T).powerset).card := by
    refine card_bij (fun S _ => S \ T) ?_ ?_ ?_
    · intro S _
      exact mem_powerset.mpr (sdiff_subset_sdiff (subset_univ _) (Subset.refl _))
    · intro S hS F hF heq
      ext x
      by_cases hx : x ∈ T
      · have eq' := ((mem_filter.mp hS).2 x hx).trans ((mem_filter.mp hF).2 x hx).symm
        simpa using eq'
      · have eq' := congrArg (fun Y : Finset X => x ∈ Y) heq
        simpa [hx] using eq'
    · intro S hs
      have ht (x : X) (hx : x ∈ S) : x ∉ T := (mem_sdiff.mp (mem_powerset.mp hs hx)).2
      refine ⟨S ∪ R, mem_filter.mpr ⟨mem_powerset.mpr (subset_univ _), ?_⟩, ?_⟩
      · intro x hx
        have ns : x ∉ S := fun h => ht _ h hx
        simp [ns, R, hx]
      · ext x
        simp only [mem_sdiff, mem_union, R, mem_filter]
        constructor
        · rintro ⟨h | ⟨h,_⟩, hn⟩
          · exact h
          · exact False.elim (hn h)
        · exact fun h => ⟨Or.inl h, ht x h⟩
  simp only
  rw [eq, card_powerset, card_powerset, ← pow_add, card_sdiff_of_subset (subset_univ _),
      Nat.add_sub_of_le (card_le_card (subset_univ T))]

theorem few_bad_words [DecidableEq W] [DecidableEq X] {space : Finset W}
    {family : Finset I} {bits : W → X → Bool} {d t : ℕ}
    (tests : I → Finset E) (positions : I → E → Finset X) (prescribed : I → X → Bool)
    (hu : UniformBits space bits d)
    (sizes : ∀ i ∈ family, 16*t ≤ (tests i).card ∧ 2*(tests i).card ≤ d)
    (pairs : ∀ i ∈ family, ∀ e ∈ tests i, (positions i e).card = 2)
    (disj : ∀ i ∈ family, Matching (tests i) (positions i)) :
    2^t * (family.biUnion fun i =>
      failures (pairCheck bits (prescribed i) (positions i)) (tests i) space).card ≤
        family.card * space.card := by
  simpa only [one_mul] using union_tests (family := family) tests
    (fun i => pairCheck bits (prescribed i) (positions i))
    (fun i hi => quarter_of_uniform hu (sizes i hi).2 (disj i hi) (pairs i hi) _)
    (A:=2^t) (B:=1) (fun i hi => tail_num _ t (sizes i hi).1)

end Erdos.P153
