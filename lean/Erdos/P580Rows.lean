module
public import Mathlib.Data.Finset.Card
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith

/-! Hall's inequalities for the high vertices left after placing the
distinguished vertices of the other colour class. The forest and the
initial choice of images are hypotheses. -/
@[expose] public section
namespace Erdos.P580
open Finset

variable {α β γ : Type} [DecidableEq α] [DecidableEq β] [DecidableEq γ]

omit [DecidableEq β] in
private theorem cap {A : Finset α} {F : Finset β}
    {S : β → Finset α} {b : ℕ}
    (cover : ∀ x ∈ A, ∃ v ∈ F, x ∈ S v) (hs : ∀ v ∈ F, #(S v) ≤ b) :
    #A ≤ #F * b := by
  have sub : A ⊆ F.biUnion S := fun _ hx => mem_biUnion.mpr (cover _ hx)
  apply (card_le_card sub).trans
  apply card_biUnion_le.trans
  simpa using (sum_le_sum (s := F) hs)

/-- The union of possible high images of a subset Q has size at least
the size of Q. Incidence sets N v are the neighbours of v on the unplaced
side of the tree. Sets B v are the high images forbidden by the image
of v. Only B root needs to be disjoint from all other forbidden sets. -/
theorem high_Hall {a q : ℕ} (A : Finset α) (F : Finset β) (U : Finset γ)
    (N : β → Finset α) (B : β → Finset γ) (root : β)
    (hq : 1 ≤ q) (ha : 64*q^2 ≤ a)
    (_na : #A ≤ a) (au : #A ≤ #U) (nu : a ≤ #U + q)
    (nf : #F ≤ 6*q) (fr : root ∈ F) (sub : N root ⊆ A)
    (largest : ∀ v ∈ F, #(N v) ≤ #(N root))
    (deg : #(N root) + 3*q ≤ a)
    (loss : ∀ v ∈ F, #(B v) ≤ 2*q)
    (sep : ∀ v ∈ F, v ≠ root → Disjoint (B root) (B v))
    (Q : Finset α) (qa : Q ⊆ A)
    (forest : ∑ x ∈ Q, #(F.filter fun v => x ∈ N v) < #Q + #F) :
    #Q ≤ #(U.filter fun u => ∃ x ∈ Q, ∀ v ∈ F, x ∈ N v → u ∉ B v) := by
  classical
  let G := U.filter fun u => ∃ x ∈ Q, ∀ v ∈ F, x ∈ N v → u ∉ B v
  change #Q ≤ #G
  by_contra! fail
  let K := U \ G
  have q0 : Q.Nonempty := card_pos.mp (by omega)
  have gsub : G ⊆ U := filter_subset _ _
  have ku : #G + #K = #U := by
    dsimp only [K]
    rw [card_sdiff_of_subset gsub]
    have := card_le_card gsub
    omega
  have qu := card_le_card qa
  have k0 : K.Nonempty := card_pos.mp (by omega)
  have block : ∀ x ∈ Q, ∀ u ∈ K, ∃ v ∈ F, x ∈ N v ∧ u ∈ B v := by
    intro x hx u hu
    obtain ⟨hu',hu''⟩ := mem_sdiff.mp hu
    by_contra! hc
    exact hu'' (mem_filter.mpr ⟨hu',x,hx,hc⟩)
  obtain ⟨x₀,hx₀⟩ := q0
  obtain ⟨u₀,hu₀⟩ := k0
  have crude : #K ≤ #F * (2*q) := cap (S := B) (fun u hu => by
    obtain ⟨v,hv,_,b⟩ := block x₀ hx₀ u hu
    exact ⟨v,hv,b⟩) loss
  have fbound : #F < #Q := by
    have ub := Nat.mul_le_mul_right (2*q) nf
    nlinarith
  let D := fun x => F.filter fun v => x ∈ N v
  have count : (∑ x ∈ Q, #(D x)) < #Q + #F := forest
  have hits : ∀ x ∈ Q, (D x).Nonempty := by
    intro x hx
    obtain ⟨v,hv,hx',_⟩ := block x hx u₀ hu₀
    exact ⟨v, mem_filter.mpr ⟨hv,hx'⟩⟩
  have single : ∃ x ∈ Q, #(D x) = 1 := by
    by_contra! neg
    have low : (∑ _x ∈ Q, (2:ℕ)) ≤ ∑ x ∈ Q, #(D x) := by
      refine sum_le_sum fun x hx => ?_
      have := card_pos.mpr (hits x hx)
      have := neg x hx
      omega
    simp at low
    omega
  obtain ⟨x,hx,dx⟩ := single
  obtain ⟨v,dv⟩ := card_eq_one.mp dx
  have fv : v ∈ F := by
    have hv : v ∈ D x := by simp [dv]
    exact (mem_filter.mp hv).1
  have ks : K ⊆ B v := by
    intro u hu
    obtain ⟨w,hw,n,b⟩ := block x hx u hu
    have hh : w ∈ D x := mem_filter.mpr ⟨hw,n⟩
    rw [dv,mem_singleton] at hh
    exact hh ▸ b
  have kl := (card_le_card ks).trans (loss v fv)
  have ql : a < #Q + 3*q := by omega
  have rootOnly : ∃ x ∈ Q, D x = {root} := by
    by_contra! none
    have low : (∑ z ∈ Q, (1 + if z ∈ N root then 1 else 0 : ℕ)) ≤
        ∑ z ∈ Q, #(D z) := by
      refine sum_le_sum fun z hz => ?_
      have hp := card_pos.mpr (hits z hz)
      split
      next hn =>
        have ne : #(D z) ≠ 1 := by
          intro ee
          obtain ⟨w,ew⟩ := card_eq_one.mp ee
          have mem : root ∈ D z := mem_filter.mpr ⟨fr,hn⟩
          rw [ew,mem_singleton] at mem
          exact none z hz (mem ▸ ew)
        omega
      next => omega
    rw [sum_add_distrib,← card_filter] at low
    simp at low
    have s1 : N root ⊆ (A \ Q) ∪ (Q.filter fun z => z ∈ N root) := by
      intro z hz
      by_cases h : z ∈ Q
      · exact mem_union_right _ (mem_filter.mpr ⟨h,hz⟩)
      · exact mem_union_left _ (mem_sdiff.mpr ⟨sub hz,h⟩)
    have s2 := (card_le_card s1).trans (card_union_le _ _)
    rw [card_sdiff_of_subset qa] at s2
    have nr : #(N root) ≤ 9*q := by omega
    have upper : #Q ≤ #F * (9*q) := cap (S := N) (fun y hy => by
      obtain ⟨w,hw,n,_⟩ := block y hy u₀ hu₀
      exact ⟨w,hw,n⟩) (fun w hw => (largest w hw).trans nr)
    have ub := Nat.mul_le_mul_right (9*q) nf
    nlinarith
  obtain ⟨z,hz,hz'⟩ := rootOnly
  obtain ⟨w,hw,n,b⟩ := block z hz u₀ hu₀
  have hh : w ∈ D z := mem_filter.mpr ⟨hw,n⟩
  rw [hz',mem_singleton] at hh
  subst w
  have qr : Q ⊆ N root := by
    intro y hy
    obtain ⟨v,hv,nv,bv⟩ := block y hy u₀ hu₀
    by_cases vv : v = root
    · exact vv ▸ nv
    · exact False.elim ((disjoint_left.mp (sep v hv vv)) b bv)
  have := card_le_card qr
  omega


omit [DecidableEq α] [DecidableEq β] in
/-- Hall for the remaining vertices when q leaves have been postponed.
J is the number of vertices not yet placed, U the available locations. -/
theorem remaining_Hall {q b J : ℕ} (Q : Finset α) (U : Finset γ)
    (d : α → ℕ) (B : α → Finset γ)
    (hb : 32*q ≤ b) (hj : b ≤ J+7*q) (hq : #Q ≤ J)
    (nu : J+2*q+1 ≤ #U)
    (total : (∑ x ∈ Q, (d x - 1)) < b)
    (small : ∀ x ∈ Q, 4*(q*d x) ≤ b)
    (missing : ∀ x ∈ Q, #(B x) ≤ q*d x) :
    #Q ≤ #(U.filter fun u => ∃ x ∈ Q, u ∉ B x) := by
  by_contra! fail
  have bad : ∀ x ∈ Q, #U < #Q + q*d x := by
    intro x hx
    have s : U \ B x ⊆ U.filter (fun u => ∃ z ∈ Q, u ∉ B z) := by
      intro u hu
      obtain ⟨h1,h2⟩ := mem_sdiff.mp hu
      exact mem_filter.mpr ⟨h1,x,hx,h2⟩
    have hs := card_le_card s
    have hm := missing x hx
    have hh : #U ≤ #(U \ B x) + #(B x) := card_le_card_sdiff_add_card
    omega
  have hp : Q.Nonempty := card_pos.mp (by omega)
  obtain ⟨x,hx⟩ := hp
  have minsize : b < 2 * #Q := by
    have := bad x hx
    have := small x hx
    omega
  have low : (∑ _ ∈ Q, (2:ℕ)) ≤ ∑ x ∈ Q, (d x - 1) := by
    refine sum_le_sum fun y hy => ?_
    have h : 2 < d y := by
      by_contra! ho
      have hq' := Nat.mul_le_mul_left q ho
      have hh := bad y hy
      omega
    omega
  simp at low
  omega

end Erdos.P580
