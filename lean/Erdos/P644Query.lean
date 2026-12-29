module
public import Erdos.P644Masks

/-! Exact tail of the number of deletions observed by a decision tree
    making m adaptive queries without repetition. -/
@[expose] public section
open Finset
namespace Erdos.P644.Queries
variable {X : Type*}

inductive Test (X : Type*) : ℕ → Type _ where
  | stop : Test X 0
  | ask {m : ℕ} (x : X) (yes no : Test X m) : Test X (m+1)

variable {m : ℕ}

def fresh (used : X → Prop) : {m : ℕ} → Test X m → Prop
  | 0, .stop => True
  | _+1, .ask x yes no =>
    ¬used x ∧ fresh (fun y => y = x ∨ used y) yes ∧ fresh (fun y => y = x ∨ used y) no

def count (a : X → Bool) : {m : ℕ} → Test X m → ℕ
  | 0, .stop => 0
  | _+1, .ask x yes no => if a x then count a yes + 1 else count a no

theorem count_eq {a b : X → Bool} {used : X → Prop} {P : Test X m}
    (ok : fresh used P) (h : ∀ v, ¬used v → a v = b v) :
    count a P = count b P := by
  induction P generalizing used with
  | stop => rfl
  | ask x yes no ih jh =>
    rcases ok with ⟨hx,hy,hn⟩
    rw [count,count,h x hx,ih hy (fun v hv => h v (fun H => hv (.inr H))),
      jh hn (fun v hv => h v (fun H => hv (.inr H)))]

/-- Number of length m words on seven letters with at least t marked
    positions, where three letters are marked. -/
def tail : ℕ → ℕ → ℕ
  | 0,t => if t ≤ 0 then 1 else 0
  | m+1,t => 3*tail m (t-1) + 4*tail m t

def pass (P : Test X m) (i : Row) (t : ℕ) (c : X → Row) : ℕ :=
  if t ≤ count (fun x => omitAt (c x) i) P then 1 else 0

variable [DecidableEq X]

theorem resample_pass {P : Test X m} {x : X} {u : X → Prop}
    (hp : fresh (fun y => y = x ∨ u y) P) (c : X → Row) (b i : Row) :
    count (fun y => omitAt (Function.update c x b y) i) P =
      count (fun y => omitAt (c y) i) P := by
  apply count_eq hp
  intro v hv
  have ne : v ≠ x := fun e => hv (Or.inl e)
  simp [ne]

theorem branch_sum {Y N : Test X m} {x : X} {u : X → Prop}
    (ok : fresh u (.ask x Y N)) (c : X → Row) (i : Row) (t : ℕ) :
    (∑ b : Row, pass (.ask x Y N) i t (Function.update c x b)) =
      3 * pass Y i (t-1) c + 4 * pass N i t c := by
  rcases ok with ⟨_,hy,hn⟩
  have term (b : Row) : pass (.ask x Y N) i t (Function.update c x b) =
      if omitAt b i = true then pass Y i (t-1) c else pass N i t c := by
    unfold pass
    rw [count, resample_pass hy, resample_pass hn, Function.update_self]
    by_cases h : omitAt b i = true
    · rw [ite_eq_left h, ite_eq_left h]
      exact if_congr (by omega) rfl rfl
    · rw [ite_eq_right h,ite_eq_right h]
  simp_rw [term]
  rw [sum_ite]
  rw [sum_const, sum_const, (line_degrees i).1, (line_degrees i).2]
  simp

theorem exact_count [Fintype X] {u : X → Prop} {P : Test X m}
    (ok : fresh u P) (i : Row) (t : ℕ) :
    7^m * (∑ c : X → Row, pass P i t c) =
      tail m t * Fintype.card (X → Row) := by
  induction P generalizing u t with
  | stop =>
    simp [tail,pass,count,ite_mul]
  | @ask m x Y N ih jh =>
    have h := resample x (pass (.ask x Y N) i t)
    simp_rw [branch_sum ok] at h
    rw [sum_add_distrib,← mul_sum,← mul_sum] at h
    rw [pow_succ, mul_assoc, ←h,tail]
    calc
      _ = 3 * (7^m * ∑ c, pass Y i (t-1) c) + 4 * (7^m * ∑ c, pass N i t c) := by ring
      _ = _ := by rw [ih ok.2.1, jh ok.2.2]; ring

end Erdos.P644.Queries
