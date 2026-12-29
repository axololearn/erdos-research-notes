module
public import Erdos.P153Travel

@[expose] public section
/-! A lower bound for gap cost through a possibly approximate, truncated
sum of distinct integer labels. -/
namespace Erdos.P153
open Finset

theorem pair_scale {A : Finset ℕ} {φ f : ℕ → ℕ} {e D L x y B P : ℕ}
    (ha : NatSidon A) (hb : Based A D) (hf : Tracks A φ f e)
    (hx : x ∈ A) (hy : y ∈ A)
    (ord : x ≤ y) (xy : y ≤ x+2*L)
    (hl : A.card ≤ L) (he : A.card*e ≤ B*L)
    (hp : 12*B*L < A.card*P) (hv : travel f P (2*D) ≤ B*A.card) :
    A.card*sep (φ x) (φ y) ≤ 12*B*L := by
  have hn : 0 < A.card := card_pos.mpr ⟨0,hb.1⟩
  have h₁ := signal_modulus ha hb hf hx hy ord xy (by omega) P
  have h₂ : A.card * (jump P (φ x) (φ y) - 2*e) ≤ 10*B*L := by
    apply Nat.le_of_mul_le_mul_right _ hn
    rw [show A.card*(jump P (φ x) (φ y) - 2*e)*A.card =
        A.card^2*(jump P (φ x) (φ y) - 2*e) by ring]
    apply le_trans h₁
    have h' : 2*(A.card + 2*(2*L)) ≤ 10*L := by omega
    exact le_trans (Nat.mul_le_mul h' hv) (le_of_eq (by ring))
  rw [Nat.mul_sub_left_distrib, Nat.mul_left_comm A.card 2,
      mul_assoc 10] at h₂
  rw [mul_assoc 12] at hp ⊢
  have h₃ : A.card*jump P (φ x) (φ y) ≤ 12*(B*L) := by omega
  have h₄ : sep (φ x) (φ y) ≤ P := by
    by_contra bad
    rw [jump,min_eq_left (by omega : P ≤ sep (φ x) (φ y))] at h₃
    omega
  rw [jump,min_eq_right h₄] at h₃
  exact h₃

theorem label_interval {A : Finset ℕ} {φ : ℕ → ℕ} {n T : ℕ}
    (ho : A.Nonempty) (hi : Set.InjOn φ ↑A)
    (bound : ∀ x ∈ A, ∀ y ∈ A, x ≤ y → n*sep (φ x) (φ y) ≤ T) :
    n * A.card ≤ T+n := by
  obtain ⟨x,hx,hlo⟩ := exists_min_image A φ ho
  obtain ⟨y,hy,hhi⟩ := exists_max_image A φ ho
  have sub : A.image φ ⊆ strip (φ x) (φ y+1) := by
    intro z hz
    obtain ⟨a,h,rfl⟩ := mem_image.mp hz
    exact mem_strip.mpr ⟨hlo a h,Nat.lt_succ_of_le (hhi a h)⟩
  have cnt := card_le_card sub
  rw [card_image_of_injOn hi,card_strip] at cnt
  have h : n*sep (φ x) (φ y) ≤ T := by
    rcases Nat.le_total x y with h | h
    · exact bound _ hx _ hy h
    rw [show sep (φ x) (φ y) = sep (φ y) (φ x) by unfold sep; omega]
    exact bound _ hy _ hx h
  have he : A.card ≤ sep (φ x) (φ y)+1 := by
    unfold sep
    omega
  apply le_trans (Nat.mul_le_mul_left _ he)
  rw [Nat.mul_add,Nat.mul_one]
  omega

theorem low_travel {A : Finset ℕ} {φ f : ℕ → ℕ} {e D L B P : ℕ}
    (ha : NatSidon A) (hb : Based A D) (hf : Tracks A φ f e)
    (hi : Set.InjOn φ ↑A) (hB : 0 < B)
    (hl : A.card ≤ L) (he : A.card*e ≤ B*L)
    (hp : 12*B*L < A.card*P) (hv : travel f P (2*D) ≤ B*A.card) :
    A.card * (low A (2*L)).card ≤ 13*B*L := by
  have hn : 0 < A.card := card_pos.mpr ⟨0,hb.1⟩
  have hz : (low A (2*L)).Nonempty := ⟨0, mem_filter.mpr ⟨hb.1, by omega⟩⟩
  have hinj : Set.InjOn φ ↑(low A (2*L)) := fun _ h _ k =>
    hi (mem_filter.mp h).1 (mem_filter.mp k).1
  have bound : ∀ x ∈ low A (2*L), ∀ y ∈ low A (2*L), x ≤ y →
      A.card*sep (φ x) (φ y) ≤ 12*B*L := by
    intro x hx y hy h
    have := (mem_filter.mp hy).2
    exact pair_scale ha hb hf (mem_filter.mp hx).1 (mem_filter.mp hy).1 h
      (by omega) hl he hp hv
  have h := label_interval hz hinj bound
  rw [mul_assoc 12] at h
  rw [mul_assoc 13]
  have := Nat.le_mul_of_pos_left L hB
  omega

theorem travel_cost {A : Finset ℕ} {φ f : ℕ → ℕ} {e D L B P K t : ℕ}
    (ha : NatSidon A) (hb : Based A D) (hf : Tracks A φ f e)
    (hi : Set.InjOn φ ↑A) (hB : 0 < B)
    (hl : A.card ≤ L) (he : A.card*e ≤ B*L)
    (hp : 12*B*(2^t*L) < A.card*P) (hv : travel f P (2*D) ≤ B*A.card)
    (hd : 2^t * L ≤ 2*D) (hk : (13*B)^2*K ≤ t) :
    Paid A D K := by
  have hn : 0 < A.card := card_pos.mpr ⟨0,hb.1⟩
  apply paid_of_bands hb (by omega) (Nat.mul_pos (by decide) hB) hk hd
  intro i hi'
  have lo : L ≤ 2^i*L := Nat.le_mul_of_pos_left _ (Nat.pow_pos (by decide))
  have up : 2^i*L ≤ 2^t*L := Nat.mul_le_mul_right _
    (Nat.pow_le_pow_right (by decide) hi'.le)
  exact low_travel ha hb hf hi hB (le_trans hl lo)
    (le_trans he (Nat.mul_le_mul_left _ lo)) (lt_of_le_of_lt (Nat.mul_le_mul_left _ up) hp) hv

end Erdos.P153
