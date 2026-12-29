module
public import Erdos.P600Gain
@[expose] public section
open Finset
namespace Erdos.P600
open Classical
noncomputable section

variable {n t : ℕ} {G : Graph n} {X : Vertex n → Prop} {M : Marking n}
    {u v x : Vertex n} {B : Type} [Fintype B] {P : B → Graph n}

structure Menu (G : Graph n) (X : Vertex n → Prop) (P : B → Graph n) (t : ℕ) : Prop where
  edge : ∀ i, ∀ ⦃u v⦄, P i u v → Orphan G X u v
  sym : ∀ i, ∀ ⦃u v⦄, P i u v → P i v u
  induced : ∀ i, ∀ ⦃u v w j⦄, P i u v → P i w j → G u w → v=w
  regular : ∀ u v, Orphan G X u v → (∑ i, valP (P i u v)) = t

def freeAt (M : Marking n) (x : Vertex n) := ∀ u v, ¬ M x u v

def draw (M : Marking n) (P : B → Graph n) (x : Vertex n) (i : B) : Marking n :=
  fun y u v => M y u v ∨ (y=x ∧ P i u v ∧ mult M u v < 2)

theorem Coloring.rev_mult (C : Coloring G X M) (u v) : mult M v u = mult M u v := by
  exact sum_congr rfl fun _ _ => congrArg valP (propext ⟨fun a => C.sym a,fun a => C.sym a⟩)

omit [Fintype B] in
theorem drawn_mult (P : B → Graph n) (i : B) (u v) (free : freeAt M x) :
    mult (draw M P x i) u v =
    mult M u v + valP (P i u v ∧ mult M u v < 2) := by
  have eq (y) : valP (draw M P x i y u v) =
      valP (M y u v) + (if y=x then valP (P i u v ∧ mult M u v < 2) else 0) := by
    by_cases h : y=x
    · subst y
      simp [valP,draw,free u v]
    · simp [draw,h]
  change (∑ y, valP (draw M P x i y u v)) = _
  simp only [eq,sum_add_distrib]
  simp [mult]

theorem small_one (h : mult M u v < 2) : AtMost 1 (fun z => M z u v) := by
  intro y hy z hz
  have hh : (univ.filter (fun w => M w u v)).card = mult M u v := by
    simp [mult,valP,sum_boole]
  have sub : ({y,z} : Finset (Vertex n)) ⊆ (univ.filter (fun w => M w u v)) := by
    intro w hw
    simp at hw
    rcases hw with rfl|rfl <;> simp [hy,hz.1]
  have b := card_le_card sub
  rw [card_pair hz.2.symm,hh] at b
  omega

theorem Coloring.draw_valid (C : Coloring G X M) (T : Menu G X P t)
    (hx : X x) (free : freeAt M x) (i : B) :
    Coloring G X (draw M P x i) := by
  constructor
  · rintro y u v (h|⟨rfl,_⟩)
    · exact C.center h
    · exact hx
  · rintro y u v (h|⟨_,p,_⟩)
    · exact C.edge h
    · exact T.edge i p
  · rintro y u v (h|⟨e,p,b⟩)
    · exact Or.inl (C.sym h)
    · exact Or.inr ⟨e,T.sym i p,by rwa [C.rev_mult]⟩
  · rintro y u v w (h|⟨e,p,_⟩) ⟨j,m|⟨f,q,_⟩⟩ a
    · exact C.induced h ⟨j,m⟩ a
    · exact False.elim (free u v (f ▸ h))
    · exact False.elim (free w j (e ▸ m))
    · exact T.induced i p q a
  · intro u v
    by_cases h : mult M u v < 2
    · exact atMost_add_point (small_one h) x (fun y m => m.imp_right And.left)
    · exact atMost_map (C.twice u v) id (fun _ _ e => e)
        (fun _ m => m.resolve_right (fun k => h k.2.2))

def score (G : Graph n) (X : Vertex n → Prop) (M : Marking n) (w : ℕ → ℕ) :=
  ∑ u, ∑ v, valP (Orphan G X u v) * w (mult M u v)

def stepW (q t : ℕ) (w : ℕ → ℕ) (j : ℕ) :=
  (q-t)*w j + t*w (if j<2 then j+1 else j)

theorem Menu.mean (T : Menu G X P t) (free : freeAt M x) (w : ℕ → ℕ) :
    (∑ i, score G X (draw M P x i) w) = score G X M (stepW (Fintype.card B) t w) := by
  unfold score
  rw [sum_comm]
  refine sum_congr rfl fun u _ => ?_
  rw [sum_comm]
  refine sum_congr rfl fun v _ => ?_
  by_cases h : Orphan G X u v
  · have hc : (univ.filter (fun i => P i u v)).card = t := by
      simpa [valP,sum_boole] using T.regular u v h
    have hd : (univ.filter (fun i => ¬P i u v)).card = Fintype.card B - t := by
      have := card_filter_add_card_filter_not (s:=univ) (fun i => P i u v)
      rw [hc,card_univ] at this
      omega
    rw [← sum_filter_add_sum_filter_not _ (fun i => P i u v)]
    have neg (i) (hi : i ∈ univ.filter (fun i => ¬P i u v)) :
        valP (Orphan G X u v) * w (mult (draw M P x i) u v) = w (mult M u v) := by
      simp [drawn_mult P i u v free,valP,h,(mem_filter.mp hi).2]
    have pos (i) (hi : i ∈ univ.filter (fun i => P i u v)) :
        valP (Orphan G X u v) * w (mult (draw M P x i) u v) =
          w (if mult M u v < 2 then mult M u v + 1 else mult M u v) := by
      by_cases k : mult M u v < 2 <;>
        simp [drawn_mult P i u v free,valP,h,(mem_filter.mp hi).2,k]
    rw [sum_const_nat pos,sum_const_nat neg,hc,hd]
    simp [valP,h,stepW,add_comm]
  · simp [valP,h]

end
end Erdos.P600
