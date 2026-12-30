module
public import Mathlib.Data.Finset.Prod
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.FieldSimp

/-! A finite Hardy estimate for simultaneously chosen difference tests. -/
@[expose] public section
noncomputable section
namespace Erdos.P749Hardy
open Finset

def w : ℕ → ℝ
  | 0 => 1
  | i+1 => (2*(i:ℝ)+1)*w i / (2*(i+1))

theorem pos (i : ℕ) : 0 < w i := by
  induction i with
  | zero => simp [w]
  | succ i ih => rw [w]; positivity

theorem weight_sum (n : ℕ) : ∑ j ∈ range n, w j = 2*(n:ℝ)*w n := by
  induction n with
  | zero => simp
  | succ i ih =>
    rw [sum_range_succ, ih, Nat.cast_succ, w]
    field_simp

def kernel (i j : ℕ) : ℝ := 1 / ((max i j : ℕ) + 1 : ℝ)

theorem row (i n : ℕ) (hi : i < n) :
    ∑ j ∈ range n, kernel i j * w j ≤ 4 * w i := by
  suffices ∑ j ∈ range n, kernel i j * w j + 2*w n = 4*w (i+1) by
    have a : w (i+1) ≤ w i := by
      rw [w, div_le_iff₀ (by positivity)]
      nlinarith [pos i]
    linarith [pos n]
  induction n, hi using Nat.le_induction with
  | base =>
    rw [sum_congr rfl (show ∀ j ∈ range (i+1), kernel i j * w j =
        (1/((i:ℝ)+1))*w j from fun j hj => by
          rw [kernel,max_eq_left (Nat.lt_succ_iff.mp (mem_range.mp hj))])]
    rw [← mul_sum,weight_sum,Nat.cast_succ]
    field_simp
    ring
  | succ n hn ih =>
    rw [sum_range_succ, kernel, max_eq_right (by omega), add_assoc]
    have t : 1 / ((n:ℝ) + 1) * w n + 2 * w (n+1) = 2*w n := by
      rw [w]
      field_simp
      ring
    rw [t]
    exact ih

theorem split (x y a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    2*x*y ≤ x^2/a*b + y^2/b*a := by
  field_simp
  nlinarith [sq_nonneg (x*b-y*a)]

theorem operator (a : ℕ → ℝ) (n : ℕ) :
    ∑ i ∈ range n, ∑ j ∈ range n, kernel i j * (a i * a j) ≤
    4 * ∑ i ∈ range n, (a i)^2 := by
  let V := fun i j => kernel i j * w j * (a i ^ 2 / w i)
  have hb : ∑ i ∈ range n, ∑ j ∈ range n, V i j ≤ 4*∑ i ∈ range n, a i ^ 2 := by
    rw [mul_sum]
    refine sum_le_sum (fun i hi => ?_)
    unfold V
    rw [← sum_mul]
    have h := pos i
    refine (mul_le_mul_of_nonneg_right (row i n (mem_range.mp hi))
      (div_nonneg (sq_nonneg (a i)) h.le)).trans_eq ?_
    field_simp
  have hr : ∑ i ∈ range n, ∑ j ∈ range n, V j i ≤ 4*∑ i ∈ range n, a i ^ 2 := by
    rw [sum_comm]
    exact hb
  apply le_of_mul_le_mul_left _ (show (0:ℝ)<2 by norm_num)
  rw [show (2:ℝ)*(4*∑ i ∈ range n, a i^2) =
      4*(∑ i ∈ range n, a i^2)+4*(∑ i ∈ range n, a i^2) by ring]
  refine le_trans ?_ (add_le_add hb hr)
  rw [mul_sum,← sum_add_distrib]
  refine sum_le_sum (fun i _ => ?_)
  rw [mul_sum,← sum_add_distrib]
  refine sum_le_sum (fun j _ => ?_)
  have hn : 0 ≤ kernel i j := by unfold kernel; positivity
  have t := mul_le_mul_of_nonneg_left
    (split (a i) (a j) _ _ (pos i) (pos j)) hn
  unfold V
  rw [show kernel j i = kernel i j by simp only [kernel,max_comm j i]]
  linarith

variable {Ω : Type*}

theorem gram (T : Finset Ω) (n : ℕ) (R : ℝ) (v : ℕ → Ω → ℝ) (a : ℕ → ℝ)
    (hR : 0 ≤ R) (ha : ∀ i ∈ range n, 0 ≤ a i)
    (hv : ∀ i ∈ range n, ∀ j ∈ range n,
        ∑ x ∈ T, v i x * v j x ≤ R * kernel i j) :
    ∑ x ∈ T, (∑ i ∈ range n, a i * v i x)^2 ≤
    R * (4 * ∑ i ∈ range n, (a i)^2) := by
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (operator a n) hR)
  simp only [sq,sum_mul_sum]
  rw [sum_comm,mul_sum]
  refine sum_le_sum (fun i hi => ?_)
  rw [sum_comm,mul_sum]
  refine sum_le_sum (fun j hj => ?_)
  have e := mul_le_mul_of_nonneg_right (hv i hi j hj) (mul_nonneg (ha i hi) (ha j hj))
  rw [sum_mul, mul_assoc] at e
  apply le_trans _ e
  apply sum_le_sum
  intro x _
  exact le_of_eq (by ring)

