module
public import Std

@[expose] public section
/-! A deterministic step in the integer construction of notes/153/maximo.md §5,
used in critico.md and cola.md as well. The variables here are integers and
not residues. No probabilistic assertion is needed to combine the sets. -/
namespace Erdos.P153

/-- Equality of two sums (including doubles) identifies the unordered pair. -/
def Sidon (A : Int → Prop) : Prop :=
  ∀ {x y u v : Int}, A x → A y → A u → A v → x + y = u + v →
    (x = u ∧ y = v) ∨ (x = v ∧ y = u)

/-- Two sets share no nonzero differences. -/
def Apart (A B : Int → Prop) : Prop :=
  ∀ {x y u v : Int}, A x → A y → B u → B v → x - y = u - v → x = y

def Tips (E F : Int → Prop) (W x : Int) : Prop := E x ∨ F (W - x)

theorem tips_sidon {E F : Int → Prop} {T W : Int}
    (e : Sidon E) (f : Sidon F) (a : Apart E F)
    (le : ∀ x, E x → 0 ≤ x ∧ x ≤ T)
    (lf : ∀ x, F x → 0 ≤ x ∧ x ≤ T) (w : 4*T < W) :
    Sidon (Tips E F W) := by
  intro x y u v hx hy hu hv he
  rcases hx with hx | hx <;> rcases hy with hy | hy <;>
    rcases hu with hu | hu <;> rcases hv with hv | hv
  all_goals
    first
    | exact e hx hy hu hv he
    | have := f hx hy hu hv (by omega); omega
    | have := a hx hu hy hv (by omega); omega
    | have := a hx hv hy hu (by omega); omega
    | have := a hy hu hx hv (by omega); omega
    | have := a hy hv hx hu (by omega); omega
    | (first | have bx := le _ hx | have bx := lf _ hx)
      (first | have by' := le _ hy | have by' := lf _ hy)
      (first | have bu := le _ hu | have bu := lf _ hu)
      (first | have bv := le _ hv | have bv := lf _ hv)
      omega

/-- This permits the same physical site to occur with either label separately. -/
def Tag (H B : Int → Prop) (c : Int → Int) (x t : Int) : Prop :=
  (H x ∧ t = 1 + 3 * c x) ∨ (B x ∧ t = 0)

def Joined (H B : Int → Prop) (c : Int → Int) (P z : Int) : Prop :=
  ∃ x t, Tag H B c x t ∧ z = P*x + t

def Proper (H B : Int → Prop) (c : Int → Int) : Prop :=
  ∀ {x y u v : Int}, H x → H y → B u → B v →
    x - y = u - v → c x = c y → x = y

theorem proper_iff {H E F : Int → Prop} {W : Int} {c : Int → Int} :
    Proper H (Tips E F W) c ↔
      Proper H E c ∧ Proper H F c ∧
        (∀ {x y u v : Int}, H x → H y → E u → F v →
          x - y = W - (u + v) → c x = c y → x = y) := by
  constructor
  · intro h
    refine ⟨?_, ?_, ?_⟩
    · intro x y u v hx hy hu hv
      exact h hx hy (Or.inl hu) (Or.inl hv)
    · intro x y u v hx hy hu hv he hc
      have h₁ : Tips E F W (W - v) := Or.inr (by rw [show W - (W - v) = v by omega]; exact hv)
      have h₂ : Tips E F W (W - u) := Or.inr (by rw [show W - (W - u) = u by omega]; exact hu)
      exact h hx hy h₁ h₂ (by omega) hc
    · intro x y u v hx hy hu hv he hc
      have h₁ : Tips E F W (W - v) := Or.inr (by rw [show W - (W - v) = v by omega]; exact hv)
      exact h hx hy h₁ (Or.inl hu) (by omega) hc
  · rintro ⟨pe, pf, pr⟩ x y u v hx hy (hu | hu) (hv | hv) he hc
    · exact pe hx hy hu hv he hc
    · exact (pr hy hx hu hv (by omega) hc.symm).symm
    · exact pr hx hy hv hu (by omega) hc
    · exact pf hx hy hv hu (by omega) hc

theorem noCarry {P a b r s : Int} (hp : 0 < P)
    (hr : 0 ≤ r ∧ r < P) (hs : 0 ≤ s ∧ s < P)
    (eq : P*a + r = P*b + s) : a = b ∧ r = s := by
  have step (x y : Int) (h : x < y) : P*x + P ≤ P*y := by
    have h' := Int.mul_le_mul_of_nonneg_left (show x + 1 ≤ y by omega)
      (show 0 ≤ P by omega)
    simpa [Int.mul_add] using h'
  have ab : a = b := by
    by_cases h : a < b
    · have := step a b h
      omega
    by_cases h' : b < a
    · have := step b a h'
      omega
    omega
  subst b
  exact ⟨rfl, by omega⟩

