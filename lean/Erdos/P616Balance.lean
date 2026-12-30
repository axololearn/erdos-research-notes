module
public import Mathlib.Data.Nat.Basic
public import Mathlib.Tactic.Linarith

/-! Numerical part of the balanced list argument. -/
@[expose] public section
namespace Erdos.P616.Balance

theorem array {t s D c₁ c₂ c₃ j p w q k : ℕ}
    (pos : 1 ≤ s) (scale : 2700*(D+s) ≤ t)
    (order₁ : c₁ ≤ c₂) (order₂ : c₂ ≤ c₃)
    (budget : c₁+c₂+c₃ ≤ 198*D+185*s)
    (base : j+24*D+7*s ≤ c₁)
    (pdef : p = c₁+c₂+2*s+3*D) (wdef : w = c₁+c₃+2*s+3*D)
    (qdef : q = c₂+j+10*D+2*s+3*D)
    (kdef : k = 2*p+q+1) :
    4*p+4*w < t/2 ∧ k+2*w+2*p < t/2 ∧
    t + 4*p+4*w+4*k < 4*(t/2)+2 := by
  omega

theorem close {t s D c₁ c₂ c₃ j₁ j₂ p : ℕ}
    (pos : 1 ≤ s) (scale : 2700*(D+s) ≤ t)
    (order₁ : c₁ ≤ c₂) (order₂ : c₂ ≤ c₃)
    (budget : c₁+c₂+c₃ ≤ 198*D+185*s)
    (base₁ : j₁+24*D+7*s ≤ c₁) (base₂ : j₂+24*D+7*s ≤ c₂)
    (pdef : p = c₁+c₂+2*s+3*D) :
    8*p+j₁+2*((j₁+j₂)+(c₁+j₁)+100*(D+s)+4*D+(3*s+D)) < 2*(t/3) := by
  omega

/-- Pick one state that works for every collection of admissible moves. -/
theorem selectState {α : Type*} (a : α) (p l : α → ℕ) (s : ℕ)
    (bound : ∀ x, l x ≤ p x+s) :
    ∃ x, ∀ y h, p y ≤ l y+h → 5*p x ≤ 2*l x + 3*l y + 5*h := by
  classical
  let f : α → ℕ := fun x => 5*p x + 2*s - 2*l x
  have existsValue : ∃ n, ∃ x, f x = n := ⟨_,a,rfl⟩
  obtain ⟨x,hx⟩ := Nat.find_spec existsValue
  refine ⟨x,?_⟩
  intro y h hy
  have le : f x ≤ f y := by
    rw [hx]
    exact Nat.find_min' existsValue ⟨y,rfl⟩
  have := bound y
  dsimp [f] at le
  omega

theorem triple {p l a b c i j k : ℕ}
    (sum : i+j+k = p)
    (first : 5*p ≤ 2*l+3*a+5*i)
    (second : 5*p ≤ 2*l+3*b+5*j)
    (third : 5*p ≤ 2*l+3*c+5*k) :
    2660*p ≤ 1600*l+798*(a+b+c) ∧
    1404*p ≤ 1200*l+599*(a+b+c) := by
  omega

theorem trial (u v : ℕ) :
    16*653*u*(13503*u+5*v) ≤ 100*(1200*u+v)^2 ∧
    16*653*u*(2701*u+v) ≤ 100*(540*u+v)^2 := by
  constructor <;> nlinarith [Nat.zero_le (u*v)]

theorem margin {u v p : ℕ} (pos : 1 ≤ u) (cap : p ≤ 135*u) :
    3*(4*(51*u+1)+1200*u+v) < 4*(2700*u+v) ∧
    3*(4*(51*u+5*p+1)+540*u+v) < 4*(2700*u+v) := by
  omega

theorem trim {s D a l l' h : ℕ}
    (ca : a ≤ 2*D) (cl : l ≤ D) (cl' : l' ≤ D)
    (force : D < a → l < h) :
    s+a+l+l'+D ≤ s+4*D+h ∧
    (D < a → D+l+l' ≤ 2*D+h) := by
  omega

end Erdos.P616.Balance
