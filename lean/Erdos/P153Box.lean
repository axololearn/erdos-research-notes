module
public import Erdos.P153Partial

@[expose] public section
/-! Almost all marks in a generalized arithmetic progression of volume
    near n². Neither the progression nor the shorter box of shifts needs
    to have distinct representations. -/
namespace Erdos.P153
open Finset

theorem covered_part {A H B C : Finset ℕ} {D K d c : ℕ}
    (ha : NatSidon A) (hb : Based A D)
    (e : d = factor153 K) (ce : c = countFactor K d)
    (hn : 2*d*d ≤ A.card)
    (hh : 2*(c*A.card) ≤ H.card)
    (hv : 4*d * (B.card-A.card^2) ≤ A.card^2)
    (hc : C ⊆ A) (cover : CoversShifts C H B)
    (hm : 2*(4*d*c)*(A.card-C.card) ≤ A.card) :
    Paid A D K := by
  apply partial_cover_cost ha hb e ce hn hh hv
  have he : misses A H B ≤ H.card*(A.card-C.card) := by
    rw [← card_sdiff_of_subset hc,← Nat.nsmul_eq_mul]
    unfold misses
    apply sum_le_card_nsmul
    intro i hi
    apply card_le_card
    intro a h
    obtain ⟨ha',he⟩ := mem_filter.mp h
    exact mem_sdiff.mpr ⟨ha',fun h' => he (cover _ h' _ hi)⟩
  apply le_trans (Nat.mul_le_mul_left _ he)
  rw [Nat.mul_comm H.card, ← mul_assoc]
  exact Nat.mul_le_mul_right _ hm

def moveBy (a : ℕ) (S : Finset ℕ) := S.image fun x => a+x

theorem card_moveBy (a : ℕ) (S : Finset ℕ) : (moveBy a S).card = S.card := by
  apply card_image_of_injOn
  intro x _ y _ h
  exact Nat.add_left_cancel h

/-- C+a lies in a translate b+G. The smaller H thickens G by at most B,
    and X translates of H cover G+G. -/
theorem box_transfer {A C G H X B : Finset ℕ} {D K d c a b M : ℕ}
    (ha : NatSidon A) (hb : Based A D)
    (e : d = factor153 K) (ce : c = countFactor K d)
    (hn : 2*d*d ≤ A.card) (hc : C ⊆ A)
    (hm : 2*(4*d*c)*(A.card-C.card) ≤ A.card)
    (core : ∀ x ∈ C, ∃ y ∈ G, a+x=b+y)
    (thick : CoversShifts G H B)
    (cover : ∀ s ∈ sums G, ∃ x ∈ X, ∃ h ∈ H, s=x+h)
    (hX : X.card ≤ M) (hM : 0 < M)
    (hk : 4*M*(c*A.card) ≤ C.card*(C.card+1))
    (hv : 4*d * (B.card-A.card^2) ≤ A.card^2) :
    Paid A D K := by
  have sc : NatSidon C :=
    fun x hx y hy u hu v hv' => ha x (hc hx) y (hc hy) u (hc hu) v (hc hv')
  have he : moveBy (2*a) (sums C) ⊆
      ((X ×ˢ H).image fun z => 2*b+z.1+z.2) := by
    intro z hz
    obtain ⟨s,hs,rfl⟩ := mem_image.mp hz
    obtain ⟨⟨u,v⟩,hp,rfl⟩ := mem_image.mp hs
    obtain ⟨y,hy,ey⟩ := core u (mem_product.mp hp).1
    obtain ⟨w,hw,ew⟩ := core v (mem_product.mp hp).2
    have hw' : y+w ∈ sums G := mem_image.mpr ⟨(y,w),mem_product.mpr ⟨hy,hw⟩,rfl⟩
    obtain ⟨x,hx,i,hi,eq⟩ := cover _ hw'
    exact mem_image.mpr ⟨(x,i),mem_product.mpr ⟨hx,hi⟩,
      show 2*b+x+i=2*a+(u+v) by omega⟩
  have h₁ := le_trans (card_le_card he) card_image_le
  rw [card_moveBy,card_product] at h₁
  have h₂ := le_trans h₁ (Nat.mul_le_mul_right H.card hX)
  have hh : 2*(c*A.card) ≤ H.card := by
    apply Nat.le_of_mul_le_mul_left _ hM
    rw [← sums_card sc] at hk
    have eq : 4*M*(c*A.card)=2*(M*(2*(c*A.card))) := by ring
    rw [eq] at hk
    omega
  apply covered_part (H:=moveBy a H) (B:=moveBy b B) ha hb e ce hn
    (by rw [card_moveBy]; exact hh) (by rw [card_moveBy]; exact hv) hc _ hm
  intro x hx i hi
  obtain ⟨y,hy,ey⟩ := core x hx
  obtain ⟨j,hj,rfl⟩ := mem_image.mp hi
  exact mem_image.mpr ⟨y+j,thick _ hy _ hj,show b+(y+j)=x+(a+j) by omega⟩

structure Axis where
  step : ℕ
  width : ℕ
  chunk : ℕ
  count : ℕ
  positive : 0 < chunk
  fits : 2*width ≤ count*chunk

abbrev Digit := ℕ × ℕ
def digits (f : Axis → Digit) : List Axis → Finset ℕ
  | [] => {0}
  | a :: L => (range (f a).2 ×ˢ digits f L).image fun z => (f a).1 * z.1 + z.2

