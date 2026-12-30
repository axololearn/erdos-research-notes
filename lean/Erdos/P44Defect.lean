module
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! A gap for odd modular Golomb rulers. -/
@[expose] public section
namespace Erdos.P44Defect
open Finset

theorem line_bound {h k r m : ℤ} (hh : h > 0) (he : h%2 = 0)
    (hk : k%2 = 1) (hbig : k > (h+1)^2)
    (hm : 0 ≤ m) (hp : (r+m)%2 = 1) (hr : r ≤ 2*h+1)
    (hl : (k-r)*(r-1) ≤ k*h-r*m) : r ≤ h+1 := by
  by_contra! lt
  let s := r-h-1
  have sr : r = h+1+s := by unfold s; ring
  have sl : 1 ≤ s := by omega
  have sh : s ≤ h := by omega
  by_cases n : s = 1
  · have m1 : 1 ≤ m := by omega
    have er : r = h+2 := by omega
    rw [er] at hl
    linarith only [hl, hbig, mul_nonneg (show 0 ≤ h+2 by omega) (sub_nonneg.mpr m1)]
  have s2 : 2 ≤ s := by omega
  have h2 : 2 ≤ h := by omega
  have hhs : 0 ≤ h*(h+1)-2*s := by nlinarith
  have t : k*s ≤ (h+1+s)*(h+s) := by
    rw [sr] at hl
    linarith only [hl, mul_nonneg (show 0 ≤ h+1+s by omega) hm]
  have ub : 2*k ≤ (h+2)*(h+3) := by
    by_contra! gt
    linarith only [t, mul_pos (sub_pos.mpr gt) (show 0 < s by omega),
      mul_nonneg (sub_nonneg.mpr s2) hhs]
  by_cases H : h = 2
  · subst h
    norm_num at ub hbig
    omega
  have h4 : 4 ≤ h := by omega
  nlinarith only [h4, hbig, ub]

variable {G : Type*} [AddCommGroup G] [DecidableEq G]
def mark (A : Finset G) (x : G) : ℤ := if x ∈ A then 1 else 0
def up (A : Finset G) (f : G → ℤ) (t : G) := ∑ x ∈ A, f (t+x)
def down (A : Finset G) (f : G → ℤ) (t : G) := ∑ x ∈ A, f (t-x)

omit [AddCommGroup G] in
lemma nonneg (A : Finset G) (t : G) : 0 ≤ mark A t := by unfold mark; split <;> decide

omit [DecidableEq G] in
lemma commute (A B : Finset G) (f : G → ℤ) (t : G) :
    down A (down B f) t = down B (down A f) t := by
  unfold down
  rw [sum_comm]
  simp_rw [sub_right_comm t]

omit [DecidableEq G] in
lemma cross (A B : Finset G) (f : G → ℤ) (t : G) :
    down A (up B f) t = up B (down A f) t := by
  unfold up down
  rw [sum_comm]
  simp_rw [sub_add_eq_add_sub]

lemma off_line (S H U : Finset G) (P Q : G → ℤ)
    (hn : ∀ x, 0 ≤ Q x) (hP : ∀ x, P x ≤ 1)
    (eq : ∀ z, down S Q z = ((S.card:ℤ)-1)*mark U z + 2*down H P z)
    (t : G) (hx : up S (mark U) t < (S.card:ℤ)) :
    Q t ≤ 2*(H.card:ℤ) := by
  obtain ⟨x,hxS,hm⟩ : ∃ x ∈ S, mark U (t+x) = 0 := by
    by_contra! nn
    have ee : up S (mark U) t = S.card := by
      unfold up
      rw [sum_congr (s₂:=S) (g:=fun _ => (1:ℤ)) rfl (fun x h => by
        specialize nn x h; unfold mark at *; split <;> simp_all)]
      simp
    exact ne_of_lt hx ee
  have e := single_le_sum (f:=fun y => Q (t+x-y)) (fun y _ => hn _) hxS
  rw [add_sub_cancel_right] at e
  change Q t ≤ down S Q (t+x) at e
  rw [eq, hm, mul_zero, zero_add] at e
  have b : down H P (t+x) ≤ H.card := by
    unfold down
    simpa using sum_le_sum (s:=H) (f:=fun y => P (t+x-y)) (g:=fun _ => (1:ℤ))
      (fun y _ => hP _)
  omega

