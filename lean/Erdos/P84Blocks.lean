module
public import Mathlib.Data.Finset.Card
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Ring

@[expose] public section
namespace Erdos.P84
open Finset

def toll (x y : Bool) : ℤ := if x = y then 0 else 1

structure Block where
  left : Bool
  right : Bool
  u : Bool → ℤ
  v : Bool → ℤ

def weight (B : Block) (e : Bool × Bool) : ℤ :=
  B.u e.1 + B.v e.2 + toll B.left e.1 + toll e.1 e.2 + toll e.2 B.right

theorem mixed (B : Block) :
    weight B (false,false) + weight B (true,true) -
    weight B (false,true) - weight B (true,false) = -2 := by
  simp [weight,toll]
  ring

theorem nonconstant (B : Block) (e : Bool × Bool) :
    ∃ e', weight B e' ≠ weight B e := by
  by_contra h
  have hh (x) : weight B x = weight B e := by
    by_contra hx
    exact h ⟨x,hx⟩
  have hm := mixed B
  rw [hh (false,false), hh (true,true), hh (false,true), hh (true,false)] at hm
  omega

def record (S : Finset ℕ) (B : ℕ → Block) (c : ℤ) : Set ℤ :=
  {z | ∃ e : ℕ → Bool × Bool, z = c + ∑ i ∈ S, weight (B i) (e i)}


theorem small_values (S : Finset ℕ) (d : ℕ → ℤ) (N : ℕ) (hN : 0 < N)
    (hcost : (∑ i ∈ S, (d i).natAbs) ≤ N) :
    S.card ≤ 2 * (S.filter fun i => (d i).natAbs * S.card ≤ 2*N).card := by
  let p (i : ℕ) := (d i).natAbs * S.card ≤ 2*N
  have hs : ∑ _i ∈ S, 2*N ≤
      ∑ i ∈ S, ((d i).natAbs * S.card + (if p i then 2*N else 0)) := by
    apply sum_le_sum
    intro i _
    simp only [p]
    split <;> omega
  rw [sum_const, nsmul_eq_mul, Nat.cast_id, sum_add_distrib, ← sum_mul, ← sum_filter,
      sum_const, nsmul_eq_mul, Nat.cast_id] at hs
  have hu := Nat.mul_le_mul_right S.card hcost
  apply Nat.le_of_mul_le_mul_left _ hN
  calc
    N * S.card ≤ (S.filter p).card * (2*N) := by
      rw [show S.card * (2*N) = N*S.card + N*S.card by ring] at hs
      exact Nat.le_of_add_le_add_left (hs.trans (Nat.add_le_add_right hu _))
    _ = N * (2 * (S.filter p).card) := by ring

theorem many_copies (S : Finset ℕ) (d : ℕ → ℤ) (N : ℕ) (hN : 0 < N)
    (hs : 0 < S.card) (hd : ∀ i ∈ S, d i ≠ 0)
    (hcost : (∑ i ∈ S, (d i).natAbs) ≤ N) :
    ∃ t : ℤ, t ≠ 0 ∧ t.natAbs * S.card ≤ 2*N ∧
      ∃ U : Finset ℕ, U ⊆ S ∧ S.card * S.card ≤ 8*N*U.card ∧ ∀ i ∈ U, d i = t := by
  let Y := S.filter fun i => (d i).natAbs * S.card ≤ 2*N
  let V := Y.image d
  let L := 2*N / S.card
  have hy : S.card ≤ 2*Y.card := small_values S d N hN hcost
  have hv (x : ℤ) (hx : x ∈ V) : x ≠ 0 ∧ x.natAbs ≤ L := by
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hx
    obtain ⟨his,hdi⟩ := mem_filter.mp hi
    exact ⟨hd i his, (Nat.le_div_iff_mul_le hs).mpr hdi⟩
  let f (x : ℤ) := (x + L - if x > 0 then 1 else 0).toNat
  have bound : V.card ≤ 2*L := by
    rw [← card_range (2*L)]
    apply card_le_card_of_injOn f
    · intro x hx
      have := hv x hx
      apply mem_range.mpr
      dsimp [f]
      split <;> omega
    intro x hx y hy' he
    have := hv x hx
    have := hv y hy'
    dsimp [f] at he
    split at he <;> split at he <;> omega
  have vn : V.Nonempty := (card_pos.mp (show 0 < Y.card by omega)).image d
  obtain ⟨t,ht,hmax⟩ := exists_max_image V (fun t => (Y.filter fun i => d i = t).card) vn
  let U := Y.filter fun i => d i = t
  refine ⟨t,(hv t ht).1,(Nat.le_div_iff_mul_le hs).mp (hv t ht).2,
    U,fun _ hi => (mem_filter.mp (mem_filter.mp hi).1).1,?_,fun _ hi => (mem_filter.mp hi).2⟩
  have vb : V.card * S.card ≤ 4*N := calc
    _ ≤ 2*L * S.card := Nat.mul_le_mul_right _ bound
    _ = 2*(L*S.card) := Nat.mul_assoc _ _ _
    _ ≤ 2*(2*N) := Nat.mul_le_mul_left _ (Nat.div_mul_le_self _ _)
    _ = 4*N := by ring
  have yb : Y.card ≤ V.card * U.card := calc
    _ = ∑ x ∈ V, (Y.filter fun i => d i = x).card :=
      card_eq_sum_card_fiberwise (fun i hi => mem_image_of_mem d hi)
    _ ≤ ∑ _ ∈ V, U.card := sum_le_sum hmax
    _ = V.card * U.card := by simp
  calc
    _ ≤ 2*(V.card*U.card)*S.card := Nat.mul_le_mul_right _ (by omega)
    _ = 2*(V.card*S.card)*U.card := by ring
    _ ≤ 2*(4*N)*U.card := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ vb)
    _ = _ := by ring


