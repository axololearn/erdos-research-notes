import Erdos.P195Binary

/-! One early anchor cannot force an inverted double in finite orders. -/
namespace Erdos.P195

private theorem digit_zero (n : Nat) : digit n 0 = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [digit,ih]

theorem one_anchor (m : Nat) : ∃ t : Nat → Nat, UniqueTime m t ∧ t 0 = 0 ∧
    (∀ y, 0 < y → 2*y < m → t y < t (2*y)) ∧ ¬Progression m t := by
  have hm : m < 2^m := Nat.lt_two_pow_self
  let t (x : Nat) := if x = 0 then 0 else 2^m - digit m x
  refine ⟨t,?_,by simp [t],?_,?_⟩
  · intro i j hi hj e
    have a := digit_lt m i
    have b := digit_lt m j
    apply digit_unique m i j (by omega) (by omega)
    unfold t at e
    by_cases z : i=0
    · have : j=0 := by split at e <;> split at e <;> omega
      rw [z,this]
    split at e <;> split at e <;> omega
  · intro y hy h
    have a := digit_peak m (i := 0) (j := y) (k := 2*y)
      (by omega) (by omega) (by omega) (by omega) (by omega)
    rw [digit_zero] at a
    have := digit_lt m y
    have := digit_lt m (2*y)
    unfold t
    rw [ite_eq_right (show y ≠ 0 by omega), ite_eq_right (show 2*y ≠ 0 by omega)]
    omega
  · rintro ⟨i,j,k,l,g,f,ne,hi,hj,hk,hl,u,v,w⟩
    have a := digit_peak m (i := j) (j := k) (k := l)
      (by omega) (by omega) (by omega) (by omega) f
    have b := digit_lt m j
    have c := digit_lt m k
    have d := digit_lt m l
    have pos (x : Nat) (e : 0 < t x) : t x = 2^m - digit m x := by
      unfold t at e ⊢
      split <;> split at e <;> omega
    have a₁ := pos j (by omega)
    have a₂ := pos k (by omega)
    have a₃ := pos l (by omega)
    omega

end Erdos.P195