lemma savings (S H U : Finset G) (P Q : G → ℤ)
    (hn : ∀ x, 0 ≤ Q x) (hP : ∀ x, P x = 0 ∨ P x = 1)
    (eq : ∀ z, down S Q z = ((S.card:ℤ)-1)*mark U z + 2*down H P z)
    (hk : ∀ a, mark S a = 0 → 2 * up S P a ≤ (S.card:ℤ))
    (t : G) :
    ((S.card:ℤ) - up S (mark U) t) * Q t ≤
    2*((S.card:ℤ) - up S (mark U) t)*down H (mark S) t +
    (S.card:ℤ)*((H.card:ℤ)-down H (mark S) t) := by
  let W := fun x => 1 - mark U (t+x)
  have hw : (∑ x ∈ S, W x) = (S.card:ℤ) - up S (mark U) t := by
    simp [W,sum_sub_distrib,up]
  let R := fun y => 2*((S.card:ℤ) - up S (mark U) t)*mark S (t-y) +
    (S.card:ℤ)*(1-mark S (t-y))
  have col (y : G) : (∑ x ∈ S, W x * (2*P (t+x-y))) ≤ R y := by
    by_cases h : t-y ∈ S
    · have e : R y = (∑ x ∈ S, W x * 2) := by
        unfold R
        rw [← sum_mul, hw]
        simp [mark, h, mul_comm]
      rw [e]
      apply sum_le_sum
      intro x _
      specialize hP (t+x-y)
      unfold W mark
      split <;> omega
    · have e : R y = S.card := by simp [R, mark, h]
      rw [e]
      apply le_trans _ (hk (t-y) (by simp [mark,h]))
      unfold up
      rw [mul_sum]
      apply sum_le_sum
      intro x _
      rw [sub_add_eq_add_sub]
      specialize hP (t+x-y)
      unfold W mark
      split <;> omega
  have row (x : G) (hs : x ∈ S) :
      W x * Q t ≤ ∑ y ∈ H, W x * (2*P (t+x-y)) := by
    rw [← mul_sum, ← mul_sum]
    by_cases h : t+x ∈ U
    · simp [W,mark,h]
    · have e := single_le_sum (f:=fun y => Q (t+x-y)) (fun y _ => hn _) hs
      rw [add_sub_cancel_right] at e
      change Q t ≤ down S Q (t+x) at e
      rw [eq] at e
      simpa [down,W, mark,h] using e
  have ee := sum_le_sum row
  rw [← sum_mul, hw, sum_comm] at ee
  refine le_trans ee ?_
  have z := sum_le_sum (s:=H) (fun y _ => col y)
  simpa [R,down,sum_add_distrib,← mul_sum,sum_sub_distrib] using z

variable [Fintype G]

omit [AddCommGroup G] in
lemma select (A : Finset G) (f : G → ℤ) :
    ∑ x, mark A x * f x = ∑ x ∈ A, f x := by
  simp [mark,ite_mul,sum_ite_mem]

omit [AddCommGroup G] in
lemma mass (A : Finset G) : ∑ x, mark A x = A.card := by
  simpa using select A (fun _ => 1)

omit [DecidableEq G] in
lemma mass_up (A : Finset G) (f : G → ℤ) :
    ∑ t, up A f t = (A.card:ℤ) * ∑ t, f t := by
  unfold up
  rw [sum_comm]
  have h (x : G) : ∑ t, f (t+x) = ∑ t, f t := Equiv.sum_comp (Equiv.addRight x) f
  simp [h]

omit [DecidableEq G] in
lemma adj (A : Finset G) (f g : G → ℤ) :
    ∑ t, up A f t * g t = ∑ t, f t * down A g t := by
  unfold up down
  simp only [sum_mul,mul_sum]
  rw [sum_comm,sum_comm (s:=univ) (t:=A) (f:=fun i j => f i * g (i-j))]
  apply sum_congr rfl
  intro x _
  exact Fintype.sum_equiv (Equiv.addRight x) _ _ (fun t => by simp)