def vol (f : Axis → Digit) : List Axis → ℕ
  | [] => 1
  | a :: L => (f a).2 * vol f L

def fullD (a : Axis) : Digit := (a.step,a.width)
def smallD (a : Axis) : Digit := (a.step,a.chunk)
def wideD (a : Axis) : Digit := (a.step,a.width+a.chunk-1)
def gridD (a : Axis) : Digit := (a.step*a.chunk,a.count)

theorem digits_card (f : Axis → Digit) (L : List Axis) :
    (digits f L).card ≤ vol f L := by
  induction L with
  | nil => simp [digits,vol]
  | cons a L ih =>
    rw [digits,vol]
    apply le_trans card_image_le
    rw [card_product,card_range]
    exact Nat.mul_le_mul_left _ ih

theorem digits_thick (L : List Axis) :
    CoversShifts (digits fullD L) (digits smallD L) (digits wideD L) := by
  induction L with
  | nil => simp [CoversShifts,digits]
  | cons a L ih =>
    intro x hx y hy
    rw [digits] at hx hy ⊢
    obtain ⟨⟨i,u⟩,hu,rfl⟩ := mem_image.mp hx
    obtain ⟨⟨j,v⟩,hv,rfl⟩ := mem_image.mp hy
    obtain ⟨hi,hu⟩ := mem_product.mp hu
    obtain ⟨hj,hv⟩ := mem_product.mp hv
    have hk : i+j ∈ range (a.width+a.chunk-1) := by
      change i ∈ range a.width at hi
      change j ∈ range a.chunk at hj
      rw [mem_range] at hi hj ⊢
      omega
    exact mem_image.mpr ⟨(i+j,u+v),mem_product.mpr ⟨hk, ih _ hu _ hv⟩,
      show a.step*(i+j)+(u+v)=a.step*i+u+(a.step*j+v) by ring⟩

theorem digits_split (L : List Axis) :
    ∀ x ∈ digits fullD L, ∀ y ∈ digits fullD L,
      ∃ s ∈ digits gridD L, ∃ t ∈ digits smallD L, x+y=s+t := by
  induction L with
  | nil => simp [digits]
  | cons a L ih =>
    intro x hx y hy
    rw [digits] at hx hy
    obtain ⟨⟨i,u⟩,hu,rfl⟩ := mem_image.mp hx
    obtain ⟨⟨j,v⟩,hv,rfl⟩ := mem_image.mp hy
    obtain ⟨hi,hu⟩ := mem_product.mp hu
    obtain ⟨hj,hv⟩ := mem_product.mp hv
    obtain ⟨s,hs,t,ht,e⟩ := ih _ hu _ hv
    let q := (i+j)/a.chunk
    let r := (i+j)%a.chunk
    have hq : q ∈ range a.count := by
      change i ∈ range a.width at hi
      change j ∈ range a.width at hj
      rw [mem_range] at hi hj ⊢
      apply (Nat.div_lt_iff_lt_mul a.positive).mpr
      have := a.fits
      omega
    have hr : r ∈ range a.chunk := mem_range.mpr (Nat.mod_lt _ a.positive)
    refine ⟨a.step*a.chunk*q+s, ?_, a.step*r+t, ?_, ?_⟩
    · rw [digits]
      exact mem_image.mpr ⟨(q,s), mem_product.mpr ⟨hq,hs⟩, rfl⟩
    · rw [digits]
      exact mem_image.mpr ⟨(r,t), mem_product.mpr ⟨hr,ht⟩, rfl⟩
    · change a.step*i+u+(a.step*j+v)=_
      have eq : a.chunk*q+r=i+j := Nat.div_add_mod _ _
      calc
        _ = a.step*(i+j)+(u+v) := by ring
        _ = a.step*(a.chunk*q+r)+(s+t) := by rw [e,eq]
        _ = _ := by ring

/-- Finite box criterion with no properness or bounded-rank assumption.
    Count the volume of the thickened box and the coarser covering grid. -/
theorem progression_cost {A C : Finset ℕ} {D K d c a b : ℕ} {L : List Axis}
    (ha : NatSidon A) (hb : Based A D)
    (e : d = factor153 K) (ce : c = countFactor K d)
    (hn : 2*d*d ≤ A.card) (hc : C ⊆ A)
    (hm : 2*(4*d*c)*(A.card-C.card) ≤ A.card)
    (core : ∀ x ∈ C, ∃ y ∈ digits fullD L, a+x=b+y)
    (hM : 0 < vol gridD L)
    (hk : 4*(vol gridD L)*(c*A.card) ≤ C.card*(C.card+1))
    (hv : 4*d * (vol wideD L-A.card^2) ≤ A.card^2) :
    Paid A D K := by
  apply box_transfer ha hb e ce hn hc hm core (digits_thick L) _ (digits_card gridD L)
    hM hk _
  · intro s hs
    obtain ⟨⟨x,y⟩,hp,rfl⟩ := mem_image.mp hs
    exact digits_split L x (mem_product.mp hp).1 y (mem_product.mp hp).2
  · apply le_trans _ hv
    exact Nat.mul_le_mul_left _ (Nat.sub_le_sub_right (digits_card wideD L) _)

end Erdos.P153
