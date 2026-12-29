module
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.NormNum

@[expose] public section
open Finset

/-! Seven members on 7u + 2 points.  The proof is an integer
    second-moment argument. See notes/644/pares.md. -/
namespace Erdos.P644
variable {X I : Type*}

def hit (H : Finset (Finset X)) (S : Finset X) : Prop :=
  ∀ A ∈ H, ∃ x ∈ S, x ∈ A

def localTwo (H : Finset (Finset X)) (r : ℕ) : Prop :=
  ∀ G ⊆ H, G.card = r → ∃ S : Finset X, S.card ≤ 2 ∧ hit G S

def tauLE (H : Finset (Finset X)) (t : ℕ) : Prop :=
  ∃ S : Finset X, S.card ≤ t ∧ hit H S

/-- Repetition in a list of rows is harmless if there are at least r rows. -/
theorem local_rows {r : ℕ} {H : Finset (Finset X)} (h : localTwo H r)
    (sz : r ≤ H.card) (A : Fin r → Finset X) (ha : ∀ i, A i ∈ H) :
    ∃ S : Finset X, S.card ≤ 2 ∧ ∀ i, ∃ x ∈ S, x ∈ A i := by
  classical
  have hs : univ.image A ⊆ H := image_subset_iff.mpr fun i _ => ha i
  have hc : (univ.image A).card ≤ r := card_image_le.trans (by simp)
  obtain ⟨G, subG, subH, hG⟩ := exists_subsuperset_card_eq hs hc sz
  obtain ⟨S, ht, hg⟩ := h G subH hG
  exact ⟨S, ht, fun i => hg _ (subG (mem_image_of_mem A (mem_univ i)))⟩

/-- A family of nonempty sets is hit by at most one point per member. -/
theorem trivial_bound {H : Finset (Finset X)} (h : ∀ A ∈ H, A.Nonempty) :
    tauLE H H.card := by
  classical
  let f : ↥H → X := fun A => (h A.1 A.2).choose
  refine ⟨univ.image f, card_image_le.trans (by simp), ?_⟩
  intro A ha
  exact ⟨f ⟨A, ha⟩, mem_image_of_mem f (mem_univ _), (h A ha).choose_spec⟩

/-- Gram matrix of a row family, over the finite set of columns b. -/
def gram (b : Finset I) (a : X → I → ℤ) (x y : X) : ℤ := ∑ i ∈ b, a x i * a y i

theorem gram_sum (s : Finset X) (b : Finset I) (a : X → I → ℤ) (x : X) :
    ∑ y ∈ s, gram b a x y = ∑ i ∈ b, a x i * ∑ y ∈ s, a y i := by
  unfold gram
  rw [sum_comm]
  simp only [mul_sum]

theorem gram_total (s : Finset X) (b : Finset I) (a : X → I → ℤ) :
    ∑ x ∈ s, ∑ y ∈ s, gram b a x y = ∑ i ∈ b, (∑ x ∈ s, a x i)^2 := by
  simp_rw [gram_sum]
  rw [sum_comm]
  simp only [sq, ← sum_mul]

/-- Two ways of counting ordered pairs of rows and ordered pairs of columns.
Both diagonals are included. -/
theorem gram_squares (s : Finset X) (b : Finset I) (a : X → I → ℤ) :
    ∑ x ∈ s, ∑ y ∈ s, (gram b a x y)^2 =
      ∑ i ∈ b, ∑ j ∈ b, (gram s (fun i x => a x i) i j)^2 := by
  simp only [gram, sq, sum_mul_sum]
  simp_rw [sum_comm (s := s) (t := b)]
  refine sum_congr rfl fun i _ => sum_congr rfl fun j _ =>
    sum_congr rfl fun x _ => sum_congr rfl fun y _ => ?_
  ring

lemma bit_sq {z : ℤ} (h : z = 0 ∨ z = 1) : z^2 = z := by
  rcases h with h|h <;> simp [h]

lemma int_parabola (v u : ℤ) : (2*u+1)*v - u*(u+1) ≤ v^2 := by
  rcases le_or_gt v u with h|h
  · nlinarith [mul_nonneg (show 0 ≤ u-v by omega) (show 0 ≤ u+1-v by omega)]
  · nlinarith [mul_nonneg (show 0 ≤ v-u by omega) (show 0 ≤ v-u-1 by omega)]

