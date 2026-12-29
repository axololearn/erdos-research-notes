module
public import Erdos.P600Count

@[expose] public section
open Finset
namespace Erdos.P600
open Classical
noncomputable section

variable {n m a k : Nat} {G : Graph n} {X : Vertex n → Prop} {M : Marking n}
    {u v : Vertex n}

def Missed (G : Graph n) (X : Vertex n → Prop) (M : Marking n) : Graph n :=
  fun u v => Orphan G X u v ∧ ¬ Assigned M u v

def Double (M : Marking n) : Graph n := fun u v => 2 ≤ mult M u v

theorem mult_none (h : ¬Assigned M u v) : mult M u v = 0 := by
  have no (x) : ¬M x u v := fun m => h ⟨x,m⟩
  simp [mult,valP,no]

theorem mult_some (h : Assigned M u v) : 1 ≤ mult M u v := by
  obtain ⟨x,hx⟩ := h
  have e := single_le_sum (f := fun z => valP (M z u v))
    (fun z _ => Nat.zero_le _) (mem_univ x)
  change valP (M x u v) ≤ mult M u v at e
  simpa only [valP,hx,ite_true] using e

theorem old_mult (A : Admissible 2 G) (h : Orphan G X u v) :
    mult (originalMark G X) u v = 1 := by
  obtain ⟨x,hx,hc⟩ := h.2.2.2
  have mx : originalMark G X x u v := ⟨hx,h.1,hc⟩
  unfold mult
  rw [sum_eq_single x]
  · simp [valP,mx]
  · intro y _ ne
    have no : ¬ originalMark G X y u v := fun m => ne (unique_common A h.1 m.2.2 hc)
    simp [valP,no]
  · simp

theorem local_gain (A : Admissible 2 G) (I : Independent G X)
    (C : Coloring G X M) (u v : Vertex n) :
    (valP (Exterior G X (originalMark G X) u v) + 2*mult (originalMark G X) u v)
      + 2*valP (Double M u v) ≤
    (valP (Exterior G X M u v) + 2*mult M u v)
      + 3*valP (Missed G X M u v) := by
  by_cases h : Orphan G X u v
  · have orig : Exterior G X (originalMark G X) u v := by
      obtain ⟨x,hx,hc⟩ := h.2.2.2
      exact ⟨h.1,h.2.1,h.2.2.1,Or.inr ⟨x,hx,h.1,hc⟩⟩
    rw [old_mult A h]
    by_cases a : Assigned M u v
    · have ext : Exterior G X M u v := ⟨h.1,h.2.1,h.2.2.1,Or.inr a⟩
      have := mult_some a
      simp [valP,orig,Double,ext,Missed,a]
      by_cases h2 : 2 ≤ mult M u v <;> simp [h2] <;> omega
    · simp [valP,orig,Double,mult_none a,Missed,h,a]
  · have no : ¬Assigned M u v := by
      rintro ⟨x,m⟩
      exact h (C.edge m)
    have no' : ¬Assigned (originalMark G X) u v := by
      rintro ⟨x,m⟩
      exact h ((original_color A I).edge m)
    simp [valP,Double,Missed,mult_none no,mult_none no',Exterior,h]

theorem recolor_gain (A : Admissible 2 G) (I : Independent G X)
    (C : Coloring G X M) :
    mass G + 2*mass (Double M) ≤ mass (Recolor G X M) + 3*mass (Missed G X M) := by
  have h := sum_le_sum (s := univ) fun u _ =>
    sum_le_sum (s := univ) fun v _ => local_gain A I C u v
  have old := (original_color A I).total
  rw [original_graph A] at old
  rw [old,C.total]
  simp only [mass,sum_add_distrib,← mul_sum] at h ⊢
  exact h

theorem gain_from_coloring (A : Admissible 2 G) (I : Independent G X)
    (C : Coloring G X M) (count : Enough G m)
    (gain : 2*k + 3*mass (Missed G X M) ≤ 2*mass (Double M))
    (top : Maximum n 3 a) : m+k ≤ a := by
  have := recolor_gain A I C
  have card := mass_enough.mpr count
  exact top.2 _ _ (C.valid A) (mass_enough.mp (by omega))

end
end Erdos.P600
