module
public import Erdos.P644Six

/-! The three complementary pairs of forbidden classes and the capacity bounds
    of the six-row exchange. No assumption about numerical rounding. -/
@[expose] public section
namespace Erdos.P644.Exchange
open Finset

variable {X : Type*} [DecidableEq X] {H : Finset (Finset X)}

def pairs (H : Finset (Finset X)) : Prop :=
  ∀ A ∈ H, ∀ B ∈ H, ∀ C ∈ H, ∀ D ∈ H, ∀ E ∈ H, ∀ F ∈ H, ∀ G ∈ H,
    ∃ x y : X, ∀ R ∈ [A,B,C,D,E,F,G], x ∈ R ∨ y ∈ R

theorem budgets {k m L z a b c : ℕ}
    (coeff : 2*(a+b+c) ≤ 3*k+3)
    (ab : b ≤ a) (bc : c ≤ b) (ac : a ≤ c+1)
    (leak : L ≤ m) (bad : 3*k+2*m+4*L+1 < 6*z) :
    a ≤ z ∧ (m - min m (z-a)) + 2*L ≤ z-b + (z-c) := by omega

theorem finish {k s z d L p : ℕ}
    (ts : k ≤ z+s) (ds : d ≤ s) (ps : p ≤ 3*d)
    (eq : L = max (2*s+d-p) (k+d-2*p))
    (cover : L ≤ k-d → 6*z ≤ 3*k+2*(k-d)+4*L+1) :
    4*p+k ≤ 16*s+1 ∨ 8*p ≤ 3*k+8*s+1 := by omega

theorem avoid_pair {n u : ℕ} (ha : avoid H n)
    (A B S : Finset X) (hA : A.card + u ≤ n) (hB : B.card + u ≤ n)
    (ss : S.card ≤ u) :
    ∃ R ∈ H, ∃ T ∈ H, (∀ x ∈ A, x ∉ R) ∧ (∀ x ∈ B, x ∉ T) ∧
      ∀ x ∈ S, x ∉ R ∧ x ∉ T := by
  obtain ⟨R,hr,fr⟩ := ha (A ∪ S) ((card_union_le _ _).trans (by omega))
  obtain ⟨T,ht,ft⟩ := ha (B ∪ S) ((card_union_le _ _).trans (by omega))
  exact ⟨R,hr,T,ht,fun x hx => fr x (mem_union_left _ hx),
    fun x hx => ft x (mem_union_left _ hx),
    fun x hx => ⟨fr x (mem_union_right _ hx),ft x (mem_union_right _ hx)⟩⟩

theorem observed {m L : ℕ} {A W R T S : Finset X}
    (sub : S ⊆ W \ A) (cw : (W \ A).card = m)
    (free : ∀ x ∈ S, x ∉ R ∧ x ∉ T)
    (lr : (R \ W).card ≤ L) (lt : (T \ W).card ≤ L) :
    ((R ∪ T) \ A).card ≤ m-S.card + 2*L := by
  have inc : (R ∪ T) \ A ⊆ ((W \ A) \ S) ∪ ((R \ W) ∪ (T \ W)) := by
    intro x hx
    obtain ⟨h,u⟩ := mem_sdiff.mp hx
    by_cases xw : x ∈ W
    · apply mem_union_left
      refine mem_sdiff.mpr ⟨mem_sdiff.mpr ⟨xw,u⟩,fun xs => ?_⟩
      exact (mem_union.mp h).elim (free _ xs).1 (free _ xs).2
    · apply mem_union_right
      exact (mem_union.mp h).elim (fun xr => mem_union_left _ (mem_sdiff.mpr ⟨xr,xw⟩))
        (fun xt => mem_union_right _ (mem_sdiff.mpr ⟨xt,xw⟩))
  have a := (card_le_card inc).trans (card_union_le _ _)
  have b := card_union_le (R \ W) (T \ W)
  rw [card_sdiff_of_subset sub,cw] at a
  omega


