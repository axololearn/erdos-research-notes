module
public import Erdos.P475Reduction

/-! An explicit order on pairs with sum one in odd cyclic groups. -/
@[expose] public section
namespace Erdos.P475.Pairs

variable {m k : ℕ}

/-- The radii are indexed from zero, in strictly decreasing order. -/
structure Radii (m k : ℕ) where
  d : ℕ → ℕ
  gap : ∀ i j, i ≤ j → j < k → d j + (j-i) ≤ d i
  pos : ∀ i, i < k → 0 < d i
  small : ∀ i, i < k → d i < m

variable (r : Radii m k)

def idx (k j : ℕ) := if 2*j < k then 2*j else 2*(k-1-j)+1

def first (j : ℕ) : ℕ :=
  if 2*j < k then m+1+r.d (2*j) else m+1-r.d (2*(k-1-j)+1)

def mid (j : ℕ) : ℕ := j + first r j

theorem low (i : ℕ) (hi : i < k) : k ≤ r.d i+i := by
  have := r.gap i (k-1) (by omega) (by omega)
  have := r.pos (k-1) (by omega)
  omega

theorem size (r : Radii m k) (hm : 0 < m) : k < m := by
  by_cases g : k = 0
  · omega
  have := low r 0 (by omega)
  have := r.small 0 (by omega)
  omega

theorem idx_bound (i : ℕ) (hi : i < k) : idx k i < k := by
  unfold idx
  split <;> omega

theorem idx_inj (i j : ℕ) (hi : i < k) (hj : j < k) (h : idx k i = idx k j) :
    i = j := by
  unfold idx at h
  split_ifs at h <;> omega

theorem idx_surj (i : ℕ) (hi : i < k) : ∃ j < k, idx k j = i := by
  by_cases h : i % 2 = 0
  · refine ⟨i/2,by omega,?_⟩
    unfold idx
    split <;> omega
  · refine ⟨k-1-i/2,by omega,?_⟩
    unfold idx
    split <;> omega

theorem mid_bounds (i : ℕ) (hi : i < k) :
    k+2 ≤ mid r i ∧ mid r i < 2*m+1 := by
  unfold mid first
  have sz := size r (by have := r.small 0 (by omega); omega)
  split
  · have := r.small 0 (by omega)
    have := r.gap 0 (2*i) (by omega) (by omega)
    have := r.pos (2*i) (by omega)
    omega
  · have := r.small 0 (by omega)
    have := r.gap 0 (2*(k-1-i)+1) (by omega) (by omega)
    have := r.pos (2*(k-1-i)+1) (by omega)
    omega

theorem mid_inj (i j : ℕ) (hi : i < k) (hj : j < k) (lt : i < j) :
    mid r i ≠ mid r j := by
  unfold mid first
  split
  · split
    · have := r.gap (2*i) (2*j) (by omega) (by omega)
      omega
    · have := low r (2*i) (by omega)
      have := low r (2*(k-1-j)+1) (by omega)
      have := r.small (2*(k-1-j)+1) (by omega)
      omega
  · split
    · omega
    · have := r.gap (2*(k-1-j)+1) (2*(k-1-i)+1) (by omega) (by omega)
      have := r.small (2*(k-1-i)+1) (by omega)
      have := r.small (2*(k-1-j)+1) (by omega)
      omega

def step (t : ℕ) : ℕ :=
  if t = 2*k then 1 else
  if t % 2 = 0 then first r (t/2) else 2*m+2-first r (t/2)

def vertex (t : ℕ) : ℕ := if t = 2*k+1 then k+1 else if t % 2 = 0 then t/2 else mid r (t/2)

abbrev Ring (m : ℕ) := ZMod (2*m+1)

/-- For a = 1 the last step is one, for a = 0 there is no last singleton. -/
def order (a : ℕ) : List (Ring m) :=
  List.ofFn (fun i : Fin (2*k+a) => (step r i.val : Ring m))

theorem first_pair (j : ℕ) (hj : j < k) :
    (first r j = m+1+r.d (idx k j) ∧ 2*m+2-first r j = m+1-r.d (idx k j)) ∨
    (first r j = m+1-r.d (idx k j) ∧ 2*m+2-first r j = m+1+r.d (idx k j)) := by
  have hd := r.small _ (idx_bound j hj)
  unfold first idx at *
  split_ifs at * <;> omega

theorem first_bounds (j : ℕ) (hj : j < k) :
    2 ≤ first r j ∧ first r j ≤ 2*m ∧ first r j ≠ m+1 := by
  have hd := r.small _ (idx_bound j hj)
  have hp := r.pos _ (idx_bound j hj)
  have := first_pair r j hj
  omega

