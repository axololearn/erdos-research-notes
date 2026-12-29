module
public import Std

/-!
# Erdős 600

Los grafos tienen vértices Fin n. Cada arista se cuenta en sus dos orientaciones.
La diferencia de umbrales e(n,r) = F_r(n) + 1 coincide con la de los máximos.
Para la razón se conservan los dos sumandos de uno. El archivo enuncia las dos
preguntas y prueba sólo los resultados auxiliares indicados en notes/600/lean.md.
-/

@[expose] public section
namespace Erdos.P600

abbrev Vertex (n : Nat) := Fin n
abbrev Graph (n : Nat) := Vertex n → Vertex n → Prop
abbrev Pair (n : Nat) := Vertex n × Vertex n

variable {n : Nat} {G D : Graph n}

structure Simple (G : Graph n) : Prop where
  sym : ∀ ⦃x y⦄, G x y → G y x
  loopless : ∀ x, ¬ G x x

def Common (G : Graph n) (x y z : Vertex n) : Prop := G x z ∧ G y z

/-- Cardinalidad a lo sumo k por eliminación de un punto arbitrario. -/
def AtMost {α : Type} : Nat → (α → Prop) → Prop
  | 0, P => ∀ x, ¬ P x
  | k+1, P => ∀ x, P x → AtMost k (fun y => P y ∧ y ≠ x)

structure Admissible (r : Nat) (G : Graph n) : Prop extends Simple G where
  covered : ∀ ⦃x y⦄, G x y → ∃ z, Common G x y z
  bound : ∀ ⦃x y⦄, G x y → AtMost (r-1) (Common G x y)

def Arc (G : Graph n) (p : Pair n) : Prop := G p.1 p.2

/-- Un testigo de al menos m aristas, sin necesidad de ordenarlas. -/
def Enough (G : Graph n) (m : Nat) : Prop :=
  ∃ f : Fin (2*m) → Pair n, (∀ i j, f i = f j → i = j) ∧ ∀ i, Arc G (f i)

def Maximum (n r m : Nat) : Prop :=
  (∃ G : Graph n, Admissible r G ∧ Enough G m) ∧
  ∀ (G : Graph n) (k : Nat), Admissible r G → Enough G k → k ≤ m

def allPairs (n : Nat) : List (Pair n) :=
  (List.finRange n).flatMap fun x => (List.finRange n).map fun y => (x,y)

theorem enough_bound {m : Nat} (h : Enough G m) : 2*m ≤ (allPairs n).length := by
  obtain ⟨f, finj, _⟩ := h
  have nodup : ((List.finRange (2*m)).map f).Nodup := by
    apply List.nodup_iff_pairwise_ne.mpr
    apply List.pairwise_map.mpr
    exact List.Pairwise.imp (fun hne he => hne (finj _ _ he)) (List.nodup_finRange _)
  have subset : ((List.finRange (2*m)).map f) ⊆ allPairs n := by
    intro p _
    exact List.mem_flatMap.mpr ⟨p.1, List.mem_finRange _, List.mem_map.mpr
      ⟨p.2, List.mem_finRange _, rfl⟩⟩
  simpa using nodup.length_le_of_subset subset

theorem bounded_max (P : Nat → Prop) (h : P 0) (m : Nat) :
    ∃ a, P a ∧ ∀ b, P b → b ≤ m → b ≤ a := by
  induction m with
  | zero => exact ⟨0, h, fun _ _ hb => hb⟩
  | succ m ih =>
    by_cases test : P (m+1)
    · exact ⟨m+1, test, fun _ _ hb => hb⟩
    obtain ⟨a, ha, bound⟩ := ih
    refine ⟨a, ha, ?_⟩
    intro b hb hbm
    have ne : b ≠ m+1 := fun eq => test (eq ▸ hb)
    exact bound b hb (by omega)

theorem maximum_exists (n r : Nat) : ∃ m, Maximum n r m := by
  let P := fun m => ∃ G : Graph n, Admissible r G ∧ Enough G m
  have h : P 0 := by
    refine ⟨fun _ _ => False, ⟨⟨?_, ?_⟩, ?_, ?_⟩, ?_⟩
    · intro _ _ a; exact a
    · intro _ a; exact a
    · intro _ _ a; contradiction
    · intro _ _ a; contradiction
    · exact ⟨fun i => Fin.elim0 i, fun i => Fin.elim0 i, fun i => Fin.elim0 i⟩
  obtain ⟨m, hm, bound⟩ := bounded_max P h (allPairs n).length
  refine ⟨m, hm, ?_⟩
  intro G k hG hk
  have aux := enough_bound hk
  exact bound k ⟨G,hG,hk⟩ (by omega)

