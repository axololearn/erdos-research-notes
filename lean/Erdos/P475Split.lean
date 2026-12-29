module
public import Erdos.P475Reduction
public import Mathlib.Algebra.Field.Basic

/-! Mirrored halves of a zero-sum set. A finite verifier can discharge the
two normalized path problems once the class data have been supplied. -/
@[expose] public section
namespace Erdos.P475
open Finset
variable {F : Type} [Field F] [DecidableEq F]

def refl (S : Finset F) := S.image fun x => -x
def joined (X Y : Finset F) := X ∪ refl Y
def mult (z : F) (S : Finset F) := S.image fun x => z * x

@[simp] theorem mem_refl {S : Finset F} {x : F} : x ∈ refl S ↔ -x ∈ S := by
  simp only [refl,mem_image]
  constructor
  · rintro ⟨a,ha,rfl⟩
    simpa using ha
  · exact fun h => ⟨-x,h,neg_neg x⟩

theorem mult_sum (S : Finset F) {z : F} (hz : z ≠ 0) :
    ∑ x ∈ mult z S, x = z * ∑ x ∈ S, x := by
  rw [mult,sum_image (mul_right_injective₀ hz).injOn,mul_sum]

theorem mult_card (S : Finset F) {z : F} (hz : z ≠ 0) :
    (mult z S).card = S.card := card_image_of_injective S (mul_right_injective₀ hz)

omit [DecidableEq F] in
theorem mult_valid {l : List F} {z : F} (hz : z ≠ 0) (h : Valid l) :
    Valid (l.map fun x => z * x) := by
  intro i j hi hij hj eq
  have hs (a : List F) : (a.map fun x => z * x).sum = z*a.sum := by
    simpa using List.sum_map_mul_left a (fun x => x) z
  rw [List.length_map] at hj
  rw [← List.map_take,← List.map_take,hs,hs] at eq
  exact h _ _ hi hij hj (mul_left_cancel₀ hz eq)

theorem unscale {S : Finset F} {z : F} (hz : z ≠ 0) (h : HasOrder (mult z S)) :
    HasOrder S := by
  obtain ⟨l,nd,hs,hv⟩ := h
  refine ⟨l.map (fun x => z⁻¹*x), nd.map (mul_right_injective₀ (inv_ne_zero hz)),
    ?_, mult_valid (inv_ne_zero hz) hv⟩
  rw [List.toFinset_map,hs,mult,Finset.image_image]
  simp [Function.comp_def,inv_mul_cancel_left₀ hz]

/-- Normalized cases passed to the two finite enumerations. -/
def pairCover (Q : Finset F) : Prop :=
  ∀ A B : Finset F, A.card < Q.card → B.card < Q.card →
    (∑ x ∈ A, x) = 1 → (∑ y ∈ B, y) = 1 → Disjoint A (refl B) →
    ((A ⊆ Q ∧ B ⊆ Q) ∨ (A ⊆ refl Q ∧ B ⊆ insert 1 (refl Q))) →
    HasOrder (joined A B)

theorem scale_back {X Y Q : Finset F} {s : F} (cover : pairCover Q)
    (cardX : X.card < Q.card) (cardY : Y.card < Q.card)
    (sx : (∑ x ∈ X, x) = s) (sy : (∑ x ∈ Y, x) = s) (hs : s ≠ 0)
    (hxy : Disjoint X (refl Y))
    (inside : (mult s⁻¹ X ⊆ Q ∧ mult s⁻¹ Y ⊆ Q) ∨
      (mult s⁻¹ X ⊆ refl Q ∧ mult s⁻¹ Y ⊆ insert 1 (refl Q))) :
    HasOrder (joined X Y) := by
  have hi := inv_ne_zero hs
  apply unscale hi
  have hm : mult s⁻¹ (refl Y) = refl (mult s⁻¹ Y) := by
    simp [refl,mult,Finset.image_image,Function.comp_def]
  rw [joined, mult, image_union]
  change HasOrder (mult s⁻¹ X ∪ mult s⁻¹ (refl Y))
  rw [hm]
  apply cover _ _ (by rwa [mult_card _ hi]) (by rwa [mult_card _ hi])
    (by rw [mult_sum _ hi,sx,inv_mul_cancel₀ hs])
    (by rw [mult_sum _ hi,sy,inv_mul_cancel₀ hs]) _ inside
  rw [← hm]
  apply disjoint_left.mpr
  intro a ha hb
  obtain ⟨x,hx,rfl⟩ := mem_image.mp ha
  obtain ⟨y,hy,he⟩ := mem_image.mp hb
  have ht := mul_left_cancel₀ hi he
  exact disjoint_left.mp hxy hx (ht ▸ hy)