lemma seven_load_bound (v : Fin 7 → ℤ) (i : Fin 7) (u : ℤ)
    (h : ∑ j, v j = 3*v i) :
    (v i)^2 + (2*u+1)*(2*v i) - 6*u*(u+1) ≤ ∑ j, (v j)^2 := by
  have hl := sum_le_sum (s := univ.erase i) (fun j _ => int_parabola (v j) u)
  rw [sum_sub_distrib, ← mul_sum, sum_const, card_erase_of_mem (mem_univ i),
    nsmul_eq_mul, sum_erase_eq_sub (mem_univ i), sum_erase_eq_sub (mem_univ i), h] at hl
  norm_num at hl
  linarith

abbrev Row := Fin 7

def load (s : Finset X) (a : X → Row → ℤ) (i : Row) : ℤ :=
  ∑ x ∈ s, a x i

def meet (a : X → Row → ℤ) (x y : X) : ℤ := gram univ a x y

theorem lower_energy (s : Finset X) (a : X → Row → ℤ)
    (bits : ∀ x i, a x i = 0 ∨ a x i = 1)
    (wt : ∀ x ∈ s, ∑ i, a x i = 3) (u : ℤ) :
    (∑ i, (load s a i)^2) + (2*u+1)*(2 * ∑ i, load s a i) - 42*u*(u+1) ≤
      ∑ x ∈ s, ∑ y ∈ s, (meet a x y)^2 := by
  let p := gram s (fun i x => a x i)
  have diag (i : Row) : p i i = load s a i := by
    unfold p gram load
    refine sum_congr rfl fun x _ => ?_
    rw [← sq, bit_sq (bits x i)]
  have row (i : Row) : ∑ j, p i j = 3*p i i := by
    unfold p
    rw [gram_sum]
    change (∑ x ∈ s, a x i * ∑ j, a x j) = 3 * p i i
    rw [diag]
    unfold load
    rw [mul_sum]
    refine sum_congr rfl fun x hx => ?_
    rw [wt x hx, mul_comm]
  have aux := sum_le_sum (s := univ) (fun i _ => seven_load_bound (p i) i u (row i))
  simp only [diag, sum_sub_distrib, sum_add_distrib, ← mul_sum, sum_const, card_univ,
    Fintype.card_fin, nsmul_eq_mul] at aux
  unfold meet
  rw [gram_squares]
  change _ ≤ ∑ i, ∑ j, (p i j)^2
  norm_num at aux
  linarith

lemma meet_upper (a : X → Row → ℤ)
    (bits : ∀ x i, a x i = 0 ∨ a x i = 1) (x y : X) :
    meet a x y ≤ ∑ i, a x i := by
  unfold meet gram
  refine sum_le_sum fun i _ => ?_
  rcases bits x i with h|h <;> rcases bits y i with g|g <;> simp [h,g]

lemma upper_point {v : ℤ} (l : 1 ≤ v) (h : v ≤ 3) :
    v^2 ≤ 4*v-3 := by
  nlinarith [mul_nonneg (show 0 ≤ v-1 by omega) (show 0 ≤ 3-v by omega)]

lemma meet_sum (s : Finset X) (a : X → Row → ℤ) (x : X) :
    ∑ y ∈ s, meet a x y = ∑ i, a x i * load s a i :=
  gram_sum s univ a x

lemma distribution (s : Finset X) (a : X → Row → ℤ)
    (q : X) (u : ℤ)
    (bits : ∀ x i, a x i = 0 ∨ a x i = 1)
    (exc : ∑ i, a q i = 4)
    (hs : ∀ i, load s a i = 3*u+1-a q i) :
    (∑ i, load s a i) = 21*u+3 ∧
    (∑ i, (load s a i)^2) = 63*u^2+18*u+3 ∧
    (∑ x ∈ s, meet a x q) = 12*u := by
  have sqd (i : Row) : (load s a i)^2 = (3*u+1)^2 - (6*u+1)*a q i := by
    rw [hs]
    nlinarith [bit_sq (bits q i)]
  have prod (i : Row) : a q i * load s a i = 3*u * a q i := by
    rw [hs]
    nlinarith [bit_sq (bits q i)]
  have sym (x : X) : meet a x q = meet a q x := by
    unfold meet gram
    exact sum_congr rfl fun i _ => mul_comm _ _
  constructor
  · simp only [hs, sum_sub_distrib, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, exc]
    norm_num
    ring
  constructor
  · simp only [sqd, sum_sub_distrib, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, ← mul_sum, exc]
    norm_num
    ring
  · simp_rw [sym]
    rw [meet_sum]
    simp only [prod, ← mul_sum, exc]
    ring