theorem maximum_unique {r a b : Nat} (ha : Maximum n r a) (hb : Maximum n r b) :
    a = b := by
  obtain ⟨G, hG, eg⟩ := ha.1
  obtain ⟨D, hD, ed⟩ := hb.1
  exact Nat.le_antisymm (hb.2 G a hG eg) (ha.2 D b hD ed)

theorem atMost_succ {α : Type} (k : Nat) (P : α → Prop)
    (h : AtMost k P) : AtMost (k+1) P := by
  induction k generalizing P with
  | zero => intro x hx; exact False.elim (h x hx)
  | succ k ih => intro x hx; exact ih _ (h x hx)

theorem maximum_mono {r a b : Nat} (hr : 2 ≤ r)
    (ha : Maximum n r a) (hb : Maximum n (r+1) b) : a ≤ b := by
  obtain ⟨G, hG, eg⟩ := ha.1
  apply hb.2 G a _ eg
  refine ⟨hG.toSimple, hG.covered, ?_⟩
  intro x y h
  rw [show r+1-1 = (r-1)+1 by omega]
  exact atMost_succ _ _ (hG.bound h)

/-- Primera pregunta. Se usa la diferencia sin resta truncada. -/
def Divergence : Prop :=
  ∀ r : Nat, 2 ≤ r → ∀ K : Nat, ∃ N : Nat, ∀ n : Nat, N ≤ n →
    ∀ a b, Maximum n r a → Maximum n (r+1) b → a + K ≤ b

/-- Segunda pregunta con tolerancias 1/k para k entero positivo. -/
def RatioOne : Prop :=
  ∀ r : Nat, 2 ≤ r → ∀ k : Nat, 0 < k → ∃ N : Nat, ∀ n : Nat, N ≤ n →
    ∀ a b, Maximum n r a → Maximum n (r+1) b →
      a ≤ b ∧ k * (b+1) ≤ (k+1) * (a+1)

def Join (G D : Graph n) : Graph n := fun x y => G x y ∨ D x y

theorem enough_join {a b : Nat} (ha : Enough G a) (hb : Enough D b)
    (disj : ∀ ⦃x y⦄, D x y → ¬ G x y) : Enough (Join G D) (a+b) := by
  obtain ⟨f, fi, fe⟩ := ha
  obtain ⟨g, gi, ge⟩ := hb
  let h : Fin (2*(a+b)) → Pair n := fun i =>
    if h : i.val < 2*a then f ⟨i.val, h⟩ else g ⟨i.val-2*a, by omega⟩
  have diff : ∀ i j, f i ≠ g j := by
    intro i j eq
    have h1 := fe i
    rw [eq] at h1
    exact disj (ge j) h1
  refine ⟨h, ?_, ?_⟩
  · intro i j eq
    unfold h at eq
    split at eq <;> split at eq
    · have val := congrArg Fin.val (fi _ _ eq)
      exact Fin.ext val
    · exact False.elim (diff _ _ eq)
    · exact False.elim (diff _ _ eq.symm)
    · have val := congrArg Fin.val (gi _ _ eq)
      apply Fin.ext
      simp only at val
      omega
  · intro i
    unfold h
    split
    · exact Or.inl (fe _)
    · exact Or.inr (ge _)

theorem unique_common (H : Admissible 2 G) {x y z w : Vertex n}
    (e : G x y) (hz : Common G x y z) (hw : Common G x y w) : z = w := by
  apply Classical.byContradiction
  intro ne
  have h : AtMost 1 (Common G x y) := H.bound e
  exact h w hw z ⟨hz, ne⟩

theorem two_of_two_types {α : Type} {P Q R : α → Prop}
    (hs : ∀ x, R x → P x ∨ Q x)
    (hp : ∀ x y, P x → P y → x = y)
    (hq : ∀ x y, Q x → Q y → x = y) : AtMost 2 R := by
  intro x hx y hy z hz
  rcases hs x hx with a | a <;> rcases hs y hy.1 with b | b <;>
      rcases hs z hz.1.1 with c | c
  · exact hy.2 (hp y x b a)
  · exact hy.2 (hp y x b a)
  · exact hz.1.2 (hp z x c a)
  · exact hz.2 (hq z y c b)
  · exact hz.2 (hp z y c b)
  · exact hz.1.2 (hq z x c a)
  · exact hy.2 (hq y x b a)
  · exact hy.2 (hq y x b a)