theorem estimate (T : Finset Ω) (n : ℕ) (R : ℝ) (v : ℕ → Ω → ℝ) (a : ℕ → ℝ)
    (f : Ω → ℝ) (hR : 0 ≤ R) (ha : ∀ i ∈ range n, 0 ≤ a i)
    (cover : ∀ i ∈ range n, a i ≤ ∑ x ∈ T, f x * v i x)
    (hv : ∀ i ∈ range n, ∀ j ∈ range n,
        ∑ x ∈ T, v i x * v j x ≤ R * kernel i j) :
    ∑ i ∈ range n, a i ^ 2 ≤ 4 * R * ∑ x ∈ T, (f x)^2 := by
  let b := fun x => ∑ i ∈ range n, a i * v i x
  let S := ∑ i ∈ range n, a i ^ 2
  have h : S ≤ ∑ x ∈ T, f x * b x := by
    simp only [b,mul_sum]
    rw [sum_comm (s := T)]
    refine sum_le_sum (fun i hi => ?_)
    rw [sq]
    apply le_trans (mul_le_mul_of_nonneg_left (cover i hi) (ha i hi))
    rw [mul_sum]
    exact sum_le_sum (fun x _ => le_of_eq (by ring))
  have hS : 0 ≤ S := sum_nonneg (fun _ _ => sq_nonneg _)
  rcases hS.eq_or_lt with hzero | hpos
  · exact hzero.ge.trans (by positivity)
  have e := (pow_le_pow_left₀ hS h 2).trans (sum_mul_sq_le_sq_mul_sq T f b)
  have e' := e.trans (mul_le_mul_of_nonneg_left (gram T n R v a hR ha hv)
    (sum_nonneg (fun x _ => sq_nonneg (f x))))
  apply le_of_mul_le_mul_right _ hpos
  change S * S ≤ _
  rw [← sq]
  exact e'.trans_eq (by unfold S; ring)

theorem tests [DecidableEq Ω] (T : Finset Ω) (n : ℕ) (R : ℝ)
    (U : ℕ → Finset Ω) (f : Ω → ℝ) (hR : 0 ≤ R)
    (sub : ∀ i ∈ range n, U i ⊆ T)
    (size : ∀ i ∈ range n, ((U i).card : ℝ) * (i+1) ≤ R)
    (hf : ∀ x, 0 ≤ f x) :
    ∑ i ∈ range n, (∑ x ∈ U i, f x)^2 ≤ 4 * R * ∑ x ∈ T, (f x)^2 := by
  let v := fun i x => if x ∈ U i then (1:ℝ) else 0
  have h (i : ℕ) (hi : i ∈ range n) :
      T.filter (fun x => x ∈ U i) = U i := by
    ext x
    exact mem_filter.trans (and_iff_right_of_imp (fun hx => sub i hi hx))
  apply estimate T n R v _ f hR
  · exact fun _ _ => sum_nonneg (fun x _ => hf x)
  · intro i hi
    simp only [v,mul_ite,mul_one,mul_zero,← sum_filter,h i hi,le_refl]
  · intro i hi j hj
    have hm : max i j ∈ range n :=
      mem_range.mpr (max_lt (mem_range.mp hi) (mem_range.mp hj))
    have hq := size _ hm
    refine le_trans ?_ (show ((U (max i j)).card : ℝ) ≤ R * kernel i j by
      rw [kernel, ← mul_div_assoc, mul_one,le_div_iff₀ (by positivity)]
      exact hq)
    have e : ∑ x ∈ T, v (max i j) x = ((U (max i j)).card : ℝ) := by
      simp only [v,← sum_filter,h _ hm,sum_const,nsmul_eq_mul,mul_one]
    rw [← e]
    apply sum_le_sum
    intro x _
    rcases le_total i j with hij | hji
    · rw [max_eq_right hij]
      unfold v
      split_ifs <;> norm_num
    · rw [max_eq_left hji]
      unfold v
      split_ifs <;> norm_num

