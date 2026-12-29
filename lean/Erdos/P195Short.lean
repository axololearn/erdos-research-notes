import Erdos.P195Small

/-!
The quantitative constants of the sixteen-leaf proof give the sharper
central interval [-136,135] of notes/review-195-12.md.
-/
namespace Erdos.P195

variable {S : Sites} {U V M m e f : Int}

theorem choose_short (M e r s : Int) :
    ∃ n : Int, 64 ≤ n ∧ n ≤ 67 ∧
      (2*M+n+2-2*e)%4 ≠ r ∧ (2*n+M+2-2*e)%4 ≠ s := by
  by_cases h₀ : (2*M+64+2-2*e)%4 ≠ r ∧ (2*64+M+2-2*e)%4 ≠ s
  · exact ⟨64,by omega,by omega,h₀⟩
  by_cases h₁ : (2*M+65+2-2*e)%4 ≠ r ∧ (2*65+M+2-2*e)%4 ≠ s
  · exact ⟨65,by omega,by omega,h₁⟩
  by_cases h₂ : (2*M+66+2-2*e)%4 ≠ r ∧ (2*66+M+2-2*e)%4 ≠ s
  · exact ⟨66,by omega,by omega,h₂⟩
  exact ⟨67,by omega,by omega,by omega,by omega⟩

set_option maxHeartbeats 2000000 in
theorem short_side (ok : Sound S) (g : Guard S e)
    (lo : Below S (V+1)) (up : Above S U)
    (right : Filled S 136) (left : Filled (rev S) 136)
    (peak : Peak (sub S (1-e)) M) (mhigh : 67 ≤ M)
    (other : Above (sub (rev S) (1-e)) M) : False := by
  have g' := g.1
  have loE : Below (sub S e) (M+1) := by
    intro x hx
    rw [← rev_sub] at other
    have hz : rev (sub S e) (-1-x) := by
      unfold rev
      rw [show -1-(-1-x)=x by omega]
      exact hx
    have := other _ hz
    omega
  have loB : Below (sub (rev S) e) (M+1) := by
    have := peak.2.rev
    rw [rev_sub,show 1-(1-e)=e by omega] at this
    exact this
  obtain ⟨r,hr⟩ := short_class (ok.child g') loE (up.child g')
    ((right.child g').shrink (by omega)) (by omega)
  obtain ⟨s,hs⟩ := short_class (ok.flip.child g') loB (lo.rev.child g')
    ((left.child g').shrink (by omega)) (by omega)
  obtain ⟨n,hn,hn',hr',hs'⟩ := choose_short M e r s
  have he := g'
  unfold Bit at he
  have a := left (2*n+(1-e)) (by omega) (by omega)
  have b := peak.1
  have c : ¬sub S e (2*M+n+2-2*e) :=
    fun hc => hr' (hr _ hc (by omega))
  have d : ¬sub S (1-e) (3*M+2*n+3-2*e) :=
    fun hd => by have := peak.2 _ hd; omega
  have c' : ¬sub (rev S) e (2*n+M+2-2*e) :=
    fun hc => hs' (hs _ hc (by omega))
  have d' : ¬sub (rev S) (1-e) (3*n+2*M+3-2*e) :=
    fun hd => by have := other _ hd; omega
  apply g.2 (-1-n) M
  dsimp only [fork,id]
  unfold sub at b c d c' d'
  unfold rev at a c' d'
  exact ⟨by rw [show 2*(-1-n)+e = -1-(2*n+(1-e)) by omega]; exact a,
    b,by omega,by omega,miss c (by omega),miss d (by omega),
    miss c' (by omega),miss d' (by omega)⟩

theorem short_obstruction (lo : Below S (V+1)) (up : Above S U)
    (right : Filled S 136) (left : Filled (rev S) 136) : ¬ Sound S := by
  intro ok
  obtain ⟨e,g⟩ := ok.guard
  have he := g.1.other
  have hr := right.child he 67 (by omega) (by omega)
  have hl := left.child he 67 (by omega) (by omega)
  obtain ⟨p,hp,hp'⟩ := maximum (up.child he) hr
  obtain ⟨n,hn,hn'⟩ := maximum (lo.rev.child he) hl
  by_cases h : n ≤ p
  · exact short_side ok g lo up right left ⟨hp,hp'⟩ (hp' _ hr)
      (fun x hx => Int.le_trans (hn' x hx) h)
  · have left' : Filled (rev (rev S)) 136 := by rw [rev_rev]; exact right
    have other : Above (sub (rev (rev S)) (1-e)) n := by
      rw [rev_rev]
      intro x hx
      have := hp' _ hx
      omega
    exact short_side ok.flip g.flip up.rev lo.rev left left' ⟨hn,hn'⟩ (hn' _ hl) other

end Erdos.P195


namespace Erdos.P195
variable {S : Sites} {R : Before} {U V : Int}

theorem short_prefix (lo : Below S (V+1)) (up : Above S U)
    (right : Filled S 136) (left : Filled (rev S) 136)
    (ord : Comparable S R) :
    ∃ f : Int → Int, Node f ∧ Demand S R f 0 ∧ Demand S R f 1 := by
  apply Classical.byContradiction
  intro hn
  apply short_obstruction lo up right left
  intro f hf
  by_cases h0 : Clear S f 0
  · exact ⟨0,by unfold Bit; omega,h0⟩
  by_cases h1 : Clear S f 1
  · exact ⟨1,by unfold Bit; omega,h1⟩
  exact False.elim (hn ⟨f,hf,not_clear_demand hf ord h0,not_clear_demand hf ord h1⟩)

theorem Listing.short_break (a : Listing) (avoid : ¬ a.hasAP) (m : Nat)
    (right : Filled (a.seen m) 136) (left : Filled (rev (a.seen m)) 136) :
    ¬ Opposite (a.seen m) a.before := by
  intro h
  obtain ⟨u,lo,up⟩ := a.bounded m
  obtain ⟨f,hf,h0,h1⟩ := short_prefix lo up right left (a.comparable m)
  obtain ⟨e,he,g⟩ := h f hf
  unfold Bit at he
  apply avoid
  apply a.ap_iff.mpr
  rcases show e=0 ∨ e=1 by omega with rfl | rfl
  · exact h0.four (a.initial m) g
  · exact h1.four (a.initial m) g

end Erdos.P195
