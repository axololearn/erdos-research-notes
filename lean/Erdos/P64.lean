module
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Basic

/-! In a bipartite graph adjoining one edge within one side creates no new
even simple cycle. Degrees are dealt with in P64Defects. -/

@[expose] public section
namespace Erdos.P64

abbrev Graph (V : Type*) := V → Finset V
variable {V : Type*}

structure Simple (G : Graph V) : Prop where
  loop : ∀ v, v ∉ G v
  symm : ∀ u v, v ∈ G u → u ∈ G v

def Paint (G : Graph V) (c : V → Bool) : Prop :=
  ∀ u v, v ∈ G u → c u ≠ c v

structure Circuit (G : Graph V) (p : ℕ → V) (n : ℕ) : Prop where
  close : p n = p 0
  edges : ∀ i, i < n → p (i+1) ∈ G (p i)
  inj : ∀ i j, i < n → j < n → p i = p j → i = j

def Safe (G : Graph V) : Prop :=
  ∀ k : ℕ, 2 ≤ k → ∀ p, ¬Circuit G p (2^k)

theorem Circuit.edge_once {G : Graph V} {p : ℕ → V} {n : ℕ}
    (h : Circuit G p n) (hn : 3 ≤ n) {x y : V} {i j : ℕ} (hi : i < n) (hj : j < n)
    (ei : (p i = x ∧ p (i+1) = y) ∨ (p i = y ∧ p (i+1) = x))
    (ej : (p j = x ∧ p (j+1) = y) ∨ (p j = y ∧ p (j+1) = x)) : i = j := by
  have succ : ∀ a b, a < n → b < n → p (a+1) = p b →
      (a+1 = b ∨ (a+1 = n ∧ b = 0)) := by
    intro a b ha hb e
    by_cases ha' : a+1 = n
    · rw [ha', h.close] at e
      exact Or.inr ⟨ha', (h.inj 0 b (by omega) hb e).symm⟩
    exact Or.inl (h.inj _ _ (by omega) hb e)
  rcases ei with ⟨h1,h2⟩|⟨h1,h2⟩ <;> rcases ej with ⟨h3,h4⟩|⟨h3,h4⟩
  · exact h.inj _ _ hi hj (h1.trans h3.symm)
  · have := succ i j hi hj (h2.trans h3.symm)
    have := succ j i hj hi (h4.trans h1.symm)
    omega
  · have := succ i j hi hj (h2.trans h3.symm)
    have := succ j i hj hi (h4.trans h1.symm)
    omega
  · exact h.inj _ _ hi hj (h1.trans h3.symm)

theorem colour_run (f : ℕ → Bool) (a b : ℕ) (hab : a ≤ b)
    (h : ∀ j, a ≤ j → j < b → f j ≠ f (j+1)) :
    (f a = f b ↔ a % 2 = b % 2) := by
  induction b, hab using Nat.le_induction with
  | base => simp
  | succ b ab ih =>
    have e := ih (fun j l u => h j l (by omega))
    have d := h b ab (by omega)
    cases ea : f a <;> cases eb : f b <;> cases en : f (b+1) <;>
      simp [ea, eb, en] at e d ⊢ <;> omega

variable [DecidableEq V]
def join (G : Graph V) (x y v : V) : Finset V :=
  if v = x then insert y (G v) else if v = y then insert x (G v) else G v

theorem mem_join {G : Graph V} {x y u v : V} (ne : x ≠ y) :
    v ∈ join G x y u ↔ v ∈ G u ∨ (u = x ∧ v = y) ∨ (u = y ∧ v = x) := by
  by_cases ux : u = x
  · simp [join, ux, ne, or_comm]
  by_cases uy : u = y
  · simp [join, uy, Ne.symm ne, or_comm]
  simp [join, ux, uy]

theorem safe_join {G : Graph V} {x y : V} {c : V → Bool}
    (s : Safe G) (col : Paint G c) (ne : x ≠ y) (same : c x = c y) :
    Safe (join G x y) := by
  intro k hk p h
  apply s k hk p
  refine ⟨h.close, ?_, h.inj⟩
  intro i hi
  rcases (mem_join ne).mp (h.edges _ hi) with old | fresh
  · exact old
  have big : 3 ≤ 2^k := by
    have : 2^2 ≤ 2^k := Nat.pow_le_pow_right (by decide) hk
    omega
  have even : 2^k % 2 = 0 := by
    cases k with
    | zero => omega
    | succ k => rw [Nat.pow_succ]; omega
  have diff : ∀ j, j < 2^k → j ≠ i → c (p j) ≠ c (p (j+1)) := by
    intro j hj ji
    rcases (mem_join ne).mp (h.edges _ hj) with old | e
    · exact col _ _ old
    exact (ji (h.edge_once big hj hi e fresh)).elim
  have eq : c (p i) = c (p (i+1)) := by
    rcases fresh with ⟨e,f⟩|⟨e,f⟩ <;> rw [e,f] <;> first | exact same | exact same.symm
  have l := colour_run (fun j => c (p j)) 0 i (by omega)
    (fun j _ jh => diff j (by omega) (by omega))
  have r := colour_run (fun j => c (p j)) (i+1) (2^k) hi
    (fun j jh jn => diff j jn (by omega))
  rw [h.close, ← eq, eq_comm (a := c (p i))] at r
  have := l.symm.trans r
  omega

end Erdos.P64
