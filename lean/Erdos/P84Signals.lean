module
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Ring

@[expose] public section

namespace Erdos.P84.Signals
open Finset

structure State where
  a : Bool
  b : Bool
  c : Bool
  d : Bool
deriving DecidableEq

def v : State → ℕ
  | ⟨false,false,false,false⟩ => 1000
  | ⟨false,false,false,true⟩ => 219
  | ⟨false,false,true,false⟩ => 308
  | ⟨false,false,true,true⟩ => 115
  | ⟨false,true,false,false⟩ => 343
  | ⟨false,true,false,true⟩ => 219
  | ⟨false,true,true,false⟩ => 179
  | ⟨false,true,true,true⟩ => 115
  | ⟨true,false,false,false⟩ => 455
  | ⟨true,false,false,true⟩ => 192
  | ⟨true,false,true,false⟩ => 308
  | ⟨true,false,true,true⟩ => 115
  | ⟨true,true,false,false⟩ => 313
  | ⟨true,true,false,true⟩ => 192
  | ⟨true,true,true,false⟩ => 179
  | ⟨true,true,true,true⟩ => 115

def coeff (s : State) : ℕ := if s.a || s.b || s.c || s.d then 119 else 200

/-- The separate moves distinguish the empty letter and the four pairs of bits x,y.
    When c is set, the two moves with x set are forbidden. -/
def moves (s : State) : Finset ℕ := range (if s.c then 3 else 5)

def advance (s : State) (i : ℕ) : State :=
  if i = 0 then ⟨s.b,s.a,s.d,s.c⟩ else
    ⟨s.b,decide (i ≥ 3),s.d,decide (i = 2 ∨ i = 4)⟩

def transfer (f : State → ℕ) (s : State) : ℕ :=
  coeff s * ∑ i ∈ moves s, f (advance s i)

theorem certificate (s : State) :
    115 ≤ v s ∧ v s ≤ 1000 ∧ transfer v s ≤ 560 * v s := by
  rcases s with ⟨a,b,c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide +kernel

def walks : ℕ → State → ℕ
  | 0, _ => 1
  | n+1, s => transfer (walks n) s

theorem walk_bound (n : ℕ) (s : State) : 115 * walks n s ≤ 560^n * v s := by
  induction n generalizing s with
  | zero => simpa [walks] using (certificate s).1
  | succ n ih =>
    calc
      _ = coeff s * ∑ i ∈ moves s, 115 * walks n (advance s i) := by
        rw [← mul_sum]
        simp only [walks,transfer]
        ring
      _ ≤ coeff s * ∑ i ∈ moves s, 560^n * v (advance s i) :=
        Nat.mul_le_mul_left _ (sum_le_sum (fun i _ => ih _))
      _ = 560^n * transfer v s := by rw [← mul_sum]; unfold transfer; ring
      _ ≤ 560^n * (560*v s) := Nat.mul_le_mul_left _ (certificate s).2.2
      _ = _ := by ring

theorem margins : 14^2 < 8*5^2 ∧ 200^4 < 8*119^4 ∧ 3*5^2 < (14-5)^2 := by
  decide +kernel


def valid (s : State) : List ℕ → Prop
  | [] => True
  | i :: t => i ∈ moves s ∧ valid (advance s i) t

def weight (s : State) : List ℕ → ℕ
  | [] => 1
  | i :: t => coeff s * weight (advance s i) t

def active (s : State) : List ℕ → ℕ
  | [] => 0
  | i :: t => (if s.a || s.b || s.c || s.d then 1 else 0) + active (advance s i) t

theorem weight_eq (s : State) (l : List ℕ) :
    weight s l * 200^(active s l) = 200^l.length * 119^(active s l) := by
  induction l generalizing s with
  | nil => simp [weight,active]
  | cons i t ih =>
    have h : coeff s * 200^(if s.a || s.b || s.c || s.d then 1 else 0) =
        200 * 119^(if s.a || s.b || s.c || s.d then 1 else 0) := by
      unfold coeff
      split <;> decide
    rw [weight,active,Nat.pow_add,Nat.pow_add,List.length_cons,Nat.pow_succ]
    rw [show ∀ a b c d : ℕ, a*b*(c*d) = a*c*(b*d) from fun a b c d => by ring,
      h,ih]
    ring

theorem bound_codes {α : Type*} (n : ℕ) (s : State)
    (I : Finset α) (f : α → List ℕ) (hi : Set.InjOn f ↑I)
    (hv : ∀ x ∈ I, valid s (f x)) (hl : ∀ x ∈ I, (f x).length = n) :
    (∑ x ∈ I, weight s (f x)) ≤ walks n s := by
  induction n generalizing s I f with
  | zero =>
    have he (x) (hx : x ∈ I) : f x = [] := List.eq_nil_of_length_eq_zero (hl x hx)
    have hc : I.card ≤ 1 := card_le_one.mpr (fun x hx y hy => hi hx hy
      ((he x hx).trans (he y hy).symm))
    calc
      _ = ∑ _x ∈ I, 1 := sum_congr rfl (fun x hx => by rw [he x hx,weight])
      _ ≤ _ := by simpa [walks] using hc
  | succ n ih =>
    let g (x : α) := (f x).headD 0
    let r (x : α) := (f x).tail
    have eq (x) (hx : x ∈ I) : f x = g x :: r x := by
      have h := hl x hx
      unfold g r
      cases he : f x with
      | nil => rw [he,List.length_nil] at h; omega
      | cons => rfl
    have hg (x) (hx : x ∈ I) : g x ∈ moves s := by
      have h := hv x hx
      rw [eq x hx,valid] at h
      exact h.1
    rw [← sum_fiberwise_of_maps_to hg,walks,transfer,mul_sum]
    apply sum_le_sum
    intro i _
    let J := I.filter fun x => g x = i
    have hj (x) (hx : x ∈ J) : f x = i :: r x :=
      (eq x (mem_filter.mp hx).1).trans (by rw [(mem_filter.mp hx).2])
    have hu : Set.InjOn r ↑J := by
      intro x hx y hy he
      exact hi (mem_filter.mp hx).1 (mem_filter.mp hy).1
        (by rw [hj x hx,hj y hy,he])
    have hx (x) (hx : x ∈ J) : valid (advance s i) (r x) := by
      have h := hv x (mem_filter.mp hx).1
      rw [hj x hx,valid] at h
      exact h.2
    have hn (x) (hx : x ∈ J) : (r x).length = n := by
      have h := hl x (mem_filter.mp hx).1
      rw [hj x hx,List.length_cons] at h
      omega
    calc
      _ = coeff s * ∑ x ∈ J, weight (advance s i) (r x) := by
        rw [mul_sum]
        exact sum_congr rfl (fun x h => by rw [hj x h,weight])
      _ ≤ _ := Nat.mul_le_mul_left _ (ih _ J r hu hx hn)


