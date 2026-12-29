module
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Fin

/-! Extending a triangle-free edge set over a family of forbidden cliques. -/
@[expose] public section
namespace Erdos.P151.Lift
variable {V : Type*} {G R : V → V → Prop} {K : (V → Prop) → Prop}
def Hits (R : V → V → Prop) (C : V → Prop) : Prop :=
  ∃ x y, C x ∧ C y ∧ R x y

structure Good (G R : V → V → Prop) : Prop where
  sub : ∀ {x y}, R x y → G x y
  sym : ∀ {x y}, R x y → R y x
  irrefl : ∀ x, ¬R x x
  tri : ∀ {x y z}, R x y → R y z → R z x → False

def Local (G : V → V → Prop) (K : (V → Prop) → Prop) (v : V) : Prop :=
  ∀ R, Good G R → ∃ T : V → Prop, (∀ x, T x → G v x) ∧
    (∀ x y, T x → T y → ¬R x y) ∧
    ∀ C, K C → C v → Hits R C ∨ ∃ x, C x ∧ T x

def Covers (G : V → V → Prop) (K : (V → Prop) → Prop) (U : Finset V) : Prop :=
  ∃ R, Good G R ∧ (∀ x y, R x y → x ∈ U) ∧
    ∀ C, K C → (∀ x, C x → x ∈ U) → Hits R C

theorem step [DecidableEq V] {U : Finset V} {v : V}
    (gs : ∀ {x y}, G x y → G y x) (gi : ∀ x, ¬G x x)
    (hv : v ∉ U) (loc : Local G K v) (h : Covers G K U) :
    Covers G K (insert v U) := by
  obtain ⟨R,g,s,hc⟩ := h
  obtain ⟨T,gt,ind,meet⟩ := loc R g
  let A := fun x => T x ∧ x ∈ U
  let P := fun x y => R x y ∨ (x = v ∧ A y) ∨ (y = v ∧ A x)
  have symm : ∀ {x y}, P x y → P y x := by
    rintro x y (r|a|b)
    · exact Or.inl (g.sym r)
    · exact Or.inr (Or.inr a)
    · exact Or.inr (Or.inl b)
  have pg : ∀ {x y}, P x y → G x y := by
    rintro x y (r|⟨rfl,t,_⟩|⟨rfl,t,_⟩)
    · exact g.sub r
    · exact gt _ t
    · exact gs (gt _ t)
  have star : ∀ {x}, P v x → A x := by
    rintro x (r|⟨_,a⟩|⟨_,_,b⟩)
    · exact (hv (s _ _ r)).elim
    · exact a
    · exact (hv b).elim
  have clean : ∀ {x y}, x ≠ v → y ≠ v → P x y → R x y := by
    rintro x y hx hy (r|a|b)
    · exact r
    · exact (hx a.1).elim
    · exact (hy b.1).elim
  have sf : ∀ {x y}, P v x → P x y → P y v → False := by
    intro x y hx hxy hy
    obtain ⟨tx,mx⟩ := star hx
    obtain ⟨ty,my⟩ := star (symm hy)
    exact ind x y tx ty (clean (by rintro rfl; exact hv mx) (by rintro rfl; exact hv my) hxy)
  refine ⟨P,⟨pg,symm,fun x r => gi x (pg r),?_⟩,?_,?_⟩
  · intro x y z xy yz zx
    by_cases e : x = v
    · subst x
      exact sf xy yz zx
    by_cases f : y = v
    · subst y
      exact sf yz zx xy
    by_cases i : z = v
    · subst z
      exact sf zx xy yz
    exact g.tri (clean e f xy) (clean f i yz) (clean i e zx)
  · rintro x y (r|⟨rfl,_⟩|⟨_,_,mx⟩)
    · exact Finset.mem_insert_of_mem (s _ _ r)
    · exact Finset.mem_insert_self _ _
    · exact Finset.mem_insert_of_mem mx
  · intro C ck inside
    have old : Hits R C → Hits P C := by
      rintro ⟨x,y,c,d,r⟩
      exact ⟨x,y,c,d,Or.inl r⟩
    by_cases cv : C v
    · rcases meet C ck cv with hit|⟨x,cx,tx⟩
      · exact old hit
      · have nx : x ≠ v := by
          rintro rfl
          exact gi _ (gt _ tx)
        exact ⟨v,x,cv,cx,Or.inr (Or.inl ⟨rfl,tx,(Finset.mem_insert.mp (inside x cx)).resolve_left nx⟩)⟩
    · apply old
      apply hc C ck
      intro x cx
      exact (Finset.mem_insert.mp (inside x cx)).resolve_left (by rintro rfl; exact cv cx)