def pairs (B : Finset ℤ) (d : ℤ) := (B ×ˢ B).filter fun x => x.1 - x.2 = d

def bounded (B : Finset ℤ) (g : ℕ) : Prop :=
  ∀ s : ℤ, ((B ×ˢ B).filter fun x => x.1 + x.2 = s).card ≤ g

abbrev Quad := (ℤ × ℤ) × (ℤ × ℤ)

def quad (B : Finset ℤ) :=
  ((B ×ˢ B) ×ˢ (B ×ˢ B)).filter fun t => t.1.1-t.1.2=t.2.1-t.2.2

theorem quad_bound {B : Finset ℤ} {g : ℕ} (h : bounded B g) :
    (quad B).card ≤ g * B.card ^ 2 := by
  let out := fun t : Quad => (t.1.1,t.2.2)
  let inside := fun t : Quad => (t.1.2,t.2.1)
  have hi : (quad B).image out ⊆ B ×ˢ B := by
    intro x hx
    obtain ⟨y,hy,rfl⟩ := mem_image.mp hx
    simp only [quad,mem_filter,mem_product] at hy
    exact mem_product.mpr ⟨hy.1.1.1,hy.1.2.2⟩
  have hc := card_le_card hi
  rw [card_product, ← sq] at hc
  refine le_trans ?_ (Nat.mul_le_mul_left g hc)
  apply card_le_mul_card_image
  intro x _
  refine le_trans ?_ (h (x.1 + x.2))
  apply card_le_card_of_injOn inside
  · intro y hy
    simp only [quad,mem_coe,mem_filter,mem_product] at hy
    rw [← hy.2]
    exact mem_filter.mpr ⟨mem_product.mpr ⟨hy.1.1.1.2,hy.1.1.2.1⟩, by
      simp only [inside,out]; omega⟩
  · intro y hy z hz he
    have hx := (mem_filter.mp hy).2.trans (mem_filter.mp hz).2.symm
    simp only [out,inside,Prod.mk.injEq] at hx he
    exact Prod.ext (Prod.ext hx.1 he.1) (Prod.ext he.2 hx.2)

theorem energy {B T : Finset ℤ} {g : ℕ} (h : bounded B g) (ht : 0 ∉ T) :
    B.card^2 + ∑ d ∈ T, (pairs B d).card^2 ≤ g*B.card^2 := by
  let f := fun t : Quad => t.1.1 - t.1.2
  have hh (d : ℤ) : (quad B).filter (fun t => f t = d) = pairs B d ×ˢ pairs B d := by
    ext t
    simp only [quad,mem_filter,mem_product,f,pairs]
    exact ⟨fun h => ⟨⟨h.1.1.1,h.2⟩,h.1.1.2,h.1.2.symm.trans h.2⟩,
      fun h => ⟨⟨⟨h.1.1,h.2.1⟩,h.1.2.trans h.2.2.symm⟩,h.1.2⟩⟩
  have ha := sum_card_fiberwise_eq_card_filter (quad B) (insert 0 T) f
  simp_rw [hh,card_product,← sq] at ha
  rw [sum_insert ht] at ha
  have hb : B.card ≤ (pairs B 0).card := by
    apply card_le_card_of_injOn (fun b => (b,b))
    · intro x hx
      exact mem_filter.mpr ⟨mem_product.mpr ⟨hx,hx⟩,sub_self x⟩
    · exact fun _ _ _ _ e => (Prod.mk.inj e).1
  exact le_trans (Nat.add_le_add_right (Nat.pow_le_pow_left hb _) _)
    (ha.le.trans ((card_filter_le _ _).trans (quad_bound h)))

