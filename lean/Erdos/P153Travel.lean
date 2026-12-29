module
public import Erdos.P153Cells

@[expose] public section
/-! Variation of an additive signal along the sums in spatial order.
The path may approximate the signal, and each step may be truncated. -/
namespace Erdos.P153
open Finset

def sep (x y : ℕ) := max (x-y) (y-x)
def jump (P x y : ℕ) := min P (sep x y)
def cost (f : ℕ → ℕ) (P x : ℕ) := jump P (f x) (f (x+1))
def travel (f : ℕ → ℕ) (P M : ℕ) := ∑ x ∈ range M, cost f P x

/-- No monotonicity, no integrality assumptions on a slope and no
restriction on the order of labels along the marks. -/
def Tracks (A : Finset ℕ) (φ f : ℕ → ℕ) (e : ℕ) :=
  ∀ a ∈ A, ∀ b ∈ A, sep (φ a + φ b) (f (a+b)) ≤ e

theorem jump_triangle (P x y z : ℕ) :
    jump P x z ≤ jump P x y + jump P y z := by
  unfold jump sep
  omega

theorem jump_along {x y : ℕ} (le : x ≤ y) (P : ℕ) (f : ℕ → ℕ) :
    jump P (f x) (f y) ≤ ∑ z ∈ strip x y, cost f P z := by
  induction y,le using Nat.le_induction with
  | base =>
    unfold jump sep
    simp
  | succ y h ih =>
    have eq : strip x (y+1) = insert y (strip x y) := by
      ext z
      simp only [mem_strip,mem_insert]
      omega
    rw [eq,sum_insert (by rw [mem_strip]; omega),Nat.add_comm (cost f P y)]
    exact le_trans (jump_triangle _ _ (f y) _) (Nat.add_le_add_right ih _)

def limited (D : ℕ) (w : ℕ → ℕ) (x : ℕ) := if x < D then w x else 0

theorem limited_sum {D : ℕ} (w : ℕ → ℕ) :
    (∑ x ∈ range D, limited D w x) = ∑ x ∈ range D, w x := by
  apply sum_congr rfl
  exact fun _ hx => ite_eq_left (mem_range.mp hx)

theorem interval_in_cells {x y a L i : ℕ} (hi : a/L=i) (hl : 0 < L)
    (xy : y ≤ x+L) :
    strip (x+a) (y+a) ⊆ cellStrip x L i ∪ cellStrip x L (i+1) := by
  intro z hz
  have bounds := cell_bounds hl a
  rw [hi,Nat.mul_succ] at bounds
  rw [mem_strip] at hz
  simp only [mem_union,cellStrip,mem_strip,Nat.mul_succ]
  omega

theorem translated_jump {A : Finset ℕ} {φ f : ℕ → ℕ} {e D L x y : ℕ}
    (hb : Based A D) (hf : Tracks A φ f e)
    (hx : x ∈ A) (hy : y ∈ A)
    (ord : x ≤ y) (xy : y ≤ x+L) (hl : 0 < L)
    (P : ℕ) (i : ℕ) (hi : i ∈ cells A L) :
    jump P (φ x) (φ y) - 2*e ≤
      (∑ z ∈ cellStrip x L i, limited (2*D) (cost f P) z) +
      (∑ z ∈ cellStrip x L (i+1), limited (2*D) (cost f P) z) := by
  obtain ⟨a,ha,he⟩ := mem_image.mp hi
  have h₁ := hf x hx a ha
  have h₂ := hf y hy a ha
  have h₃ : jump P (φ x) (φ y) - 2*e ≤ jump P (f (x+a)) (f (y+a)) := by
    unfold jump sep at *
    omega
  have h₄ := jump_along (show x+a ≤ y+a by omega) P f
  have eq : (∑ z ∈ strip (x+a) (y+a), cost f P z) =
      ∑ z ∈ strip (x+a) (y+a), limited (2*D) (cost f P) z := by
    apply sum_congr rfl
    intro z hz
    have := (mem_strip.mp hz).2
    have hy' := hb.2.2 y hy
    have ha' := hb.2.2 a ha
    exact (ite_eq_left (by omega : z < 2*D)).symm
  rw [eq] at h₄
  have hd : Disjoint (cellStrip x L i) (cellStrip x L (i+1)) := by
    refine disjoint_left.mpr fun z hu hv => ?_
    have := (mem_strip.mp hu).2
    have := (mem_strip.mp hv).1
    omega
  rw [← sum_union hd]
  exact le_trans h₃ (le_trans h₄
    (sum_le_sum_of_subset (interval_in_cells he hl xy)))

theorem signal_modulus {A : Finset ℕ} {φ f : ℕ → ℕ} {e D L x y : ℕ}
    (ha : NatSidon A) (hb : Based A D) (hf : Tracks A φ f e)
    (hx : x ∈ A) (hy : y ∈ A)
    (ord : x ≤ y) (xy : y ≤ x+L) (hl : 0 < L) (P : ℕ) :
    A.card^2 * (jump P (φ x) (φ y) - 2*e) ≤
      2 * (A.card + 2*L) * travel f P (2*D) := by
  let w := limited (2*D) (cost f P)
  have hw : ∀ i, 2*D ≤ i → w i = 0 := by
    intro i hi
    exact ite_eq_right (by omega)
  have h := sum_le_sum (s := cells A L) (translated_jump hb hf hx hy ord xy hl P)
  rw [sum_const,nsmul_eq_mul,Nat.cast_id,sum_add_distrib] at h
  have h₁ := sum_strips_le (base:=x) (L:=L) (offset:=0) (cells A L) w hw
  have h₂ := sum_strips_le (base:=x) (L:=L) (offset:=1) (cells A L) w hw
  have h₃ := le_trans h (Nat.add_le_add h₁ h₂)
  rw [← two_mul,limited_sum] at h₃
  apply le_trans (Nat.mul_le_mul_right _ (cells_lower ha hl))
  rw [mul_comm (cells A L).card, mul_assoc]
  apply le_trans (Nat.mul_le_mul_left _ h₃)
  unfold travel
  exact le_of_eq (by ring)

end Erdos.P153