/-- Every recorded value starts a progression whose common difference may be negative. -/
theorem progression (S : Finset ℕ) (B : ℕ → Block) (c z : ℤ) (N : ℕ)
    (hN : 0 < N) (hs : 0 < S.card) (hz : z ∈ record S B c)
    (hcost : ∀ (e e' : ℕ → Bool × Bool),
      (∑ i ∈ S, (weight (B i) (e' i) - weight (B i) (e i)).natAbs) ≤ N) :
    ∃ t : ℤ, t ≠ 0 ∧ t.natAbs * S.card ≤ 2*N ∧
      ∃ m : ℕ, S.card * S.card ≤ 8*N*m ∧
        ∀ j : ℕ, j ≤ m → z + j*t ∈ record S B c := by
  obtain ⟨e,rfl⟩ := hz
  let e' (i : ℕ) := Classical.choose (nonconstant (B i) (e i))
  let d (i : ℕ) := weight (B i) (e' i) - weight (B i) (e i)
  have hd (i : ℕ) (_ : i ∈ S) : d i ≠ 0 :=
    sub_ne_zero.mpr (Classical.choose_spec (nonconstant (B i) (e i)))
  obtain ⟨t,ht,hb,U,hu,hk,he⟩ := many_copies S d N hN hs hd (hcost e e')
  refine ⟨t,ht,hb,U.card,hk,?_⟩
  intro j hj
  obtain ⟨J,_,hJ,hj'⟩ := exists_subsuperset_card_eq (empty_subset U) (by simp : (∅ : Finset ℕ).card ≤ j) hj
  let w (i : ℕ) := if i ∈ J then e' i else e i
  have eq (i : ℕ) : weight (B i) (w i) =
      weight (B i) (e i) + (if i ∈ J then t else 0) := by
    dsimp [w]
    split
    · rename_i hi
      have := he i (hJ hi)
      dsimp [d] at this
      omega
    · simp
  have part : (S.filter fun i => i ∈ J) = J := by
    ext i
    exact mem_filter.trans ⟨fun h => h.2, fun hi => ⟨hu (hJ hi),hi⟩⟩
  refine ⟨w,?_⟩
  simp_rw [eq]
  rw [sum_add_distrib, ← sum_filter, part, sum_const, hj', nsmul_eq_mul, add_assoc]


def bound (B : Block) : ℕ :=
  (B.u true - B.u false).natAbs + (B.v true - B.v false).natAbs + 3

theorem variation (B : Block) (e e' : Bool × Bool) :
    (weight B e' - weight B e).natAbs ≤ bound B := by
  have h (u : Bool → ℤ) (a b : Bool) :
      (u a - u b).natAbs ≤ (u true - u false).natAbs := by
    cases a <;> cases b <;> omega
  have ht (a b : Bool) : 0 ≤ toll a b ∧ toll a b ≤ 1 := by
    unfold toll
    split <;> omega
  have h1 := h B.u e'.1 e.1
  have h2 := h B.v e'.2 e.2
  have h3 := ht B.left e.1
  have h4 := ht e.1 e.2
  have h5 := ht e.2 B.right
  have h6 := ht B.left e'.1
  have h7 := ht e'.1 e'.2
  have h8 := ht e'.2 B.right
  unfold weight bound
  omega

theorem ladder_progression (S : Finset ℕ) (B : ℕ → Block) (c z : ℤ) (n r : ℕ)
    (hn : 0 < n) (hr : 0 < r) (hs : r ≤ 4*S.card) (hz : z ∈ record S B c)
    (hcost : (∑ i ∈ S, bound (B i)) ≤ 2*n) :
    ∃ t : ℤ, t ≠ 0 ∧ t.natAbs * r ≤ 16*n ∧
      ∃ m : ℕ, r*r ≤ 256*n*m ∧ ∀ j : ℕ, j ≤ m → z + j*t ∈ record S B c := by
  obtain ⟨t,ht,hb,m,hm,hrec⟩ := progression S B c z (2*n) (by omega) (by omega) hz
    (fun e e' => (sum_le_sum (fun i _ => variation (B i) (e i) (e' i))).trans hcost)
  refine ⟨t,ht,?_,m,?_,hrec⟩
  · calc
      _ ≤ t.natAbs * (4*S.card) := Nat.mul_le_mul_left _ hs
      _ = 4*(t.natAbs * S.card) := by ring
      _ ≤ _ := by omega
  calc
    _ ≤ 4*S.card * (4*S.card) := Nat.mul_le_mul hs hs
    _ = 16*(S.card*S.card) := by ring
    _ ≤ 16*(8*(2*n)*m) := Nat.mul_le_mul_left _ hm
    _ = _ := by ring

end Erdos.P84