theorem partition {B U : Finset ℤ} (Y : Finset ℕ) (tag : ℤ → ℕ)
    (hm : Set.MapsTo tag ↑B ↑Y)
    (within : ∀ x ∈ B, ∀ y ∈ B, tag x = tag y → x ≠ y → x-y ∈ U) :
    B.card ^ 2 ≤ Y.card * (B.card + ∑ d ∈ U, (pairs B d).card) := by
  let F := fun t => B.filter fun x => tag x = t
  let V := (B ×ˢ B).filter fun x => tag x.1 = tag x.2
  let p := fun x : ℤ × ℤ => tag x.1
  have hp : Set.MapsTo p ↑V ↑Y := fun _ h => hm (mem_product.mp (mem_filter.mp h).1).1
  have he (t) : V.filter (fun x => p x=t) = F t ×ˢ F t := by
    ext x
    simp only [V, F, p, mem_filter, mem_product]
    exact ⟨fun h => ⟨⟨h.1.1.1,h.2⟩,h.1.1.2,h.1.2.symm.trans h.2⟩,
      fun h => ⟨⟨⟨h.1.1,h.2.1⟩,h.1.2.trans h.2.2.symm⟩,h.1.2⟩⟩
  have hh : B.card ^ 2 ≤ Y.card * V.card := by
    have hc := sum_mul_sq_le_sq_mul_sq Y (fun _ => 1 : _ → ℕ) (fun i => (F i).card)
    rw [card_eq_sum_card_fiberwise hm, card_eq_sum_card_fiberwise hp]
    simp_rw [he,card_product]
    simpa only [one_mul,one_pow,sum_const,nsmul_eq_mul,Nat.cast_id,mul_one,sq,F] using hc
  have hd : (V.filter fun x => x.1=x.2).card ≤ B.card := by
    apply card_le_card_of_injOn Prod.fst
    · exact fun _ h => (mem_product.mp (mem_filter.mp (mem_filter.mp h).1).1).1
    · intro x hx y hy e
      exact Prod.ext e ((mem_filter.mp hx).2.symm.trans (e.trans (mem_filter.mp hy).2))
  have hne : (V.filter fun x => ¬x.1=x.2).card ≤ ∑ d ∈ U, (pairs B d).card := by
    unfold pairs
    rw [sum_card_fiberwise_eq_card_filter]
    apply card_le_card
    intro x hx
    obtain ⟨h,b⟩ := mem_filter.mp hx
    obtain ⟨z,a⟩ := mem_filter.mp h
    exact mem_filter.mpr ⟨z,within _ (mem_product.mp z).1 _ (mem_product.mp z).2 a b⟩
  refine hh.trans (Nat.mul_le_mul_left _ ?_)
  exact (card_filter_add_card_filter_not (s := V) _).symm.le.trans (Nat.add_le_add hd hne)

theorem count {B T : Finset ℤ} (ht : 0 ∉ T)
    (diffs : ∀ x ∈ B, ∀ y ∈ B, x ≠ y → x-y ∈ T) :
    ∑ d ∈ T, (pairs B d).card = B.card * B.card - B.card := by
  have hz : pairs B 0 = B.image (fun x => (x,x)) := by
    ext ⟨x,y⟩
    simp only [pairs,mem_filter,mem_product,sub_eq_zero,mem_image,Prod.mk.injEq]
    constructor
    · rintro ⟨⟨a,_⟩,h⟩
      exact ⟨x,a,rfl,h⟩
    · rintro ⟨_,a,rfl,rfl⟩
      exact ⟨⟨a,a⟩,rfl⟩
  have hc : Set.MapsTo (fun x : ℤ × ℤ => x.1 - x.2) ↑(B ×ˢ B) ↑(insert 0 T) := by
    intro x hx
    obtain ⟨a,b⟩ := mem_product.mp hx
    by_cases h : x.1 = x.2
    · exact mem_insert.mpr (.inl (sub_eq_zero.mpr h))
    exact mem_insert.mpr (.inr (diffs _ a _ b h))
  have e : (B ×ˢ B).card = ∑ d ∈ insert 0 T, (pairs B d).card :=
    card_eq_sum_card_fiberwise hc
  rw [card_product,sum_insert ht,hz,card_image_of_injective _ (fun _ _ h => (Prod.mk.inj h).1)] at e
  omega

def loadAt (B : Finset ℤ) (b : ℝ) (d : ℤ) : ℝ := max 0 (((pairs B d).card : ℝ) - b)

