import Erdos.P195Limit

/-!
Finite obstruction to two opposite binary tails, independent of the order
of the occupied labels.  In fact the interval [-2056,2055] suffices here.
-/
namespace Erdos.P195

variable {S : Sites} {U V M m e f : Int}

theorem Below.rev (h : Below S (M+1)) : Above (rev S) M := by
  intro x hx
  have := h _ hx
  omega

theorem Above.rev (h : Above S M) : Below (rev S) (M+1) := by
  intro x hx
  have := h _ hx
  omega

theorem rev_sub (S : Sites) (e : Int) :
    rev (sub S e) = sub (rev S) (1-e) := by
  funext x
  dsimp only [sub,rev]
  rw [show 2*(-1-x)+e = -1-(2*x+(1-e)) by omega]

theorem rev_rev (S : Sites) : rev (rev S) = S := by
  funext x
  unfold rev
  rw [show -1-(-1-x) = x by omega]

theorem Guard.flip (g : Guard S e) : Guard (rev S) e := by
  refine ⟨g.1,?_⟩
  intro x y h
  have h' := h.flip
  dsimp only [fork, id] at h'
  rw [show -1-(2*y+(1-e)) = 2*(-1-y)+e by omega,
      show -1-(2*x+e) = 2*(-1-x)+(1-e) by omega] at h'
  exact g.2 (-1-y) (-1-x) h'

theorem choose_index (M e r s : Int) :
    ∃ n : Int, 1024 ≤ n ∧ n ≤ 1027 ∧
      (2*M+n+2-2*e)%4 ≠ r ∧ (2*n+M+2-2*e)%4 ≠ s := by
  by_cases h₀ : (2*M+1024+2-2*e)%4 ≠ r ∧ (2*1024+M+2-2*e)%4 ≠ s
  · exact ⟨1024,by omega,by omega,h₀⟩
  by_cases h₁ : (2*M+1025+2-2*e)%4 ≠ r ∧ (2*1025+M+2-2*e)%4 ≠ s
  · exact ⟨1025,by omega,by omega,h₁⟩
  by_cases h₂ : (2*M+1026+2-2*e)%4 ≠ r ∧ (2*1026+M+2-2*e)%4 ≠ s
  · exact ⟨1026,by omega,by omega,h₂⟩
  exact ⟨1027,by omega,by omega,by omega,by omega⟩

set_option maxHeartbeats 2000000 in
theorem mixed_side (ok : Sound S) (g : Guard S e)
    (lo : Below S (V+1)) (up : Above S U)
    (right : Filled S 2056) (left : Filled (rev S) 2056)
    (peak : Peak (sub S (1-e)) M) (mhigh : 1027 ≤ M)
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
  obtain ⟨r,hr⟩ := exceptional_class (ok.child g') loE (up.child g')
    ((right.child g').shrink (by omega)) (by omega)
  obtain ⟨s,hs⟩ := exceptional_class (ok.flip.child g') loB (lo.rev.child g')
    ((left.child g').shrink (by omega)) (by omega)
  obtain ⟨n,hn,hn',hr',hs'⟩ := choose_index M e r s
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

theorem no_opposite_tails (lo : Below S (V+1)) (up : Above S U)
    (right : Filled S 2056) (left : Filled (rev S) 2056) : ¬ Sound S := by
  intro ok
  obtain ⟨e,g⟩ := ok.guard
  have he := g.1.other
  have hr := right.child he 1027 (by omega) (by omega)
  have hl := left.child he 1027 (by omega) (by omega)
  obtain ⟨p,hp,hp'⟩ := maximum (up.child he) hr
  obtain ⟨n,hn,hn'⟩ := maximum (lo.rev.child he) hl
  by_cases h : n ≤ p
  · exact mixed_side ok g lo up right left ⟨hp,hp'⟩ (hp' _ hr)
      (fun x hx => Int.le_trans (hn' x hx) h)
  · have left' : Filled (rev (rev S)) 2056 := by rw [rev_rev]; exact right
    have other : Above (sub (rev (rev S)) (1-e)) n := by
      rw [rev_rev]
      intro x hx
      have := hp' _ hx
      omega
    exact mixed_side ok.flip g.flip up.rev lo.rev left left' ⟨hn,hn'⟩ (hn' _ hl) other

end Erdos.P195