lemma corr (S : Finset G) (f : G → ℤ) (t : G) :
    down S (up S f) t = ∑ y, up S (mark S) y * f (t-y) := by
  unfold down up
  simp only [sum_mul]
  rw [sum_comm, sum_comm (s:=univ)]
  apply sum_congr rfl
  intro z _
  rw [← select S (fun x => f (t-x+z))]
  symm
  exact Fintype.sum_equiv (Equiv.addRight z) _ _ (fun y => by
    simp [show t-(y+z)+z = t-y by rw [← sub_sub, sub_add_cancel]])

def Sidon (S : Finset G) := ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S,
  a+b=c+d → a=c ∨ a=d

def holes (S : Finset G) := univ.filter (fun d => d ≠ 0 ∧ up S (mark S) d = 0)

omit [Fintype G] in
lemma diff (S : Finset G) (hs : Sidon S) (d : G) (hd : d ≠ 0) :
    up S (mark S) d = 0 ∨ up S (mark S) d = 1 := by
  by_cases a : ∃ x ∈ S, d+x ∈ S
  · obtain ⟨x,hx,h⟩ := a
    right
    unfold up
    rw [sum_eq_single_of_mem x hx]
    · simp [mark,h]
    intro y hy hn
    have he : d+y ∉ S := by
      intro e
      rcases hs _ hy _ h _ hx _ e (by ac_rfl) with r|r
      · exact hn r
      · apply hd
        exact (add_right_cancel (r.symm.trans (zero_add y).symm))
    simp [mark,he]
  · push Not at a
    exact Or.inl (sum_eq_zero (fun x hx => by simp [mark,a x hx]))

lemma difference (S : Finset G) (hs : Sidon S) (d : G) :
    up S (mark S) d = (if d=0 then (S.card:ℤ)-1 else 0) + 1 - mark (holes S) d := by
  by_cases h : d = 0
  · subst d
    have eq : up S (mark S) 0 = S.card := by
      unfold up
      rw [sum_congr (s₂:=S) (g:=fun _ => (1:ℤ)) rfl (fun x hx => by simp [mark,hx])]
      simp
    simp [mark,holes,eq]
  · rcases diff S hs d h with e|e <;> simp [h,e,mark,holes]