theorem step_bounds (hm : 0 < m) (t : ℕ) (ht : t ≤ 2*k) :
    1 ≤ step r t ∧ step r t < 2*m+1 ∧ (step r t = 1 ↔ t = 2*k) := by
  unfold step
  split
  · omega
  · have := first_bounds r (t/2) (by omega)
    split <;> omega

theorem step_pair (t : ℕ) (ht : t < 2*k) :
    step r t = m+1+r.d (idx k (t/2)) ∨ step r t = m+1-r.d (idx k (t/2)) := by
  have := first_pair r (t/2) (by omega)
  unfold step
  split_ifs <;> omega

theorem step_inj (hm : 0 < m) (s t : ℕ) (hs : s ≤ 2*k) (ht : t ≤ 2*k)
    (e : step r s = step r t) : s = t := by
  have bs := step_bounds r hm s hs
  have bt := step_bounds r hm t ht
  by_cases se : s = 2*k
  · omega
  by_cases te : t = 2*k
  · omega
  have i := idx_bound (s/2) (show s/2 < k by omega)
  have j := idx_bound (t/2) (show t/2 < k by omega)
  have de : r.d (idx k (s/2)) = r.d (idx k (t/2)) := by
    have := step_pair r s (by omega)
    have := step_pair r t (by omega)
    have := r.small _ i
    have := r.small _ j
    have := r.pos _ i
    have := r.pos _ j
    omega
  have h : s/2 = t/2 := by
    apply idx_inj (k:=k) _ _ (by omega) (by omega)
    rcases le_total (idx k (s/2)) (idx k (t/2)) with h|h
    · have := r.gap _ _ h j
      omega
    · have := r.gap _ _ h i
      omega
  have := first_bounds r (t/2) (by omega)
  unfold step at e
  rw [h] at e
  split_ifs at e <;> omega

theorem vertex_bounds (hm : 0 < m) (t : ℕ) (ht : t ≤ 2*k+1) :
    vertex r t < 2*m+1 := by
  have sz := size r hm
  unfold vertex
  split_ifs
  · omega
  · omega
  · have := mid_bounds r (t/2) (by omega)
    omega

theorem vertex_inj (s t : ℕ) (hst : s < t) (ht : t ≤ 2*k+1) :
    vertex r s ≠ vertex r t := by
  by_cases top : t = 2*k+1
  · unfold vertex
    rw [ite_eq_left top,ite_eq_right (show s ≠ 2*k+1 by omega)]
    split
    · omega
    · have := mid_bounds r (s/2) (by omega)
      omega
  have bs := mid_bounds r (s/2) (by omega)
  unfold vertex
  rw [ite_eq_right top,ite_eq_right (show s ≠ 2*k+1 by omega)]
  split_ifs
  · omega
  · have := mid_bounds r (t/2) (by omega)
    omega
  · omega
  · exact mid_inj r _ _ (by omega) (by omega) (by omega)

private theorem cast_inj {x y : ℕ} (hx : x < 2*m+1) (hy : y < 2*m+1)
    (h : (x : Ring m) = (y : Ring m)) : x = y := by
  have := congrArg ZMod.val h
  rwa [ZMod.val_natCast_of_lt hx,ZMod.val_natCast_of_lt hy] at this

theorem advance (t : ℕ) (ht : t ≤ 2*k) :
    ((vertex r t : Ring m) + (step r t : Ring m)) = (vertex r (t+1) : Ring m) := by
  rw [← Nat.cast_add]
  by_cases odd : t % 2 = 0
  · apply congrArg Nat.cast
    unfold vertex step mid
    rw [show (t+1)/2=t/2 by omega]
    split_ifs <;> omega
  · have add : vertex r t + step r t = vertex r (t+1) + (2*m+1) := by
      have := first_bounds r (t/2) (by omega)
      unfold vertex step mid
      split_ifs <;> omega
    rw [add,Nat.cast_add,ZMod.natCast_self,add_zero]

theorem sums (a : ℕ) (ha : a ≤ 1) (t : ℕ) (ht : t ≤ 2*k+a) :
    ((order r a).take t).sum = (vertex r t : Ring m) := by
  induction t with
  | zero =>
    simp [vertex]
  | succ i ih =>
    have hi : i < (order r a).length := by simp [order]; omega
    rw [List.sum_take_succ _ _ hi,ih (by omega)]
    unfold order at hi ⊢
    rw [List.getElem_ofFn]
    exact advance r i (by omega)