theorem fail_pair {A U V W Z B C D E F G : Finset X}
    (part : A = U ∪ V ∪ W ∪ Z)
    (fb : ∀ x ∈ U ∪ V, x ∉ B) (fc : ∀ x ∈ W ∪ Z, x ∉ C)
    (fd : ∀ x ∈ U ∪ W, x ∉ D) (fe : ∀ x ∈ V ∪ Z, x ∉ E)
    (ff : ∀ x ∈ U ∪ Z, x ∉ F) (fg : ∀ x ∈ V ∪ W, x ∉ G)
    (other : ∀ x ∈ (B ∪ C) \ A, (x ∉ D ∧ x ∉ E) ∨ (x ∉ F ∧ x ∉ G))
    {x y : X} (xa : x ∈ A)
    (hit : ∀ R ∈ [A,B,C,D,E,F,G], x ∈ R ∨ y ∈ R) : False := by
  have hb := hit B (by simp)
  have hc := hit C (by simp)
  have hd := hit D (by simp)
  have he := hit E (by simp)
  have hf := hit F (by simp)
  have hg := hit G (by simp)
  have h1 := fb x
  have h2 := fc x
  have h3 := fd x
  have h4 := fe x
  have h5 := ff x
  have h6 := fg x
  have g1 := fb y
  have g2 := fc y
  have g3 := fd y
  have g4 := fe y
  have g5 := ff y
  have g6 := fg y
  have hi := other y
  clear other fb fc fd fe ff fg hit
  simp only [part,mem_sdiff,mem_union] at *
  grind

theorem bound {z k m L a b c : ℕ} (loc : pairs H) (av : avoid H z)
    {A U V W Z S : Finset X} (ha : A ∈ H)
    (cw : (S \ A).card = m) (leak : L ≤ m)
    (outer : ∀ E ∈ H, (E \ S).card ≤ L)
    (part : A = U ∪ V ∪ W ∪ Z)
    (a1 : (U ∪ V).card ≤ a) (a2 : (W ∪ Z).card ≤ a)
    (b1 : (U ∪ W).card ≤ b) (b2 : (V ∪ Z).card ≤ b)
    (c1 : (U ∪ Z).card ≤ c) (c2 : (V ∪ W).card ≤ c)
    (ab : b ≤ a) (bc : c ≤ b) (ac : a ≤ c+1)
    (coeff : 2*(a+b+c) ≤ 3*k+3) :
    6*z ≤ 3*k+2*m+4*L+1 := by
  by_contra! bad
  obtain ⟨az,cap⟩ := budgets coeff ab bc ac leak bad
  obtain ⟨J,j,sz⟩ := subcard (S \ A) (by omega : min m (z-a) ≤ (S \ A).card)
  obtain ⟨B,hb,C,hc,fb,fc,skip⟩ :=
    avoid_pair (u:=z-a) av (U ∪ V) (W ∪ Z) J (by omega) (by omega) (by omega)
  have left := observed j cw skip (outer B hb) (outer C hc)
  let P := (B ∪ C) \ A
  have hp : P.card ≤ z-b + (z-c) := by unfold P; omega
  obtain ⟨K,kk,kc⟩ := subcard P (min_le_left P.card (z-b))
  have rem : (P \ K).card ≤ z-c := by rw [card_sdiff_of_subset kk]; omega
  obtain ⟨D,hd,E,he,fd,fe,de⟩ :=
    avoid_pair (u:=z-b) av (U ∪ W) (V ∪ Z) K (by omega) (by omega) (by omega)
  obtain ⟨F,hf,G,hg,ff,fg,fg'⟩ :=
    avoid_pair (u:=z-c) av (U ∪ Z) (V ∪ W) (P \ K) (by omega) (by omega) rem
  have other (x) (hx : x ∈ P) : (x ∉ D ∧ x ∉ E) ∨ (x ∉ F ∧ x ∉ G) := by
    by_cases h : x ∈ K
    · exact .inl (de x h)
    · exact .inr (fg' x (mem_sdiff.mpr ⟨hx,h⟩))
  obtain ⟨x,y,hit⟩ := loc _ ha _ hb _ hc _ hd _ he _ hf _ hg
  rcases hit A (by simp) with xa|ya
  · exact fail_pair part fb fc fd fe ff fg other xa hit
  · exact fail_pair part fb fc fd fe ff fg other ya (fun R h => (hit R h).symm)

end Erdos.P644.Exchange
