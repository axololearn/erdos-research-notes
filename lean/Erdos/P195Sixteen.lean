import Erdos.P195Listing

/-!
A shorter descent with sixteen leaves inspired by notes/review-195-12.md.
The condition on high points is needed only in the quarter reached by
taking the late child twice. The new step keeps a seed lower than a
uniform bound in every class and produces high points modulo four.
-/
namespace Erdos.P195

def Deep (S : Sites) (H : Int) : Prop :=
  ∀ e f, Guard S e → Guard (sub S (1-e)) f →
    ∃ w : Int, sub (sub S (1-e)) (1-f) w ∧ H ≤ w

def TwinsFour (S : Sites) (H J : Int) : Prop :=
  ∃ t : Int, ∀ i : Int, ∃ y : Int, S y ∧ y % 4 = (2*i+t) % 4 ∧ H ≤ y ∧ y ≤ J

variable {S : Sites} {L H J W M U e f : Int}

theorem High.deep (h : High S 16 H) : Deep S (H/2/2) := by
  intro e f g gf
  obtain ⟨t,ht,h'⟩ := ((h.child (m:=8) g.1.other).child (m:=4) gf.1.other) 0
  exact ⟨_,ht,h'⟩

theorem High.twinsFour (h : High (sub S e) 2 H) (he : Bit e)
    (bound : Above (sub S e) U) : TwinsFour S (2*H) (2*U+1) := by
  refine ⟨e,?_⟩
  intro i
  obtain ⟨z,hz,hz'⟩ := h i
  have hz'' := bound _ hz
  unfold Bit at he
  exact ⟨2*(2*z+i)+e,hz,by omega,by omega,by omega⟩

theorem High.toDeep (h : High S 8 H) (h' : 4*J+3 ≤ H) : Deep S J := by
  intro e f g gf
  obtain ⟨t,ht,ht'⟩ := ((h.child (m:=4) g.1.other).child (m:=2) gf.1.other) 0
  exact ⟨_,ht,by omega⟩

/-- A value y in the earlier subchild of B can be reflected from any low seed.
The second potential destination belongs to the later subchild of B. -/
theorem Guard.turn (g : Guard S e) (hf : Bit f)
    (lo : Below S (M+1)) (up : Above (sub (sub S (1-e)) (1-f)) W)
    {x y : Int} (hx : sub S e x) (hx0 : 0 ≤ x) (hy : sub (sub S (1-e)) f y)
    (hm : 0 ≤ M) (gap : M+4*x+5 ≤ 4*y) (gap' : W+x+2 ≤ 3*y) :
    sub S e (4*y+2*f+1-2*e-x) := by
  have he := g.1
  unfold Bit at he hf
  have free : ¬ sub S (1-e) (3*(2*y+f)+1-2*e-2*x) := by
    intro hmem
    have hbound := up (3*y+2*f-e-x) (by
      unfold sub
      rw [show 2*(3*y+2*f-e-x)+(1-f) = 3*(2*y+f)+1-2*e-2*x by omega]
      exact hmem)
    omega
  rw [show 4*y+2*f+1-2*e-x = 2*(2*y+f)+1-2*e-x by omega]
  exact g.reflect lo hx hy hm hx0 (by omega) free

theorem low16 (g : Guard S e) (hf : Bit f)
    (lo : Below S (M+1)) (up : Above (sub (sub S (1-e)) (1-f)) W)
    (s : Seeds (sub S e) 8 (L/2))
    (hm : 0 ≤ M) (gap : M+2*L+5 ≤ 4*H) (gap' : W+L/2+2 ≤ 3*H)
    (pair : TwinsFour (sub (sub S (1-e)) f) H J) :
    Seeds (sub S e) 16 (4*J+3) := by
  obtain ⟨t,ht⟩ := pair
  intro r
  obtain ⟨a,ha,h0,h1⟩ := s (4*t+2*f+1-2*e-r)
  obtain ⟨y,hy,hr,hl,hu⟩ := ht a
  have hdest := g.turn hf lo up ha h0 hy hm (by omega) (by omega)
  have he := g.1
  unfold Bit at he hf
  let v := (y-(2*a+t))/4
  have eq : 16*v+r = 4*y+2*f+1-2*e-(8*a+(4*t+2*f+1-2*e-r)) := by
    dsimp only [v]
    omega
  exact ⟨v,eq.symm ▸ hdest,by omega,by omega⟩

theorem high16 (g : Guard S e) (hf : Bit f)
    (lo : Below S (M+1)) (up : Above (sub (sub S (1-e)) (1-f)) W)
    (s : Seeds (sub S e) 8 (L/2)) (hm : 0 ≤ M)
    {y : Int} (hy : sub (sub S (1-e)) f y)
    (gap : M+2*L+5 ≤ 4*y) (gap' : W+L/2+2 ≤ 3*y) :
    High (sub S e) 8 (4*y-L/2-1) := by
  intro r
  obtain ⟨a,ha,h0,h1⟩ := s (4*y+2*f+1-2*e-r)
  have hdest := g.turn hf lo up ha h0 hy hm (by omega) (by omega)
  have he := g.1
  unfold Bit at he hf
  have eq : 8*(-a)+r = 4*y+2*f+1-2*e-(8*a+(4*y+2*f+1-2*e-r)) := by omega
  exact ⟨-a,eq.symm ▸ hdest,by omega⟩

end Erdos.P195