theorem strong (hm : 0 < m) (a : ℕ) (ha : a ≤ 1) (i j : ℕ) (hij : i < j)
    (hj : j ≤ (order r a).length) :
    ((order r a).take i).sum ≠ ((order r a).take j).sum := by
  simp only [order,List.length_ofFn] at hj
  rw [sums r a ha i (by omega),sums r a ha _ hj]
  intro h
  exact vertex_inj r i j hij (by omega) (cast_inj
    (vertex_bounds r hm _ (by omega)) (vertex_bounds r hm _ (by omega)) h)

theorem no_repeat (hm : 0 < m) (a : ℕ) (ha : a ≤ 1) : (order r a).Nodup := by
  unfold order
  apply List.nodup_ofFn.mpr
  intro i j eq
  apply Fin.ext
  have hi : i.val ≤ 2*k := by omega
  have hj : j.val ≤ 2*k := by omega
  exact step_inj r hm _ _ hi hj
    (cast_inj (step_bounds r hm _ hi).2.1 (step_bounds r hm _ hj).2.1 eq)

open Finset
def labels (a : ℕ) : Finset (Ring m) :=
  ((range k).biUnion fun i => {((m+1+r.d i : ℕ) : Ring m),((m+1-r.d i : ℕ) : Ring m)})
  ∪ (if a = 1 then {1} else ∅)

theorem covers (a : ℕ) (ha : a ≤ 1) : (order r a).toFinset = labels r a := by
  ext x
  simp only [List.mem_toFinset,order,List.mem_ofFn,labels,mem_union,mem_biUnion,
    mem_range,mem_insert,mem_singleton]
  constructor
  · rintro ⟨i,rfl⟩
    by_cases endp : i.val = 2*k
    · right
      have h : a = 1 := by omega
      simp [step,endp,h]
    · left
      have hi : i.val < 2*k := by omega
      refine ⟨idx k (i.val/2),idx_bound _ (by omega),?_⟩
      rcases step_pair r _ hi with h|h
      · exact Or.inl (congrArg Nat.cast h)
      · exact Or.inr (congrArg Nat.cast h)
  · rintro (⟨i,hi,h⟩|h)
    · obtain ⟨j,hj,rfl⟩ := idx_surj _ hi
      have ev : step r (2*j) = first r j := by
        unfold step
        rw [ite_eq_right (by omega),ite_eq_left (by omega),show 2*j/2=j by omega]
      have od : step r (2*j+1) = 2*m+2-first r j := by
        unfold step
        rw [ite_eq_right (by omega),ite_eq_right (by omega),show (2*j+1)/2=j by omega]
      rcases first_pair r _ hj with ⟨e,o⟩|⟨e,o⟩
      · rcases h with h|h
        · exact ⟨⟨2*j,by omega⟩,(congrArg Nat.cast (ev.trans e)).trans h.symm⟩
        · exact ⟨⟨2*j+1,by omega⟩,(congrArg Nat.cast (od.trans o)).trans h.symm⟩
      · rcases h with h|h
        · exact ⟨⟨2*j+1,by omega⟩,(congrArg Nat.cast (od.trans o)).trans h.symm⟩
        · exact ⟨⟨2*j,by omega⟩,(congrArg Nat.cast (ev.trans e)).trans h.symm⟩
    · split at h
      · simp only [mem_singleton] at h
        exact ⟨⟨2*k,by omega⟩,by simp [step,h]⟩
      · simp at h

theorem base_order (hm : 0 < m) (a : ℕ) (ha : a ≤ 1) : HasOrder (labels r a) :=
  ⟨order r a,no_repeat r hm a ha,covers r a ha,fun i j _ => strong r hm a ha i j⟩

theorem extra_order (hm : 0 < m) (a : ℕ) (ha : a ≤ 1) (x : Ring m)
    (hx : x ∉ labels r a) : HasOrder (insert x (labels r a)) := by
  rw [← covers r a ha] at hx ⊢
  refine ⟨x :: order r a,List.nodup_cons.mpr ⟨?_,no_repeat r hm a ha⟩,
    List.toFinset_cons,?_⟩
  · simpa using hx
  · rintro (_|i) (_|j) hi hij hj eq
    all_goals try omega
    rw [List.take_succ_cons,List.take_succ_cons,List.sum_cons,List.sum_cons] at eq
    exact strong r hm a ha i j (by omega) (by simpa using hj) (add_left_cancel eq)

end Erdos.P475.Pairs
