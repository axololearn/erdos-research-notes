module
public import Mathlib.Order.Fin.Basic
public import Mathlib.Order.Monotone.Basic
public import Mathlib.Data.Set.Image

@[expose] public section
namespace Erdos.P84.Rails

theorem sorted_unique {n : ℕ} {f g : Fin n → ℤ}
    (hf : StrictMono f) (hg : StrictMono g) (hr : Set.range f = Set.range g) :
    f = g := by
  suffices hh : ∀ k : ℕ, ∀ i : Fin n, i.val = k → f i = g i by
    exact funext (fun i => hh _ i rfl)
  intro k
  induction k using Nat.strong_induction_on with
  | ind k ih =>
    intro i hi
    obtain ⟨j,hj⟩ := show f i ∈ Set.range g from hr ▸ Set.mem_range_self i
    obtain ⟨l,hl⟩ := show g i ∈ Set.range f from hr.symm ▸ Set.mem_range_self i
    rcases lt_trichotomy (f i) (g i) with h | h | h
    · have hji := hg.lt_iff_lt.mp (show g j < g i by omega)
      have he := ih j.val (by omega) j rfl
      have := hf hji
      omega
    · exact h
    · have hli := hf.lt_iff_lt.mp (show f l < f i by omega)
      have he := ih l.val (by omega) l rfl
      have := hg hli
      omega

structure Data (n : ℕ) where
  A : ℤ
  B : ℤ
  s : Fin (n+1) → ℤ
  p : Fin (n+1) → ℤ
  r : Fin (n+1) → ℤ

namespace Data
variable {n : ℕ} (d : Data n)

def P (i : Fin (n+1)) := d.s i + d.r i
def Q (i : Fin (n+1)) := d.A + d.B - d.s i + d.r i
def X (i : Fin (n+1)) := d.B + d.p i + d.r i
def Y (i : Fin (n+1)) := d.A - d.p i + d.r i

structure Good : Prop where
  s0 : d.s 0 = 0
  p0 : d.p 0 = 0
  hp : StrictMono d.P
  hq : StrictAnti d.Q
  single : ∀ i j h, d.X i + d.Y j = d.A + d.B + 2*d.r h → i = h ∧ j = h

def record : Set ℤ × Set ℤ × Set ℤ × Set ℤ :=
  (Set.range d.P,Set.range d.Q,Set.range d.X,Set.range d.Y)

theorem unique {d e : Data n} (gd : d.Good) (ge : e.Good) (hr : d.record = e.record) :
    d = e := by
  simp only [record,Prod.mk.injEq] at hr
  obtain ⟨hP,hQ,hX,hY⟩ := hr
  have h1 := sorted_unique gd.hp ge.hp hP
  have h2 : (fun i => -d.Q i) = (fun i => -e.Q i) := by
    refine sorted_unique (f:=fun i => -d.Q i) (g:=fun i => -e.Q i) (fun _ _ h => by have := gd.hq h; dsimp only; omega)
      (fun _ _ h => by have := ge.hq h; dsimp only; omega) ?_
    rw [show (fun i => -d.Q i) = Neg.neg ∘ d.Q from rfl,
        show (fun i => -e.Q i) = Neg.neg ∘ e.Q from rfl,
        Set.range_comp,Set.range_comp,hQ]
  have hS : d.A+d.B = e.A+e.B := by
    have h3 := congrFun h1 0
    have h4 := congrFun h2 0
    simp only [P,Q,gd.s0,ge.s0] at h3 h4
    omega
  have hrs (i) : d.r i = e.r i ∧ d.s i = e.s i := by
    have h3 := congrFun h1 i
    have h4 := congrFun h2 i
    simp only [P,Q] at h3 h4
    omega
  have hx (i) : d.X i = e.X i := by
    obtain ⟨j,hj⟩ := show d.X i ∈ Set.range e.X from hX ▸ Set.mem_range_self i
    obtain ⟨k,hk⟩ := show d.Y i ∈ Set.range e.Y from hY ▸ Set.mem_range_self i
    have he := ge.single j k i (by rw [hj,hk]; unfold X Y; have := hrs i; omega)
    rw [he.1] at hj
    exact hj.symm
  have hb : d.B=e.B := by
    have h := hx 0
    simp only [X,gd.p0,ge.p0] at h
    have := hrs 0
    omega
  have ha : d.A=e.A := by omega
  have hp : d.p=e.p := by
    funext i
    have h := hx i
    unfold X at h
    have := hrs i
    omega
  have hs := funext (fun i => (hrs i).2)
  have ht := funext (fun i => (hrs i).1)
  cases d
  cases e
  congr

end Data
end Erdos.P84.Rails
