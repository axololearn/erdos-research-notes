module
public import Erdos.P153Travel

@[expose] public section
/-! Count label changes, disregarding the size of each jump. A row of
the addition table at c need only be injective on a specified subset R c. -/
namespace Erdos.P153
open Finset

theorem path_card (f : ℕ → ℕ) {x y : ℕ} (ord : x ≤ y) :
    ((strip x (y+1)).image f).card ≤ 1 + ∑ z ∈ strip x y, cost f 1 z := by
  induction y,ord using Nat.le_induction with
  | base =>
    have e : strip x (x+1) = {x} := by
      ext z
      simp only [mem_strip,mem_singleton]
      omega
    rw [e,image_singleton,card_singleton]
    omega
  | succ y h ih =>
    have eq (i : ℕ) (hi : x ≤ i) : strip x (i+1)=insert i (strip x i) := by
      ext z
      simp only [mem_strip,mem_insert]
      omega
    rw [eq (y+1) (by omega),image_insert]
    have step : (insert (f (y+1)) ((strip x (y+1)).image f)).card ≤
        ((strip x (y+1)).image f).card + cost f 1 y := by
      by_cases hs : f y = f (y+1)
      · have hm : f (y+1) ∈ (strip x (y+1)).image f :=
          mem_image.mpr ⟨y,mem_strip.mpr ⟨h,by omega⟩,hs⟩
        rw [insert_eq_of_mem hm]
        omega
      have e : cost f 1 y = 1 := by unfold cost jump sep; omega
      rw [e]
      exact card_insert_le _ _
    apply le_trans step
    have he : (∑ z ∈ strip x (y+1), cost f 1 z) =
        cost f 1 y + ∑ z ∈ strip x y, cost f 1 z := by
      rw [eq y h, sum_insert (by rw [mem_strip]; omega)]
    rw [he]
    omega

/-- k distinct values visible in a short row fragment force k-1 changes
in that fragment, whatever the other entries on the path. -/
def Visible (C : Finset ℕ) (f : ℕ → ℕ) (L k : ℕ) :=
  ∀ c ∈ C, k ≤ ((strip c (c+L)).image f).card

theorem cell_changes {C : Finset ℕ} {L k D : ℕ} {f : ℕ → ℕ}
    (hl : 0 < L) (hv : Visible C f L k) (hd : ∀ c ∈ C, c + L ≤ 2*D)
    (i : ℕ) (hi : i ∈ cells C L) :
    k-1 ≤ (∑ z ∈ cellStrip 0 L i, limited (2*D) (cost f 1) z) +
      (∑ z ∈ cellStrip 0 L (i+1), limited (2*D) (cost f 1) z) := by
  obtain ⟨c,hc,he⟩ := mem_image.mp hi
  have h := hv _ hc
  have e : strip c (c+L) ⊆ strip c (c+L+1) := by
    intro x hx
    rw [mem_strip] at hx ⊢
    omega
  have b := le_trans h (le_trans (card_le_card (image_mono f e))
    (path_card f (Nat.le_add_right c L)))
  have eq : (∑ z ∈ strip c (c+L), cost f 1 z) =
      ∑ z ∈ strip c (c+L), limited (2*D) (cost f 1) z := by
    apply sum_congr rfl
    intro z hz
    exact (ite_eq_left (lt_of_lt_of_le (mem_strip.mp hz).2 (hd _ hc))).symm
  rw [eq] at b
  have ds : Disjoint (cellStrip 0 L i) (cellStrip 0 L (i+1)) := by
    refine disjoint_left.mpr fun z hu hw => ?_
    have := (mem_strip.mp hu).2
    have := (mem_strip.mp hw).1
    omega
  rw [← sum_union ds]
  have sub := interval_in_cells (x:=0) (y:=L) he hl (by omega)
  rw [Nat.zero_add, Nat.add_comm L c] at sub
  exact le_trans (show k-1 ≤ ∑ z ∈ strip c (c+L), limited (2*D) (cost f 1) z by omega)
    (sum_le_sum_of_subset sub)

