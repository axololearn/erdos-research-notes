module
public import Mathlib.Data.Nat.Basic

/-! The discrete layer decisions in the spherical proof for arbitrary
sequences of generalized Mycielski steps. -/
@[expose] public section
namespace Erdos.P761.Layers

/-- The Boolean op indicates that the coordinate and point signs differ. -/
def layer (h m : ℕ) (op : Bool) :=
  if h % 2 = m % 2 then (if op then m else m - 1) else (if op then m - 1 else m)

def Allowed (h m : ℕ) (op free : Bool) (a : ℕ) : Prop :=
  if free then a ≤ 1 else a = layer h m op

def Edge (a b : ℕ) : Prop := (a = 0 ∧ b = 0) ∨ a + 1 = b ∨ b + 1 = a

theorem bound (h m : ℕ) (op : Bool) (hm : m ≤ h) : layer h m op ≤ h := by
  unfold layer
  split <;> split <;> omega

/-- Hypotheses at a coordinate following both apices for nearby points
of opposite signs. -/
structure Near (m n : ℕ) (o p f g : Bool) : Prop where
  lo : m ≤ n + 1
  hi : n ≤ m + 1
  signs : (0 < m ∨ 0 < n) → o ≠ p
  left : f = true → g = false ∧ n = 0
  right : g = true → f = false ∧ m = 0

theorem adjacent {h m n a b : ℕ} {o p f g : Bool}
    (z : Near m n o p f g) (aa : Allowed h m o f a) (bb : Allowed h n p g b) :
    Edge a b := by
  rcases z with ⟨lo, hi, signs, left, right⟩
  cases f
  · cases g
    · simp only [Allowed, Bool.false_eq_true, ite_false] at aa bb
      subst a b
      by_cases hp : 0 < m ∨ 0 < n
      · have ne := signs hp
        cases o <;> cases p <;> simp [layer, Edge] at * <;>
          split <;> split <;> omega
      · have m0 : m = 0 := by omega
        have n0 : n = 0 := by omega
        simp [m0,n0,layer,Edge]
    · have h0 := (right rfl).2
      simp [Allowed, h0, layer] at aa bb
      unfold Edge
      omega
  · obtain ⟨rfl, rfl⟩ := left rfl
    simp [Allowed, layer] at aa bb
    unfold Edge
    omega

structure Group (t : ℕ) where
  apex : ℕ
  state : ℕ → ℕ
  opposite : ℕ → Bool
  reserve : ℕ → Bool

variable {t : ℕ}

def Member (h : ℕ → ℕ) (x : Group t) (a : ℕ → ℕ) : Prop :=
  ∀ j, x.apex < j → j ≤ t →
    Allowed (h j) (x.state j) (x.opposite j) (x.reserve j) (a j)

def Linked (h : ℕ → ℕ) (j : ℕ) (a b : ℕ → ℕ) (t : ℕ) : Prop :=
  a j = h j ∧ ∀ l, j < l → l ≤ t → Edge (a l) (b l)

theorem complete (h : ℕ → ℕ) (x y : Group t)
    (ord : x.apex < y.apex) (yt : y.apex ≤ t)
    (active : x.state y.apex = h y.apex)
    (opp : x.opposite y.apex = true) (fixed : x.reserve y.apex = false)
    (close : ∀ j, y.apex < j → j ≤ t → Near (x.state j) (y.state j)
      (x.opposite j) (y.opposite j) (x.reserve j) (y.reserve j))
    (a b : ℕ → ℕ) (ma : Member h x a) (mb : Member h y b) :
    Linked h y.apex a b t := by
  constructor
  · have hy := ma _ ord yt
    simpa [Allowed, active, opp, fixed, layer] using hy
  · intro j hj jt
    exact adjacent (close j hj jt) (ma j (Nat.lt_trans ord hj) jt) (mb j hj jt)

end Erdos.P761.Layers
