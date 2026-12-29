import Erdos.P195Descent

/-!
Large positive indices at a node with bounded negative support must belong
to its first child.  Applying this twice leaves one exceptional residue mod 4.
-/
namespace Erdos.P195

def Filled (S : Sites) (n : Int) : Prop := ∀ x, 0 ≤ x → x < n → S x

variable {S : Sites} {e f M H U y : Int}

theorem Filled.child (h : Filled S H) (he : Bit e) :
    Filled (sub S e) (H/2) := by
  intro x hx hx'
  unfold Bit at he
  exact h _ (by omega) (by omega)

theorem Filled.shrink {k : Int} (h : Filled S H) (hk : k ≤ H) : Filled S k :=
  fun _x hx hx' => h _ hx (Int.lt_of_lt_of_le hx' hk)

theorem Filled.seeds (h : Filled S 128) : Seeds S 128 127 := by
  intro r
  exact ⟨-(r/128),h _ (by omega) (by omega),by omega,by omega⟩

theorem Guard.raiseFar {m K : Int} (g : Guard S e) (low : Below S (M+1))
    (seeds : Seeds (sub S e) m K) (peak : Peak (sub S (1-e)) y)
    (hM : 0 ≤ M) (_hK : 0 ≤ K) (gap : M+4*K+4 ≤ 2*y) :
    High (sub S e) m (2*y-K-1) := by
  intro r
  obtain ⟨t,hx,hx₁,hx₂⟩ := seeds (2*y+1-2*e-r)
  have he := g.1
  unfold Bit at he
  have hz := g.reflect low hx peak.1 hM hx₁ (by omega) (by
    intro h
    have := peak.2 _ h
    omega)
  refine ⟨-t,?_,?_⟩
  · rw [Int.mul_neg]
    rw [show -(m*t)+r = 2*y+1-2*e-(m*t+(2*y+1-2*e-r)) by omega]
    exact hz
  · rw [Int.mul_neg]
    omega

set_option maxHeartbeats 800000 in
theorem late_bound (ok : Sound S) (g : Guard S e)
    (lo : Below S (M+1)) (up : Above S U)
    (sites : Filled S 128) (hm : 256 ≤ M) :
    Above (sub S (1-e)) (M/2+255) := by
  intro x hx
  apply Int.le_of_not_gt
  intro hgt
  obtain ⟨y,hy,hy'⟩ := maximum (up.child g.1.other) hx
  have := hy' _ hx
  have sa := sites.seeds.child (m:=64) g.1
  have ha := g.raiseFar lo sa ⟨hy,hy'⟩ (by omega) (by omega) (by omega)
  have oka := ok.child g.1
  obtain ⟨f,gf⟩ := oka.guard
  have ua := up.child g.1
  have la := lo.child g.1
  obtain ⟨w,pw,hw⟩ := (ha.child (m:=32) gf.1.other).peak (ua.child gf.1.other)
  have sc := sa.child (m:=32) gf.1
  have hc := gf.raiseFar la sc pw (by omega) (by omega) (by omega)
  have lc := la.child gf.1
  have seeds : Seeds (sub (sub S e) f) 32 (M/2/2) := by
    intro r
    obtain ⟨t,ht,ht₁,ht₂⟩ := sc r
    exact ⟨t,ht,ht₁,by omega⟩
  exact no_packet (oka.child gf.1) lc (ua.child gf.1) seeds
    (hc.weaken (by omega)) (by omega)

theorem late_bit (ok : Sound S) (g : Guard S e)
    (lo : Below S (M+1)) (up : Above S U)
    (sites : Filled S 128) (hm : 256 ≤ M) {x : Int} (hx : S x)
    (big : M+511 < x) : x%2 = e := by
  have he := g.1
  unfold Bit at he
  by_cases h : x%2 = e
  · exact h
  have hx' : sub S (1-e) (x/2) := by
    unfold sub
    rw [show 2*(x/2)+(1-e) = x by omega]
    exact hx
  have := late_bound ok g lo up sites hm _ hx'
  omega

theorem exceptional_class (ok : Sound S) (lo : Below S (M+1)) (up : Above S U)
    (sites : Filled S 256) (hm : 512 ≤ M) :
    ∃ r : Int, ∀ x, S x → M+1024 < x → x%4 = r := by
  obtain ⟨e,g⟩ := ok.guard
  have he := g.1
  have oka := ok.child he
  obtain ⟨f,gf⟩ := oka.guard
  refine ⟨2*f+e,?_⟩
  intro x hx hx'
  have hx0 := late_bit ok g lo up (sites.shrink (by omega)) (by omega) hx (by omega)
  have heb := he
  unfold Bit at heb
  have hx1 : sub S e (x/2) := by
    unfold sub
    rw [show 2*(x/2)+e = x by omega]
    exact hx
  have hx2 := late_bit oka gf (lo.child he) (up.child he) (sites.child he)
    (by omega) hx1 (by omega)
  omega

end Erdos.P195
