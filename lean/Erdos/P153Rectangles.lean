module
public import Erdos.P153Slopes

@[expose] public section
/-! Count a product of two index sets by the variation of ordered rank sums. -/
namespace Erdos.P153
open Finset

variable {n x y : ℕ} {f a : ℕ → ℕ} {A X Y : Finset ℕ}

def tally (f : ℕ → ℕ) (n x : ℕ) := travel f 1 x + 8*x/n

theorem travel_strip (f : ℕ → ℕ) (xy : x ≤ y) :
    travel f 1 x + jump 1 (f x) (f y) ≤ travel f 1 y := by
  have h := sum_sdiff (f:=cost f 1) (show range x ⊆ range y from range_mono xy)
  have j := jump_along xy 1 f
  unfold strip at j
  unfold travel
  omega

theorem tally_mono (f : ℕ → ℕ) (n : ℕ) (xy : x ≤ y) :
    tally f n x ≤ tally f n y := by
  have h := travel_strip f xy
  have d : 8*x/n ≤ 8*y/n := Nat.div_le_div_right (Nat.mul_le_mul_left 8 xy)
  unfold tally
  omega

theorem tally_tie (hn : 0 < n) (h : tally f n x = tally f n y) :
    f x = f y ∧ 8*x < 8*y+n := by
  have a := Nat.mul_div_le (8*y) n
  have b := Nat.lt_mul_div_succ (8*x) hn
  rw [Nat.mul_succ] at b
  unfold tally at h
  have e : travel f 1 x = travel f 1 y ∧ 8*x/n = 8*y/n ∧ f x = f y := by
    rcases Nat.le_total x y with xy|xy
    · have p := travel_strip f xy
      have d : 8*x/n ≤ 8*y/n := Nat.div_le_div_right (Nat.mul_le_mul_left 8 xy)
      unfold jump sep at p
      omega
    · have p := travel_strip f xy
      have d : 8*y/n ≤ 8*x/n := Nat.div_le_div_right (Nat.mul_le_mul_left 8 xy)
      unfold jump sep at p
      omega
  rw [e.2.1] at b
  exact ⟨e.2.2,by omega⟩

theorem rectangle_injective (hn : 0 < n)
    (hx : ∀ i ∈ X, ∀ j ∈ X, i < j → 8*(a j-a i) ≤ n*(j-i))
    (hy : ∀ i ∈ Y, ∀ j ∈ Y, i < j → n*(j-i) ≤ 4*(a j-a i))
    (hf : ∀ i ∈ X, ∀ j ∈ Y, f (a i+a j)=i+j) :
    Set.InjOn (fun p : ℕ × ℕ => tally f n (a p.1+a p.2)) ↑(X ×ˢ Y) := by
  have force (i : ℕ) (hi : i ∈ X) (j : ℕ) (hj : j ∈ Y)
      (k : ℕ) (hk : k ∈ X) (l : ℕ) (hl : l ∈ Y)
      (eq : tally f n (a i+a j) = tally f n (a k+a l)) : k ≤ i := by
    obtain ⟨e,close⟩ := tally_tie hn eq
    rw [hf i hi j hj,hf k hk l hl] at e
    by_contra bad
    have v := hx i hi k hk (by omega)
    have u := hy l hl j hj (by omega)
    rw [show j-l=k-i by omega] at u
    have p := Nat.mul_le_mul_left n (show 1 ≤ k-i by omega)
    rw [Nat.mul_one] at p
    omega
  rintro ⟨i,j⟩ m ⟨k,l⟩ m' eq
  obtain ⟨hi,hj⟩ := mem_product.mp m
  obtain ⟨hk,hl⟩ := mem_product.mp m'
  change tally f n (a i+a j) = tally f n (a k+a l) at eq
  have a₁ := force i hi j hj k hk l hl eq
  have a₂ := force k hk l hl i hi j hj eq.symm
  have e := (tally_tie hn eq).1
  rw [hf i hi j hj,hf k hk l hl] at e
  congr <;> omega


noncomputable def rankChanges (A : Finset ℕ) :=
  (changes (sums A) (readSum A (indexOf A))).card

