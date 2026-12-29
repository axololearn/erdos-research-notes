module
public import Erdos.P64

/-! Lifting an interval of lengths through disjoint directed pieces.
Each body includes the starting vertex and excludes the final occurrence. -/
@[expose] public section
namespace Erdos.P64
variable {V : Type*} {G : Graph V}

structure Segment (G : Graph V) (u v : V) (body : V → Prop) (a : ℕ)
    (p : ℕ → V) : Prop where
  start : p 0 = u
  finish : p a = v
  edge : ∀ i, i < a → p (i+1) ∈ G (p i)
  inside : ∀ i, i < a → body (p i)
  simple : ∀ i j, i < a → j < a → p i = p j → i = j

theorem Segment.join {u v w : V} {a b : ℕ} {f g h : V → Prop} {p q : ℕ → V}
    (hp : Segment G u v f a p) (hq : Segment G v w g b q)
    (disj : ∀ x, f x → g x → False)
    (left : ∀ x, f x → h x) (right : ∀ x, g x → h x) :
    ∃ r, Segment G u w h (a+b) r := by
  let r : ℕ → V := fun i => if i < a then p i else q (i-a)
  have l (i : ℕ) (hi : i ≤ a) : r i = p i := by
    rcases hi.eq_or_lt with eq|lt
    · subst i
      simp [r, hp.finish, hq.start]
    · exact ite_eq_left lt
  have e (i : ℕ) (hi : a ≤ i) : r i = q (i-a) := ite_eq_right (by omega)
  refine ⟨r, (l 0 (by omega)).trans hp.start, ?_, ?_, ?_, ?_⟩
  · rw [e _ (by omega), Nat.add_sub_cancel_left, hq.finish]
  · intro i hi
    by_cases h : i < a
    · rw [l (i+1) (by omega), l i h.le]
      exact hp.edge _ h
    · rw [e _ (by omega), e _ (by omega), show i+1-a = i-a+1 by omega]
      exact hq.edge _ (by omega)
  · intro i hi
    by_cases h : i < a
    · rw [l _ h.le]
      exact left _ (hp.inside _ h)
    · rw [e _ (by omega)]
      exact right _ (hq.inside _ (by omega))
  · have cross (i j : ℕ) (ia : i < a) (aj : a ≤ j) (hj : j < a+b)
        (he : r i = r j) : False := by
      rw [l _ ia.le, e _ aj] at he
      exact disj _ (hp.inside _ ia) (he.symm ▸ hq.inside (j-a) (by omega))
    intro i j hi hj eq
    by_cases ia : i < a <;> by_cases ja : j < a
    · rw [l _ ia.le, l _ ja.le] at eq
      exact hp.simple _ _ ia ja eq
    · exact (cross _ _ ia (by omega) hj eq).elim
    · exact (cross _ _ ja (by omega) hi eq.symm).elim
    · rw [e _ (by omega), e _ (by omega)] at eq
      have := hq.simple _ _ (by omega) (by omega) eq
      omega

def Pieces (G : Graph V) (s A B : ℕ) (u : ℕ → V) (body : ℕ → V → Prop) : Prop :=
  (∀ i, i < s → ∀ m, A ≤ m → m ≤ B → ∃ p, Segment G (u i) (u (i+1)) (body i) m p) ∧
  (∀ i j, i < j → j < s → ∀ x, body i x → body j x → False)

/-- The final vertex can agree with the first. -/
theorem Pieces.interval {s A B : ℕ} {u : ℕ → V} {body : ℕ → V → Prop}
    (parts : Pieces G s A B u body) (ab : A ≤ B)
    {k : ℕ} (hk : k ≤ s) (m : ℕ) (lo : k*A ≤ m) (hi : m ≤ k*B) :
    ∃ p, Segment G (u 0) (u k) (fun x => ∃ i < k, body i x) m p := by
  induction k generalizing m with
  | zero =>
    simp only [Nat.zero_mul] at hi
    have : m = 0 := by omega
    subst m
    exact ⟨fun _ => u 0, rfl, rfl, by intros; omega, by intros; omega, by intros; omega⟩
  | succ k ih =>
    rw [Nat.succ_mul] at lo hi
    let a := min (k*B) (m-A)
    have kl := Nat.mul_le_mul_left k ab
    obtain ⟨p,hp⟩ := ih (by omega) a (by unfold a; omega) (min_le_left _ _)
    obtain ⟨q,hq⟩ := parts.1 k hk (m-a) (by unfold a; omega) (by unfold a; omega)
    have eq : a+(m-a)=m := by unfold a; omega
    rw [← eq]
    exact hp.join hq
      (fun x ⟨i,hi,hx⟩ => parts.2 i k hi hk x hx)
      (fun x ⟨i,hi,hx⟩ => ⟨i, by omega, hx⟩)
      (fun x hx => ⟨k, by omega, hx⟩)

theorem Pieces.avoids {s A B : ℕ} {u : ℕ → V} {body : ℕ → V → Prop}
    (parts : Pieces G s A B u body) (ab : A ≤ B) (close : u s = u 0) (safe : Safe G)
    (k : ℕ) (hk : 2 ≤ k) (lo : s*A ≤ 2^k) (hi : 2^k ≤ s*B) : False := by
  obtain ⟨p,h⟩ := parts.interval ab (le_refl s) _ lo hi
  exact safe k hk p ⟨h.finish.trans (close.trans h.start.symm), h.edge, h.simple⟩

/-- A repeated pair of colours would realize twice the same power. -/
theorem Pieces.no_pair {d k : ℕ} {u : ℕ → V} {body : ℕ → V → Prop}
    (parts : Pieces G 2 (2*d+3) (3*d+4) u body) (close : u 2 = u 0) (safe : Safe G)
    (lo : 2*d+3 ≤ 2^k) (hi : 2^k ≤ 3*d+4) : False := by
  have h : 1 ≤ k := by
    by_contra bad
    have : k = 0 := by omega
    subst k
    simp at lo
  exact parts.avoids (by omega) close safe (k+1) (by omega)
    (by rw [Nat.pow_succ]; omega) (by rw [Nat.pow_succ]; omega)

end Erdos.P64
