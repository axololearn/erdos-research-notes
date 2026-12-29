import Erdos.P195Sheets

/-!
Two pairs of sibling leaves.  Their locations are measured relative to
the early child of the late child.  In these local coordinates there are
eight leaves.  Taking the last pair and the first pair separates their heights.
-/
namespace Erdos.P195

def Twins (S : Sites) (H J : Int) : Prop :=
  ∃ t : Int, ∀ i : Int, ∃ y : Int, S y ∧ y % 8 = (4*i+t) % 8 ∧ H ≤ y ∧ y ≤ J

variable {S : Sites} {H L U e f : Int}

theorem High.twins (hi : High (sub (sub S e) f) 2 H)
    (he : Bit e) (hf : Bit f) (bound : Above (sub (sub S e) f) U) :
    Twins S (4*H) (4*U+3) := by
  refine ⟨2*f+e,?_⟩
  intro i
  obtain ⟨z,hz,hz'⟩ := hi i
  have hz'' := bound _ hz
  unfold Bit at he hf
  exact ⟨2*(2*(2*z+i)+f)+e,hz,by omega,by omega,by omega⟩

theorem Twins.relax {A B : Int} (h : Twins S H U) (lo : A ≤ H) (hi : U ≤ B) :
    Twins S A B := by
  obtain ⟨t,ht⟩ := h
  refine ⟨t,?_⟩
  intro i
  obtain ⟨y,hy,hm,hlo,hhi⟩ := ht i
  exact ⟨y,hy,hm,by omega,by omega⟩

set_option maxHeartbeats 1000000 in
theorem three_splits (ok : Sound S) (lo : Below S (L+1)) (up : Above S U)
    (s : Seeds S 8 L) (hi : High S 8 H) (large : 4*L ≤ H) (l : 16 ≤ L) :
    ∃ J Z : Int, H-3 ≤ J ∧ Twins S (H-3) J ∧ Twins S (5*J+3) Z := by
  obtain ⟨e,g⟩ := ok.guard
  obtain ⟨d,gd⟩ := (ok.child g.1).guard
  obtain ⟨f,gf⟩ := (ok.child g.1.other).guard
  have sd := s.child (m:=4) g.1
  have sf := s.child (m:=4) g.1.other
  have hf := hi.child (m:=4) g.1.other
  have hff := hf.child (m:=2) gf.1.other
  have uf := up.child g.1.other
  obtain ⟨r,pr,hr⟩ := hff.peak (uf.child gf.1.other)
  have rf := gf.boost (lo.child g.1.other) (sf.child (m:=2) gf.1) pr
    (by omega) (by omega)
  obtain ⟨v,pv,_⟩ := hf.peak uf
  obtain ⟨t,ht,ht'⟩ := rf 0
  have tv : 2*(2*t+0)+f ≤ v := pv.2 _ ht
  have fb := gf.1
  unfold Bit at fb
  have rd := g.boost lo sd pv (by omega) (by omega)
  obtain ⟨w,pw,hw⟩ := (rd.child (m:=2) gd.1.other).peak
    ((up.child g.1).child gd.1.other)
  have rdd := gd.boost (lo.child g.1) (sd.child (m:=2) gd.1) pw
    (by omega) (by omega)
  refine ⟨4*r+3,4*(U/2/2)+3,by omega,?_,?_⟩
  · exact (hff.twins g.1.other gf.1.other pr.2).relax (by omega) (by omega)
  · exact (rdd.twins g.1 gd.1 ((up.child g.1).child gd.1)).relax (by omega) (by omega)

end Erdos.P195
