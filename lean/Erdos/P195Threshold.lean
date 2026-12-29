import Erdos.P195ThirtyNine

/-! Exact threshold for two successive central slots on an arithmetic grid. -/
namespace Erdos.P195

def Realizes (n : Nat) :=
  ∃ t, UniqueTime (2*n+2) t ∧ ThreeBlocks n t ∧ ¬Progression (2*n+2) t

theorem Realizes.trim {m n : Nat} (ex : Realizes n) (h : m ≤ n) : Realizes m := by
  obtain ⟨t,hu,⟨hp,hq⟩,hn⟩ := ex
  let a := n-m
  refine ⟨fun i => t (i+a),?_,⟨?_,?_⟩,?_⟩
  · intro i j hi hj e
    have eq := hu (i+a) (j+a) (by omega) (by omega) e
    omega
  · intro i j hi hi' hj hj'
    exact hp (i+a) (j+a) (by omega) (by omega) (by omega) (by omega)
  · intro i j hi hi' hj
    exact hq (i+a) (j+a) (by omega) (by omega) (by omega)
  · rintro ⟨i,j,k,l,hp,hq,ne,hi,hj,hk,hl,u,v,w⟩
    exact hn ⟨i+a,j+a,k+a,l+a,by omega,by omega,by omega,by omega,by omega,
      by omega,by omega,u,v,w⟩

theorem two_centers_iff (n : Nat) : Realizes n ↔ n ≤ 39 := by
  constructor
  · intro h
    by_cases ha : n ≤ 39
    · exact ha
    obtain ⟨t,hu,hb,hn⟩ := h.trim (m := 40) (by omega)
    exact False.elim (hn (force_four t hu hb))
  · exact fun h => (show Realizes 39 from ⟨SmallWitness.rank,SmallWitness.witness⟩).trim h

end Erdos.P195
