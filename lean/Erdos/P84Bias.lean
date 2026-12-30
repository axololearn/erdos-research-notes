module
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Tactic.Ring

@[expose] public section
namespace Erdos.P84.Bias
open Finset


def moment {α : Type} {n : ℕ} (w : α → ℕ) (l : Fin n → α) : ℕ := ∏ i, w (l i)
def successes {n : ℕ} (x : Fin n → Bool) := (univ.filter fun i => x i).card

theorem total {α : Type} [Fintype α] (n : ℕ) (w : α → ℕ) :
    (∑ x : Fin n → α, moment w x) = (∑ a, w a)^n := by
  have h := Fintype.prod_sum (κ := fun _ : Fin n => α) (fun (_ : Fin n) (a : α) => w a)
  simpa only [moment,prod_const,card_univ,Fintype.card_fin] using h.symm

theorem weighted {α : Type} [Fintype α] {ι : Type*}
    {n : ℕ} (w : α → ℕ) (I : Finset ι) (f : ι → Fin n → α)
    {β : Type*} (B : Finset β) (g : ι → β)
    (hi : Set.InjOn (fun i => (g i,f i)) ↑I)
    (hg : ∀ i ∈ I, g i ∈ B) :
    (∑ i ∈ I, moment w (f i)) ≤ B.card * (∑ a, w a)^n := by
  classical
  let h (b : β × (Fin n → α)) := moment w b.2
  calc
    _ = ∑ b ∈ I.image (fun i => (g i,f i)), h b := (sum_image hi).symm
    _ ≤ ∑ b ∈ B ×ˢ (univ : Finset (Fin n → α)), h b := by
      apply sum_le_sum_of_subset
      intro b hb
      obtain ⟨i,hi',rfl⟩ := mem_image.mp hb
      exact mem_product.mpr ⟨hg i hi',mem_univ _⟩
    _ = _ := by simp only [sum_product,h,total,sum_const,nsmul_eq_mul,Nat.cast_id]

def win (t : Bool × Bool) : Bool := t.1 || t.2
def pairW (t : Bool × Bool) : ℕ := if win t then 5 else 9
def bitW (t : Bool) : ℕ := if t then 5 else 3

theorem masses : (∑ t, pairW t) = 24 ∧ (∑ t, bitW t) = 8 := by decide +kernel


theorem moment_formula {n : ℕ} (x : Fin n → Bool) (a b : ℕ) :
    (∏ i, if x i then a else b) = a^(successes x) * b^(n-successes x) := by
  have h := card_filter_add_card_filter_not (s := (univ : Finset (Fin n))) (fun i => x i)
  rw [card_univ,Fintype.card_fin] at h
  rw [prod_ite,prod_const,prod_const]
  unfold successes
  congr 2
  omega

def inScale (r : ℕ) := (5^5 * 9^3 : ℕ)^r
def outScale (r : ℕ) := (5^5 * 3^3 : ℕ)^r

theorem low {r : ℕ} (x : Fin (8*r) → Bool × Bool)
    (h : successes (win ∘ x) ≤ 5*r) : inScale r ≤ moment pairW x := by
  rw [show moment pairW x = ∏ i, if (win ∘ x) i then 5 else 9 by rfl,moment_formula]
  let s := successes (win ∘ x)
  let d := 5*r-s
  have h1 : 5*r=s+d := by unfold d s; omega
  have h2 : 8*r-s=d+3*r := by unfold d s; omega
  change inScale r ≤ 5^s * 9^(8*r-s)
  rw [inScale,Nat.mul_pow,← Nat.pow_mul,← Nat.pow_mul,h1,h2,Nat.pow_add,Nat.pow_add,
    Nat.mul_assoc]
  exact Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (by decide) _))

theorem high {r : ℕ} (x : Fin (8*r) → Bool)
    (h : 5*r ≤ successes x) : outScale r ≤ moment bitW x := by
  rw [show moment bitW x = ∏ i, if x i then 5 else 3 by rfl,moment_formula]
  let s := successes x
  let d := s-5*r
  have hs : s ≤ 8*r := by
    have := card_filter_le univ (fun i => x i)
    simpa only [s,successes,card_univ,Fintype.card_fin] using this
  have h1 : s=5*r+d := by unfold d s; omega
  have h2 : 3*r=d+(8*r-s) := by unfold d s at *; omega
  change outScale r ≤ 5^s * 3^(8*r-s)
  rw [outScale,Nat.mul_pow,← Nat.pow_mul,← Nat.pow_mul,h2,Nat.pow_add]
  conv_rhs => lhs; rw [h1,Nat.pow_add]
  rw [Nat.mul_assoc]
  exact Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (by decide) _))