theorem restore [DecidableEq V] {U : Finset V}
    (gs : ∀ {x y}, G x y → G y x) (gi : ∀ x, ¬G x x) (h : Covers G K U)
    (X : Finset V) (loc : ∀ v ∈ X, Local G K v) : Covers G K (X ∪ U) := by
  induction X using Finset.induction_on with
  | empty => simpa using h
  | @insert v X _ ih =>
    have hX := ih (fun x hx => loc x (Finset.mem_insert_of_mem hx))
    rw [Finset.insert_union]
    by_cases hv : v ∈ X ∪ U
    · rwa [Finset.insert_eq_of_mem hv]
    exact step gs gi hv (loc v (Finset.mem_insert_self _ _)) hX


structure Prism (G : V → V → Prop) (K : (V → Prop) → Prop) (v : V)
    (a b : Fin 3 → V) (I : V → Prop) : Prop where
  na : ∀ j, G v (a j)
  nb : ∀ j, G v (b j)
  ni : ∀ x, I x → G v x
  gap : ∀ i j, i ≠ j → ¬G (a i) (b j)
  iso : ∀ x y, I x → G v y → ¬G x y
  kinds : ∀ C, K C → C v → (∀ i, C (a i)) ∨ (∀ j, C (b j)) ∨
    (∃ i, C (a i) ∧ C (b i)) ∨ (∃ x, C x ∧ I x)

theorem pair (g : Good G R) (a : Fin 3 → V) :
    ∃ k : Fin 3, ∀ i j : Fin 3, i ≠ k → j ≠ k → ¬R (a i) (a j) := by
  have make : ∀ x y z : Fin 3, x ≠ y → y ≠ z → z ≠ x → ¬R (a x) (a y) →
      ∀ i j : Fin 3, i ≠ z → j ≠ z → ¬R (a i) (a j) := by
    intro x y z h1 h2 h3 no i j iz jz e
    have hi : i = x ∨ i = y := by omega
    have hj : j = x ∨ j = y := by omega
    rcases hi with hi|hi <;> rcases hj with hj|hj <;> rw [hi,hj] at e
    · exact g.irrefl _ e
    · exact no e
    · exact no (g.sym e)
    · exact g.irrefl _ e
  by_cases x : R (a 0) (a 1)
  · by_cases y : R (a 1) (a 2)
    · exact ⟨1, make 2 0 1 (by decide) (by decide) (by decide) (fun z => g.tri x y z)⟩
    · exact ⟨0, make 1 2 0 (by decide) (by decide) (by decide) y⟩
  · exact ⟨2, make 0 1 2 (by decide) (by decide) (by decide) x⟩

theorem prism {v : V} {a b : Fin 3 → V} {I : V → Prop}
    (p : Prism G K v a b I) : Local G K v := by
  intro R g
  obtain ⟨k,hk⟩ := pair g a
  let T := fun x => (∃ i, i ≠ k ∧ x = a i) ∨ x = b k ∨ I x
  have sub : ∀ x, T x → G v x := by
    rintro x (⟨i,_,rfl⟩|rfl|hx)
    · exact p.na _
    · exact p.nb _
    · exact p.ni _ hx
  refine ⟨T,sub,?_,?_⟩
  · intro x y hx hy r
    have tx : ¬I x := fun h => p.iso x y h (sub _ hy) (g.sub r)
    have ty : ¬I y := fun h => p.iso y x h (sub _ hx) (g.sub (g.sym r))
    rcases hx with ⟨i,hi,rfl⟩|rfl|h
    · rcases hy with ⟨j,hj,rfl⟩|rfl|h
      · exact hk i j hi hj r
      · exact p.gap i k hi (g.sub r)
      · exact ty h
    · rcases hy with ⟨j,hj,rfl⟩|rfl|h
      · exact p.gap j k hj (g.sub (g.sym r))
      · exact g.irrefl _ r
      · exact ty h
    · exact tx h
  · intro C kc cv
    right
    rcases p.kinds C kc cv with l|l|⟨i,ai,bi⟩|⟨x,cx,ix⟩
    · obtain ⟨i,h⟩ : ∃ i : Fin 3, i ≠ k := by
        by_cases e : k = 0
        · exact ⟨1, by omega⟩
        · exact ⟨0, Ne.symm e⟩
      exact ⟨a i,l i,Or.inl ⟨i,h,rfl⟩⟩
    · exact ⟨b k,l k,Or.inr (Or.inl rfl)⟩
    · by_cases e : i = k
      · subst i
        exact ⟨b k,bi,Or.inr (Or.inl rfl)⟩
      · exact ⟨a i,ai,Or.inl ⟨i,e,rfl⟩⟩
    · exact ⟨x,cx,Or.inr (Or.inr ix)⟩

end Erdos.P151.Lift
