import Erdos.P195Sixteen
namespace Erdos.P195

variable {S : Sites} {L H J W M U e f : Int}

set_option maxHeartbeats 2000000 in
theorem step16 (ok : Sound S) (lo : Below S (M+1)) (up : Above S U)
    (s : Seeds S 16 L) (hi : Deep S (M/4+L/2+8)) (hm : 0 ≤ M) (l : 15 ≤ L) :
    ∃ e L' : Int, Bit e ∧ 15 ≤ L' ∧ Seeds (sub S e) 16 L' ∧
      Deep (sub S e) (M/2/4+L'/2+8) := by
  obtain ⟨e,g⟩ := ok.guard
  have okB := ok.child g.1.other
  obtain ⟨f,gf⟩ := okB.guard
  have okC := okB.child gf.1
  obtain ⟨d,gd⟩ := okC.guard
  obtain ⟨p,gp⟩ := (okC.child gd.1).guard
  obtain ⟨v,hv,hv'⟩ := hi e f g gf
  have ub := up.child g.1.other
  have lb := lo.child g.1.other
  obtain ⟨w,pw,uw⟩ := maximum (ub.child gf.1.other) hv
  have vw := uw _ hv
  have sa := s.child (m:=8) g.1
  have sc := (s.child (m:=8) g.1.other).child (m:=4) gf.1
  have uc := ub.child gf.1
  have lc := lb.child gf.1
  have hc := gf.raiseFar lb sc ⟨pw,uw⟩ (by omega) (by omega) (by omega)
  have hl := hc.child (m:=2) gd.1.other
  obtain ⟨j,pj,hj⟩ := hl.peak (uc.child gd.1.other)
  have pair := hl.twinsFour gd.1.other pj.2
  have result := low16 g gf.1 lo uw sa hm (by omega) (by omega) pair
  have sd := sc.child (m:=2) gd.1
  have hd := gd.raiseFar lc sd pj (by omega) (by omega) (by omega)
  have ud := uc.child gd.1
  obtain ⟨r,pr,hr⟩ := (hd.child (m:=1) gp.1.other).peak (ud.child gp.1.other)
  have hh := gp.raiseFar (lc.child gd.1) (sd.child (m:=1) gp.1) pr
    (by omega) (by omega) (by omega)
  obtain ⟨z,hz,hz'⟩ := hh 0
  have de := gd.1
  have pe := gp.1
  unfold Bit at de pe
  have high := high16 g gf.1 lo uw sa hm (y:=2*(2*(1*z+0)+p)+d) hz
    (by omega) (by omega)
  exact ⟨e,_,g.1,by omega,result,high.toDeep (by omega)⟩

theorem no16 (ok : Sound S) (lo : Below S (M+1)) (up : Above S U)
    (s : Seeds S 16 L) (hi : Deep S (M/4+L/2+8)) (hm : 0 ≤ M) (l : 15 ≤ L) : False := by
  suffices ∀ n : Nat, ∀ (P : Sites) (r m : Int), Sound P → Below P (m+1) →
      Above P (n:Int) → Seeds P 16 r → Deep P (m/4+r/2+8) → 0 ≤ m → 15 ≤ r → False from
    this U.toNat S L M ok lo (fun x hx => by have := up x hx; omega) s hi hm l
  intro n
  induction n with
  | zero =>
    intro P r m _ _ h seed _ _ _
    obtain ⟨t,ht,ht',_⟩ := seed 1
    have := h _ ht
    omega
  | succ n ih =>
    intro P r m good low h seeds rich h0 hl
    obtain ⟨e,r',he,hr',s',hi'⟩ := step16 good low h seeds rich h0 hl
    apply ih (sub P e) r' (m/2) (good.child he) (low.child he) _ s' hi' (by omega) hr'
    intro x hx
    have := h.child he x hx
    omega

end Erdos.P195

namespace Erdos.P195

variable {S : Sites} {U M e : Int}

theorem Filled.short_seeds (h : Filled S 32) : Seeds S 32 31 := by
  intro r
  exact ⟨-(r/32),h _ (by omega) (by omega),by omega,by omega⟩

theorem late32 (ok : Sound S) (g : Guard S e)
    (lo : Below S (M+1)) (up : Above S U)
    (sites : Filled S 32) (hm : 32 ≤ M) :
    ∀ x, sub S (1-e) x → 2*x+(1-e) ≤ M+63 := by
  intro x hx
  apply Int.le_of_not_gt
  intro hgt
  obtain ⟨y,hy,hy'⟩ := maximum (up.child g.1.other) hx
  have := hy' _ hx
  have sa := sites.short_seeds.child (m:=16) g.1
  have he := g.1
  unfold Bit at he
  have ha : High (sub S e) 16 (2*y-16) := by
    intro r
    obtain ⟨t,ht,ht₁,ht₂⟩ := sa (2*y+1-2*e-r)
    have hz := g.reflect lo ht hy (by omega) ht₁ (by omega) (by
      intro h
      have := hy' _ h
      omega)
    have eq : 16*(-t)+r=2*y+1-2*e-(16*t+(2*y+1-2*e-r)) := by omega
    exact ⟨-t, eq.symm ▸ hz, by omega⟩
  have hh := ha.deep
  have r : Deep (sub S e) (M/2/4+(31/2)/2+8) := by
    intro i j gi gj
    obtain ⟨t,ht,ht'⟩ := hh i j gi gj
    exact ⟨t,ht,by omega⟩
  exact no16 (ok.child g.1) (lo.child g.1) (up.child g.1)
    sa r (by omega) (by omega)

theorem late32_bit (ok : Sound S) (g : Guard S e)
    (lo : Below S (M+1)) (up : Above S U)
    (sites : Filled S 32) (hm : 32 ≤ M) {x : Int} (hx : S x)
    (big : M+63 < x) : x%2 = e := by
  have he := g.1
  unfold Bit at he
  by_cases h : x%2 = e
  · exact h
  have hx' : sub S (1-e) (x/2) := by
    unfold sub
    rw [show 2*(x/2)+(1-e) = x by omega]
    exact hx
  have := late32 ok g lo up sites hm _ hx'
  omega

theorem short_class (ok : Sound S) (lo : Below S (M+1)) (up : Above S U)
    (sites : Filled S 64) (hm : 64 ≤ M) :
    ∃ r : Int, ∀ x, S x → M+127 < x → x%4 = r := by
  obtain ⟨e,g⟩ := ok.guard
  have he := g.1
  have oka := ok.child he
  obtain ⟨f,gf⟩ := oka.guard
  refine ⟨2*f+e,?_⟩
  intro x hx hx'
  have hx0 := late32_bit ok g lo up (sites.shrink (by omega)) (by omega) hx (by omega)
  have heb := he
  unfold Bit at heb
  have hx1 : sub S e (x/2) := by
    unfold sub
    rw [show 2*(x/2)+e = x by omega]
    exact hx
  have hx2 := late32_bit oka gf (lo.child he) (up.child he) (sites.child he)
    (by omega) hx1 (by omega)
  omega

end Erdos.P195
