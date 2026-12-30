module
public import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.GroupTheory.Perm.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.Prod

/-! Reflection of sign matrices and growth by bounded reverse branching. -/
@[expose] public section
namespace Erdos.P810.Reflect
open Finset

variable {V : Type}

def flip (p : Equiv.Perm V) (B : V → V → Bool) (x y : V) : Bool :=
  !(B (p.symm y) (p x))

theorem twice (p : Equiv.Perm V) : Function.Involutive (flip p) := by
  intro B
  funext x y
  simp [flip]

theorem fixed (p : Equiv.Perm V) (B : V → V → Bool) (x : V) :
    flip p B x (p x) = !(B x (p x)) := by simp [flip]

def negative (s : Finset V) (p : Equiv.Perm V) (B : V → V → Bool) :=
  (s.filter fun x => B x (p x) = false).card

theorem complement (s : Finset V) (p : Equiv.Perm V) (B : V → V → Bool) :
    negative s p B + negative s p (flip p B) = s.card := by
  unfold negative
  simpa [fixed] using
    (card_filter_add_card_filter_not (s := s) (fun x => B x (p x) = false))

variable {X I : Type}

def heavy (A : Finset I) (n : ℕ) (w : I → ℕ) :=
  A.filter fun i => n ≤ 2 * w i

theorem few (A : Finset I) (w : I → ℕ) {n h : ℕ}
    (hn : 0 < n) (mass : ∑ i ∈ A, w i ≤ n*h) : (heavy A n w).card ≤ 2*h := by
  have aux : (heavy A n w).card * n ≤ 2 * (n*h) := by
    calc
      _ = ∑ _i ∈ heavy A n w, n := (sum_const_nat fun _ _ => rfl).symm
      _ ≤ ∑ i ∈ heavy A n w, 2 * w i := sum_le_sum (fun _ hi => (mem_filter.mp hi).2)
      _ ≤ ∑ i ∈ A, 2 * w i :=
        sum_le_sum_of_subset_of_nonneg (filter_subset _ _) (fun _ _ _ => Nat.zero_le _)
      _ ≤ _ := by simp only [Nat.two_mul, sum_add_distrib]; exact Nat.add_le_add mass mass
  rw [Nat.mul_comm n h, ← Nat.mul_assoc] at aux
  exact Nat.le_of_mul_le_mul_right aux hn

theorem step [DecidableEq I] (A : Finset I) (T U : Finset X)
    (R : I → X → X) (w : X → I → ℕ) {n h : ℕ}
    (hn : 0 < n)
    (invol : ∀ i ∈ A, Function.Involutive (R i))
    (next : ∀ x ∈ T, ∀ i ∈ A, R i x ∈ U)
    (comp : ∀ x ∈ T, ∀ i ∈ A, w x i + w (R i x) i = n)
    (start : ∀ x ∈ T, ∑ i ∈ A, w x i ≤ n*h)
    (stop : ∀ x ∈ U, ∑ i ∈ A, w x i ≤ n*h) :
    T.card * (A.card - 2*h) ≤ U.card * (2*h) := by
  let L : X → Finset I := fun x => A \ heavy A n (w x)
  let H : X → Finset I := fun x => heavy A n (w x)
  have cap : (T.sigma L).card ≤ (U.sigma H).card := by
    apply card_le_card_of_injOn (fun z : Σ _ : X, I => ⟨R z.2 z.1,z.2⟩)
    · rintro ⟨x,i⟩ hx
      obtain ⟨hxt,hxi⟩ := mem_sigma.mp hx
      obtain ⟨hi,hl⟩ := mem_sdiff.mp hxi
      refine mem_sigma.mpr ⟨next x hxt i hi, mem_filter.mpr ⟨hi,?_⟩⟩
      have hv : ¬ n ≤ 2*w x i := fun he => hl (mem_filter.mpr ⟨hi,he⟩)
      have he := comp x hxt i hi
      change n ≤ 2*w (R i x) i
      omega
    · rintro ⟨x,i⟩ hx ⟨y,j⟩ hy eq
      have hi := (mem_sdiff.mp (mem_sigma.mp hx).2).1
      have eij : i = j := congrArg (fun z : Σ _ : X, I => z.2) eq
      subst j
      have er : R i x = R i y := congrArg Sigma.fst eq
      have exy := (invol i hi).injective er
      rw [exy]
  rw [card_sigma,card_sigma] at cap
  calc
    _ = ∑ _x ∈ T, (A.card - 2*h) := (sum_const_nat fun _ _ => rfl).symm
    _ ≤ ∑ x ∈ T, (L x).card := by
      apply sum_le_sum
      intro x hx
      have hf := few A (w x) hn (start x hx)
      have sub : heavy A n (w x) ⊆ A := filter_subset _ _
      have eq := card_sdiff_add_card_eq_card sub
      unfold L
      omega
    _ ≤ ∑ x ∈ U, (H x).card := cap
    _ ≤ ∑ _x ∈ U, 2*h := sum_le_sum (fun x hx => few A (w x) hn (stop x hx))
    _ = _ := sum_const_nat fun _ _ => rfl


