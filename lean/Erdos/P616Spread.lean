module
public import Mathlib.Data.Nat.Basic
/-! Two omissions in succession, followed by transport around a fixed edge. -/
@[expose] public section
namespace Erdos.P616.Spread

theorem gain {t s c T b q v b' : ℕ}
    (large : t+c ≤ T) (margin : c < s)
    (disjoint : q+b ≤ T) (minimize : v ≤ q-s)
    (loss : T ≤ b'+v+c) :
    min t (b + (s-c)) ≤ b' := by
  omega

/-- If each two-step transition realizes the three cardinality constraints,
then any state can reach the request in the given number of pairs of steps. -/
theorem reach {α : Type*} (route : α → α → Prop) (hits : α → ℕ)
    {t s c T : ℕ} (large : t+c ≤ T) (margin : c < s)
    (doubleStep : ∀ x, hits x < t → ∃ y z q v, route x y ∧ route y z ∧
        q+hits x ≤ T ∧ v ≤ q-s ∧ T ≤ hits z+v+c)
    (x : α) (n : ℕ) (enough : t ≤ hits x + n*(s-c)) :
    ∃ f : ℕ → α, ∃ j ≤ 2*n, f 0 = x ∧ t ≤ hits (f j) ∧
       ∀ i < j, route (f i) (f (i+1)) := by
  induction n generalizing x with
  | zero =>
    simp only [Nat.zero_mul, Nat.add_zero] at enough
    exact ⟨fun _ => x, 0, by omega, rfl, enough, by intros; omega⟩
  | succ n ih =>
    by_cases h : t ≤ hits x
    · exact ⟨fun _ => x, 0, by omega, rfl, h, by intros; omega⟩
    obtain ⟨y,z,q,v,hxy,hyz,hq,hv,hz⟩ := doubleStep x (by omega)
    have improve := gain large margin hq hv hz
    rw [Nat.succ_mul] at enough
    obtain ⟨f,j,len,zero,last,valid⟩ := ih z (by omega)
    let g : ℕ → α := fun
      | 0 => x
      | 1 => y
      | i+2 => f i
    refine ⟨g,j+2,by omega,rfl,last,?_⟩
    intro i hi
    match i with
    | 0 => exact hxy
    | 1 => change route y (f 0); rwa [zero]
    | i+2 => exact valid i (by omega)

theorem transport {α β : Type*} (route : α → α → Prop)
    (dist : β → β → ℕ) (Y : α → β)
    (zero : ∀ a, dist a a = 0)
    (triangle : ∀ a b c, dist a c ≤ dist a b + dist b c)
    {r : ℕ} (move : ∀ a b, route a b → dist (Y a) (Y b) ≤ r)
    (f : ℕ → α) (j : ℕ) (valid : ∀ i < j, route (f i) (f (i+1))) :
    dist (Y (f 0)) (Y (f j)) ≤ j*r := by
  induction j with
  | zero => simp [zero]
  | succ j ih =>
    rw [Nat.succ_mul]
    exact Nat.le_trans (triangle _ (Y (f j)) _)
      (Nat.add_le_add (ih (fun i h => valid i (by omega))) (move _ _ (valid j (by omega))))

theorem close {t s D c d a b z i : ℕ}
    (small : (2*D+1)*(c+d) < s)
    (left : 2*t+s ≤ a + D*(c+d)) (right : 2*t+s ≤ b + D*(c+d))
    (unionBound : a+b+i ≤ 3*t+s+c+d+z) : t+i < z := by
  rw [Nat.succ_mul, Nat.mul_assoc] at small
  omega

end Erdos.P616.Spread