lemma equality_everywhere (s : Finset X) (a : X → Row → ℤ) (q : X) (u : ℤ)
    (bits : ∀ x i, a x i = 0 ∨ a x i = 1)
    (exc : ∑ i, a q i = 4) (wt : ∀ x ∈ s, ∑ i, a x i = 3)
    (hs : ∀ i, load s a i = 3*u+1-a q i)
    (sz : (s.card : ℤ) = 7*u+1)
    (cover : ∀ x y, 1 ≤ meet a x y) :
    ∀ x ∈ s, ∀ y ∈ s, meet a x y = 1 ∨ meet a x y = 3 := by
  have low := lower_energy s a bits wt u
  obtain ⟨hsum, hsq, _⟩ := distribution s a q u bits exc hs
  rw [hsum, hsq] at low
  have hi (x : X) (hx : x ∈ s) (y : X) (_hy : y ∈ s) :
      (meet a x y)^2 ≤ 4 * meet a x y - 3 :=
    upper_point (cover x y) ((meet_upper a bits x y).trans (le_of_eq (wt x hx)))
  have grow (x : X) (hx : x ∈ s) :
      ∑ y ∈ s, (meet a x y)^2 ≤ ∑ y ∈ s, (4 * meet a x y - 3) :=
    sum_le_sum (hi x hx)
  have heq : ∑ x ∈ s, ∑ y ∈ s, (meet a x y)^2 =
      ∑ x ∈ s, ∑ y ∈ s, (4 * meet a x y - 3) := by
    refine le_antisymm (sum_le_sum grow) ?_
    have gt : ∑ x ∈ s, ∑ y ∈ s, meet a x y = 63*u^2+18*u+3 :=
      (gram_total s univ a).trans hsq
    simp only [sum_sub_distrib, ← mul_sum, sum_const, nsmul_eq_mul, sz, gt]
    linarith
  intro x hx y hy
  have hrow := (sum_eq_sum_iff_of_le grow).mp heq x hx
  have hxy := (sum_eq_sum_iff_of_le (hi x hx)).mp hrow y hy
  have h₁ := cover x y
  have h₂ := (meet_upper a bits x y).trans (le_of_eq (wt x hx))
  by_cases h : meet a x y = 2
  · rw [h] at hxy
    norm_num at hxy
  · omega

lemma no_ternary_configuration (s : Finset X) (a : X → Row → ℤ) (q : X) (u : ℤ)
    (bits : ∀ x i, a x i = 0 ∨ a x i = 1)
    (exc : ∑ i, a q i = 4) (wt : ∀ x ∈ s, ∑ i, a x i = 3)
    (hs : ∀ i, load s a i = 3*u+1-a q i)
    (sz : (s.card : ℤ) = 7*u+1)
    (cover : ∀ x y, 1 ≤ meet a x y) : False := by
  have alt := equality_everywhere s a q u bits exc wt hs sz cover
  have large (x : X) (hx : x ∈ s) : 2 ≤ meet a x q := by
    have even_sum : ∑ y ∈ s, (meet a x y - 1) =
        2 * ∑ y ∈ s, (if meet a x y = 3 then (1 : ℤ) else 0) := by
      rw [mul_sum]
      refine sum_congr rfl fun y hy => ?_
      rcases alt x hx y hy with h|h <;> norm_num [h]
    have other : ∑ y ∈ s, meet a x y = (3*u+1)*3 - meet a x q := by
      rw [meet_sum]
      simp only [hs, mul_sub, sum_sub_distrib, ← sum_mul, wt x hx]
      unfold meet gram
      ring
    rw [sum_sub_distrib, other, sum_const, nsmul_eq_mul, sz] at even_sum
    have := cover x q
    omega
  have hle := sum_le_sum large
  have hsum := (distribution s a q u bits exc hs).2.2
  rw [sum_const, nsmul_eq_mul, sz, hsum] at hle
  have : (0 : ℤ) ≤ s.card := Int.natCast_nonneg _
  omega