theorem visible_bound {C : Finset ℕ} {L k D : ℕ} {f : ℕ → ℕ}
    (ha : NatSidon C) (hl : 0 < L)
    (hv : Visible C f L k) (hd : ∀ c ∈ C, c+L ≤ 2*D) :
    C.card^2 * (k-1) ≤ 2 * (C.card + 2*L) * travel f 1 (2*D) := by
  let w := limited (2*D) (cost f 1)
  have hw : ∀ i, 2*D ≤ i → w i = 0 := by
    intro i hi
    exact ite_eq_right (by omega)
  have h := sum_le_sum (s:=cells C L) (cell_changes hl hv hd)
  rw [sum_const,nsmul_eq_mul,Nat.cast_id,sum_add_distrib] at h
  have h₁ := sum_strips_le (base:=0) (L:=L) (offset:=0) (cells C L) w hw
  have h₂ := sum_strips_le (base:=0) (L:=L) (offset:=1) (cells C L) w hw
  have h₃ := le_trans h (Nat.add_le_add h₁ h₂)
  rw [← two_mul,limited_sum] at h₃
  apply le_trans (Nat.mul_le_mul_right _ (cells_lower ha hl))
  rw [mul_comm (cells C L).card,mul_assoc]
  apply le_trans (Nat.mul_le_mul_left _ h₃)
  unfold travel
  exact le_of_eq (by ring)

def GoodRows (A C : Finset ℕ) (f : ℕ → ℕ) (m : ℕ) :=
  ∀ c ∈ C, ∃ R ⊆ A, A.card ≤ R.card+m ∧ Set.InjOn (fun x => f (c+x)) ↑R

theorem rows_visible {A C : Finset ℕ} {m : ℕ} {f : ℕ → ℕ}
    (h : GoodRows A C f m) (L : ℕ) :
    Visible C f L ((low A L).card-m) := by
  intro c hc
  obtain ⟨R,sub,sz,inj⟩ := h _ hc
  have e : low A L ⊆ (low R L) ∪ (A \ R) := by
    intro z hz
    obtain ⟨ha,hl⟩ := mem_filter.mp hz
    by_cases hr : z ∈ R
    · exact mem_union.mpr (Or.inl (mem_filter.mpr ⟨hr,hl⟩))
    · exact mem_union.mpr (Or.inr (mem_sdiff.mpr ⟨ha,hr⟩))
  have b := le_trans (card_le_card e) (card_union_le _ _)
  rw [card_sdiff_of_subset sub] at b
  have h' : Set.InjOn (fun x => f (c+x)) ↑(low R L) :=
    fun _ h _ k => inj (mem_filter.mp h).1 (mem_filter.mp k).1
  have idx : (low R L).image (fun x => f (c+x)) ⊆ (strip c (c+L)).image f := by
    intro z hz
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hz
    have := (mem_filter.mp hx).2
    exact mem_image.mpr ⟨c+x,mem_strip.mpr (by omega),rfl⟩
  have cnt := card_le_card idx
  rw [card_image_of_injOn h'] at cnt
  omega

theorem low_changes {A C : Finset ℕ} {L m D B R : ℕ} {f : ℕ → ℕ}
    (ha : NatSidon A) (hb : Based A D) (hc : C ⊆ A)
    (hr : A.card ≤ R*C.card) (hg : GoodRows A C f m)
    (hv : travel f 1 (2*D) ≤ B*A.card)
    (hl : A.card*(m+1) ≤ L) (hd : 2*L ≤ D) :
    A.card*(low A (2*L)).card ≤ (10*R^2*B+1)*L := by
  have hn : 0 < A.card := card_pos.mpr ⟨0,hb.1⟩
  have hn' : A.card ≤ L := le_trans (Nat.le_mul_of_pos_right _ (by omega)) hl
  have hs : NatSidon C :=
    fun x hx y hy u hu v hv' => ha x (hc hx) y (hc hy) u (hc hu) v (hc hv')
  have sub : C.card ≤ A.card := card_le_card hc
  have ball : ∀ c ∈ C, c+2*L ≤ 2*D := by
    intro c h
    have := hb.2.2 _ (hc h)
    omega
  have e := visible_bound hs (by omega) (rows_visible hg (2*L)) ball
  let r := (low A (2*L)).card
  have he : A.card * (r-m-1) ≤ 10*R^2*B*L := by
    apply Nat.le_of_mul_le_mul_right _ hn
    calc
      _ = A.card^2*(r-m-1) := by ring
      _ ≤ (R*C.card)^2*(r-m-1) := Nat.mul_le_mul_right _ (Nat.pow_le_pow_left hr _)
      _ = R^2*(C.card^2*(r-m-1)) := by ring
      _ ≤ R^2*(2*(C.card + 2*(2*L))*travel f 1 (2*D)) := Nat.mul_le_mul_left _ e
      _ ≤ R^2*(10*L*(B*A.card)) := Nat.mul_le_mul_left _ (Nat.mul_le_mul (by omega) hv)
      _ = _ := by ring
  have h₁ := Nat.mul_le_mul_left A.card (show r ≤ (r-m-1)+(m+1) by omega)
  rw [mul_add] at h₁
  rw [add_mul, one_mul]
  exact le_trans h₁ (Nat.add_le_add he hl)

