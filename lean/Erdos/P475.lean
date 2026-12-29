module
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! Prefix inequalities, cyclic rotations and reflected path concatenation. -/
@[expose] public section
namespace Erdos.P475
variable {G : Type} [AddCommGroup G]

/-- Only positive prefix lengths are compared. -/
def Valid (l : List G) : Prop :=
  ∀ i j : ℕ, 0 < i → i < j → j ≤ l.length → (l.take i).sum ≠ (l.take j).sum

def Path (l : List G) (t : G) (U : G → Prop) : Prop :=
  l.sum = t ∧ Valid l ∧ ∀ i : ℕ, 0 < i → i < l.length → U (l.take i).sum

private theorem after (a b : List G) (i : ℕ) :
    ((a++b).take (a.length+i)).sum = a.sum+(b.take i).sum := by
  induction a with
  | nil => simp
  | cons x a ih =>
    rw [List.length_cons,Nat.succ_add,List.cons_append,List.take_succ_cons,
      List.sum_cons,ih,List.sum_cons,add_assoc]

private theorem after' (a b : List G) {j : ℕ} (hj : a.length ≤ j) :
    ((a++b).take j).sum = a.sum+(b.take (j-a.length)).sum := by
  simpa only [Nat.add_sub_of_le hj] using after a b (j-a.length)

private theorem negprefix (l : List G) (i : ℕ) :
    ((l.map fun x => -x).take i).sum = -(l.take i).sum := by
  induction l generalizing i with
  | nil => simp
  | cons x l ih =>
    cases i with
    | zero => simp
    | succ j =>
      simp only [List.map_cons,List.take_succ_cons,List.sum_cons,ih,neg_add_rev,add_comm]

theorem glue {a b : List G} {t : G} {U : G → Prop}
    (ha : Path a t U) (hb : Path b t U) (ht : t ≠ 0)
    (hn : ∀ x, U x → x ≠ 0) (hs : ∀ x y, U x → U y → x + y ≠ t) :
    Valid (a ++ b.map fun x => -x) := by
  obtain ⟨ha,va,pa⟩ := ha
  obtain ⟨hb,vb,pb⟩ := hb
  intro i j hi hij hj he
  simp only [List.length_append,List.length_map] at hj
  by_cases jl : j ≤ a.length
  · rw [List.take_append_of_le_length (show i ≤ a.length by omega),
        List.take_append_of_le_length jl] at he
    exact va _ _ hi hij jl he
  rw [after' _ _ (show a.length ≤ j by omega),negprefix,ha] at he
  by_cases il : i ≤ a.length
  · rw [List.take_append_of_le_length il] at he
    have eq : (a.take i).sum + (b.take (j-a.length)).sum = t := by
      rw [he,add_assoc,neg_add_cancel,add_zero]
    by_cases ie : i = a.length
    · rw [ie,List.take_length,ha,add_comm,add_eq_right] at eq
      by_cases je : j-a.length = b.length
      · rw [je,List.take_length,hb] at eq
        exact ht eq
      exact hn _ (pb _ (by omega) (by omega)) eq
    by_cases je : j-a.length = b.length
    · rw [je,List.take_length,hb,add_eq_right] at eq
      exact hn _ (pa _ hi (by omega)) eq
    exact hs _ _ (pa _ hi (by omega)) (pb _ (by omega) (by omega)) eq
  rw [after' _ _ (show a.length ≤ i by omega),negprefix,ha] at he
  exact vb (i-a.length) (j-a.length) (by omega) (by omega) (by omega)
      (neg_injective (add_left_cancel he))

theorem replace_first {l : List G} {x : G} (h : Valid (x::l)) (y : G) :
    Valid (y::l) := by
  rintro (_|i) (_|j) hi hij hj he
  all_goals try omega
  rw [List.take_succ_cons,List.take_succ_cons,List.sum_cons,List.sum_cons] at he
  exact h (i+1) (j+1) hi hij hj (by
    rw [List.take_succ_cons,List.take_succ_cons,List.sum_cons,List.sum_cons,add_left_cancel he])

theorem remove_first {l : List G} {x : G} (h : Valid (x::l)) : Valid l := by
  intro i j hi hij hj he
  exact h (i+1) (j+1) (by omega) (by omega) (by simpa using hj) (by
    rw [List.take_succ_cons,List.take_succ_cons,List.sum_cons,List.sum_cons,he])

/-- A rotation of a zero-total valid list still has distinct positive prefixes. -/
theorem rotate {a b : List G} (zero : (a++b).sum = 0) (h : Valid (a++b)) :
    Valid (b++a) := by
  intro i j hi hij hj he
  rw [List.length_append] at hj
  rw [List.sum_append] at zero
  by_cases jl : j ≤ b.length
  · rw [List.take_append_of_le_length (show i ≤ b.length by omega),
       List.take_append_of_le_length jl] at he
    apply h (a.length+i) (a.length+j) (by omega) (by omega)
      (by rw [List.length_append]; omega)
    rw [after,after,he]
  rw [after' _ _ (show b.length ≤ j by omega)] at he
  by_cases il : i ≤ b.length
  · rw [List.take_append_of_le_length il] at he
    apply h (j-b.length) (a.length+i) (by omega) (by omega)
      (by rw [List.length_append]; omega)
    rw [List.take_append_of_le_length (show j-b.length ≤ a.length by omega),
        after,he,← add_assoc,zero,zero_add]
  rw [after' _ _ (show b.length ≤ i by omega)] at he
  apply h (i-b.length) (j-b.length) (by omega) (by omega)
    (by rw [List.length_append]; omega)
  rw [List.take_append_of_le_length (show i-b.length ≤ a.length by omega),
      List.take_append_of_le_length (show j-b.length ≤ a.length by omega),add_left_cancel he]

end Erdos.P475