theorem growth (A : Finset I) (T : ℕ → Finset X)
    (R : I → X → X) (w : X → I → ℕ) {n h L : ℕ}
    (hn : 0 < n) (hh : 0 < h) (wide : 8*h ≤ A.card)
    (initial : (T 0).Nonempty)
    (invol : ∀ i ∈ A, Function.Involutive (R i))
    (next : ∀ j < L, ∀ x ∈ T j, ∀ i ∈ A, R i x ∈ T (j+1))
    (comp : ∀ x i, w x i + w (R i x) i = n)
    (mass : ∀ j ≤ L, ∀ x ∈ T j, ∑ i ∈ A, w x i ≤ n*h) :
    3^L ≤ (T L).card := by
  classical
  suffices ∀ j ≤ L, 3^j ≤ (T j).card from this L (by omega)
  intro j
  induction j with
  | zero =>
    intro _
    rw [pow_zero]
    exact card_pos.mpr initial
  | succ j ih =>
    intro hj
    have q := step A (T j) (T (j+1)) R w hn invol (next j hj)
      (fun x _ i _ => comp x i) (mass j (by omega)) (mass (j+1) hj)
    apply Nat.le_of_mul_le_mul_right _ (show 0 < 2*h by omega)
    rw [pow_succ, Nat.mul_assoc]
    exact (Nat.mul_le_mul (ih (by omega)) (by omega : 3*(2*h) ≤ A.card-2*h)).trans q

variable [Fintype V]

def diff (B C : V → V → Bool) :=
  (univ : Finset (V × V)).filter fun z => B z.1 z.2 ≠ C z.1 z.2

theorem dist (p : Equiv.Perm V) (B C : V → V → Bool) :
    (diff (flip p B) (flip p C)).card ≤ (diff B C).card := by
  apply card_le_card_of_injOn (fun z : V × V => (p.symm z.2,p z.1))
  · intro z hz
    have h := (mem_filter.mp hz).2
    refine mem_filter.mpr ⟨mem_univ _,?_⟩
    intro e
    exact h (congrArg Bool.not e)
  · intro z _ z' _ eq
    exact Prod.ext (p.injective (congrArg Prod.snd eq)) (p.symm.injective (congrArg Prod.fst eq))

theorem triangle (B C D : V → V → Bool) :
    (diff B D).card ≤ (diff B C).card + (diff C D).card := by
  classical
  apply le_trans _ (card_union_le (diff B C) (diff C D))
  apply card_le_card
  intro z hz
  have h := (mem_filter.mp hz).2
  by_cases e : B z.1 z.2 = C z.1 z.2
  · exact mem_union_right _ (mem_filter.mpr ⟨mem_univ _,fun e' => h (e.trans e')⟩)
  · exact mem_union_left _ (mem_filter.mpr ⟨mem_univ _,e⟩)

theorem marks (A : Finset I) (p : I → Equiv.Perm V) (S B : V → V → Bool)
    (pos : ∀ i ∈ A, ∀ x, S x (p i x) = true)
    (proper : ∀ i ∈ A, ∀ j ∈ A, ∀ x, p i x = p j x → i = j) :
    ∑ i ∈ A, negative univ (p i) B ≤ (diff S B).card := by
  unfold negative
  rw [← card_sigma]
  apply card_le_card_of_injOn (fun z : Σ _ : I, V => (z.2,p z.1 z.2))
  · rintro ⟨i,x⟩ hx
    obtain ⟨hi,h⟩ := mem_sigma.mp hx
    have hn := (mem_filter.mp h).2
    refine mem_filter.mpr ⟨mem_univ _,?_⟩
    change S x (p i x) ≠ B x (p i x)
    rw [pos i hi x, hn]
    decide
  · rintro ⟨i,x⟩ hx ⟨j,y⟩ hy eq
    have ex : x = y := congrArg Prod.fst eq
    subst y
    have e := proper i (mem_sigma.mp hx).1 j (mem_sigma.mp hy).1 x (congrArg Prod.snd eq)
    subst j
    rfl

theorem matrices (A : Finset I) (p : I → Equiv.Perm V) (S : V → V → Bool)
    (T : ℕ → Finset (V → V → Bool)) {g L : ℕ}
    (hn : 0 < Fintype.card V) (hl : 0 < L*g) (wide : 8*(L*g) ≤ A.card)
    (pos : ∀ i ∈ A, ∀ x, S x (p i x) = true)
    (proper : ∀ i ∈ A, ∀ j ∈ A, ∀ x, p i x = p j x → i = j)
    (cost : ∀ i ∈ A, (diff S (flip (p i) S)).card ≤ Fintype.card V * g)
    (zero : T 0 = {S})
    (image : ∀ k B, B ∈ T (k+1) ↔ ∃ i ∈ A, ∃ C ∈ T k, flip (p i) C = B) :
    3^L ≤ (T L).card := by
  have bound : ∀ j, ∀ B ∈ T j, (diff S B).card ≤ Fintype.card V * (j*g) := by
    intro j
    induction j with
    | zero =>
      intro B hb
      rw [zero,mem_singleton] at hb
      subst B
      simp [diff]
    | succ j ih =>
      intro B hb
      obtain ⟨i,hi,C,hc,rfl⟩ := (image _ _).mp hb
      rw [Nat.succ_mul, Nat.mul_add, Nat.add_comm]
      exact (triangle S (flip (p i) S) (flip (p i) C)).trans
        (Nat.add_le_add (cost i hi) ((dist (p i) S C).trans (ih C hc)))
  refine growth A T (fun i => flip (p i)) (fun B i => negative univ (p i) B)
    hn hl wide ?_ (fun i _ => twice (p i)) ?_ ?_ ?_
  · exact ⟨S, by rw [zero]; exact mem_singleton_self S⟩
  · intro j _ B hb i hi
    exact (image j _).mpr ⟨i,hi,B,hb,rfl⟩
  · intro B i
    simpa using complement univ (p i) B
  · intro j hj B hb
    exact (marks A p S B pos proper).trans
      ((bound j B hb).trans (Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hj)))

end Erdos.P810.Reflect
