module
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith

/-! Conditional propagation from one uniformity via the link argument. -/
@[expose] public section
namespace Erdos.P719.Links
open Finset
variable {α : Type*}
abbrev Family (α : Type*) := Finset (Finset α)

def Packed (k : ℕ) (M : Family α) : Prop :=
  ∀ A ∈ M, ∀ B ∈ M, ∀ F : Finset α, F.card + 1 = k → F ⊆ A → F ⊆ B → A = B

def Covered (k : ℕ) (C S : Family α) : Prop :=
  ∀ A ∈ S, ∃ F ∈ C, F.card + 1 = k ∧ F ⊆ A

def Bound (α : Type*) (k : ℕ) : Prop :=
  ∀ S : Family α, (∀ A ∈ S, A.card = k) →
    ∃ M C : Family α, M ⊆ S ∧ Packed k M ∧ Covered k C S ∧
      250 * C.card + 251 * M.card ≤ 250 * k * M.card

variable [DecidableEq α]

private theorem move {A F : Finset α} {v : α}
    (h : F ⊆ insert v A) (n : v ∉ F) : F ⊆ A := by
  intro x hx
  rcases mem_insert.mp (h hx) with e | h'
  · subst x
    exact False.elim (n hx)
  exact h'

theorem step {k : ℕ} (base : Bound α k) : Bound α (k+1) := by
  classical
  intro S
  induction S using Finset.strongInductionOn with
  | _ S ih =>
    intro uniform
    by_cases he : S = ∅
    · subst S
      exact ⟨∅,∅,by simp [Packed,Covered]⟩
    obtain ⟨A,hA⟩ := ne_empty_iff_nonempty.mp he
    obtain ⟨v,hv⟩ := card_pos.mp (show 0 < A.card by rw [uniform A hA]; omega)
    let L := (S.filter fun X => v ∈ X).image fun X => X.erase v
    have memL {X : Finset α} (hx : X ∈ L) :
        X.card = k ∧ v ∉ X ∧ insert v X ∈ S := by
      obtain ⟨Y,hy,rfl⟩ := mem_image.mp hx
      obtain ⟨hY,vy⟩ := mem_filter.mp hy
      rw [card_erase_of_mem vy,uniform Y hY,insert_erase vy]
      exact ⟨by omega,notMem_erase _ _,hY⟩
    obtain ⟨M,C,mL,mp,cc,bc⟩ := base L fun _ h => (memL h).1
    let T := S.filter fun X => v ∉ X ∧ ∀ Y ∈ M, ¬ Y ⊆ X
    have st : T ⊂ S := by
      refine ⟨filter_subset _ _, fun h => ?_⟩
      exact (mem_filter.mp (h hA)).2.1 hv
    obtain ⟨P,Q,pT,pp,qc,bq⟩ := ih T st fun X h => uniform X (st.1 h)
    let lift := fun B : Finset α => insert v B
    have dis : Disjoint (M.image lift) P := by
      rw [disjoint_left]
      intro X h hp
      obtain ⟨Y,hy,rfl⟩ := mem_image.mp h
      exact (mem_filter.mp (pT hp)).2.1 (mem_insert_self ..)
    have full : M.image lift ⊆ S := by
      intro X hx
      obtain ⟨Y,hy,rfl⟩ := mem_image.mp hx
      exact (memL (mL hy)).2.2
    have top {X F : Finset α} (hx : X ∈ M) (hf : F.card + 1 = k + 1)
        (h : F ⊆ lift X) (vF : v ∉ F) : F = X := by
      exact eq_of_subset_of_card_le (move h vF) (by rw [(memL (mL hx)).1]; omega)
    have sep {X Y F : Finset α} (hx : X ∈ M.image lift) (hy : Y ∈ P)
        (hf : F.card + 1 = k + 1) (fg : F ⊆ X) (fh : F ⊆ Y) : False := by
      obtain ⟨W,hw,rfl⟩ := mem_image.mp hx
      obtain ⟨vy,ny⟩ := (mem_filter.mp (pT hy)).2
      exact ny W hw ((top hw hf fg fun h => vy (fh h)) ▸ fh)
    refine ⟨M.image lift ∪ P,C.image lift ∪ M ∪ Q,
      union_subset full (Subset.trans pT st.1),?_,?_,?_⟩
    · intro X hx Y hy F hf fg fh
      rcases mem_union.mp hx with ax|ax <;> rcases mem_union.mp hy with ay|ay
      · obtain ⟨U,hu,rfl⟩ := mem_image.mp ax
        obtain ⟨W,hw,rfl⟩ := mem_image.mp ay
        by_cases vF : v ∈ F
        · have get {Z : Finset α} (h : F ⊆ lift Z) : F.erase v ⊆ Z := by
            exact move (Subset.trans (erase_subset _ _) h) (notMem_erase _ _)
          exact congrArg lift (mp U hu W hw (F.erase v)
            (by rw [card_erase_of_mem vF]; have := card_pos.mpr ⟨v,vF⟩; omega)
            (get fg) (get fh))
        exact congrArg lift ((top hu hf fg vF).symm.trans (top hw hf fh vF))
      · exact False.elim (sep ax ay hf fg fh)
      · exact False.elim (sep ay ax hf fh fg)
      exact pp X ax Y ay F hf fg fh
    · intro X hx
      by_cases h : v ∈ X
      · have hxl : X.erase v ∈ L :=
          mem_image.mpr ⟨X,mem_filter.mpr ⟨hx,h⟩,rfl⟩
        obtain ⟨F,hf,hc,hs⟩ := cc _ hxl
        have vn : v ∉ F := fun hh => (memL hxl).2.1 (hs hh)
        exact ⟨lift F, mem_union_left _ (mem_union_left _ (mem_image_of_mem _ hf)),
          by dsimp [lift]; rw [card_insert_of_notMem vn]; omega,
          insert_subset_iff.mpr ⟨h,Subset.trans hs (erase_subset ..)⟩⟩
      by_cases sub : ∃ Y ∈ M, Y ⊆ X
      · obtain ⟨Y,hy,hs⟩ := sub
        exact ⟨Y,mem_union_left _ (mem_union_right _ hy),by rw [(memL (mL hy)).1],hs⟩
      obtain ⟨Y,hy,hc,hs⟩ :=
        qc X (mem_filter.mpr ⟨hx,h,fun Y hy hs => sub ⟨Y,hy,hs⟩⟩)
      exact ⟨Y,mem_union_right _ hy,hc,hs⟩
    · have inj : Set.InjOn lift (↑M : Set (Finset α)) := by
        intro X hx Y hy heq
        have hh := congrArg (fun U : Finset α => U.erase v) heq
        simpa only [lift, erase_insert (memL (mL hx)).2.1,
          erase_insert (memL (mL hy)).2.1] using hh
      rw [card_union_of_disjoint dis, card_image_of_injOn inj]
      linarith only [bc,bq,card_union_le (C.image lift ∪ M) Q,
        card_union_le (C.image lift) M, card_image_le (s:=C) (f:=lift)]