/-- Equal zero sums exclude a single omitted element. -/
theorem two_gaps {Q Y : Finset F} (hn : 0 ∉ Q) (h : Y ⊆ Q) (hy : Y ≠ Q)
    (hz : (∑ x ∈ Q, x) = 0) (hs : (∑ x ∈ Y, x) = 0) :
    Y.card + 1 < Q.card := by
  have lt : Y.card < Q.card := Nat.lt_of_not_ge fun hh => hy (eq_of_subset_of_card_le h hh)
  have gap := card_sdiff_add_card_eq_card h
  by_contra! hh
  obtain ⟨a,ha⟩ := card_eq_one.mp (show (Q \ Y).card = 1 by omega)
  have he := sum_sdiff (f:=fun x => x) h
  rw [ha,sum_singleton,hs,hz,add_zero] at he
  have : a ∈ Q \ Y := by rw [ha]; simp
  exact hn (he ▸ (mem_sdiff.mp this).1)


theorem move_or_scale {Q X Y : Finset F} (cover : pairCover Q)
    (one : 1 ∈ Q) (hn : 0 ∉ Q) (hd : Disjoint Q (refl Q)) (hz : (∑ x ∈ Q, x) = 0)
    (hq : ∀ z : F, z ≠ 0 → mult z Q ⊆ Q ∨ mult z Q ⊆ refl Q)
    (hx : X ⊆ Q) (hy : Y ⊆ Q) (hne : X.Nonempty) (hny : Y ≠ Q)
    (he : (∑ x ∈ X, x) = ∑ y ∈ Y, y) : HasOrder (joined X Y) := by
  have hd' : Disjoint X (refl Y) :=
    Disjoint.mono hx (show refl Y ⊆ refl Q from image_subset_image hy) hd
  have cy : Y.card < Q.card :=
    Nat.lt_of_not_ge fun h => hny (eq_of_subset_of_card_le hy h)
  have sm {z : F} {A : Finset F} (h : A ⊆ Q) : mult z A ⊆ mult z Q :=
    image_subset_image h
  by_cases h : (∑ x ∈ X, x) = 0
  · have cy' := two_gaps hn hy hny hz (he.symm.trans h)
    obtain ⟨x,hx'⟩ := hne
    have hnx : -x ∉ Y := fun h' => disjoint_left.mp hd' hx' (mem_refl.mpr h')
    have nz : -x ≠ 0 := neg_ne_zero.mpr (fun eq => hn (eq ▸ hx hx'))
    have sh : mult (-x)⁻¹ Q ⊆ refl Q := by
      rcases hq _ (inv_ne_zero nz) with hu|hu
      · have a : (-1 : F) ∈ Q := hu (mem_image.mpr
          ⟨x,hx hx',by simpa using congrArg Neg.neg (inv_mul_cancel₀ nz)⟩)
        exact False.elim (disjoint_left.mp hd one (mem_refl.mpr a))
      · exact hu
    have hh : joined X Y = joined (X.erase x) (insert (-x) Y) := by
      ext a
      simp only [joined,mem_union,mem_refl,mem_erase,mem_insert,neg_inj]
      by_cases t : a=x
      · subst a; simp [hx']
      · simp [t]
    rw [hh]
    apply scale_back (s:=-x) cover
    · exact lt_of_lt_of_le (card_erase_lt_of_mem hx') (card_le_card hx)
    · rw [card_insert_of_notMem hnx]
      exact cy'
    · rw [sum_erase_eq_sub hx',h,zero_sub]
    · rw [sum_insert hnx,← he,h,add_zero]
    · exact nz
    · apply disjoint_left.mpr
      intro a ha hb
      obtain ⟨ne,ha⟩ := mem_erase.mp ha
      rcases mem_insert.mp (mem_refl.mp hb) with e|e
      · exact ne (neg_inj.mp e)
      · exact disjoint_left.mp hd' ha (mem_refl.mpr e)
    · right
      constructor
      · exact Subset.trans (sm (Subset.trans (erase_subset _ _) hx)) sh
      · rw [mult,image_insert,inv_mul_cancel₀ nz]
        exact insert_subset_insert _ (Subset.trans (sm hy) sh)
  · have cx : X.card < Q.card := by
      apply Nat.lt_of_not_ge
      intro hc
      exact h (by rw [eq_of_subset_of_card_le hx hc,hz])
    apply scale_back cover cx cy rfl he.symm h hd'
    rcases hq _ (inv_ne_zero h) with hs|hs
    · exact Or.inl ⟨Subset.trans (sm hx) hs,Subset.trans (sm hy) hs⟩
    · exact Or.inr ⟨Subset.trans (sm hx) hs,
        Subset.trans (Subset.trans (sm hy) hs) (subset_insert _ _)⟩


theorem split_reduction {Q : Finset F} (cover : pairCover Q)
    (one : 1 ∈ Q) (hn : 0 ∉ Q) (hd : Disjoint Q (refl Q))
    (hz : (∑ x ∈ Q, x) = 0)
    (hq : ∀ z : F, z ≠ 0 → mult z Q ⊆ Q ∨ mult z Q ⊆ refl Q)
    (hall : HasOrder (joined Q Q))
    (S : Finset F) (hs : S ⊆ joined Q Q) (he : (∑ x ∈ S, x) = 0) :
    HasOrder S := by
  let X := S ∩ Q
  let Y := refl S ∩ Q
  have hx : X ⊆ Q := inter_subset_right
  have hy : Y ⊆ Q := inter_subset_right
  have hS : S = joined X Y := by
    ext a
    simp only [joined,X,Y,mem_union,mem_inter,mem_refl,neg_neg]
    constructor
    · intro h
      rcases mem_union.mp (hs h) with hq'|hq'
      · exact Or.inl ⟨h,hq'⟩
      · exact Or.inr ⟨h,mem_refl.mp hq'⟩
    · rintro (⟨h,-⟩|⟨h,-⟩) <;> exact h
  have hd' : Disjoint X (refl Y) :=
    Disjoint.mono hx (show refl Y ⊆ refl Q from image_subset_image hy) hd
  rw [hS,joined,sum_union hd',refl,sum_image (neg_injective (G:=F)).injOn,
    sum_neg_distrib,← sub_eq_add_neg,sub_eq_zero] at he
  rw [hS]
  by_cases both : X = Q ∧ Y = Q
  · rwa [both.1,both.2]
  by_cases dir : X.Nonempty ∧ Y ≠ Q
  · exact move_or_scale cover one hn hd hz hq hx hy dir.1 dir.2 he
  by_cases ey : Y = ∅
  · have ex : X = ∅ := not_nonempty_iff_eq_empty.mp fun t =>
      dir ⟨t,by rw [ey]; intro e; exact notMem_empty (1 : F) (e.symm ▸ one)⟩
    rw [ey,ex]
    refine ⟨[],by simp,by simp [joined,refl],?_⟩
    intro i j hi hij hj
    simp only [List.length_nil] at hj
    omega
  have ex : X ≠ Q := fun eq =>
    dir ⟨by rw [eq]; exact ⟨1,one⟩,fun eq' => both ⟨eq,eq'⟩⟩
  have hflip : mult (-1) (joined X Y) = joined Y X := by
    simp only [mult,neg_one_mul]
    change refl (joined X Y) = _
    ext a
    simp only [joined,mem_refl,mem_union,neg_neg,or_comm]
  apply unscale (neg_ne_zero.mpr (one_ne_zero (α:=F)))
  rw [hflip]
  exact move_or_scale cover one hn hd hz hq hy hx
    (ne_empty_iff_nonempty.mp ey) ex he.symm


theorem with_shared_mask {A B : Finset F} (hd : Disjoint A (refl B))
    {U : F → Prop} (hzero : ∀ x, U x → x ≠ 0)
    (hs : ∀ x y, U x → U y → x + y ≠ 1)
    {a b : List F} (na : a.Nodup) (nb : b.Nodup)
    (ha : a.toFinset = A) (hb : b.toFinset = B)
    (pa : Path a 1 U) (pb : Path b 1 U) : HasOrder (joined A B) := by
  have hm : (b.map fun x => -x).toFinset = refl B := by rw [List.toFinset_map,hb]; rfl
  refine ⟨a ++ b.map (fun x => -x), ?_, ?_, glue pa pb one_ne_zero hzero hs⟩
  · refine List.nodup_append.mpr ⟨na,nb.map neg_injective,?_⟩
    intro x hx y hx' eq
    subst y
    refine (disjoint_left.mp hd) (a:=x) ?_ ?_
    · rw [← ha]
      exact List.mem_toFinset.mpr hx
    · rw [← hm]
      exact List.mem_toFinset.mpr hx'
  · rw [List.toFinset_append,ha,hm]
    rfl

end Erdos.P475