theorem trunc_energy {B T : Finset ℤ} {g : ℕ} (h : bounded B g) (ht : 0 ∉ T)
    (diffs : ∀ x ∈ B, ∀ y ∈ B, x ≠ y → x-y ∈ T) (b : ℝ) (hb : b=0 ∨ b=1) :
    ∑ d ∈ T, (loadAt B b d)^2 ≤ ((g:ℝ)-1-b)*(B.card:ℝ)^2 + b*B.card := by
  have he : (B.card:ℝ)^2 + ∑ d ∈ T, ((pairs B d).card:ℝ)^2 ≤ (g:ℝ)*B.card^2 :=
    by exact_mod_cast energy h ht
  have hc : ∑ d ∈ T, (pairs B d).card + B.card = B.card * B.card := by
    rw [count ht diffs]
    rcases Nat.eq_zero_or_pos B.card with h0 | h0
    · simp [h0]
    exact Nat.sub_add_cancel (by nlinarith)
  have hc' : ∑ d ∈ T, ((pairs B d).card:ℝ) + B.card = (B.card:ℝ) * B.card :=
    by exact_mod_cast hc
  have ha (d : ℤ) : (loadAt B b d)^2 ≤
       ((pairs B d).card:ℝ)^2 - b*((pairs B d).card:ℝ) := by
    unfold loadAt
    rcases hb with rfl | rfl
    · simp
    rcases Nat.eq_zero_or_pos (pairs B d).card with h0 | h0
    · simp [h0]
    have hh : (1:ℝ) ≤ (pairs B d).card := by exact_mod_cast h0
    rw [max_eq_right (by linarith)]
    nlinarith
  refine le_trans (sum_le_sum (fun d _ => ha d)) ?_
  rw [sum_sub_distrib,← mul_sum]
  linarith [congrArg (fun y : ℝ => b*y) hc']

/-- The two finite cover bounds, with R = 2N and b = 0 or 1, before dividing by |B|².
U i contains both signs of every internal nonzero difference of partition i. -/
theorem covers {B T : Finset ℤ} {g n : ℕ} (h : bounded B g) (ht : 0 ∉ T)
    (diffs : ∀ x ∈ B, ∀ y ∈ B, x ≠ y → x-y ∈ T) (b : ℝ) (hb : b=0 ∨ b=1)
    (R : ℝ) (hR : 0 ≤ R) (U : ℕ → Finset ℤ) (Y : ℕ → Finset ℕ) (tag : ℕ → ℤ → ℕ)
    (sub : ∀ i ∈ range n, U i ⊆ T)
    (size : ∀ i ∈ range n, ((U i).card : ℝ) * (i+1) ≤ R)
    (hy : ∀ i ∈ range n, 0 < (Y i).card)
    (hm : ∀ i ∈ range n, Set.MapsTo (tag i) ↑B ↑(Y i))
    (within : ∀ i ∈ range n, ∀ x ∈ B, ∀ y ∈ B, tag i x = tag i y → x ≠ y → x-y ∈ U i) :
    ∑ i ∈ range n, (max 0 ((B.card:ℝ)^2 / (Y i).card - B.card - b*R/(i+1)))^2 ≤
    4 * R * (((g:ℝ)-1-b)*(B.card:ℝ)^2 + b*B.card) := by
  have h0 : 0 ≤ b := by rcases hb with h' | h' <;> linarith
  have hf (d : ℤ) : 0 ≤ loadAt B b d := le_max_left _ _
  refine le_trans ?_ ((tests T n R U (loadAt B b) hR sub size hf).trans
    (mul_le_mul_of_nonneg_left (trunc_energy h ht diffs b hb) (by positivity)))
  apply sum_le_sum
  intro i hi
  apply pow_le_pow_left₀ (le_max_left _ _)
  refine max_le (sum_nonneg (fun d _ => hf d)) ?_
  have hp : (B.card:ℝ)^2 ≤ ((Y i).card:ℝ) *
      (B.card + ∑ d ∈ U i, ((pairs B d).card:ℝ)) := by
    exact_mod_cast partition (Y i) (tag i) (hm i hi) (within i hi)
  have hq : (0:ℝ) < (Y i).card := by exact_mod_cast hy i hi
  rw [mul_comm] at hp
  have hp' := (div_le_iff₀ hq).mpr hp
  have hz : b * (U i).card ≤ b*R/(i+1) := by
    rw [le_div_iff₀ (by positivity), mul_assoc]
    exact mul_le_mul_of_nonneg_left (size i hi) h0
  have he : ∑ d ∈ U i, (((pairs B d).card : ℝ)-b) ≤ ∑ d ∈ U i, loadAt B b d :=
    sum_le_sum (fun _ _ => le_max_right _ _)
  rw [sum_sub_distrib,sum_const,nsmul_eq_mul,mul_comm] at he
  linarith

end Erdos.P749Hardy