theorem weight_lower (s : State) (l : List ℕ) (K : ℕ) (hk : active s l ≤ K) :
    200^l.length * 119^K ≤ weight s l * 200^K := by
  have he : K = active s l + (K - active s l) := by omega
  conv_lhs => rw [he]
  conv_rhs => rw [he]
  rw [Nat.pow_add,Nat.pow_add,← Nat.mul_assoc,← Nat.mul_assoc,weight_eq]
  exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by decide) _)

theorem fixed_start_count {α : Type*} (n K : ℕ) (s : State)
    (I : Finset α) (f : α → List ℕ) (hi : Set.InjOn f ↑I)
    (hv : ∀ x ∈ I, valid s (f x)) (hl : ∀ x ∈ I, (f x).length = n)
    (hk : ∀ x ∈ I, active s (f x) ≤ K) :
    115 * I.card * 5^n * 119^K ≤ 1000 * 14^n * 200^K := by
  have h : I.card * (200^n * 119^K) ≤ walks n s * 200^K := calc
    _ = ∑ _x ∈ I, 200^n * 119^K := by simp
    _ ≤ ∑ x ∈ I, weight s (f x) * 200^K := by
      apply sum_le_sum
      intro x hx
      rw [← hl x hx]
      exact weight_lower s _ K (hk x hx)
    _ ≤ _ := by rw [← sum_mul]; exact Nat.mul_le_mul_right _ (bound_codes n s I f hi hv hl)
  apply Nat.le_of_mul_le_mul_left (c := 40^n) _ (Nat.pow_pos (by decide))
  calc
    _ = 115 * (I.card * (200^n * 119^K)) := by
      rw [show (200:ℕ) = 40*5 by decide,Nat.mul_pow]
      ring
    _ ≤ 115 * (walks n s * 200^K) := Nat.mul_le_mul_left _ h
    _ = 115 * walks n s * 200^K := by ring
    _ ≤ 560^n * 1000 * 200^K := Nat.mul_le_mul_right _
      ((walk_bound n s).trans (Nat.mul_le_mul_left _ (certificate s).2.1))
    _ = _ := by rw [show (560:ℕ)=40*14 by decide,Nat.mul_pow]; ring


def starts : Finset State :=
  (range 16).image fun i =>
    ⟨decide (i/8%2=1),decide (i/4%2=1),decide (i/2%2=1),decide (i%2=1)⟩

theorem mem_starts (s : State) : s ∈ starts := by
  rcases s with ⟨a,b,c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide +kernel

/-- An injectively labelled family of complete walks, allowing variable initial states. -/
theorem count {α : Type*} (n K : ℕ) (I : Finset α)
    (s : α → State) (f : α → List ℕ)
    (hi : Set.InjOn (fun x => (s x,f x)) ↑I)
    (hv : ∀ x ∈ I, valid (s x) (f x)) (hl : ∀ x ∈ I, (f x).length = n)
    (hk : ∀ x ∈ I, active (s x) (f x) ≤ K) :
    115 * I.card * 5^n * 119^K ≤ 16000 * 14^n * 200^K := by
  have hs : Set.MapsTo s ↑I ↑starts := fun _ _ => mem_starts _
  rw [card_eq_sum_card_fiberwise hs,mul_sum,sum_mul,sum_mul]
  calc
    _ ≤ ∑ _q ∈ starts, 1000 * 14^n * 200^K := by
      apply sum_le_sum
      intro q _
      apply fixed_start_count n K q _ f
      · intro x hx y hy he
        exact hi (mem_filter.mp hx).1 (mem_filter.mp hy).1
          (Prod.ext ((mem_filter.mp hx).2.trans (mem_filter.mp hy).2.symm) he)
      · intro x hx
        obtain ⟨hx,he⟩ := mem_filter.mp hx
        rw [← he]
        exact hv x hx
      · exact fun x hx => hl x (mem_filter.mp hx).1
      intro x hx
      obtain ⟨hx,he⟩ := mem_filter.mp hx
      rw [← he]
      exact hk x hx
    _ ≤ 16*(1000*14^n*200^K) := by
      rw [sum_const,nsmul_eq_mul,Nat.cast_id]
      apply Nat.mul_le_mul_right
      exact card_image_le.trans (le_of_eq (card_range _))
    _ = _ := by ring

end Erdos.P84.Signals