/-- Inserciones entre vecinos de o, una por extremo, con a lo sumo
dos testigos antiguos. Las parejas son aristas nuevas. -/
structure LocalInsert (G D : Graph n) (o : Vertex n) : Prop extends Simple D where
  matching : ∀ ⦃x y z⦄, D x y → D x z → y = z
  inside : ∀ ⦃x y⦄, D x y → G o x
  fresh : ∀ ⦃x y⦄, D x y → ¬ G x y
  light : ∀ ⦃x y⦄, D x y → AtMost 2 (Common G x y)

variable {o : Vertex n}

theorem old_edge_cross (A : Admissible 2 G) (I : LocalInsert G D o)
    {x y u v : Vertex n} (xy : G x y)
    (xu : D x u) (yu : G y u) (yv : D y v) : False := by
  have eq : x = u := unique_common A (I.inside yv)
    ⟨I.inside xu, A.sym xy⟩ ⟨I.inside (I.sym xu), yu⟩
  exact I.loopless u (eq ▸ xu)

theorem old_edge_bound (A : Admissible 2 G) (I : LocalInsert G D o)
    {x y : Vertex n} (xy : G x y) : AtMost 2 (Common (Join G D) x y) := by
  let Extra := fun z => D x z ∧ G y z ∨ G x z ∧ D y z
  apply two_of_two_types (P := Common G x y) (Q := Extra)
  · intro z hz
    rcases hz with ⟨a|a,b|b⟩
    · exact Or.inl ⟨a,b⟩
    · exact Or.inr (Or.inr ⟨a,b⟩)
    · exact Or.inr (Or.inl ⟨a,b⟩)
    · exact False.elim (A.loopless y ((I.matching (I.sym a) (I.sym b)) ▸ xy))
  · intro u v hu hv
    exact unique_common A xy hu hv
  · intro u v hu hv
    rcases hu with ⟨a,b⟩|⟨a,b⟩ <;> rcases hv with ⟨c,d⟩|⟨c,d⟩
    · exact I.matching a c
    · exact False.elim (old_edge_cross A I xy a b d)
    · exact False.elim (old_edge_cross A I xy c d b)
    · exact I.matching b d

theorem new_edge_same (A : Admissible 2 G) (I : LocalInsert G D o) {x y : Vertex n} (e : D x y) :
    Common (Join G D) x y = Common G x y := by
  funext z
  apply propext
  constructor
  · rintro ⟨a|a,b|b⟩
    · exact ⟨a,b⟩
    · have eq := I.matching b (I.sym e)
      exact False.elim (A.loopless x (by rw [eq] at a; exact a))
    · have eq := I.matching a e
      exact False.elim (A.loopless y (by rw [eq] at b; exact b))
    · exact False.elim (I.loopless y ((I.matching (I.sym a) (I.sym b)) ▸ e))
  · rintro ⟨a,b⟩
    exact ⟨Or.inl a, Or.inl b⟩

theorem admissible_insert (A : Admissible 2 G) (I : LocalInsert G D o) :
    Admissible 3 (Join G D) := by
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
  · intro x y h
    exact h.imp (fun h => A.sym h) (fun h => I.sym h)
  · intro x h
    exact h.elim (A.loopless x) (I.loopless x)
  · intro x y h
    rcases h with e | e
    · obtain ⟨z,hz⟩ := A.covered e
      exact ⟨z, Or.inl hz.1, Or.inl hz.2⟩
    · exact ⟨o, Or.inl (A.sym (I.inside e)), Or.inl (A.sym (I.inside (I.sym e)))⟩
  · intro x y h
    rcases h with e | e
    · exact old_edge_bound A I e
    · rw [new_edge_same A I e]
      exact I.light e

theorem gain_from_insert {m k b : Nat} (A : Admissible 2 G) (I : LocalInsert G D o)
    (count : Enough G m) (more : Enough D k) (top : Maximum n 3 b) :
    m + k ≤ b :=
  top.2 _ _ (admissible_insert A I) (enough_join count more I.fresh)

end Erdos.P600
