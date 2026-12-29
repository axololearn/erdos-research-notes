module
public import Erdos.P600Wedge

/-! Obstrucción de orientaciones binarias en una tabla parcialmente definida. -/
@[expose] public section
open Finset
namespace Erdos.P600
open Classical
noncomputable section

def turn3 (i j : Fin 3) : Bool := (i.val+1)%3 == j.val

theorem turn3_ne : ∀ i j : Fin 3, i ≠ j → turn3 i j ≠ turn3 j i := by decide

theorem turn3_table :
    ∀ a b c : Fin 3, a ≠ 0 → b ≠ 1 → c ≠ 2 → a ≠ b → b ≠ c → a ≠ c →
      turn3 0 a = turn3 1 b ∧ turn3 0 a = turn3 2 c := by decide

theorem turn3_constant {f : Fin 3 → Fin 3} (inj : Function.Injective f)
    (free : ∀ i, f i ≠ i) : ∀ i, turn3 i (f i) = turn3 0 (f 0) := by
  have h := turn3_table _ _ _ (free 0) (free 1) (free 2)
    (fun e => (show (0:Fin 3) ≠ 1 by decide) (inj e))
    (fun e => (show (1:Fin 3) ≠ 2 by decide) (inj e))
    (fun e => (show (0:Fin 3) ≠ 2 by decide) (inj e))
  intro i
  have : i = 0 ∨ i = 1 ∨ i = 2 := by omega
  rcases this with rfl|rfl|rfl
  · rfl
  · exact h.1.symm
  · exact h.2.symm

theorem turn3_inverse {f g : Fin 3 → Fin 3} (inv : Function.LeftInverse g f)
    (free : ∀ i, f i ≠ i) (ing : Function.Injective g) :
    turn3 0 (f 0) ≠ turn3 0 (g 0) := by
  have other : ∀ i, g i ≠ i := by
    intro i eq
    exact free i (ing ((inv i).trans eq.symm))
  have h := turn3_constant ing other (f 0)
  rw [inv 0] at h
  rw [← h]
  exact turn3_ne _ _ (free 0).symm

variable {I : Type} [Fintype I]

def freq (p : I → Prop) := ∑ i, valP (p i)

theorem same_sign (b : I → Bool) :
    Fintype.card I * Fintype.card I ≤ 2 * ∑ i, ∑ j, valP (b i = b j) := by
  let p := fun i => valP (b i = true)
  let q := fun i => valP (b i = false)
  have pt (i j : I) : valP (b i = b j) = p i * p j + q i * q j := by
    unfold p q valP
    cases b i <;> cases b j <;> simp
  have sum : (∑ i, p i) + (∑ i, q i) = Fintype.card I := by
    rw [← sum_add_distrib]
    have one (i) : p i + q i = 1 := by
      unfold p q valP
      cases b i <;> simp
    simp [one]
  have count : (∑ i, ∑ j, valP (b i = b j)) =
      (∑ i, p i) * (∑ i, p i) + (∑ i, q i) * (∑ i, q i) := by
    simp only [pt,sum_add_distrib,← mul_sum,← sum_mul]
  have aux (x y : ℕ) : (x+y)*(x+y) ≤ 2*(x*x+y*y) := by nlinarith [sq_nonneg ((x:ℤ)-y)]
  rw [count,← sum]
  exact aux _ _

theorem bool_split (x y b : Bool) (ne : x ≠ y) : x=b ∨ y=b := by
  cases x <;> cases y <;> cases b <;> simp_all

theorem orientation_bound (G : I → I → Prop) (sign : I → I → Bool)
    (sym : ∀ i j, G i j → G j i) (opp : ∀ i j, G i j → sign i j ≠ sign j i)
    (u v : ℕ) (small : ∀ i, ∃ b, u * freq (fun j => G i j ∧ sign i j = b)
      ≤ v * freq (fun j => ¬G i j)) :
    u * (Fintype.card I * Fintype.card I) ≤
      (2*u + 4*v) * ∑ i, freq (fun j => ¬G i j) := by
  choose b hb using small
  let rare := fun i j => G i j ∧ sign i j = b i
  let bad := fun i j => ¬G i j
  have h (i j) : valP (b i=b j) ≤ valP (bad i j) + valP (rare i j) + valP (rare j i) := by
    by_cases e : b i = b j
    · by_cases g : G i j
      · rcases bool_split _ _ (b i) (opp i j g) with d|d
        · have r : rare i j := ⟨g,d⟩
          simp [valP,r,e]
          omega
        · have r : rare j i := ⟨sym i j g,d.trans e⟩
          simp [valP,r,e]
      · have f : bad i j := g
        simp [valP,f,e]
        omega
    simp [valP,e]
  have total := sum_le_sum (s:=univ) fun i _ => sum_le_sum (s:=univ) fun j _ => h i j
  have rev : (∑ i, ∑ j, valP (rare j i)) = ∑ i, ∑ j, valP (rare i j) := sum_comm
  simp only [sum_add_distrib,rev] at total
  have low : u * (∑ i, ∑ j, valP (rare i j)) ≤ v * (∑ i, ∑ j, valP (bad i j)) := by
    rw [mul_sum,mul_sum]
    exact sum_le_sum fun i _ => hb i
  have upper := Nat.mul_le_mul_left u ((same_sign b).trans (Nat.mul_le_mul_left 2 total))
  change _ ≤ (2*u+4*v) * (∑ i, ∑ j, valP (bad i j))
  nlinarith

end
end Erdos.P600
