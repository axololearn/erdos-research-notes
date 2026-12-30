module
public import Mathlib.Data.Set.Basic
public import Mathlib.Data.Nat.Basic

/-! Translations of a consecutive band in subset sums. This does not encode
    the divisor enumeration. All intervals are half-open. -/
@[expose] public section
namespace Erdos.P470

def Band (C : Set ℕ) (a t : ℕ) : Prop :=
  ∀ z, a ≤ z → z < a+t → z ∈ C

def Dense (B : Set ℕ) (s g : ℕ) : Prop :=
  s ∈ B ∧ ∀ x, x < s → ∃ b ∈ B, b ≤ x ∧ x < b+g

def Adjacent (B : Set ℕ) : Prop :=
  ∀ b ∈ B, (b+1 ∈ B ∨ ∃ c ∈ B, b = c+1)

theorem tile {B C : Set ℕ} {a p t g s : ℕ}
    (hp : 0 < p) (bs : Dense B s g) (h : p*g ≤ t)
    (each : ∀ b ∈ B, Band C (a+p*b) t) : Band C a (t+p*s) := by
  intro z lo hi
  by_cases hz : a+p*s ≤ z
  · exact each s bs.1 z hz (by omega)
  have hy : (z-a)/p < s := (Nat.div_lt_iff_lt_mul hp).mpr (by
    rw [Nat.mul_comm s p]
    omega)
  obtain ⟨b,hb,h1,h2⟩ := bs.2 _ hy
  have h3 := (Nat.le_div_iff_mul_le hp).mp h1
  have h4 := (Nat.div_lt_iff_lt_mul hp).mp h2
  rw [Nat.mul_comm b p] at h3
  rw [Nat.mul_comm (b+g) p,Nat.mul_add] at h4
  exact each b hb z (by omega) (by omega)

theorem join {C : Set ℕ} {u t v : ℕ}
    (h : v ≤ t) (h₁ : Band C u t) (h₂ : Band C (u+v) t) :
    Band C u (t+v) := by
  intro z lo hi
  by_cases hz : u+v ≤ z
  · exact h₂ z hz (by omega)
  exact h₁ z lo (by omega)

theorem single {B C : Set ℕ} {a p t g s m : ℕ}
    (hp : 0 < p) (bs : Dense B s g)
    (first : ∀ b ∈ B, Band C (a+p*b) t)
    (second : ∀ b ∈ B, Band C (a+p*b+m) t)
    (gap : p*g ≤ t) (link : m ≤ t+p*s) :
    Band C a (t+p*s+m) := by
  refine join link (tile hp bs gap first) (tile hp bs gap ?_)
  intro b hb
  rw [show a+m+p*b = a+p*b+m by omega]
  exact second b hb

theorem double {B C : Set ℕ} {a p t g s m : ℕ}
    (hp : 0 < p) (bs : Dense B s g) (nb : Adjacent B)
    (first : ∀ b ∈ B, Band C (a+p*b) t)
    (second : ∀ b ∈ B, Band C (a+p*b+m) t)
    (small : p ≤ t) (reach : m ≤ t+p) (gap : p*g ≤ t+m) :
    Band C a (t+p*s+m) := by
  rw [show t+p*s+m = t+m+p*s by omega]
  refine tile hp bs gap ?_
  intro b hb z lo hi
  by_cases z1 : z < a+p*b+t
  · exact first b hb z lo z1
  by_cases z2 : a+p*b+m ≤ z
  · exact second b hb z z2 (by omega)
  rcases nb b hb with hn|⟨c,hc,rfl⟩
  · specialize first (b+1) hn
    rw [Nat.mul_succ] at first
    exact first z (by omega) (by omega)
  · rw [Nat.mul_succ] at z1 z2
    exact second c hc z (by omega) (by omega)

theorem advance {S L q W : ℕ} (pos : 1 ≤ L) (hq : 1 ≤ q)
    (cert : 2*L ≤ S) (h : q*S ≤ W) :
    q*(S-2*L+1) ≤ W-2*L+1 := by
  have h₁ : 2*L-1 ≤ q*(2*L-1) := Nat.le_mul_of_pos_left _ hq
  have h₂ : q*(S-2*L+1)+q*(2*L-1) = q*S := by
    rw [←Nat.left_distrib, show S-2*L+1+(2*L-1) = S by omega]
  omega

theorem upper {A B p : ℕ} (h : A < 2*B) (hp : 0 < p)
    (abundant : 2*B*(p-1) < A*p) : p ≤ (2*B-1)/(2*B-A) := by
  rw [Nat.le_div_iff_mul_le (by omega : 0 < 2*B-A)]
  rw [Nat.mul_comm p, Nat.sub_mul]
  have he : 2*B*(p-1) + 2*B = 2*B*p := by
    conv_rhs => rw [show p = (p-1)+1 by omega, Nat.mul_succ]
  omega

theorem lower {a m L p : ℕ} (h : a < 2*m) (hl : L ≤ a)
    (hc : p ≤ (a-L)/(2*m-a)) : 2*m*p+L ≤ a*(p+1) := by
  rw [Nat.le_div_iff_mul_le (by omega : 0 < 2*m-a),Nat.mul_comm p,
    Nat.sub_mul] at hc
  rw [Nat.mul_succ]
  omega

end Erdos.P470
