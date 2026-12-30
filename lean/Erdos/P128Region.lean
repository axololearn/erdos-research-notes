module
public import Erdos.P128Local

/-! A sparse selection in the region outside the independent set and its neighbours. -/
@[expose] public section
namespace Erdos.P128.Region
open Finset Erdos.P128.Local

variable {V : Type*} [Fintype V] [Nonempty V]
variable (A : V → V → ℝ) (w : V → ℝ)

/-- The input is the entire available region.  It can be scaled down
before invoking the local-degree bound. -/
theorem extract (ha : ∀ i j, A i j = A j i)
    (hA : ∀ i j, 0 ≤ A i j ∧ A i j ≤ 1)
    (ht : ∀ i j k, A i j * A i k * A j k = 0)
    (hp : ∀ i, 0 < w i)
    {D t r : ℝ} (hw : t+r ≤ ∑ i, w i)
    (hD : D ≤ t+r) (hdeg : ∀ i, deg A w i ≤ D)
    (hpos : 0 < t) (hr : 0 ≤ r) (hb : r ≤ D) (hs : 2*r ≤ t) :
    ∃ u : V → ℝ, (∀ i, 0 ≤ u i ∧ u i ≤ w i) ∧ ∑ i, u i = t ∧
      volume A u ≤ D*(t-r) := by
  let s := t+r
  let M := ∑ i, w i
  have hsp : 0 < s := add_pos_of_pos_of_nonneg hpos hr
  have hmp : 0 < M := hsp.trans_le hw
  let y := fun i => w i / M
  have hy : ∑ i, y i = 1 := by
    unfold y
    simp only [div_eq_mul_inv, ← sum_mul]
    rw [← div_eq_mul_inv]
    exact div_self hmp.ne'
  have hd : ∀ i, deg A y i ≤ D/s := by
    intro i
    have he : deg A y i = deg A w i/M := by
      unfold deg y
      simp only [div_eq_mul_inv, sum_mul]
      exact sum_congr rfl fun _ _ => by ring
    rw [he]
    apply le_trans ((div_le_div_of_nonneg_right (hdeg i) hmp.le))
    exact div_le_div_of_nonneg_left (hr.trans hb) hsp hw
  have hsl : 3 * (r/s) ≤ 1 := by
    rw [← mul_div_assoc, div_le_one hsp]
    unfold s
    linarith
  obtain ⟨v,hv,hsum,hcost,_⟩ := sparse A y ha hA ht hy (fun i => div_pos (hp i) hmp)
    ((div_le_one hsp).mpr hD) hd (div_nonneg hr hsp.le)
    (div_le_div_of_nonneg_right hb hsp.le) hsl
  refine ⟨fun i => s*v i,?_,?_,?_⟩
  · intro i
    refine ⟨mul_nonneg hsp.le (hv i).1,?_⟩
    calc
      _ ≤ M*v i := mul_le_mul_of_nonneg_right hw (hv i).1
      _ ≤ M*(w i/M) := mul_le_mul_of_nonneg_left (hv i).2 hmp.le
      _ = w i := mul_div_cancel₀ _ hmp.ne'
  · rw [← mul_sum,hsum,mul_sub,mul_one,mul_div_cancel₀ _ hsp.ne']
    exact add_sub_cancel_right _ _
  · have hv' : volume A (fun i => s*v i) = s^2 * volume A v := by
      simp only [volume, deg, mul_sum]
      refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
      ring
    rw [hv']
    apply (mul_le_mul_of_nonneg_left hcost (sq_nonneg s)).trans
    apply le_of_eq
    field_simp
    unfold s
    ring

theorem expansion (ha : ∀ i j, A i j = A j i)
    (hA : ∀ i j, 0 ≤ A i j ∧ A i j ≤ 1)
    (ht : ∀ i j k, A i j * A i k * A j k = 0)
    (hp : ∀ i, 0 < w i)
    {u α d : ℝ} (hu : u < 1/2) (huα : u ≤ α) (hα : α ≤ 1/2)
    (hd : d ≤ 1/2) (hw : 1-u-d ≤ ∑ i, w i)
    (hdeg : ∀ i, deg A w i ≤ α-u)
    (hcost : (α-u)*max (max (1/2-α) (d-u)) ((1/2-u)/2) ≤ 1/25) :
    ∃ z : V → ℝ, (∀ i, 0 ≤ z i ∧ z i ≤ w i) ∧ ∑ i, z i = 1/2-u ∧
      volume A z ≤ 1/25 := by
  let r := min (min (1/2-d) (α-u)) ((1/2-u)/2)
  have h0 : 0 ≤ r := le_min (le_min (by linarith) (by linarith)) (by linarith)
  have h1 : r ≤ 1/2-d := (min_le_left _ _).trans (min_le_left _ _)
  have h2 : r ≤ α-u := (min_le_left _ _).trans (min_le_right _ _)
  have h3 : r ≤ (1/2-u)/2 := min_le_right _ _
  obtain ⟨z,hz,hs,hv⟩ := extract A w ha hA ht hp
    (show 1/2-u+r ≤ ∑ i, w i by linarith) (by linarith : α-u ≤ 1/2-u+r)
    hdeg (by linarith) h0 h2 (by linarith)
  refine ⟨z,hz,hs,hv.trans (le_trans (mul_le_mul_of_nonneg_left ?_ (sub_nonneg.mpr huα)) hcost)⟩
  rw [sub_le_comm]
  refine le_min (le_min ?_ ?_) ?_
  · linarith [le_max_right (1/2-α) (d-u),
      le_max_left (max (1/2-α) (d-u)) ((1/2-u)/2)]
  · linarith [le_max_left (1/2-α) (d-u),
      le_max_left (max (1/2-α) (d-u)) ((1/2-u)/2)]
  · linarith [le_max_right (max (1/2-α) (d-u)) ((1/2-u)/2)]

end Erdos.P128.Region
