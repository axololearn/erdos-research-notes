module
public import Erdos.P153Bits

/-!
Gap energy of a finite sumset and disjoint bands in arcos.md §1.
Positions are unit half-open intervals. At a sum s we count all positions
starting at s and ending strictly before the next sum. This convention gives
exactly the distance between consecutive sums by width_consecutive.
-/
@[expose] public section
namespace Erdos.P153
open Finset

def low (A : Finset ℕ) (b : ℕ) := A.filter fun a => a < b
def sums (A : Finset ℕ) := (A ×ˢ A).image fun z => z.1 + z.2
def strip (a b : ℕ) := range b \ range a

theorem mem_strip {x a b : ℕ} : x ∈ strip a b ↔ a ≤ x ∧ x < b := by
  simp [strip, and_comm]

theorem card_strip {a b : ℕ} : (strip a b).card = b - a := by
  by_cases h : a ≤ b
  · rw [strip, card_sdiff_of_subset (range_mono h), card_range, card_range]
  · have he : strip a b = ∅ := by
      ext x
      simp only [mem_strip, notMem_empty, iff_false]
      omega
    rw [he, card_empty]
    omega

def leftEnd (S : Finset ℕ) (x : ℕ) :=
  (insert 0 (low S (x+1))).max' (by simp)

theorem leftEnd_spec {S : Finset ℕ} (hz : 0 ∈ S) (x : ℕ) :
    leftEnd S x ∈ S ∧ leftEnd S x ≤ x ∧ ∀ s ∈ S, s ≤ x → s ≤ leftEnd S x := by
  have eq : insert 0 (low S (x+1)) = low S (x+1) :=
    insert_eq_of_mem (mem_filter.mpr ⟨hz,by omega⟩)
  have hh : leftEnd S x ∈ low S (x+1) := by
    rw [← eq]
    exact max'_mem _ _
  have h := mem_filter.mp hh
  refine ⟨h.1, Nat.le_of_lt_succ h.2, ?_⟩
  intro s hs le
  exact le_max' _ _ (mem_insert_of_mem (mem_filter.mpr ⟨hs, by omega⟩))

def width (S : Finset ℕ) (a b s : ℕ) :=
  ((strip a b).filter fun x => leftEnd S x = s).card

def energy (S : Finset ℕ) (a b : ℕ) :=
  ∑ s ∈ S, width S a b s ^ 2

theorem width_consecutive {S : Finset ℕ} {s t D : ℕ} (hz : 0 ∈ S)
    (hs : s ∈ S) (ht : t ∈ S) (hlt : s < t) (hD : t ≤ D)
    (hadj : ∀ u ∈ S, s < u → t ≤ u) :
    width S 0 D s = t-s := by
  have eq : ((strip 0 D).filter fun x => leftEnd S x = s) = strip s t := by
    ext x
    rw [mem_filter, mem_strip, mem_strip]
    obtain ⟨hm, hx, hb⟩ := leftEnd_spec hz x
    constructor
    · rintro ⟨_,e⟩
      have h := hb t ht
      omega
    · rintro ⟨lo,up⟩
      have h := hb s hs lo
      have h' := hadj _ hm
      omega
  rw [width, eq, card_strip]

theorem width_max {S : Finset ℕ} {D : ℕ} (hz : 0 ∈ S) : width S 0 D D = 0 := by
  apply card_eq_zero.mpr
  ext x
  simp only [mem_filter, mem_strip, notMem_empty, iff_false]
  have h := (leftEnd_spec hz x).2.1
  omega

theorem width_join {S : Finset ℕ} {a b c : ℕ} (ab : a ≤ b) (bc : b ≤ c) (s : ℕ) :
    width S a c s = width S a b s + width S b c s := by
  have he : strip a c = strip a b ∪ strip b c := by
    ext x
    simp only [mem_union, mem_strip]
    omega
  unfold width
  rw [he, filter_union]
  apply card_union_of_disjoint
  apply disjoint_left.mpr
  intro x h k
  have h1 := mem_strip.mp (mem_filter.mp h).1
  have h2 := mem_strip.mp (mem_filter.mp k).1
  omega

theorem energy_join {S : Finset ℕ} {a b c : ℕ} (ab : a ≤ b) (bc : b ≤ c) :
    energy S a b + energy S b c ≤ energy S a c := by
  unfold energy
  rw [← sum_add_distrib]
  refine sum_le_sum fun s _ => ?_
  rw [width_join ab bc, add_sq]
  omega

theorem two_prod (a b : ℕ) : 2*(a*b) ≤ a^2 + b^2 := by
  have step (x y : ℕ) (h : x ≤ y) : 2*(x*y) ≤ x^2 + y^2 := by
    obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le h
    calc
      _ ≤ 2*(x*(x+t)) + t^2 := Nat.le_add_right _ _
      _ = _ := by ring
  rcases Nat.le_total a b with h | h
  · exact step a b h
  · rw [Nat.mul_comm a, Nat.add_comm]
    exact step b a h

