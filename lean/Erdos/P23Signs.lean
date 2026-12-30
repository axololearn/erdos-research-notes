module
public import Erdos.P23Variation

/-! The distance certificate for nineteen optimal cuts. -/
@[expose] public section
namespace Erdos.P23.Signs
open Finset

private theorem check :
    ∀ t : Fin 20, let x := 19 - 2*(t.val : ℤ)
                   let y := (-1 : ℤ)^t.val
                   let h := 378 + 21*(x^2-19) - 90*x - (x^3-55*x) - 36*y
                   0 ≤ h ∧ 0 ≤ h + 1680 + 480*x - 48*y := by decide

theorem distance (t : Fin 20) {x y a : ℝ}
    (hx : x = 19-2*(t.val : ℝ)) (hy : y = (-1:ℝ)^t.val)
    (ha : a = 0 ∨ a = 1) :
    7392*a ≤ 378 + 21*(x^2-19) - 90*x - (x^3-55*x) - 36*y +
      (9072*a*(19+x) + 48*a*(x-19*y))/19 := by
  subst x y
  have hh := check t
  dsimp only at hh
  have h0 : (0 : ℝ) ≤ 378 + 21*((19-2*(t.val:ℝ))^2-19) - 90*(19-2*(t.val:ℝ)) -
      ((19-2*(t.val:ℝ))^3-55*(19-2*(t.val:ℝ))) - 36*(-1:ℝ)^t.val := by
    exact_mod_cast hh.1
  rcases ha with rfl|rfl
  · linarith
  · have h1 : (0 : ℝ) ≤ 378 + 21*((19-2*(t.val:ℝ))^2-19) - 90*(19-2*(t.val:ℝ)) -
        ((19-2*(t.val:ℝ))^3-55*(19-2*(t.val:ℝ))) - 36*(-1:ℝ)^t.val +
        1680 + 480*(19-2*(t.val:ℝ)) - 48*(-1:ℝ)^t.val := by
      exact_mod_cast hh.2
    linarith

theorem correlation {ι : Type*} (s : Finset ι) (w x y a : ι → ℝ)
    {β R : ℝ} (hw : ∀ i ∈ s, 0 ≤ w i) (total : ∑ i ∈ s, w i = 1)
    (ht : ∀ i ∈ s, ∃ t : Fin 20, x i = 19-2*(t.val:ℝ) ∧ y i = (-1:ℝ)^t.val)
    (ha : ∀ i ∈ s, a i = 0 ∨ a i = 1)
    (m1 : 0 ≤ ∑ i ∈ s, w i * x i)
    (m2 : ∑ i ∈ s, w i * ((x i)^2-19) = 342*R)
    (m3 : 0 ≤ ∑ i ∈ s, w i * ((x i)^3-55*x i))
    (m19 : 0 ≤ ∑ i ∈ s, w i * y i)
    (cut : ∑ i ∈ s, w i * a i * (19+x i) = 76*β)
    (parity : ∑ i ∈ s, w i * a i * (x i-19*y i) ≤ 0) :
    ∑ i ∈ s, w i * a i ≤ 9/176 + 54/11 * β + 171/176 * R := by
  have hh : ∀ i ∈ s, 140448*(w i*a i) ≤
      7182*w i+399*(w i*((x i)^2-19))-1710*(w i*x i)-19*(w i*((x i)^3-55*x i))-684*(w i*y i)+
        (9072*(w i*a i*(19+x i))+48*(w i*a i*(x i-19*y i))) := by
    intro i hi
    obtain ⟨t,htx,hty⟩ := ht i hi
    linarith only [mul_le_mul_of_nonneg_left (distance t htx hty (ha i hi)) (hw i hi)]
  have h := sum_le_sum hh
  rw [← mul_sum, sum_add_distrib, sum_add_distrib, ← mul_sum, ← mul_sum,
    sum_sub_distrib, sum_sub_distrib, sum_sub_distrib, sum_add_distrib, ← mul_sum,
    ← mul_sum, ← mul_sum, ← mul_sum, ← mul_sum] at h
  linarith

theorem nineteen {p R β : ℝ} (lb : 1/25 < β) (scale : 6215/1000*β ≤ p)
    (hc : p ≤ 9/176 + 54/11*β + 171/176*R) : 1/900 < R := by
  linarith

theorem tangent {t : ℝ} (ht : t ≤ 1) :
    4779/4000 - 567/400*(1+t) ≤ (1-t)*(t-1/10)^2 := by
  linarith only [mul_nonneg (sq_nonneg (t+7/20)) (show 0 ≤ 19/10 - t by linarith)]

theorem compression {a p β X z : ℝ} (lb : 1/25 < β) (scale : 6215/1000*β ≤ p)
    (hc : 4779/4000*p-567/100*β ≤ 1/100 + 6/5*X)
    (ha : a ≤ 1) (he : X ≤ a) (hm : X ≤ a*z + (1-a)/19*(1-z)) :
    1204297/24000000 < X ∧ X ≤ z := by
  have hx : 1204297/24000000 < X := by linarith
  refine ⟨hx, ?_⟩
  by_contra! h
  linarith only [hm, mul_pos (sub_pos.mpr h) (show 0 < a-(1-a)/19 by linarith),
    mul_nonneg (sub_nonneg.mpr ha) (show 0 ≤ X-(1-X)/19 by linarith)]

end Erdos.P23.Signs
