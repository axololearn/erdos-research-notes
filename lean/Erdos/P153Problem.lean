module
public import Erdos.P153Gaps
public import Erdos.P153

@[expose] public section
/-!
Normalized formulation of Erdős 153 in natural numbers. The minimum mark
is at zero and the last sum is at twice the maximum mark. Normalization
preserves every gap. The question itself is a definition, not a theorem.
-/
namespace Erdos.P153
open Finset

def NatSidon (A : Finset ℕ) : Prop :=
  ∀ x ∈ A, ∀ y ∈ A, ∀ u ∈ A, ∀ v ∈ A, x+y=u+v →
    (x=u ∧ y=v) ∨ (x=v ∧ y=u)

def Based (A : Finset ℕ) (D : ℕ) : Prop :=
  0 ∈ A ∧ D ∈ A ∧ ∀ x ∈ A, x ≤ D

theorem sidon_lift (A : Finset ℕ) :
    NatSidon A ↔ Sidon (fun x => ∃ a ∈ A, x = (a : ℤ)) := by
  constructor
  · rintro h _ _ _ _ ⟨x,hx,rfl⟩ ⟨y,hy,rfl⟩ ⟨u,hu,rfl⟩ ⟨v,hv,rfl⟩ eq
    have := h x hx y hy u hu v hv (by omega)
    omega
  · intro h x hx y hy u hu v hv eq
    have := h ⟨x,hx,rfl⟩ ⟨y,hy,rfl⟩ ⟨u,hu,rfl⟩ ⟨v,hv,rfl⟩ (by omega)
    omega

theorem sums_based {A : Finset ℕ} {D : ℕ} (h : Based A D) :
    Based (sums A) (2*D) := by
  refine ⟨sums_zero h.1, mem_image.mpr ⟨(D,D),mem_product.mpr ⟨h.2.1,h.2.1⟩,
    (two_mul D).symm⟩, ?_⟩
  intro s hs
  obtain ⟨⟨x,y⟩,hp,rfl⟩ := mem_image.mp hs
  have hx := h.2.2 x (mem_product.mp hp).1
  have hy := h.2.2 y (mem_product.mp hp).2
  change x + y ≤ 2*D
  omega

theorem sums_card {A : Finset ℕ} (ha : NatSidon A) :
    2*(sums A).card = A.card*(A.card+1) := by
  let X := (A ×ˢ A).filter fun z => z.1 ≤ z.2
  let Y := (A ×ˢ A).filter fun z => z.2 ≤ z.1
  have h₁ : X ∪ Y = A ×ˢ A := by
    ext z
    simp only [mem_union, X, Y, mem_filter]
    exact ⟨fun q => q.elim And.left And.left, fun h => (Nat.le_total z.1 z.2).imp (And.intro h) (And.intro h)⟩
  have h₂ : (X ∩ Y).card = A.card := by
    symm
    refine card_bij (fun a _ => (a,a)) ?_ ?_ ?_
    · intro a h
      simp [X,Y,h]
    · intro a _ b _ eq
      exact (Prod.mk.inj eq).1
    · rintro ⟨a,b⟩ h
      simp only [X,Y,mem_inter,mem_filter,mem_product] at h
      refine ⟨a,h.1.1.1,?_⟩
      congr
      omega
  have h₃ : Y.card = X.card := by
    refine card_bij' (fun z _ => z.swap) (fun z _ => z.swap) ?_ ?_ ?_ ?_
    · rintro ⟨a,b⟩ h
      simpa [X,Y,and_comm] using h
    · rintro ⟨a,b⟩ h
      simpa [X,Y,and_comm] using h
    · intros; rfl
    · intros; rfl
  have h₄ : X.card = (sums A).card := by
    refine card_bij (fun z _ => z.1 + z.2) ?_ ?_ ?_
    · intro z hz
      exact mem_image.mpr ⟨z, (mem_filter.mp hz).1, rfl⟩
    · rintro ⟨a,b⟩ h ⟨c,d⟩ k eq
      simp only [X, mem_filter,mem_product] at h k
      have := ha a h.1.1 b h.1.2 c k.1.1 d k.1.2 eq
      congr <;> omega
    · intro s hs
      obtain ⟨⟨a,b⟩,hp,rfl⟩ := mem_image.mp hs
      obtain ⟨hh,hk⟩ := mem_product.mp hp
      rcases Nat.le_total a b with h | h
      · exact ⟨(a,b),mem_filter.mpr ⟨hp,h⟩, rfl⟩
      · exact ⟨(b,a),mem_filter.mpr ⟨mem_product.mpr ⟨hk,hh⟩,h⟩, Nat.add_comm b a⟩
  have := card_union_add_card_inter X Y
  rw [h₁,h₂,h₃,h₄,card_product] at this
  rw [Nat.mul_add,Nat.mul_one]
  omega

def Paid (A : Finset ℕ) (D K : ℕ) : Prop :=
  K * (sums A).card ≤ energy (sums A) 0 (2*D)

def Problem153 : Prop :=
  ∀ K : ℕ, ∃ N : ℕ, ∀ (A : Finset ℕ) (D : ℕ), N ≤ A.card →
    NatSidon A → Based A D → Paid A D K

theorem sums_card_le_sq (A : Finset ℕ) : (sums A).card ≤ A.card^2 := by
  rw [sq, ← card_product]
  exact card_image_le

theorem paid_of_bands {A : Finset ℕ} {D C K L t : ℕ} (h : Based A D) (hl : 0 < L)
    (hc : 0 < C) (hk : C^2*K ≤ t) (hd : 2^t * L ≤ 2*D)
    (hw : ∀ i < t, A.card * (low A (2*(2^i*L))).card ≤ C*(2^i*L)) :
    Paid A D K := by
  apply Nat.le_of_mul_le_mul_left _ (show 0 < C^2 from Nat.pow_pos hc)
  rw [← mul_assoc]
  exact le_trans (Nat.mul_le_mul hk (sums_card_le_sq A)) (bands_full h.1 hl hd hw)

end Erdos.P153
