module
public import Erdos.P761Layers
public import Mathlib.Data.Finset.Max

/-! On the even layers there is at most one later neighbour. After
excluding the all-zero old vertices this gives the degree-one criterion. -/
@[expose] public section
namespace Erdos.P761.Layers
open Finset

variable {t : ℕ} {h a b : ℕ → ℕ} {i : ℕ}

theorem zeros (link : Linked h i a b t)
    (ea : ∀ j, i < j → j ≤ t → a j % 2 = 0)
    (eb : ∀ j, i < j → j ≤ t → b j % 2 = 0) :
    ∀ j, i < j → j ≤ t → a j = 0 ∧ b j = 0 := by
  intro j ji jt
  have h1 := ea j ji jt
  have h2 := eb j ji jt
  have h3 := link.2 j ji jt
  unfold Edge at h3
  omega

variable {V : Type*}

structure EvenGraph (V : Type*) (t : ℕ) where
  birth : V → ℕ
  height : ℕ → ℕ
  layerAt : V → ℕ → ℕ
  adj : V → V → Prop
  bounded : ∀ x, birth x ≤ t
  pos : ∀ j, 0 < height j
  even : ∀ x j, birth x < j → j ≤ t → layerAt x j % 2 = 0
  diff : ∀ x y, adj x y → birth x ≠ birth y
  later : ∀ x y, adj x y → birth x < birth y →
    Linked height (birth y) (layerAt x) (layerAt y) t
  unique : ∀ x y z, adj x y → birth x < birth y → birth y = birth z →
    (∀ j, birth y < j → j ≤ t → layerAt y j = layerAt z j) → y = z

theorem EvenGraph.degree_one (G : EvenGraph V t) (A : Finset V) (ha : A.Nonempty) :
    ∃ x ∈ A, ∀ y ∈ A, ∀ z ∈ A, G.adj x y → G.adj x z → y = z := by
  obtain ⟨x, hx, low⟩ := exists_min_image A G.birth ha
  refine ⟨x,hx,?_⟩
  intro y hy z hz xy xz
  have ly := lt_of_le_of_ne (low y hy) (G.diff x y xy)
  have lz := lt_of_le_of_ne (low z hz) (G.diff x z xz)
  have py := G.later x y xy ly
  have pz := G.later x z xz lz
  have zy := zeros py (fun j hj => G.even x j (ly.trans hj)) (G.even y)
  have zz := zeros pz (fun j hj => G.even x j (lz.trans hj)) (G.even z)
  have eq : G.birth y = G.birth z := by
    rcases lt_trichotomy (G.birth y) (G.birth z) with lt|eq|gt
    · have e := (zy _ lt (G.bounded z)).1
      exact False.elim ((G.pos _).ne (e.symm.trans pz.1))
    · exact eq
    · have e := (zz _ gt (G.bounded y)).1
      exact False.elim ((G.pos _).ne (e.symm.trans py.1))
  refine G.unique x y z xy ly eq ?_
  intro j hj jt
  exact (zy j hj jt).2.trans (zz j (eq ▸ hj) jt).2.symm

end Erdos.P761.Layers