theorem rank_window {D : ℕ} (ha : NatSidon A) (hb : Based A D) (L : ℕ) :
    A.card * (low A L).card ≤ 8*L + 2*(rankChanges A + 1) + 32*D/A.card := by
  obtain ⟨a,h⟩ := ordered_marks A
  obtain ⟨X,mx,cx,hx⟩ := small_slopes h L
  obtain ⟨Y,my,cy,hy⟩ := large_slopes h ha
  have hn : 0 < A.card := card_pos.mpr ⟨0,hb.1⟩
  let f := along (sums A) (readSum A (indexOf A))
  have witness (i : ℕ) (hi : i ∈ X) (j : ℕ) (hj : j ∈ Y) :
      a i ∈ A ∧ a j ∈ A ∧ f (a i + a j)=i+j := by
    obtain ⟨u,v⟩ := h i (mem_range.mp (mx hi))
    obtain ⟨s,t⟩ := h j (mem_range.mp (my hj))
    have m : a i + a j ∈ sums A := mem_image.mpr
      ⟨(a i,a j),mem_product.mpr ⟨u,s⟩,rfl⟩
    refine ⟨u,s,?_⟩
    unfold f along
    rw [leftEnd_self (sums_zero hb.1) m,read_correct ha _ u s,v,t]
  have count : (X ×ˢ Y).card ≤ (range (tally f A.card (2*D)+1)).card := by
    refine card_le_card_of_injOn _ ?_ (rectangle_injective hn hx hy
      (fun i hi j hj => (witness i hi j hj).2.2))
    rintro ⟨i,j⟩ m
    obtain ⟨hi,hj⟩ := mem_product.mp m
    obtain ⟨u,v,_⟩ := witness i hi j hj
    have a₁ := hb.2.2 _ u
    have a₂ := hb.2.2 _ v
    exact mem_range.mpr (Nat.lt_succ_of_le (tally_mono f A.card
      (show a i+a j ≤ 2*D by omega)))
  have eq : travel f 1 (2*D) = rankChanges A :=
    travel_changes (sums_based hb) _
  rw [card_product,card_range,tally,eq] at count
  have many := Nat.mul_le_mul_left X.card cy
  rw [Nat.mul_comm X.card A.card,Nat.mul_left_comm X.card 2] at many
  have small : 2*(8*(2*D)/A.card) ≤ 32*D/A.card := by
    apply (Nat.le_div_iff_mul_le hn).mpr
    rw [Nat.mul_assoc,Nat.mul_comm _ A.card]
    have := Nat.mul_div_le (8*(2*D)) A.card
    omega
  omega


theorem rank_bands {D K t : ℕ} (ha : NatSidon A) (hb : Based A D)
    (hk : 289*K ≤ t)
    (hd : 2^t * (2*(rankChanges A+1)+32*D/A.card) ≤ 2*D) :
    Paid A D K := by
  refine paid_of_bands (C:=17) hb (Nat.add_pos_left (by omega) _) (by decide) hk hd ?_
  intro i _
  let L := 2*(rankChanges A+1)+32*D/A.card
  have le : L ≤ 2^i*L := Nat.le_mul_of_pos_left _ (Nat.pow_pos (by decide))
  have hw := rank_window ha hb (2*(2^i*L))
  unfold L at *
  omega

/-- Below the given fraction of rank changes, the mean cost is at least K. -/
theorem sparse_rank_cost {D K : ℕ} (ha : NatSidon A) (hb : Based A D)
    (hn : 32*2^(289*K) ≤ A.card)
    (ht : 8*2^(289*K)*(rankChanges A+1) ≤ A.card^2) :
    Paid A D K := by
  apply rank_bands ha hb (Nat.le_refl _)
  let p := 2^(289*K)
  have hp : 0 < p := Nat.pow_pos (by decide)
  change 32*p ≤ A.card at hn
  change 8*p*(rankChanges A+1) ≤ A.card^2 at ht
  have cap : (sums A).card ≤ (range (2*D+1)).card := by
    apply card_le_card
    intro s hs
    exact mem_range.mpr (Nat.lt_succ_of_le ((sums_based hb).2.2 s hs))
  rw [card_range] at cap
  have sc := sums_card ha
  rw [Nat.mul_add,Nat.mul_one] at sc
  rw [sq,Nat.mul_assoc 8] at ht
  have cost : p*(32*D/A.card) ≤ D := by
    apply Nat.le_of_mul_le_mul_left _ (show 0 < A.card by omega)
    rw [Nat.mul_left_comm A.card p]
    calc
      _ ≤ p*(32*D) := Nat.mul_le_mul_left _ (Nat.mul_div_le _ _)
      _ = 32*p*D := by rw [Nat.mul_left_comm,Nat.mul_assoc]
      _ ≤ _ := Nat.mul_le_mul_right _ hn
  change p*(2*(rankChanges A+1)+32*D/A.card) ≤ 2*D
  rw [Nat.mul_add,Nat.mul_left_comm p 2]
  omega

end Erdos.P153
