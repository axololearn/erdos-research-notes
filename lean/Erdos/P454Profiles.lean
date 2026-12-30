module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Pointwise corrections and the two finite counters for symmetric gaps. -/
@[expose] public section
namespace Erdos.P454Profiles

def arc (a T : ℕ → ℤ) (j r : ℕ) : ℤ :=
  a j + r + T j * r * ((r : ℤ) + 1) / 2

theorem arc_diff (a T : ℕ → ℤ) (j r : ℕ) :
    arc a T j (r+1) = arc a T j r + 1 + T j * ((r : ℤ) + 1) := by
  unfold arc
  push_cast
  have e : T j * ((r : ℤ)+1) * ((r : ℤ)+1+1) =
      T j * r * ((r : ℤ)+1) + 2 * (T j * ((r : ℤ)+1)) := by ring
  rw [e]
  omega

def Exc (a T : ℕ → ℤ) (n : ℕ) : Prop :=
  2 ≤ n ∧ ∀ s : ℕ, 0 < s → s < n → 2*a n + T n < a (n-s) + a (n+s)

def Allowed (a T : ℕ → ℤ) (i : ℕ) (v : ℤ) : Prop :=
  v = a i ∨ ∃ j r, Exc a T j ∧ i = j+r ∧ v = arc a T j r

structure Lower (a T b : ℕ → ℤ) : Prop where
  attained : ∀ i, Allowed a T i (b i)
  below : ∀ i v, Allowed a T i v → b i ≤ v
theorem increasing {a T b : ℕ → ℤ} (h : Lower a T b)
    (ha : ∀ i, a i < a (i+1)) (ht : ∀ j, 1 ≤ T j) (i : ℕ) :
    b i < b (i+1) := by
  have ai := h.below i (a i) (Or.inl rfl)
  have grow := ha i
  rcases h.attained (i+1) with eq|⟨j, r, exc, pos, eq⟩
  · omega
  cases r with
  | zero =>
      have e : j = i+1 := by omega
      subst j
      simp [arc] at eq
      omega
  | succ r =>
      have hi := h.below i _ (Or.inr ⟨j, r, exc, by omega, rfl⟩)
      rw [arc_diff] at eq
      have hp := mul_pos (show 0 < T j by linarith [ht j])
        (show 0 < (r : ℤ) + 1 by omega)
      linarith

theorem capped {a T b : ℕ → ℤ} (h : Lower a T b)
    (ha : ∀ i, a i < a (i+1)) (ht : Monotone T) {i : ℕ} (hi : 2 ≤ i) :
    ¬ Exc b T i := by
  rintro ⟨_,fail⟩
  have low := fun x => h.below x (a x) (Or.inl rfl)
  have one := fail 1 (by decide) (by omega)
  by_cases eq : b i = a i
  · have exc : Exc a T i := by
      refine ⟨hi, fun s hs hsi => ?_⟩
      linarith [fail s hs hsi, low (i-s), low (i+s)]
    have prev := ha (i-1)
    rw [show i-1+1=i by omega] at prev
    have nxt := h.below (i+1) _ (Or.inr ⟨i,1,exc,rfl,rfl⟩)
    simp [arc] at nxt
    have := low (i-1)
    omega
  rcases h.attained i with e|⟨j,r,ex,atIndex,hit⟩
  · contradiction
  cases r with
  | zero =>
      simp at atIndex
      subst j
      simp [arc] at hit
      contradiction
  | succ r =>
      have left := h.below (i-1) _ (Or.inr ⟨j,r,ex,by omega,rfl⟩)
      have right := h.below (i+1) _ (Or.inr ⟨j,r+1+1,ex,by omega,rfl⟩)
      rw [arc_diff] at right
      rw [arc_diff] at hit right
      push_cast at hit right
      linarith [ht (show j ≤ i by omega)]