/-- No seven columns of weight 3u+1 cover all pairs among 7u+2 rows. -/
theorem no_cover [Fintype X] (u : ℤ) (hu : 1 ≤ u)
    (n : (Fintype.card X : ℤ) = 7*u+2) (a : X → Row → ℤ)
    (bits : ∀ x i, a x i = 0 ∨ a x i = 1)
    (cols : ∀ i, load univ a i = 3*u+1)
    (cover : ∀ x y, 1 ≤ meet a x y) : False := by
  classical
  let f (x : X) := (∑ i, a x i) - 3
  have nn (x : X) : 0 ≤ f x := by
    have h := sum_le_sum (s := univ) (fun y _ => cover x y)
    rw [sum_const, nsmul_eq_mul, card_univ, n, meet_sum] at h
    simp only [cols, ← sum_mul] at h
    by_contra! bad
    unfold f at bad
    have aux : ∑ i, a x i ≤ 2 := by omega
    nlinarith
  have total : ∑ x, f x = 1 := by
    unfold f
    rw [sum_sub_distrib, sum_comm]
    change (∑ i, load univ a i) - ∑ _x : X, (3 : ℤ) = 1
    simp only [cols, sum_const, nsmul_eq_mul, card_univ, Fintype.card_fin, n]
    norm_num
    ring
  obtain ⟨q, hq, hn⟩ := exists_ne_zero_of_sum_ne_zero (show ∑ x, f x ≠ 0 by omega)
  have fq : f q = 1 := by
    have h := single_le_sum (s := univ) (fun x _ => nn x) hq
    have := nn q
    omega
  have rest : ∑ x ∈ univ.erase q, f x = 0 := by
    rw [sum_erase_eq_sub hq, total, fq, sub_self]
  refine no_ternary_configuration (univ.erase q) a q u bits ?_ ?_ ?_ ?_ cover
  · unfold f at fq
    omega
  · intro x hx
    have h := (sum_eq_zero_iff_of_nonneg (s := univ.erase q) (fun y _ => nn y)).mp rest x hx
    unfold f at h
    omega
  · intro i
    unfold load
    rw [sum_erase_eq_sub hq]
    exact congrArg (fun z => z - a q i) (cols i)
  · rw [card_erase_of_mem hq, card_univ]
    omega

/-- Every list of seven (4u+1)-subsets of a (7u+2)-set has a two-point transversal.
The two points are allowed to coincide. The rows may repeat. -/
theorem seven_residue_one [Fintype X] {u : ℕ} (hu : 1 ≤ u)
    (n : Fintype.card X = 7*u+2) (A : Row → Finset X)
    (sz : ∀ i, (A i).card = 4*u+1) :
    ∃ x y : X, ∀ i, x ∈ A i ∨ y ∈ A i := by
  classical
  let a : X → Row → ℤ := fun x i => if x ∈ A i then 0 else 1
  have bits (x : X) (i : Row) : a x i = 0 ∨ a x i = 1 := by
    unfold a
    split <;> simp
  have cols (i : Row) : load univ a i = 3*(u : ℤ)+1 := by
    have indeq (x : X) : a x i = 1 - (if x ∈ A i then 1 else 0) := by
      by_cases h : x ∈ A i <;> simp [a, h]
    have filt : univ.filter (fun x => x ∈ A i) = A i := by ext; simp
    unfold load
    simp only [indeq, sum_sub_distrib, sum_boole, filt, sum_const, nsmul_eq_mul, card_univ, sz]
    omega
  by_contra! fail
  apply no_cover (X := X) u (by omega) (by omega) a bits cols
  intro x y
  obtain ⟨i, hx, hy⟩ := fail x y
  have nn (j : Row) (_hj : j ∈ univ) : 0 ≤ a x j * a y j := by
    rcases bits x j with h|h <;> rcases bits y j with g|g <;> simp [h,g]
  have le := single_le_sum nn (mem_univ i)
  have he : a x i * a y i = 1 := by simp [a, hx, hy]
  rw [he] at le
  exact le

theorem uniform_local_residue_one [Fintype X] {u : ℕ} (hu : 1 ≤ u)
    (n : Fintype.card X = 7*u+2) (H : Finset (Finset X))
    (sz : ∀ A ∈ H, A.card = 4*u+1) : localTwo H 7 := by
  classical
  intro G gh hg
  let e := equivFinOfCardEq hg
  obtain ⟨x,y,h⟩ := seven_residue_one hu n (fun i => (e.symm i).val)
    (fun i => sz _ (gh (e.symm i).property))
  refine ⟨{x,y}, card_le_two, ?_⟩
  intro A ha
  have p := h (e ⟨A, ha⟩)
  rw [e.symm_apply_apply] at p
  rcases p with p|p
  · exact ⟨x, by simp, p⟩
  · exact ⟨y, by simp, p⟩

end Erdos.P644