lemma matrix (S : Finset G) (hs : Sidon S) (f : G → ℤ) (t : G) :
    down S (up S f) t = ((S.card:ℤ)-1)*f t + (∑ y, f y) - down (holes S) f t := by
  rw [corr]
  simp only [difference S hs, sub_mul, add_mul, one_mul, ite_mul, zero_mul,
    sum_sub_distrib, sum_add_distrib, sum_ite_eq', mem_univ, ite_true, sub_zero]
  have e : ∑ y, f (t-y) = ∑ y, f y := (Equiv.subLeft t).sum_comp f
  rw [e, select (holes S) (fun y => f (t-y))]
  rfl

lemma size (S : Finset G) (hs : Sidon S) :
    (Fintype.card G : ℤ) = S.card*((S.card:ℤ)-1)+1+(holes S).card := by
  have h := sum_congr (s₁:=univ) (s₂:=univ) rfl (fun d _ => difference S hs d)
  rw [mass_up,mass] at h
  simp only [sum_sub_distrib,sum_add_distrib,sum_ite_eq',mem_univ,ite_true,mass,
    sum_const,card_univ,nsmul_eq_mul,mul_one] at h
  linarith

omit [AddCommGroup G] in
lemma slice (A : Finset G) (f : G → ℤ) :
    ∑ t, f t * mark A t = ∑ t ∈ A, f t := by
  simp_rw [mul_comm _ (mark A _)]
  exact select _ _

omit [DecidableEq G] in
lemma mass_down (A : Finset G) (f : G → ℤ) :
    ∑ t, down A f t = (A.card:ℤ) * ∑ t, f t := by
  simpa [up,mul_sum] using (adj A (fun _ => 1) f).symm

lemma symm_down (A B : Finset G) (t : G) :
    down A (mark B) t = down B (mark A) t := by
  unfold down
  rw [← select A (fun x => mark B (t-x)),← select B (fun x => mark A (t-x))]
  exact Fintype.sum_equiv (Equiv.subLeft t) _ _ (fun x => by simp [mul_comm])

omit [DecidableEq G] in
lemma adjDown (A : Finset G) (f g : G → ℤ) :
    ∑ t, down A g t * f t = ∑ t, g t * up A f t := by
  simpa only [mul_comm] using (adj A f g).symm

lemma energy (S A : Finset G) (hs : Sidon S) :
    ∑ t, up S (mark A) t * (up S (mark A) t - 1) =
    (A.card:ℤ)*((A.card:ℤ)-1)
      - ∑ y ∈ holes S, up A (mark A) y := by
  have h : ∑ t ∈ A, down (holes S) (mark A) t = ∑ y ∈ holes S, up A (mark A) y := by
    unfold down up
    rw [sum_comm]
    apply sum_congr rfl
    intro y _
    have hh := adj ({y} : Finset G) (mark A) (mark A)
    simp only [up,down,sum_singleton] at hh
    rw [← select A (fun t => mark A (t-y)),← select A (fun t => mark A (y+t))]
    simp_rw [add_comm y, mul_comm (mark A _) (mark A (_+y))]
    exact hh.symm
  simp only [mul_sub,mul_one,sum_sub_distrib,adj S (mark A) (up S (mark A)),mass_up,mass]
  rw [select]
  simp only [matrix S hs,mass,sum_sub_distrib,sum_add_distrib,h]
  have eq : (∑ t ∈ A, mark A t) = A.card := by
    rw [sum_congr (s₂:=A) (g:=fun _ => (1:ℤ)) rfl (fun x hx => by simp [mark,hx])]
    simp
  rw [← mul_sum,eq]
  simp only [sum_const,nsmul_eq_mul]
  ring

lemma energy_down (S A : Finset G) (hs : Sidon S) :
    ∑ t, down A (mark S) t * (down A (mark S) t - 1) ≤
      (A.card:ℤ)*((A.card:ℤ)-1) := by
  have h := energy S A hs
  simp only [symm_down A S,mul_sub,mul_one,sum_sub_distrib,mass_down,mass,
    adjDown S (down S (mark A)) (mark A), ← cross S S]
  simp only [mul_sub,mul_one,sum_sub_distrib,mass_up,mass,adj S (mark A) (up S (mark A))] at h
  rw [h]
  exact sub_le_self _ (sum_nonneg fun _ _ => sum_nonneg fun _ _ => nonneg _ _)

def twice (x : G) := x+x

omit [Fintype G] in
lemma double_sidon (S : Finset G) (hs : Sidon S) (h2 : Function.Injective (twice (G:=G))) :
    Sidon (S.image twice) := by
  intro a aa b bb c cc d dd hab
  obtain ⟨a,ha,rfl⟩ := mem_image.mp aa
  obtain ⟨b,hb,rfl⟩ := mem_image.mp bb
  obtain ⟨c,hc,rfl⟩ := mem_image.mp cc
  obtain ⟨d,hd,rfl⟩ := mem_image.mp dd
  have e (x y : G) : twice (x+y) = twice x + twice y := by unfold twice; ac_rfl
  rw [← e,← e] at hab
  rcases hs a ha b hb c hc d hd (h2 hab) with rfl|rfl <;> simp

omit [Fintype G] in
lemma pairs (S : Finset G) (hs : Sidon S) (t : G) :
    ∃ p : ℤ, (p=0 ∨ p=1) ∧ down S (mark S) t = mark (S.image twice) t + 2*p := by
  have hc : down S (mark S) t = (S.filter (fun y => t-y ∈ S)).card := by
    simp [down,mark]
  rw [hc]
  by_cases he : t ∈ S.image twice
  · obtain ⟨x,hx,e⟩ := mem_image.mp he
    subst t
    have e : S.filter (fun y => twice x-y ∈ S) = {x} := by
      ext y
      simp only [mem_filter,mem_singleton]
      constructor
      · intro ⟨hy,hz⟩
        have g : y+(twice x-y) = x+x := add_sub_cancel _ _
        exact (hs _ hy _ hz _ hx _ hx g).elim id id
      · rintro rfl
        exact ⟨hx,by simpa [twice] using hx⟩
    refine ⟨0,Or.inl rfl,?_⟩
    rw [e]
    simp [mark, show twice x ∈ S.image twice from mem_image_of_mem _ hx]
  rw [show mark (S.image twice) t = 0 by simp [mark,he]]
  by_cases a : ∃ x ∈ S, t-x ∈ S
  · obtain ⟨x,hx,h⟩ := a
    have ne : x ≠ t-x := by
      intro e
      exact he (mem_image.mpr ⟨x,hx,(congrArg (fun y => y+x) e).trans (sub_add_cancel _ _)⟩)
    have e : S.filter (fun y => t-y ∈ S) = {x,t-x} := by
      ext y
      simp only [mem_filter,mem_insert,mem_singleton]
      constructor
      · intro ⟨hy,hz⟩
        exact hs _ hy _ hz _ hx _ h (by simp)
      · rintro (rfl|e)
        · exact ⟨hx,h⟩
        · rw [e,sub_sub_cancel]
          exact ⟨h,hx⟩
    rw [e]
    exact ⟨1,Or.inr rfl,by simp [ne]⟩
  push Not at a
  have ee : S.filter (fun y => t-y ∈ S) = ∅ := filter_eq_empty_iff.mpr a
  rw [ee]
  exact ⟨0,Or.inl rfl,by simp⟩

lemma data_lines (S U : Finset G) (hs : Sidon S)
    (hu : U.card = S.card) (P : G → ℤ)
    (hp : ∀ z, down S (mark S) z = mark U z + 2*P z) :
    (∀ t, up S (mark U) t + 2*up S P t =
      ((S.card:ℤ)-1)*mark S t + S.card - down (holes S) (mark S) t) ∧
    (∀ z, down S (fun t => up S (mark U) t - 1 + down (holes S) (mark S) t) z =
      ((S.card:ℤ)-1)*mark U z + 2*down (holes S) P z) := by
  constructor
  · intro t
    have m := matrix S hs (mark S) t
    rw [mass,cross] at m
    simpa only [up,hp,sum_add_distrib,←mul_sum] using m
  intro z
  have e : down S (fun t => up S (mark U) t - 1 + down (holes S) (mark S) t) z =
      down S (up S (mark U)) z - S.card + down S (down (holes S) (mark S)) z := by
    simp [down,sum_add_distrib,sum_sub_distrib]
  rw [e,matrix S hs,mass,hu,commute]
  rw [show down S (mark S) = fun t => mark U t + 2*P t from funext hp]
  simp only [down,sum_add_distrib,←mul_sum]
  ring

lemma valuebound (S U : Finset G) (hs : Sidon S) (hu : U.card = S.card)
    (P : G → ℤ) (hp : ∀ z, down S (mark S) z = mark U z + 2*P z)
    (hP : ∀ z, P z = 0 ∨ P z = 1) (hk : (S.card:ℤ)%2 = 1)
    (hh : (holes S).Nonempty) (he : ((holes S).card:ℤ)%2 = 0)
    (hbig : (S.card:ℤ) > ((holes S).card+1:ℤ)^2) :
    (∀ t, 0 ≤ up S (mark U) t - 1 + down (holes S) (mark S) t) ∧
    (∀ t, (up S (mark U) t + down (holes S) (mark S) t)%2 = 1) ∧
    (∀ t, up S (mark U) t ≤ (holes S).card+1 ∨ up S (mark U) t = S.card) := by
  obtain ⟨l1,l2⟩ := data_lines S U hs hu P hp
  have h0 (t : G) : 0 ≤ up S (mark U) t := sum_nonneg (fun _ _ => nonneg _ _)
  have m0 (t : G) : 0 ≤ down (holes S) (mark S) t := sum_nonneg (fun _ _ => nonneg _ _)
  have par (t : G) : (up S (mark U) t + down (holes S) (mark S) t)%2 = 1 := by
    specialize l1 t
    by_cases h : t ∈ S <;> simp [mark,h] at l1 <;> omega
  have q0 (t : G) : 0 ≤ up S (mark U) t - 1 + down (holes S) (mark S) t := by
    have := h0 t
    have := m0 t
    have := par t
    omega
  refine ⟨q0,par,?_⟩
  intro t
  have ub : up S (mark U) t ≤ (S.card:ℤ) := by
    simpa [up] using sum_le_sum (s:=S) (f:=fun x => mark U (t+x)) (g:=fun _ => (1:ℤ))
      (fun x _ => by unfold mark; split <;> decide)
  rcases ub.eq_or_lt with e|lt
  · exact Or.inr e
  left
  have aa := off_line S _ U P _ q0 (fun x => by specialize hP x; omega) l2 t lt
  have bb := savings S _ U P _ q0 hP l2 (fun a h => by
    specialize l1 a; rw [h,mul_zero] at l1
    have := h0 a
    have := m0 a
    omega) t
  have hhc := card_pos.mpr hh
  apply line_bound (by omega) he hk hbig (m0 t) (par t)
  · have := m0 t
    omega
  linarith only [bb]

omit [AddCommGroup G] in
theorem multiplier (F m : G → ℤ) (k h : ℤ)
    (hh : 0 < h) (hk : h < k) (odd : k%2 = 1)
    (hv : (Fintype.card G:ℤ) = k*(k-1)+1+h)
    (fm : ∑ t, F t = k*k) (mm : ∑ t, m t = h*k)
    (fe : ∑ t, F t*(F t-1) ≤ k*(k-1))
    (me : ∑ t, m t*(m t-1) ≤ h*(h-1))
    (par : ∀ t, (F t + m t)%2 = 1)
    (z : G) (hz : F z = k) : False := by
  have a (t : G) (ht : t ≠ z) : F t ≤ 1 := by
    have u : ∑ x ∈ univ.erase z, F x*(F x-1) ≤ 0 := by
      rw [← add_sum_erase _ (fun x => F x*(F x-1)) (mem_univ z),hz] at fe
      omega
    have v := single_le_sum (s:=univ.erase z) (f:=fun x => F x*(F x-1))
      (fun x _ => by
        by_cases l : F x ≤ 0
        · exact mul_nonneg_of_nonpos_of_nonpos l (by omega)
        · exact mul_nonneg (by omega) (by omega)) (mem_erase.mpr ⟨ht,mem_univ t⟩)
    by_contra! l
    exact not_lt.mpr (v.trans u) (mul_pos (by omega) (by omega))
  have b (t : G) : m t - m t*(m t-1) ≤ 1 - F t + (if t=z then k-1 else 0) := by
    specialize par t
    by_cases e : t=z
    · subst t
      rw [hz,ite_eq_left (show z=z from rfl)]
      rw [hz] at par
      rcases (show m z ≤ 0 ∨ 2 ≤ m z by omega) with l|l
      · linarith only [mul_nonneg_of_nonpos_of_nonpos l (show m z-2 ≤ 0 by omega)]
      · linarith only [mul_nonneg (show 0 ≤ m z by omega) (show 0 ≤ m z-2 by omega)]
    rw [ite_eq_right e]
    have ht := a t e
    by_cases l : m t = 1
    · rw [l]
      rw [l] at par
      omega
    rcases (show m t ≤ 0 ∨ 2 ≤ m t by omega) with j|j
    · linarith only [ht,mul_nonneg_of_nonpos_of_nonpos j (show m t-2 ≤ 0 by omega)]
    · linarith only [ht,mul_nonneg (show 0 ≤ m t by omega) (show 0 ≤ m t-2 by omega)]
  have e := sum_le_sum (s:=univ) (fun t _ => b t)
  simp only [sum_sub_distrib,mm,sum_add_distrib,fm,sum_const,nsmul_eq_mul,card_univ,hv,
    sum_ite_eq',mem_univ,ite_true] at e
  linarith only [e,me,mul_pos hh (sub_pos.mpr hk)]

omit [DecidableEq G] in
theorem injective_twice (odd : (Fintype.card G)%2 = 1) :
    Function.Injective (twice (G:=G)) := by
  have h (x : G) : Fintype.card G • x = 0 := by
    have a : ∑ t : G, (t+x) = ∑ t : G, t := by
      exact Equiv.sum_comp (Equiv.addRight x) (fun z => z)
    rw [sum_add_distrib,sum_const,card_univ] at a
    exact add_left_cancel (a.trans (add_zero _).symm)
  let m := Fintype.card G / 2
  have e (x : G) : m • twice x + x = 0 := by
    have a := h x
    rw [show Fintype.card G = m*2+1 by unfold m; omega,add_nsmul,mul_nsmul,two_nsmul,one_nsmul] at a
    simpa [twice,nsmul_add] using a
  intro x y eq
  have a := e x
  rw [eq] at a
  exact add_left_cancel (a.trans (e y).symm)

omit [AddCommGroup G] [DecidableEq G] in
lemma ending (F m : G → ℤ) (k h : ℤ)
    (hk : k > (h+1)^2) (hh : h > 0)
    (hv : (Fintype.card G:ℤ) = k*(k-1)+1+h)
    (fm : ∑ t, F t = k*k) (mm : ∑ t, m t = h*k)
    (fe : k*(k-1)-h ≤ ∑ t, F t*(F t-1))
    (nn : ∀ t, 0 ≤ F t) (mn : ∀ t, 0 ≤ m t)
    (qn : ∀ t, 0 ≤ F t - 1 + m t)
    (ub : ∀ t, F t ≤ h+1) : False := by
  have a (t : G) : F t * (F t - 1) ≤ (h+1) * (F t - 1 + m t) := by
    linarith only [mul_nonneg (nn t) (mn t), mul_nonneg (sub_nonneg.mpr (ub t)) (qn t)]
  have e := sum_le_sum (s:=univ) (fun t _ => a t)
  rw [← mul_sum,sum_add_distrib,sum_sub_distrib,mm,fm,sum_const,card_univ,nsmul_eq_mul,hv] at e
  have b : h < k-1 := by nlinarith only [hk,hh]
  have c : (h+1)^2+1 ≤ k := by omega
  linarith only [b,fe,e,mul_nonneg (sub_nonneg.mpr c) (show 0 ≤ k-1 by omega)]

/-- A modular Golomb ruler of odd order with an odd number of marks
is perfect or has at least sqrt(k)-1 missing differences. -/
theorem gap (S : Finset G) (hs : Sidon S) (hk : S.card%2 = 1)
    (odd : Fintype.card G%2 = 1) (hh : (holes S).Nonempty) :
    S.card ≤ ((holes S).card+1)^2 := by
  let H := holes S
  let k : ℤ := S.card
  let h : ℤ := H.card
  have kodd : k%2=1 := by unfold k; omega
  have hpos : h > 0 := by
    have := card_pos.mpr hh
    unfold h H
    omega
  have hv : (Fintype.card G:ℤ) = k*(k-1)+1+h := size S hs
  have he : h%2=0 := by
    have a : k*(k-1) = 2*(k*((k-1)/2)) := by
      have b : (k-1) = 2*((k-1)/2) := by omega
      calc
        _ = k * (2*((k-1)/2)) := congrArg (k * ·) b
        _ = _ := by ring
    rw [a] at hv
    omega
  suffices goal : k ≤ (h+1)^2 by
    unfold k h H at goal
    exact_mod_cast goal
  by_contra! big
  let U := S.image twice
  have h2 := injective_twice (G:=G) odd
  have us : Sidon U := double_sidon S hs h2
  have cu : U.card = S.card := card_image_of_injective _ h2
  choose P hP using pairs S hs
  let F := up S (mark U)
  let m := down H (mark S)
  have fm : ∑ t, F t = k*k := by
    unfold F k
    rw [mass_up,mass,cu]
  have mm : ∑ t, m t = h*k := by
    unfold m h k
    rw [mass_down,mass]
  have fe : ∑ t, F t*(F t-1) = k*(k-1) - ∑ y ∈ H, up U (mark U) y := by
    have a := energy S U hs
    rw [cu] at a
    exact a
  have fu : ∑ t, F t*(F t-1) ≤ k*(k-1) := by
    rw [fe]
    exact sub_le_self _ (sum_nonneg fun _ _ => sum_nonneg fun _ _ => nonneg _ _)
  have fl : k*(k-1)-h ≤ ∑ t, F t*(F t-1) := by
    rw [fe]
    apply sub_le_sub_left
    unfold h
    simpa using sum_le_sum (s:=H) (f:=fun y => up U (mark U) y) (g:=fun _ => (1:ℤ))
      (fun y hy => by
        have d := diff U us y (mem_filter.mp hy).2.1
        omega)
  obtain ⟨qn,par,ub⟩ := valuebound S U hs cu P (fun t => (hP t).2)
    (fun t => (hP t).1) kodd hh he big
  refine ending F m k h big hpos hv fm mm fl
    (fun _ => sum_nonneg (fun _ _ => nonneg _ _))
    (fun _ => sum_nonneg (fun _ _ => nonneg _ _)) qn ?_
  intro t
  rcases ub t with b|b
  · exact b
  exact (multiplier F m k h hpos (by nlinarith only [big,hpos]) kodd hv fm mm fu
    (energy_down S H hs) par t b).elim

end Erdos.P44Defect