theorem cauchy_nat {X : Type} (T : Finset X) (f : X → ℕ) :
    (∑ x ∈ T, f x)^2 ≤ T.card * (∑ x ∈ T, f x ^ 2) := by
  have h : (∑ x ∈ T, ∑ y ∈ T, 2*(f x * f y)) ≤
      (∑ x ∈ T, ∑ y ∈ T, ((f x)^2+(f y)^2)) :=
    sum_le_sum fun x _ => sum_le_sum fun y _ => two_prod _ _
  simp only [← mul_sum, ← sum_mul, sum_add_distrib, sum_const, nsmul_eq_mul, Nat.cast_id] at h
  rw [sq]
  omega

theorem band_cauchy {S : Finset ℕ} (hz : 0 ∈ S) (a b : ℕ) :
    (b-a)^2 ≤ (low S b).card * energy S a b := by
  have eq : (∑ s ∈ low S b, width S a b s) = b-a := by
    have he : ((strip a b).filter fun x => leftEnd S x ∈ low S b) = strip a b := by
      apply filter_true_of_mem
      intro x hx
      obtain ⟨hm, h, _⟩ := leftEnd_spec hz x
      exact mem_filter.mpr ⟨hm, lt_of_le_of_lt h (mem_strip.mp hx).2⟩
    unfold width
    rw [sum_card_fiberwise_eq_card_filter, he, card_strip]
  calc
    _ = (∑ s ∈ low S b, width S a b s)^2 := by rw [eq]
    _ ≤ _ := le_trans (cauchy_nat _ _) (Nat.mul_le_mul_left _
      (sum_le_sum_of_subset (filter_subset _ _)))

theorem sums_zero {A : Finset ℕ} (hz : 0 ∈ A) : 0 ∈ sums A :=
  mem_image.mpr ⟨(0,0), mem_product.mpr ⟨hz,hz⟩, rfl⟩

theorem low_sums (A : Finset ℕ) (b : ℕ) :
    (low (sums A) b).card ≤ (low A b).card^2 := by
  have sub : low (sums A) b ⊆ sums (low A b) := by
    intro x hx
    obtain ⟨hs,hb⟩ := mem_filter.mp hx
    obtain ⟨⟨u,v⟩,hp,rfl⟩ := mem_image.mp hs
    obtain ⟨hu,hv⟩ := mem_product.mp hp
    change u + v < b at hb
    exact mem_image.mpr ⟨(u,v),mem_product.mpr
      ⟨mem_filter.mpr ⟨hu, by omega⟩,mem_filter.mpr ⟨hv, by omega⟩⟩, rfl⟩
  rw [sq, ← card_product]
  exact le_trans (card_le_card sub) card_image_le

theorem band_cost {A : Finset ℕ} {p C L : ℕ} (hz : 0 ∈ A) (hL : 0 < L)
    (h : p * (low A (2*L)).card ≤ C*L) :
    p^2 ≤ C^2 * energy (sums A) L (2*L) := by
  have hc := band_cauchy (sums_zero hz) L (2*L)
  rw [show 2*L-L=L by omega] at hc
  apply Nat.le_of_mul_le_mul_right _ (show 0 < L^2 from Nat.pow_pos hL)
  calc
    _ ≤ p^2 * ((low A (2*L)).card^2 * energy (sums A) L (2*L)) := by
      apply Nat.mul_le_mul_left
      exact le_trans hc (Nat.mul_le_mul_right _ (low_sums _ _))
    _ = (p * (low A (2*L)).card)^2 * energy (sums A) L (2*L) := by ring
    _ ≤ (C*L)^2 * energy (sums A) L (2*L) := Nat.mul_le_mul_right _
      (Nat.pow_le_pow_left h _)
    _ = _ := by ring

theorem bands {A : Finset ℕ} {p C L : ℕ} (hz : 0 ∈ A) (hL : 0 < L) (t : ℕ)
    (h : ∀ i < t, p * (low A (2*(2^i*L))).card ≤ C*(2^i*L)) :
    t*p^2 ≤ C^2 * energy (sums A) 0 (2^t*L) := by
  induction t with
  | zero => simp
  | succ t ih =>
    have h1 := ih (fun i hi => h i (by omega))
    have hp := band_cost hz (Nat.mul_pos (Nat.pow_pos (by decide : 0 < 2)) hL)
      (h t (by omega))
    rw [Nat.succ_mul, pow_succ' 2, mul_assoc 2]
    refine le_trans (Nat.add_le_add h1 hp) ?_
    rw [← mul_add]
    exact Nat.mul_le_mul_left _ (energy_join (by omega) (by omega))

theorem bands_full {A : Finset ℕ} {p C L D t : ℕ} (hz : 0 ∈ A) (hL : 0 < L)
    (hD : 2^t * L ≤ D)
    (h : ∀ i < t, p * (low A (2*(2^i*L))).card ≤ C*(2^i*L)) :
    t*p^2 ≤ C^2 * energy (sums A) 0 D := by
  apply le_trans (bands hz hL t h)
  apply Nat.mul_le_mul_left
  exact le_trans (Nat.le_add_right _ _) (energy_join (Nat.zero_le _) hD)

end Erdos.P153