theorem higher {k K : ℕ} (base : Bound α k) (le : k ≤ K) : Bound α K := by
  induction le with
  | refl => exact base
  | step _ ih => exact step ih

def Simplex (r : ℕ) (G : Family α) (A : Finset α) : Prop :=
  ∀ F : Finset α, F.card = r → F ⊆ A → F ∈ G

/-- Relative form of the decomposition inequality. T bounds the sizes
of simplex-free subgraphs of G on the given vertices. -/
theorem decompose {r : ℕ} (bound : Bound α (r+1)) (G : Family α)
    (V : Finset α) (T : ℕ)
    (ext : ∀ H : Family α, H ⊆ G →
      (∀ A : Finset α, A ⊆ V → A.card = r+1 → ¬ Simplex r H A) →
      H.card ≤ T) :
    ∃ M : Family α, Packed (r+1) M ∧
      (∀ A ∈ M, A ⊆ V ∧ A.card = r+1 ∧ Simplex r G A) ∧
      250 * G.card + M.card ≤ 250 * T + 250 * r * M.card := by
  classical
  let S := V.powerset.filter fun A => A.card = r+1 ∧ Simplex r G A
  obtain ⟨M,C,sub,hp,hc,bill⟩ := bound S fun _ h => (mem_filter.mp h).2.1
  refine ⟨M,hp,?_,?_⟩
  · intro A hA
    obtain ⟨va,ha⟩ := mem_filter.mp (sub hA)
    exact ⟨mem_powerset.mp va,ha⟩
  have free : (G \ C).card ≤ T := by
    apply ext _ sdiff_subset
    intro A va ha gh
    have h : A ∈ S := mem_filter.mpr ⟨mem_powerset.mpr va,ha,
      fun F hf hs => (mem_sdiff.mp (gh F hf hs)).1⟩
    obtain ⟨F,hf,cf,sf⟩ := hc A h
    exact (mem_sdiff.mp (gh F (Nat.succ.inj cf) sf)).2 hf
  have subAll : G ⊆ G \ C ∪ C := by
    intro F hf
    by_cases h : F ∈ C
    · exact mem_union_right _ h
    exact mem_union_left _ (mem_sdiff.mpr ⟨hf,h⟩)
  linarith only [bill, free, card_le_card subAll, card_union_le (G \ C) C]

end Erdos.P719.Links
