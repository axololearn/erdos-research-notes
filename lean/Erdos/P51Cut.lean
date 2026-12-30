module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Nat.Totient
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Finite exchange and weighted counting for the cutoff family in problem 51. -/
@[expose] public section
namespace Erdos.P51Cut
open Finset Nat

def rad (s : Finset ℕ) : ℕ := ∏ p ∈ s, p
def pre (s : Finset ℕ) : ℕ := ∏ p ∈ s, (p - 1)

theorem formula {n : ℕ} {U R : Finset ℕ}
    (hn : n.primeFactors = U ∪ R) (h : Disjoint U R) :
    n.totient * (rad U * rad R) = n * (pre U * pre R) := by
  have hh := Nat.totient_mul_prod_primeFactors n
  rw [hn, prod_union h, prod_union h] at hh
  exact hh

theorem exchange {n m C D : ℕ} {U R S : Finset ℕ}
    (hn : n.primeFactors = U ∪ R) (h : Disjoint U R)
    (hm : m.primeFactors = U ∪ S) (h' : Disjoint U S)
    (hc : 0 < C)
    (gain : n * rad S * C = m * rad R * D)
    (cost : D * pre R = C * pre S) :
    n.totient = m.totient := by
  have hnz : rad U * rad R ≠ 0 := by
    unfold rad
    rw [← prod_union h, ← hn]
    exact prod_ne_zero_iff.mpr fun _ hi => (Nat.mem_primeFactors.mp hi).1.ne_zero
  have hs : rad S ≠ 0 := by
    apply prod_ne_zero_iff.mpr
    intro p hp
    have hx : p ∈ m.primeFactors := by rw [hm]; exact mem_union_right _ hp
    exact (Nat.mem_primeFactors.mp hx).1.ne_zero
  apply mul_right_cancel₀ (mul_ne_zero (mul_ne_zero hnz hs) hc.ne')
  calc
    _ = n.totient * (rad U * rad R) * rad S * C := by ring
    _ = n * (pre U * pre R) * rad S * C := by rw [formula hn h]
    _ = (n * rad S * C) * pre U * pre R := by ring
    _ = (m * rad R * D) * pre U * pre R := by rw [gain]
    _ = m * rad R * pre U * (D * pre R) := by ring
    _ = m * rad R * pre U * (C * pre S) := by rw [cost]
    _ = m * (pre U * pre S) * rad R * C := by ring
    _ = m.totient * (rad U * rad S) * rad R * C := by rw [formula hm h']
    _ = _ := by ring

theorem marked {ι : Type*} (s : Finset ι) (w : ι → ℝ) (μ : ℝ) :
    2 * μ * (∑ i ∈ s, w i) - (∑ i ∈ s, w i ^ 2) ≤ s.card * μ ^ 2 := by
  rw [mul_sum, ← sum_sub_distrib]
  calc
    _ ≤ ∑ _ ∈ s, μ ^ 2 := sum_le_sum fun i _ => by nlinarith [sq_nonneg (w i - μ)]
    _ = _ := by simp

theorem overlap {ι : Type*} (s : Finset ι) (w : ι → ℝ) (E Z X : ℝ)
    (hZ : 0 < Z) (hX : 0.9999 * Z ≤ X)
    (h₁ : 0.5019 * 10000 * X ≤ ∑ i ∈ s, w i)
    (h₂ : (∑ i ∈ s, w i ^ 2) ≤ 0.503 * (10000^2 + 10000) * X)
    (hE : E ≤ 0.4981 * Z) :
    E + 0.0025 * Z < s.card := by
  linarith only [marked s w 10000, hZ, hX, h₁, h₂, hE]


theorem carrier {ι : Type*} (s : Finset ι) (p c σ : ι → ℕ)
    (b q n D e : ℕ)
    (hp : ∀ i ∈ s, p i - 1 = (2 * σ i) * c i)
    (hq : q - 1 = 2 ^ e * b * n)
    (hm : (∏ i ∈ s, (2 * σ i)) * D = 2 ^ e * n) :
    b * D * (∏ i ∈ s, (p i - 1)) = (q - 1) * ∏ i ∈ s, c i := by
  have eq : (∏ i ∈ s, (p i - 1)) = ∏ i ∈ s, (2 * σ i) * c i := prod_congr rfl hp
  rw [eq, prod_mul_distrib, hq]
  calc
    _ = b * ((∏ i ∈ s, (2 * σ i)) * D) * (∏ i ∈ s, c i) := by ring
    _ = _ := by rw [hm]; ring

theorem window {a b c d : ℝ}
    (h₁ : a ≤ 0.5454) (h₂ : b ≤ 0.000601)
    (h₃ : c ≤ 0.0948) (h₄ : d ≤ 0.0535) :
    a + 5*b + 2.85*c + 3.18*d < 0.989 := by
  linarith

theorem levels {u η : ℝ} (hu : 8*η ≤ u) (hv : u ≤ 0.00002)
    (hη : 0 < η) :
    let a := 0.047 + u
    let d := 0.4765 + η - u
    a + 2*d ≤ 1 - 2*η ∧ 12*a + 7*d < 3.91 ∧ 20*a + 19*d < 9.995 := by
  dsimp
  constructor
  · linarith
  constructor <;> linarith

end Erdos.P51Cut
