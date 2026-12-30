module
public import Erdos.P580Trim

/-! Incidence counts for the forest of stars in notes/580/tercio.md. -/
@[expose] public section
namespace Erdos.P580
open Finset
variable {α : Type} [DecidableEq α]

omit [DecidableEq α] in
private theorem incidence (W B : Finset α) (P : α → α → Prop)
    [DecidableRel P] :
    (∑ x ∈ W, #(B.filter fun y => P x y)) =
      ∑ y ∈ B, #(W.filter fun x => P x y) := by
  simp only [card_filter]
  rw [sum_comm]

/-- B are unused columns and C the bad used columns. W consists of compatible
free rows. Loss excludes all previous columns other than the bad ones. -/
theorem bad_used (W B C : Finset α) (N : α → Finset α)
    {t f D : ℕ} (size : f+1 ≤ #W + D)
    (loss : ∀ x ∈ W, #(C.filter fun y => x ∉ N y) + (t+1) ≤ #(B.filter fun y => x ∈ N y))
    (single : ∀ y ∈ B, #(W ∩ N y) ≤ 1)
    (bad : ∀ y ∈ C, #(W ∩ N y) ≤ D) :
    #C * (f+1-2*D) + (t+1)*(f+1-D) ≤ #B := by
  have a : ∀ y ∈ C, f+1-2*D ≤ #(W.filter fun x => x ∉ N y) := by
    intro y hy
    have h := bad y hy
    have h' := card_filter_add_card_filter_not (s := W) (fun x => x ∈ N y)
    have eq : W ∩ N y = W.filter fun x => x ∈ N y := by rfl
    rw [eq] at h
    omega
  have b : ∀ y ∈ B, #(W.filter fun x => x ∈ N y) ≤ 1 := by
    intro y hy
    exact single y hy
  have p := sum_le_sum loss
  rw [sum_add_distrib,incidence W C (fun x y => x ∉ N y),
    incidence W B (fun x y => x ∈ N y)] at p
  have h := p.trans (sum_le_sum b)
  have v := sum_le_sum a
  simp only [sum_const,nsmul_eq_mul,Nat.cast_id,mul_one] at h v
  rw [Nat.mul_comm #W] at h
  have g := Nat.mul_le_mul_left (t+1) (show f+1-D ≤ #W by omega)
  omega

theorem free_budget {k r D t l c f A : ℕ}
    (quota : 3*r + 4*D ≤ k+3) (diag : 1 ≤ D) (leaves : 2 ≤ l)
    (room : l+1 ≤ t) (stage : t ≤ r) (unused : 4*D+2*t ≤ f+l+1)
    (bad : c * (f+1-2*D) + (t+1)*(f+1-D) ≤ k+t)
    (access : k+4 ≤ A+r+D+2*l+2*c) : k+t < A*(t+1) := by
  have key : (c+(t+1))*(f+1-2*D) ≤ k+t := by
    rw [add_mul]
    exact (Nat.add_le_add_left (Nat.mul_le_mul_left (t+1)
      (show f+1-2*D ≤ f+1-D by omega)) _).trans bad
  by_cases low : t = 3
  · have h := (Nat.mul_le_mul_left (c+(t+1)) (show 6 ≤ f+1-2*D by omega)).trans key
    subst t
    omega
  · have h := (Nat.mul_le_mul_left (c+(t+1)) (show 7 ≤ f+1-2*D by omega)).trans key
    have := Nat.mul_le_mul_left A (show 5 ≤ t+1 by omega)
    omega

theorem available_pair (A B : Finset α) (N : α → Finset α)
    {t : ℕ} (degree : ∀ x ∈ A, t+1 ≤ #(B.filter fun y => x ∈ N y))
    (room : #B < #A*(t+1)) : ∃ y ∈ B, 2 ≤ #(A ∩ N y) := by
  by_contra h
  have b : ∀ y ∈ B, #(A.filter fun x => x ∈ N y) ≤ 1 := by
    intro y hy
    exact Nat.le_of_not_gt (fun v => h ⟨y,hy,v⟩)
  have p := sum_le_sum degree
  rw [incidence A B (fun x y => x ∈ N y)] at p
  have h := p.trans (sum_le_sum b)
  simp only [sum_const,nsmul_eq_mul,Nat.cast_id,mul_one] at h
  omega

end Erdos.P580
