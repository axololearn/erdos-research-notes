module
public import Mathlib.Data.Nat.Basic

/-! Common-first-bit products and the intermediate reflection in a three-part window. -/
@[expose] public section
namespace Erdos.P195.Phase
variable {Q I J : Type} (δ : Q → Bool → Bool → Q)

def step (x y : I → Q) : Prop :=
  ∃ a : Bool, ∃ b : I → Bool, ∀ i, y i = δ (x i) a (b i)

inductive Path : Nat → (I → Q) → (I → Q) → Prop
| nil (x) : Path 0 x x
| cons {n x y z} : step δ x y → Path n y z → Path (n+1) x z

theorem project (f : J → I) {n} {x y : I → Q} (h : Path δ n x y) :
    Path δ n (x ∘ f) (y ∘ f) := by
  induction h with
  | nil => exact Path.nil _
  | cons h _ ih =>
    obtain ⟨a,b,e⟩ := h
    exact Path.cons ⟨a,b ∘ f,fun j => e (f j)⟩ ih

/-- A return accessible from the universal tuple gives one inside every
forward-closed nonempty set of k-tuples. -/
theorem returns {n r s} {u : Q → Q} (a : Path δ n id u)
    (b : Path δ r u u) (c : Path δ s u u) (x : I → Q)
    (C : (I → Q) → Prop) (hx : C x)
    (hc : ∀ i y z, C y → Path δ i y z → C z) :
    ∃ z, C z ∧ Path δ r z z ∧ Path δ s z z := by
  exact ⟨u ∘ x,hc n x _ hx (project δ x a),project δ x b,project δ x c⟩

/-- Here pref is the previously established parity preference on pairs with
a left reflection in the middle interval. -/
theorem shell (T : Int → Int) (h p : Int) (hh : 5 ≤ h) (odd : h % 2 = 1)
    (hp : 0 ≤ p ∧ p ≤ 1)
    (inj : Function.Injective T)
    (left : ∀ x y, -4 ≤ x → x < 0 → 0 ≤ y → y < 3*h-4 → T x < T y)
    (right : ∀ x y, 0 ≤ x → x < 3*h-4 → 3*h-4 ≤ y → y < 3*h → T x < T y)
    (pref : ∀ x y, 0 ≤ 2*x-y → x < y → y < 3*h-4 → x%2=p → y%2≠p → T x < T y)
    (two : ∀ x, 0 ≤ x → x+4 < 3*h-4 → T (x+2) < T x → T (x+2) < T (x+4)) :
    ∃ b, h-4 ≤ b ∧ b < h ∧ T (b-h) < T b ∧ T b < T (b+h) ∧ T (b+h) < T (b+2*h) := by
  let a := h-3-p
  have ha : h-4 ≤ a ∧ a ≤ h-3 ∧ a%2=p := by dsimp [a]; omega
  have he : ∃ b, h-4 ≤ b ∧ b < h ∧ b%2=p ∧ T b < T (b+2) := by
    by_cases H : T a < T (a+2)
    · exact ⟨a,ha.1,by omega,ha.2.2,H⟩
    · have ne : T a ≠ T (a+2) := fun e => (show a ≠ a+2 by omega) (inj e)
      have w := two a (by omega) (by omega) (by omega)
      exact ⟨a+2,by omega,by omega,by omega,by rw [show a+2+2=a+4 by omega]; exact w⟩
  obtain ⟨b,b1,b2,b3,b4⟩ := he
  have bc := pref (b+2) (b+h) (by omega) (by omega) (by omega) (by omega) (by omega)
  exact ⟨b,b1,b2,left _ _ (by omega) (by omega) (by omega) (by omega),
    Int.lt_trans b4 bc,right _ _ (by omega) (by omega) (by omega) (by omega)⟩

end Erdos.P195.Phase
