import Erdos.P195

/-!
Pairs in consecutive generations of the tree.
All coordinates in a branch are divided by two after removing its low bit.
-/
namespace Erdos.P195

def Seeds (S : Sites) (m L : Int) : Prop :=
  ∀ r : Int, ∃ t : Int, S (m*t+r) ∧ 0 ≤ m*t+r ∧ m*t+r ≤ L

def High (S : Sites) (m H : Int) : Prop :=
  ∀ r : Int, ∃ t : Int, S (m*t+r) ∧ H ≤ m*t+r

def Peak (S : Sites) (y : Int) : Prop := S y ∧ Above S y

def Guard (S : Sites) (e : Int) : Prop := Bit e ∧ Clear S id e

variable {S : Sites} {m L H U e y : Int}

theorem Sound.guard (h : Sound S) : ∃ e, Guard S e := h id Node.top

theorem Seeds.child (h : Seeds S (2*m) L) (he : Bit e) :
    Seeds (sub S e) m (L/2) := by
  intro r
  obtain ⟨t,ht,hlo,hhi⟩ := h (2*r+e)
  rw [Int.mul_assoc] at ht hlo hhi
  unfold Bit at he
  refine ⟨t,?_,by omega,by omega⟩
  unfold sub
  rw [show 2*(m*t+r)+e = 2*(m*t)+(2*r+e) by omega]
  exact ht

theorem High.child (h : High S (2*m) H) (he : Bit e) :
    High (sub S e) m (H/2) := by
  intro r
  obtain ⟨t,ht,hhi⟩ := h (2*r+e)
  rw [Int.mul_assoc] at ht hhi
  unfold Bit at he
  refine ⟨t,?_,by omega⟩
  unfold sub
  rw [show 2*(m*t+r)+e = 2*(m*t)+(2*r+e) by omega]
  exact ht

theorem Above.child (h : Above S U) (he : Bit e) : Above (sub S e) (U/2) := by
  intro x hx
  have := h _ hx
  unfold Bit at he
  omega

theorem Below.child (h : Below S (L+1)) (he : Bit e) :
    Below (sub S e) (L/2+1) := by
  intro x hx
  have := h _ hx
  unfold Bit at he
  omega

theorem High.peak (h : High S m H) (hu : Above S U) :
    ∃ y, Peak S y ∧ H ≤ y := by
  obtain ⟨t,ht,hhi⟩ := h 0
  obtain ⟨y,hy,hy'⟩ := maximum hu ht
  exact ⟨y,⟨hy,hy'⟩,Int.le_trans hhi (hy' _ ht)⟩

theorem Peak.lower (hp : Peak S y) (h : High S m H) : H ≤ y := by
  obtain ⟨t,ht,hhi⟩ := h 0
  exact Int.le_trans hhi (hp.2 _ ht)

theorem High.weaken {A : Int} (h : High S m H) (h' : A ≤ H) : High S m A := by
  intro r
  obtain ⟨t,ht,hhi⟩ := h r
  exact ⟨t,ht,Int.le_trans h' hhi⟩

/-- Consequence of avoiding an exposed pair at the top node, in child indices. -/
theorem Guard.reflect (g : Guard S e) (lo : Below S (L+1))
    {x : Int} (hx : sub S e x) (hy : sub S (1-e) y)
    (l : 0 ≤ L) (x0 : 0 ≤ x)
    (gap : L+1 < (2*y+(1-e))-2*(2*x+e))
    (free : ¬ sub S (1-e) (3*y+1-2*e-2*x)) :
    sub S e (2*y+1-2*e-x) := by
  apply Classical.byContradiction
  intro hc
  have he := g.1
  unfold Bit at he
  apply g.2 x y
  unfold sub at hc free
  dsimp only [fork, id]
  refine ⟨hx,hy,?_,?_,miss hc (by omega),miss free (by omega),?_,?_⟩
  · have := lo _ hx
    have := lo _ hy
    omega
  · have := lo _ hx
    have := lo _ hy
    omega
  · intro h
    have := lo _ h
    omega
  · intro h
    have := lo _ h
    omega

/-- All earlier leaves acquire a high point by reflecting one low witness per leaf. -/
theorem Guard.boost (g : Guard S e) (lo : Below S (L+1))
    (s : Seeds (sub S e) m (L/2))
    (p : Peak (sub S (1-e)) y) (big : 2*L ≤ y) (l : 4 ≤ L) :
    High (sub S e) m (2*y-L/2-1) := by
  intro r
  obtain ⟨t,hx,hx₁,hx₂⟩ := s (2*y+1-2*e-r)
  have he := g.1
  unfold Bit at he
  have hz := g.reflect lo hx p.1 (by omega) hx₁ (by omega) (by
    intro h
    have := p.2 _ h
    omega)
  refine ⟨-t,?_,?_⟩
  · rw [Int.mul_neg]
    rw [show -(m*t)+r = 2*y+1-2*e-(m*t+(2*y+1-2*e-r)) by omega]
    exact hz
  · rw [Int.mul_neg]
    omega

end Erdos.P195
