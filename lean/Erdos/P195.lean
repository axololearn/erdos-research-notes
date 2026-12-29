import Std

/-!
Erdős 195.  Basic definitions for the binary-tail obstruction.
The two signs are split at 0.  The branch maps act on the signed labels.
See notes/195/mixto.md and notes/195/masa.md.
-/
namespace Erdos.P195

abbrev Sites := Int → Prop

def Bit (e : Int) : Prop := 0 ≤ e ∧ e ≤ 1

theorem Bit.other {e : Int} (h : Bit e) : Bit (1-e) := by
  unfold Bit at *
  omega

def rev (S : Sites) : Sites := fun x => S (-1-x)
def sub (S : Sites) (e : Int) : Sites := fun x => S (2*x+e)

/-- An exposed pair, independent of the order of the prefix. -/
def Exposed (S : Sites) (x y : Int) : Prop :=
  S x ∧ S y ∧ 2*x-y < 0 ∧ 0 ≤ 2*y-x ∧
    ¬ S (2*y-x) ∧ ¬ S (3*y-2*x) ∧ ¬ S (2*x-y) ∧ ¬ S (3*x-2*y)

theorem miss {S : Sites} {x y : Int} (h : ¬S x) (e : y=x) : ¬S y := e.symm ▸ h

theorem Exposed.child {S : Sites} {x y e : Int} (h : Exposed (sub S e) x y)
    (he : Bit e) : Exposed S (2*x+e) (2*y+e) := by
  unfold Exposed sub at h
  unfold Exposed
  unfold Bit at he
  rcases h with ⟨hx,hy,hx',hy',hc,hd,ha,hb⟩
  exact ⟨hx,hy,by omega,by omega,
    miss hc (by omega), miss hd (by omega),
    miss ha (by omega), miss hb (by omega)⟩

theorem Exposed.flip {S : Sites} {x y : Int} (h : Exposed (rev S) x y) :
    Exposed S (-1-y) (-1-x) := by
  unfold Exposed rev at h
  unfold Exposed
  rcases h with ⟨hx,hy,hx',hy',hc,hd,ha,hb⟩
  exact ⟨hy,hx,by omega,by omega,
    miss ha (by omega), miss hb (by omega),
    miss hc (by omega), miss hd (by omega)⟩

/-- Maps onto the nodes of the binary tree, using the least significant bit first. -/
def fork (f : Int → Int) (e : Int) : Int → Int := fun z => f (2*z+e)

inductive Node : (Int → Int) → Prop where
  | top : Node id
  | down {f : Int → Int} {e : Int} : Node f → Bit e → Node (fork f e)

theorem Node.embed {e : Int} {f : Int → Int} (h : Node f) (he : Bit e) :
    Node (fun z => 2*f z+e) := by
  induction h with
  | top => exact Node.down Node.top he
  | down _ hb ih => exact Node.down ih hb

theorem Node.flip {f : Int → Int} (h : Node f) :
    Node (fun z => -1-f (-1-z)) := by
  induction h with
  | top =>
    have eq : (fun z : Int => -1-id (-1-z)) = id := by
      funext z
      simp
      omega
    rw [eq]
    exact Node.top
  | @down f e _ hb ih =>
    have eq : (fun z : Int => -1-fork f e (-1-z)) =
        fork (fun z => -1-f (-1-z)) (1-e) := by
      funext z
      unfold fork
      rw [show 2*(-1-z)+e = -1-(2*z+(1-e)) by omega]
    rw [eq]
    exact Node.down ih hb.other

/-- Choosing child e first creates no exposed pair in this node. -/
def Clear (S : Sites) (f : Int → Int) (e : Int) : Prop :=
  ∀ x y : Int, ¬ Exposed S (fork f e x) (fork f (1-e) y)

/-- Every node admits one of the two local choices. -/
def Sound (S : Sites) : Prop :=
  ∀ f : Int → Int, Node f → ∃ e : Int, Bit e ∧ Clear S f e

theorem Sound.child {S : Sites} {e : Int} (h : Sound S) (he : Bit e) :
    Sound (sub S e) := by
  intro f hf
  obtain ⟨b,hb,hclear⟩ := h _ (hf.embed he)
  exact ⟨b,hb,fun x y hbad => hclear x y (hbad.child he)⟩

theorem Sound.flip {S : Sites} (h : Sound S) : Sound (rev S) := by
  intro f hf
  obtain ⟨b,hb,hclear⟩ := h _ hf.flip
  refine ⟨b,hb,?_⟩
  intro x y hbad
  apply hclear (-1-y) (-1-x)
  dsimp only [fork]
  rw [show -1-(2*(-1-y)+b) = 2*y+(1-b) by omega,
      show -1-(2*(-1-x)+(1-b)) = 2*x+b by omega]
  exact hbad.flip

def Above (S : Sites) (U : Int) := ∀ x : Int, S x → x ≤ U
def Below (S : Sites) (L : Int) := ∀ x : Int, S x → -L ≤ x

/-- A maximum of a predicate on integers exists if it has a witness and a bound. -/
theorem maximum {S : Sites} {U z : Int} (h : Above S U) (hz : S z) :
    ∃ y : Int, S y ∧ Above S y := by
  suffices ∀ n : Nat, ∀ x : Int, S x → U-x ≤ (n:Int) → ∃ y : Int, S y ∧ Above S y from
    this (U-z).toNat z hz (by omega)
  intro n
  induction n with
  | zero =>
    intro x hx hn
    exact ⟨x,hx,fun y hy => by have := h y hy; omega⟩
  | succ n ih =>
    intro x hx hn
    by_cases high : ∃ y, S y ∧ x < y
    · obtain ⟨y,hy,hy'⟩ := high
      exact ih y hy (by omega)
    · exact ⟨x,hx,fun y hy => by
        have hxy : ¬ x < y := fun hlt => high ⟨y,hy,hlt⟩
        omega⟩

end Erdos.P195