private theorem tag_bound {H B : Int → Prop} {d : Int} {c : Int → Int}
    (hd : 0 ≤ d) (hc : ∀ x, H x → 0 ≤ c x ∧ c x ≤ d)
    {x t : Int} (h : Tag H B c x t) : 0 ≤ t ∧ t ≤ 1+3*d := by
  rcases h with ⟨h, rfl⟩ | ⟨_, rfl⟩
  · have := hc x h
    omega
  · omega

private theorem tag_unique {H B : Int → Prop} {c : Int → Int}
    (h : Sidon H) (b : Sidon B) (p : Proper H B c)
    {x y u v r s t w : Int}
    (hx : Tag H B c x r) (hy : Tag H B c y s)
    (hu : Tag H B c u t) (hv : Tag H B c v w)
    (hi : x+y=u+v) (lo : r+s=t+w) :
    (x=u ∧ y=v ∧ r=t ∧ s=w) ∨ (x=v ∧ y=u ∧ r=w ∧ s=t) := by
  rcases hx with ⟨hx, rfl⟩ | ⟨hx, rfl⟩ <;>
    rcases hy with ⟨hy, rfl⟩ | ⟨hy, rfl⟩ <;>
    rcases hu with ⟨hu, rfl⟩ | ⟨hu, rfl⟩ <;>
    rcases hv with ⟨hv, rfl⟩ | ⟨hv, rfl⟩
  all_goals
    first
    | (have sol := h hx hy hu hv hi; rcases sol with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> simp)
    | have := b hx hy hu hv hi; omega
    | have := p hx hu hv hy (by omega) (by omega); omega
    | have := p hx hv hu hy (by omega) (by omega); omega
    | have := p hy hu hv hx (by omega) (by omega); omega
    | have := p hy hv hu hx (by omega) (by omega); omega
    | omega

theorem joined_sidon {H B : Int → Prop} {d : Int} {c : Int → Int}
    (h : Sidon H) (b : Sidon B) (p : Proper H B c)
    (hd : 0 ≤ d) (hc : ∀ x, H x → 0 ≤ c x ∧ c x ≤ d) :
    Sidon (Joined H B c (10*(d+1))) := by
  let P := 10*(d+1)
  rintro _ _ _ _ ⟨x, r, hx, rfl⟩ ⟨y, s, hy, rfl⟩
    ⟨u, t, hu, rfl⟩ ⟨v, w, hv, rfl⟩ he
  have br := tag_bound hd hc hx
  have bs := tag_bound hd hc hy
  have bt := tag_bound hd hc hu
  have bw := tag_bound hd hc hv
  have eq : P*(x+y)+(r+s) = P*(u+v)+(t+w) := by
    change P*x+r+(P*y+s) = P*u+t+(P*v+w) at he
    rw [Int.mul_add P x y, Int.mul_add P u v]
    omega
  have hi := noCarry (show 0 < P by unfold P; omega)
      (show 0 ≤ r+s ∧ r+s < P by unfold P; omega)
      (show 0 ≤ t+w ∧ t+w < P by unfold P; omega) eq
  rcases tag_unique h b p hx hy hu hv hi.1 hi.2 with
    ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ <;> simp

/-- The precise gluing step used in the maximum and tail constructions. -/
theorem assembly {E F H : Int → Prop} {d T W : Int} {c : Int → Int}
    (e : Sidon E) (f : Sidon F) (a : Apart E F)
    (le : ∀ x, E x → 0 ≤ x ∧ x ≤ T)
    (lf : ∀ x, F x → 0 ≤ x ∧ x ≤ T) (w : 4*T < W)
    (h : Sidon H) (hd : 0 ≤ d) (hc : ∀ x, H x → 0 ≤ c x ∧ c x ≤ d)
    (pe : Proper H E c) (pf : Proper H F c)
    (pr : ∀ {x y u v : Int}, H x → H y → E u → F v →
          x - y = W - (u+v) → c x = c y → x = y) :
    Sidon (Joined H (Tips E F W) c (10*(d+1))) :=
  joined_sidon h (tips_sidon e f a le lf w)
    (proper_iff.mpr ⟨pe, pf, pr⟩) hd hc

end Erdos.P153
