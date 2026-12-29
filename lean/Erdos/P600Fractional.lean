module
public import Erdos.P600Draw

@[expose] public section
open Finset
namespace Erdos.P600
open Classical
noncomputable section
variable {n t m k a : ℕ} {G : Graph n} {X : Vertex n → Prop} {M : Marking n}
    {B : Type} [Fintype B] [Nonempty B] {P : B → Graph n}

def bonus (j : ℕ) := if j=0 then 0 else if 2 ≤ j then 5 else 3

theorem Coloring.score_bonus (C : Coloring G X M) :
    score G X M bonus + 3*mass (Missed G X M) =
      3*mass (Orphan G X) + 2*mass (Double M) := by
  have h (u v) :
      valP (Orphan G X u v)*bonus (mult M u v) + 3*valP (Missed G X M u v) =
      3*valP (Orphan G X u v) + 2*valP (Double M u v) := by
    by_cases e : Assigned M u v
    · have m := mult_some e
      have ho : Orphan G X u v := by obtain ⟨x,hx⟩ := e; exact C.edge hx
      have nz : mult M u v ≠ 0 := by omega
      by_cases d : 2 ≤ mult M u v <;> simp [valP,bonus,Double,Missed,e,nz,ho,d]
    · simp [mult_none e,bonus,valP,Double,Missed,e]
  have hh := sum_congr (s₁:=univ) rfl fun u _ => sum_congr (s₁:=univ) rfl fun v _ => h u v
  simp only [score,mass,sum_add_distrib,← mul_sum] at hh ⊢
  exact hh

theorem Menu.schedule (T : Menu G X P t) (C : Coloring G X M)
    (L : Finset (Vertex n)) (hL : ∀ x ∈ L, X x ∧ freeAt M x) :
    ∃ M', Coloring G X M' ∧
      score G X M ((stepW (Fintype.card B) t)^[L.card] bonus)
        ≤ Fintype.card B ^ L.card * score G X M' bonus := by
  induction L using Finset.induction_on generalizing M with
  | empty => exact ⟨M,C,by simp⟩
  | @insert x L hx ih =>
    let q := Fintype.card B
    let w := (stepW q t)^[L.card] bonus
    let f := fun i => score G X (draw M P x i) w
    obtain ⟨i,_,hi⟩ := exists_max_image univ f univ_nonempty
    obtain ⟨cx,free⟩ := hL x (mem_insert_self _ _)
    have best := sum_le_card_nsmul univ f (f i) hi
    rw [card_univ,Nat.nsmul_eq_mul] at best
    have next : ∀ y ∈ L, X y ∧ freeAt (draw M P x i) y := by
      intro y hy
      obtain ⟨cy,fy⟩ := hL y (mem_insert_of_mem hy)
      refine ⟨cy,?_⟩
      rintro u v (e|⟨eq,_⟩)
      · exact fy u v e
      · exact hx (eq ▸ hy)
    obtain ⟨M',C',h'⟩ := ih (C.draw_valid T cx free i) next
    refine ⟨M',C',?_⟩
    rw [card_insert_of_notMem hx,Function.iterate_succ_apply',pow_succ',mul_assoc]
    exact le_trans (le_of_eq (T.mean free w).symm)
      (le_trans best (Nat.mul_le_mul_left _ h'))

def reward (q t l : ℕ) := ((stepW q t)^[l] bonus) 0

theorem gain_fractional (A : Admissible 2 G) (I : Independent G X) (T : Menu G X P t)
    (L : Finset (Vertex n)) (hL : ∀ x ∈ L, X x)
    (count : Enough G m) (top : Maximum n 3 a)
    (gain : Fintype.card B ^ L.card * (3*mass (Orphan G X) + 2*k) ≤
      mass (Orphan G X) * reward (Fintype.card B) t L.card) : m+k ≤ a := by
  let zero : Marking n := fun _ _ _ => False
  have C : Coloring G X zero := by
    refine ⟨fun {_ _ _} h => False.elim h,fun {_ _ _} h => False.elim h,
      fun {_ _ _} h => False.elim h,fun {_ _ _ _} h => False.elim h,?_⟩
    intro u v x h
    exact False.elim h
  obtain ⟨M',C',best⟩ := T.schedule C L (fun x hx => ⟨hL x hx,fun _ _ h => h⟩)
  have origin (w : ℕ → ℕ) : score G X zero w = mass (Orphan G X) * w 0 := by
    have empty (u v) : mult zero u v = 0 := mult_none (by rintro ⟨_,h⟩; exact h)
    simp only [score,mass,empty,← sum_mul]
  rw [origin] at best
  have h := Nat.le_of_mul_le_mul_left (le_trans gain best)
    (Nat.pow_pos (n:=L.card) (Fintype.card_pos (α:=B)))
  have := C'.score_bonus
  exact gain_from_coloring A I C' count (by omega) top

end
end Erdos.P600

namespace Erdos.P600

theorem reward_formula (q t : ℕ) (h : t ≤ q) (l : ℕ) :
    reward q t (l+1) + 5*(q-t)^(l+1) + 2*(l+1)*t*(q-t)^l = 5*q^(l+1) := by
  obtain ⟨s,rfl⟩ := Nat.exists_eq_add_of_le h
  rw [Nat.add_sub_cancel_left]
  let W := fun k : ℕ => (stepW (t+s) t)^[k] bonus
  have recur (k j) : W (k+1) j = s*W k j + t*W k (if j<2 then j+1 else j) := by
    unfold W
    rw [Function.iterate_succ_apply']
    simp only [stepW,Nat.add_sub_cancel_left]
  have two (k : ℕ) : W k 2 = 5*(t+s)^k := by
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [recur,ite_eq_right (by decide : ¬2<2),ih,pow_succ]
      ring
  have one (k : ℕ) : W k 1 + 2*s^k = 5*(t+s)^k := by
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [recur,ite_eq_left (by decide : 1<2),two,pow_succ,pow_succ]
      nlinarith only [congrArg (fun v => s*v) ih]
  change W (l+1) 0 + _ + _ = _
  induction l with
  | zero =>
    rw [recur,ite_eq_left (by decide : 0<2)]
    change s*0+t*3+_+_ = _
    ring
  | succ l ih =>
    rw [recur,ite_eq_left (by decide : 0<2)]
    have a := congrArg (fun v => s*v) ih
    have b := congrArg (fun v => t*v) (one (l+1))
    simp only [pow_succ] at a b ⊢
    nlinarith only [a,b]

end Erdos.P600
