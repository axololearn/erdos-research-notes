module
public import Erdos.P461Model

/-! GCD of labels after jumps and weighted marginals along divisor progressions. -/
@[expose] public section
namespace Erdos.P461Jump
open Finset

theorem endpoints {x y z a b h k q : ℕ}
    (left : x ∣ y) (right : x ∣ z)
    (low : y ∣ x*a) (high : z ∣ x*b)
    (shift : b = a+h) (back : q = a + k)
    (rel : h ∣ k*k) (hc : Nat.Coprime q k) :
    Nat.gcd y z = x := by
  have ha : Nat.Coprime a k := by
    rw [back] at hc
    exact (Nat.coprime_add_mul_left_left a k 1).mp (by simpa using hc)
  have hh := Nat.Coprime.coprime_dvd_right rel (ha.mul_right ha)
  have hab : Nat.Coprime a b := by
    rw [shift]
    exact (Nat.coprime_self_add_right).2 hh
  apply Nat.dvd_antisymm _ (Nat.dvd_gcd left right)
  have d := Nat.dvd_gcd ((Nat.gcd_dvd_left y z).trans low)
    ((Nat.gcd_dvd_right y z).trans high)
  rwa [Nat.gcd_mul_left, hab.gcd_eq_one, Nat.mul_one] at d

theorem symmetric {x y z a k q : ℕ}
    (left : x ∣ y) (right : x ∣ z)
    (low : y ∣ x*a) (high : z ∣ x*(q + 2*k))
    (back : q = a + 2*k) (hc : Nat.Coprime q (2*k)) :
    Nat.gcd y z = x :=
  endpoints left right low high (h := 4*k) (by omega) back
    ⟨k, by ring⟩ hc

theorem consecutive {x y z a k q : ℕ}
    (left : x ∣ y) (right : x ∣ z)
    (low : y ∣ x*a) (high : z ∣ x*(a + k))
    (step : (∃ m, q = a + k*m) ∨ (∃ m, a = q + k*m))
    (hc : Nat.Coprime q k) :
    Nat.gcd y z = x := by
  have ha : Nat.Coprime a k := by
    rcases step with ⟨m,rfl⟩ | ⟨m,rfl⟩
    · exact (Nat.coprime_add_mul_left_left _ _ _).mp hc
    · exact (Nat.coprime_add_mul_left_left _ _ _).mpr hc
  exact endpoints left right low high rfl rfl (dvd_mul_right _ _)
    (by simpa using (Nat.coprime_add_mul_left_left a k 1).mpr ha)

theorem rows {ι : Type*} (S : Finset ι) (m : ι → ℕ) (T : ℕ)
    (J W : ℕ → ℝ) (h : ∀ n, ∑ d ∈ n.divisors, J d = W n)
    (pos : ∀ i ∈ S, 0 < m i) (small : ∀ i ∈ S, m i ≤ T) :
    ∑ d ∈ Icc 1 T, ∑ i ∈ S, (if d ∣ m i then J d else 0) =
    ∑ i ∈ S, W (m i) := by
  rw [sum_comm]
  refine sum_congr rfl ?_
  intro i hi
  rw [← h, ← sum_filter]
  congr 1
  ext d
  rw [mem_filter,mem_Icc,Nat.mem_divisors]
  have p := pos i hi
  exact ⟨fun e => ⟨e.2,p.ne'⟩, fun e =>
    ⟨⟨Nat.pos_of_dvd_of_pos e.1 p,(Nat.le_of_dvd p e.1).trans (small i hi)⟩, e.1⟩⟩

theorem deviation {ι : Type*} (S : Finset ι) (p q r : ι → ℝ)
    (hp : ∀ i ∈ S, r i ≤ p i) (hq : ∀ i ∈ S, r i ≤ q i) :
    ∑ i ∈ S, |p i-q i| ≤ (∑ i ∈ S, p i) + (∑ i ∈ S, q i) -
      2 * ∑ i ∈ S, r i := by
  rw [← sum_add_distrib, mul_sum, ← sum_sub_distrib]
  refine sum_le_sum fun i hi => abs_le.mpr ?_
  constructor <;> linarith [hp i hi,hq i hi]

end Erdos.P461Jump
