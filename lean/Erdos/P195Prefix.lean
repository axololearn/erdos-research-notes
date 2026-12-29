import Erdos.P195Mixed

/-!
Transfer the order-free statement to the actual demands from the prefix.
At the same dyadic node each of the two orientations is ruled out.
-/
namespace Erdos.P195

abbrev Before := Int → Int → Prop

def Comparable (S : Sites) (R : Before) : Prop :=
  ∀ x y, S x → S y → x ≠ y → R x y ∨ R y x

/-- The relation that must hold if the two free labels lie in opposite
children of f, with child e first on the right and last on the left. -/
def Ordered (R : Before) (f : Int → Int) (e : Int) : Prop :=
  ∀ x y : Int, R (fork f e x) (fork f (1-e) y)

/-- If a,b appear in that order, both continuations cannot be free
and in the displayed order dictated by child e. -/
def Demand (S : Sites) (R : Before) (f : Int → Int) (e : Int) : Prop :=
  ∃ a b c d, S a ∧ S b ∧ R a b ∧ c = 2*b-a ∧ d = 3*b-2*a ∧ ¬S c ∧ ¬S d ∧
   ((0 ≤ c ∧ 0 ≤ d ∧ ∃ i j : Int, c = fork f e i ∧ d = fork f (1-e) j) ∨
    (c < 0 ∧ d < 0 ∧ ∃ i j : Int, d = fork f e i ∧ c = fork f (1-e) j))

variable {S : Sites} {U V e : Int} {f : Int → Int} {R : Before}

theorem Node.reflection (h : Node f) (x y : Int) :
    f (2*y-x) = 2*f y - f x := by
  induction h generalizing x y with
  | top => rfl
  | @down f b _ _ ih =>
    dsimp only [fork]
    rw [show 2*(2*y-x)+b = 2*(2*y+b)-(2*x+b) by omega,ih]

theorem Node.third (h : Node f) (x y : Int) :
    f (3*y-2*x) = 3*f y - 2*f x := by
  rw [show 3*y-2*x = 2*(2*y-x)-y by omega, h.reflection, h.reflection]
  omega

theorem not_clear_demand (h : Node f) (ord : Comparable S R) (bad : ¬Clear S f e) :
    Demand S R f e := by
  apply Classical.byContradiction
  intro no
  apply bad
  intro i j hp
  let x := fork f e i
  let y := fork f (1-e) j
  change Exposed S x y at hp
  obtain ⟨hx,hy,hn,hp,hc,hd,hc',hd'⟩ := hp
  have xy : x ≠ y := by omega
  rcases ord _ _ hx hy xy with rel | rel
  · refine no ⟨x,y,2*y-x,3*y-2*x,hx,hy,rel,rfl,rfl,hc,hd,Or.inl ?_⟩
    refine ⟨hp,by omega,2*j-i+1-2*e,3*j-2*i+1-2*e,?_,?_⟩
    · dsimp only [x,y,fork]
      rw [← h.reflection]
      congr 1
      omega
    · dsimp only [x,y,fork]
      rw [← h.third]
      congr 1
      omega
  · refine no ⟨y,x,2*x-y,3*x-2*y,hy,hx,rel,rfl,rfl,hc',hd',Or.inr ?_⟩
    refine ⟨hn,by omega,3*i-2*j+2*e-1,2*i-j+2*e-1,?_,?_⟩
    · dsimp only [x,y,fork]
      rw [← h.third]
      congr 1
      omega
    · dsimp only [x,y,fork]
      rw [← h.reflection]
      congr 1
      omega

/-- The finite mixed-prefix theorem, with a slightly shorter central interval. -/
theorem mixed_prefix (lo : Below S (V+1)) (up : Above S U)
    (right : Filled S 2056) (left : Filled (rev S) 2056)
    (ord : Comparable S R) :
    ∃ f : Int → Int, Node f ∧ Demand S R f 0 ∧ Demand S R f 1 := by
  apply Classical.byContradiction
  intro hn
  apply no_opposite_tails lo up right left
  intro f hf
  by_cases h0 : Clear S f 0
  · exact ⟨0,by unfold Bit; omega,h0⟩
  by_cases h1 : Clear S f 1
  · exact ⟨1,by unfold Bit; omega,h1⟩
  exact False.elim (hn ⟨f,hf,not_clear_demand hf ord h0,not_clear_demand hf ord h1⟩)

def Initial (S : Sites) (R : Before) : Prop := ∀ x y, S x → ¬S y → R x y

def Fours (R : Before) : Prop :=
  ∃ a d : Int, d ≠ 0 ∧ R a (a+d) ∧ R (a+d) (a+2*d) ∧ R (a+2*d) (a+3*d)

def OppositeAt (S : Sites) (R : Before) (f : Int → Int) (e : Int) : Prop :=
  ∀ i j, let c := fork f e i; let d := fork f (1-e) j
         ¬ S c → ¬ S d → (0 ≤ c → 0 ≤ d → R c d) ∧ (c < 0 → d < 0 → R d c)

def Opposite (S : Sites) (R : Before) : Prop :=
  ∀ f, Node f → ∃ e, Bit e ∧ OppositeAt S R f e

theorem Demand.four (h : Demand S R f e) (init : Initial S R)
    (binary : OppositeAt S R f e) : Fours R := by
  obtain ⟨a,b,c,d,ha,hb,hab,hc,hd,hc',hd',hord⟩ := h
  have ab : a ≠ b := by
    intro heq
    apply hc'
    rw [show c = b by omega]
    exact hb
  have hbc := init b c hb hc'
  have hcd : R c d := by
    rcases hord with ⟨hc,hd,i,j,rfl,rfl⟩ | ⟨hc,hd,i,j,rfl,rfl⟩
    · exact (binary i j hc' hd').1 hc hd
    · exact (binary i j hd' hc').2 hd hc
  refine ⟨a,b-a,by omega,?_⟩
  rw [show a+(b-a)=b by omega, show a+2*(b-a)=c by omega,show a+3*(b-a)=d by omega]
  exact ⟨hab,hbc,hcd⟩

theorem prefix_four (lo : Below S (V+1)) (up : Above S U)
    (right : Filled S 2056) (left : Filled (rev S) 2056)
    (ord : Comparable S R) (init : Initial S R) (binary : Opposite S R) :
    Fours R := by
  obtain ⟨f,hf,h0,h1⟩ := mixed_prefix lo up right left ord
  obtain ⟨e,he,h⟩ := binary f hf
  unfold Bit at he
  rcases show e=0 ∨ e=1 by omega with rfl | rfl
  · exact h0.four init h
  · exact h1.four init h

end Erdos.P195
