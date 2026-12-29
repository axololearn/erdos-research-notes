module
public import Erdos.P835Orient

@[expose] public section
namespace Erdos.P835.Orient
open Finset
variable {α : Type*} [DecidableEq α]

/-- The lower and upper extension conditions on blocks of size r+1. -/
structure Local (V : Finset α) (r : ℕ) (A : Finset α → ℤ) : Prop where
  extend : ∀ T ⊆ V, T.card=r → (∑ x ∈ V \ T, A (insert x T)) = 1
  remove : ∀ S ⊆ V, S.card=r+2 → (∑ x ∈ S, A (S.erase x)) = 1

variable {V W : Finset α} {r : ℕ} {A D : Finset α → ℤ} {i j l : α}

def app (A : Finset α → ℤ) (i : α) (T : Finset α) := A (insert i T)

theorem Local.down (ha : Local V r A) (hsub : W ⊆ V)
    (hi : i ∈ V) (hi' : i ∉ W) : Down W r (app A i) A := by
  intro S hs
  obtain ⟨hsw,hc⟩ := mem_powersetCard.mp hs
  have his : i ∉ S := fun h => hi' (hsw h)
  have e := ha.remove (insert i S) (insert_subset hi (hsw.trans hsub))
    (by rw [card_insert_of_notMem his,hc])
  rw [sum_insert his,erase_insert his] at e
  have eq : (∑ x ∈ S, A ((insert i S).erase x)) = ∑ x ∈ S, app A i (S.erase x) := by
    apply sum_congr rfl
    intro x hx
    have hxi : x ≠ i := by rintro rfl; contradiction
    rw [erase_insert_of_ne hxi.symm]
    rfl
  rw [eq] at e
  omega

theorem Local.triple (ha : Local V r A)
    (heq : V = insert i (insert j (insert l W)))
    (hi : i ∉ W) (hj : j ∉ W) (hl : l ∉ W)
    (hij : i ≠ j) (hil : i ≠ l) (hjl : j ≠ l) :
    Triple W r (app A i) (app A j) (app A l) A := by
  have hsub : W ⊆ V := by
    intro x hx
    simp [heq,hx]
  refine ⟨?_,ha.down hsub (by simp [heq]) hi,ha.down hsub (by simp [heq]) hj,
    ha.down hsub (by simp [heq]) hl⟩
  intro T ht
  obtain ⟨hsw,hc⟩ := mem_powersetCard.mp ht
  have hit : i ∉ T := fun h => hi (hsw h)
  have hjt : j ∉ T := fun h => hj (hsw h)
  have hlt : l ∉ T := fun h => hl (hsw h)
  have eq : V \ T = insert i (insert j (insert l (W \ T))) := by
    ext x
    simp only [heq,mem_sdiff,mem_insert]
    by_cases xi : x=i
    · subst x; simp [hit]
    by_cases xj : x=j
    · subst x; simp [hjt]
    by_cases xl : x=l
    · subst x; simp [hlt]
    simp [xi,xj,xl]
  have e := ha.extend T (hsw.trans hsub) hc
  rw [eq,sum_insert (by simp [hij,hil,hi]),sum_insert (by simp [hjl,hj]),
    sum_insert (by simp [hl])] at e
  simpa only [app,add_assoc] using e

theorem Local.alternating (ha : Local V r A) (hd : Local V r D)
    (heq : V = insert i (insert j (insert l W)))
    (hi : i ∉ W) (hj : j ∉ W) (hl : l ∉ W)
    (hij : i ≠ j) (hil : i ≠ l) (hjl : j ≠ l)
    (hw : W.card=2*r-1) (hr : 3 ≤ r) :
    c W r (app A i) (app A j) (app D i) (app D j) +
     c W r (app A i) (app A l) (app D i) (app D l) = 0 :=
  alternate (ha.triple heq hi hj hl hij hil hjl)
    (hd.triple heq hi hj hl hij hil hjl) hw hr

end Erdos.P835.Orient