theorem run_cost {A C : Finset ℕ} {L m D B R K t : ℕ} {f : ℕ → ℕ}
    (ha : NatSidon A) (hb : Based A D) (hc : C ⊆ A)
    (hr : A.card ≤ R*C.card) (hg : GoodRows A C f m)
    (hv : travel f 1 (2*D) ≤ B*A.card)
    (hl : A.card*(m+1) ≤ L) (hd : 2^t*L ≤ D) (hk : (10*R^2*B+1)^2*K ≤ t) :
    Paid A D K := by
  have hn : 0 < A.card := card_pos.mpr ⟨0,hb.1⟩
  have hp : 0 < L := lt_of_lt_of_le (Nat.mul_pos hn (Nat.succ_pos m)) hl
  apply paid_of_bands hb hp (Nat.succ_pos _) hk (by omega : 2^t*L ≤ 2*D)
  intro i hi
  have lo : L ≤ 2^i*L := Nat.le_mul_of_pos_left _ (Nat.pow_pos (by decide))
  have up : 2*(2^i*L) ≤ D := by
    rw [← mul_assoc,← pow_succ']
    exact le_trans (Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) hi)) hd
  exact low_changes ha hb hc hr hg hv (le_trans hl lo) up

theorem tracked_rows {A : Finset ℕ} {φ f : ℕ → ℕ} (hi : Set.InjOn φ ↑A)
    (h : Tracks A φ f 0) : GoodRows A A f 0 := by
  intro c hc
  refine ⟨A, Subset.refl _, Nat.le_refl _, ?_⟩
  intro x hx y hy he
  have h₁ := h c hc x hx
  have h₂ := h c hc y hy
  change f (c+x) = f (c+y) at he
  apply hi hx hy
  unfold sep at h₁ h₂
  omega

theorem rank_cost {A : Finset ℕ} {D B K t : ℕ} {φ f : ℕ → ℕ}
    (ha : NatSidon A) (hb : Based A D)
    (hi : Set.InjOn φ ↑A) (h : Tracks A φ f 0)
    (hv : travel f 1 (2*D) ≤ B*A.card) (hd : 2^t*A.card ≤ D)
    (hk : (10*B+1)^2*K ≤ t) :
    Paid A D K := by
  exact run_cost ha hb (Subset.refl _) (R:=1) (by simp) (tracked_rows hi h)
    hv (by simp : A.card*(0+1) ≤ A.card) hd (by simpa using hk)

end Erdos.P153