theorem charge {r : ℕ} (x : Fin (8*r) → Bool × Bool) (y : Fin (8*r) → Bool)
    (h : ∀ i, win (x i) → y i) :
    inScale r * outScale r ≤ moment pairW x * outScale r + moment bitW y * inScale r := by
  by_cases hx : successes (win ∘ x) ≤ 5*r
  · exact (Nat.mul_le_mul_right _ (low x hx)).trans (Nat.le_add_right _ _)
  have hxy : successes (win ∘ x) ≤ successes y := by
    apply card_le_card
    intro i hi
    exact mem_filter.mpr ⟨mem_univ _,h i (mem_filter.mp hi).2⟩
  rw [Nat.mul_comm (inScale r)]
  exact (Nat.mul_le_mul_right _ (high y (by omega))).trans (Nat.le_add_left _ _)


theorem margins (r : ℕ) :
    5^r * 24^(8*r) ≤ 4^r * 4^(8*r) * inScale r ∧
    5^r * 8^(8*r) ≤ 4^r * 2^(8*r) * outScale r := by
  unfold inScale outScale
  rw [Nat.pow_mul,Nat.pow_mul,Nat.pow_mul,Nat.pow_mul]
  simp only [← Nat.mul_pow]
  exact ⟨Nat.pow_le_pow_left (by decide) _,Nat.pow_le_pow_left (by decide) _⟩

/-- A common set I can be encoded using either r blocks of eight input pairs or
    the corresponding bits in the output, with extra data in B and C respectively. -/
theorem loss {ι β γ : Type*} (r : ℕ) (I : Finset ι)
    (f : ι → Fin (8*r) → Bool × Bool) (g : ι → Fin (8*r) → Bool)
    (B : Finset β) (b : ι → β) (C : Finset γ) (c : ι → γ)
    (hb : ∀ i ∈ I, b i ∈ B) (hc : ∀ i ∈ I, c i ∈ C)
    (hf : Set.InjOn (fun i => (b i,f i)) ↑I)
    (hg : Set.InjOn (fun i => (c i,g i)) ↑I)
    (h : ∀ i ∈ I, ∀ j, win (f i j) → g i j) :
    5^r * I.card ≤ 4^r * (B.card * 4^(8*r) + C.card * 2^(8*r)) := by
  have h1 := weighted pairW I f B b hf hb
  have h2 := weighted bitW I g C c hg hc
  rw [masses.1] at h1
  rw [masses.2] at h2
  have h3 : I.card * (inScale r * outScale r) ≤
      B.card * 24^(8*r) * outScale r + C.card * 8^(8*r) * inScale r := calc
    _ = ∑ _i ∈ I, inScale r * outScale r := by simp
    _ ≤ ∑ i ∈ I, (moment pairW (f i)*outScale r + moment bitW (g i)*inScale r) :=
      sum_le_sum (fun i hi => charge _ _ (h i hi))
    _ ≤ _ := by
      rw [sum_add_distrib,← sum_mul,← sum_mul]
      exact Nat.add_le_add (Nat.mul_le_mul_right _ h1) (Nat.mul_le_mul_right _ h2)
  have hp : 0 < inScale r * outScale r :=
    Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide))
  apply Nat.le_of_mul_le_mul_left _ hp
  calc
    _ = 5^r * (I.card * (inScale r * outScale r)) := by ring
    _ ≤ 5^r * (B.card * 24^(8*r) * outScale r + C.card * 8^(8*r) * inScale r) :=
      Nat.mul_le_mul_left _ h3
    _ = B.card * (5^r * 24^(8*r)) * outScale r + C.card * (5^r * 8^(8*r)) * inScale r := by ring
    _ ≤ B.card * (4^r * 4^(8*r) * inScale r) * outScale r +
        C.card * (4^r * 2^(8*r) * outScale r) * inScale r :=
      Nat.add_le_add (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (margins r).1))
        (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (margins r).2))
    _ = _ := by ring

end Erdos.P84.Bias
