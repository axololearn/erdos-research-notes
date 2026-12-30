module
public import Erdos.P84Rails

@[expose] public section
namespace Erdos.P84.Prism

abbrev Pair (n) := {p : Fin (n+3) × Fin (n+3) // p.1 < p.2}

structure Model (n : ℕ) where
  K : ℤ
  s : Fin (n+3) → ℤ
  p : Fin (n+3) → ℤ
  r : Fin (n+3) → ℤ

namespace Model
variable {n : ℕ} (m : Model n)

def dist (a : Pair n) := m.s a.val.2 - m.s a.val.1
def rise (a : Pair n) := m.p a.val.2 - m.p a.val.1
def total (a : Pair n) := m.r a.val.1 + m.r a.val.2
def T (a : Pair n) := m.total a + m.dist a
def M (a : Pair n) := m.K + m.total a - m.dist a
def E (a : Pair n) := m.total a - m.rise a
def J (a : Pair n) := m.total a + m.rise a

def obs := (m.K,Set.range m.T,Set.range m.M,Set.range m.E,Set.range m.J)

structure Good : Prop where
  p0 : m.p 0 = 0
  distinct : Function.Injective m.dist
  match4 : ∀ a b c d, m.T a + m.M b - m.K = m.E c + m.J d → a=b ∧ a=c ∧ a=d

theorem identify {m u : Model n} (gu : u.Good) (hs : m.s = u.s)
    (hr : m.obs = u.obs) (a : Pair n) :
    m.total a = u.total a ∧ m.rise a = u.rise a := by
  simp only [obs,Prod.mk.injEq] at hr
  obtain ⟨hK,hT,hM,hE,hJ⟩ := hr
  obtain ⟨i,hi⟩ := show m.T a ∈ Set.range u.T from hT ▸ Set.mem_range_self a
  obtain ⟨j,hj⟩ := show m.M a ∈ Set.range u.M from hM ▸ Set.mem_range_self a
  obtain ⟨k,hk⟩ := show m.E a ∈ Set.range u.E from hE ▸ Set.mem_range_self a
  obtain ⟨l,hl⟩ := show m.J a ∈ Set.range u.J from hJ ▸ Set.mem_range_self a
  have hm := gu.match4 i j k l (by rw [hi,hj,hk,hl,← hK]; unfold T M E J; omega)
  obtain ⟨rfl,rfl,rfl⟩ := hm
  unfold T at hi
  unfold M at hj
  unfold E at hk
  unfold J at hl
  have hd : m.dist a = u.dist a := by simp only [dist,hs]
  have hi' : i=a := gu.distinct (by omega)
  subst i
  omega

theorem unique {m u : Model n} (gm : m.Good) (gu : u.Good)
    (hs : m.s = u.s) (hr : m.obs = u.obs) : m = u := by
  have hK : m.K=u.K := congrArg Prod.fst hr
  have hp : m.p = u.p := by
    funext i
    by_cases he : i=0
    · rw [he,gm.p0,gu.p0]
    have hi : (0 : Fin (n+3)) < i := by
      change 0 < i.val
      exact Nat.pos_of_ne_zero (fun h => he (Fin.ext h))
    have h := (identify gu hs hr ⟨(0,i),hi⟩).2
    simp only [rise,gm.p0,gu.p0,Int.sub_zero] at h
    exact h
  have h (i j : Fin (n+3)) (hij : i < j) : m.r i + m.r j = u.r i + u.r j :=
    (identify gu hs hr ⟨(i,j),hij⟩).1
  let a : Fin (n+3) := ⟨0,by omega⟩
  let b : Fin (n+3) := ⟨1,by omega⟩
  let c : Fin (n+3) := ⟨2,by omega⟩
  have ha : m.r a = u.r a := by
    have := h a b (by change (0:ℕ)<1; decide)
    have := h a c (by change (0:ℕ)<2; decide)
    have := h b c (by change (1:ℕ)<2; decide)
    omega
  have ht : m.r = u.r := by
    funext i
    by_cases hi : i=a
    · rw [hi,ha]
    have := h a i (by change 0<i.val; exact Nat.pos_of_ne_zero (fun h => hi (Fin.ext h)))
    omega
  cases m
  cases u
  congr

end Model
end Erdos.P84.Prism
