import Erdos.P195Twins

/-!
Descent in one ray. At every step 32 leaves are available again.
The upper bound in child coordinates decreases; no infinite choice is needed.
-/
namespace Erdos.P195

variable {S : Sites} {L H U J W e f : Int}

set_option maxHeartbeats 800000 in
theorem twins_back (g : Guard S e) (hf : Bit f)
    (lo : Below S (L+1)) (l : 64 ≤ L)
    (s : Seeds (sub S e) 16 (L/2))
    (up : Above (sub (sub S (1-e)) (1-f)) W)
    (large : L ≤ W) (h : W ≤ H)
    (pair : Twins (sub (sub S (1-e)) f) H J) :
    Seeds (sub S e) 32 (4*J+3) ∧ High (sub S e) 32 (4*H-L/2-1) := by
  obtain ⟨t,ht⟩ := pair
  have he := g.1
  unfold Bit at he hf
  have allr : ∀ r : Int, ∃ v : Int, sub S e (32*v+r) ∧
      4*H-L/2-1 ≤ 32*v+r ∧ 32*v+r ≤ 4*J+3 := by
    intro r
    obtain ⟨a,ha,ha₁,ha₂⟩ := s (4*t+2*f+1-2*e-r)
    obtain ⟨y,hy,hm,hy₁,hy₂⟩ := ht a
    let x := 16*a+(4*t+2*f+1-2*e-r)
    have missD : ¬ sub S (1-e) (3*(2*y+f)+1-2*e-2*x) := by
      intro hmem
      have hbound := up (3*y+2*f-e-x) (by
        unfold sub
        rw [show 2*(3*y+2*f-e-x)+(1-f) = 3*(2*y+f)+1-2*e-2*x by omega]
        exact hmem)
      dsimp only [x] at hbound
      omega
    have dest := g.reflect lo (x:=x) (y:=2*y+f) ha hy (by omega) ha₁
      (by dsimp only [x]; omega) missD
    let v := (y-(4*a+t))/8
    have eq : 32*v+r = 2*(2*y+f)+1-2*e-x := by dsimp only [x,v]; omega
    exact ⟨v,eq.symm ▸ dest,by dsimp only [x] at eq; omega,
      by dsimp only [x] at eq; omega⟩
  constructor
  · intro r
    obtain ⟨v,hv,hl,hu⟩ := allr r
    exact ⟨v,hv,by omega,hu⟩
  · intro r
    obtain ⟨v,hv,hl,_⟩ := allr r
    exact ⟨v,hv,hl⟩

set_option maxHeartbeats 800000 in
theorem descent_step (ok : Sound S) (lo : Below S (L+1)) (up : Above S U)
    (s : Seeds S 32 L) (hi : High S 32 (4*L)) (l : 64 ≤ L) :
    ∃ e L' : Int, Bit e ∧ 64 ≤ L' ∧ Below (sub S e) (L'+1) ∧
      Seeds (sub S e) 32 L' ∧ High (sub S e) 32 (4*L') := by
  obtain ⟨e,g⟩ := ok.guard
  have okB := ok.child g.1.other
  obtain ⟨f,gf⟩ := okB.guard
  have sa := s.child (m:=16) g.1
  have sb := s.child (m:=16) g.1.other
  have sc := sb.child (m:=8) gf.1
  have ub := up.child g.1.other
  have lb := lo.child g.1.other
  have hd := (hi.child (m:=16) g.1.other).child (m:=8) gf.1.other
  obtain ⟨w,pw,hw⟩ := hd.peak (ub.child gf.1.other)
  have hc := gf.boost lb sc pw (by omega) (by omega)
  obtain ⟨j,z,hj,h1,h2⟩ := three_splits (okB.child gf.1) (lb.child gf.1)
    (ub.child gf.1) sc hc (by omega) (by omega)
  have low := (twins_back g gf.1 lo l sa pw.2 (by omega) (by omega) h1).1
  have high := (twins_back g gf.1 lo l sa pw.2 (by omega) (by omega) h2).2
  refine ⟨e,4*j+3,g.1,by omega,?_,low,high.weaken (by omega)⟩
  intro x hx
  have := lo.child g.1 x hx
  omega

theorem no_packet (ok : Sound S) (lo : Below S (L+1)) (up : Above S U)
    (s : Seeds S 32 L) (hi : High S 32 (4*L)) (l : 64 ≤ L) : False := by
  suffices ∀ n : Nat, ∀ (P : Sites) (r : Int), Sound P → Below P (r+1) →
      Above P (n:Int) → Seeds P 32 r → High P 32 (4*r) → 64 ≤ r → False from
    this U.toNat S L ok lo (fun x hx => by have := up x hx; omega) s hi l
  intro n
  induction n with
  | zero =>
    intro P r _ _ h _ hr hl
    obtain ⟨t,ht,hbig⟩ := hr 0
    have := h _ ht
    omega
  | succ n ih =>
    intro P r good low h seeds rich hl
    obtain ⟨e,r',he,hr',lo',s',hi'⟩ := descent_step good low h seeds rich hl
    apply ih (sub P e) r' (good.child he) lo' _ s' hi' hr'
    intro x hx
    have := h.child he x hx
    omega

end Erdos.P195