private theorem partial_min (a T : ℕ → ℤ) (i n : ℕ) :
    ∃ v, Allowed a T i v ∧ v ≤ a i ∧
      ∀ j r, j < n → Exc a T j → i = j+r → v ≤ arc a T j r := by
  induction n with
  | zero => exact ⟨_, Or.inl rfl, le_rfl, fun _ _ h => by omega⟩
  | succ n ih =>
    obtain ⟨v, ok, bound, small⟩ := ih
    by_cases he : Exc a T n ∧ n ≤ i ∧ arc a T n (i-n) < v
    · refine ⟨_, Or.inr ⟨n, i-n, he.1, by omega, rfl⟩,
          le_trans (le_of_lt he.2.2) bound, ?_⟩
      intro j r hj _ex eq
      rcases lt_or_eq_of_le (show j ≤ n by omega) with h|h
      · exact le_trans (le_of_lt he.2.2) (small j r h _ex eq)
      · subst j
        rw [show i-n=r by omega]
    · refine ⟨v, ok, bound, ?_⟩
      intro j r hj ex eq
      rcases lt_or_eq_of_le (show j ≤ n by omega) with h|h
      · exact small j r h ex eq
      · subst j
        by_contra! h
        exact he ⟨ex, by omega, by rw [show i-n=r by omega]; exact h⟩

theorem exists_profile (a T : ℕ → ℤ) (ha : ∀ i, a i < a (i+1))
    (ht : ∀ j, 1 ≤ T j) (ht' : Monotone T) :
    ∃ b, Lower a T b ∧ (∀ i, b i < b (i+1)) ∧
      (∀ i, b i ≤ a i) ∧ b 0 = a 0 ∧ ∀ i, ¬Exc b T i := by
  let b := fun i => Classical.choose (partial_min a T i (i+1))
  have spec := fun i => Classical.choose_spec (partial_min a T i (i+1))
  have low : Lower a T b := by
    refine ⟨fun i => (spec i).1, ?_⟩
    rintro i v (rfl|⟨j,r,ex,eq,rfl⟩)
    · exact (spec i).2.1
    · exact (spec i).2.2 j r (by omega) ex eq
  refine ⟨b, low, increasing low ha ht, fun i => (spec i).2.1, ?_, ?_⟩
  · rcases low.attained 0 with h|⟨j,r,ex,eq,_⟩
    · exact h
    · have := ex.1
      omega
  · intro i ex
    exact capped low ha ht' ex.1 ex

/-- L and R count selected terms at left and right, with R including the
    initial t slots. The hypotheses encode their order-statistic property. -/
theorem race (l r L R : ℕ → ℕ) (j t : ℕ) (hj : 1 ≤ j)
    (lp : ∀ i, 1 ≤ i → i ≤ j → 0 < l i)
    (ll : ∀ i, 1 ≤ i → i ≤ j → l i ≤ l j)
    (lc : ∀ u i, 1 ≤ i → i ≤ j → (i ≤ L u ↔ l i ≤ u))
    (rc : ∀ u i, 1 ≤ i → i ≤ j → (i ≤ R u ↔ r i ≤ u+t)) :
    (∀ i, 1 ≤ i → i ≤ j → l i + t ≤ r i) ↔
      R 0 = 0 ∧ ∀ u, 1 ≤ u → u < l j → R u ≤ L u := by
  constructor
  · intro h
    constructor
    · by_contra! hn
      have h1 := (rc 0 1 le_rfl hj).mp (by omega)
      have h2 := h 1 le_rfl hj
      have h3 := lp 1 le_rfl hj
      omega
    intro u _ hu
    by_contra! bad
    have he := (lc u j hj le_rfl).not.mpr (show ¬l j ≤ u by omega)
    have hi : L u + 1 ≤ j := by omega
    have hp : 1 ≤ L u + 1 := by omega
    have hr := (rc u _ hp hi).mp bad
    have hq := h _ hp hi
    have hw := (lc u _ hp hi).mpr (by omega)
    omega
  · rintro ⟨empty,cmp⟩ i hi hi'
    by_contra! bad
    have hr := (rc (r i - t) i hi hi').mpr (by omega)
    have pos : 1 ≤ r i - t := by
      by_contra! hn
      rw [show r i - t = 0 by omega, empty] at hr
      omega
    have last := ll i hi hi'
    have hw := (lc (r i - t) i hi hi').mp (le_trans hr (cmp _ pos (by omega)))
    omega

end Erdos.P454Profiles
