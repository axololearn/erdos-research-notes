module
public import Erdos.P600

@[expose] public section
namespace Erdos.P600

variable {n : Nat} {G D H : Graph n} {o : Vertex n}

abbrev ChoiceTable (n : Nat) := Vertex n → Vertex n → Vertex n

/-- Cada vértice exterior puede proponer una permutación involutiva de la
vecindad del centro. Dos exteriores adyacentes se coordinan si ambos tocan
el candidato original o la posición finalmente elegida. -/
structure Routing (G : Graph n) (o : Vertex n) (s : ChoiceTable n) : Prop where
  root : ∀ x, s o x = x
  inv : ∀ u x, s u (s u x) = x
  stays : ∀ u x, G o (s u x) ↔ G o x
  auto : ∀ ⦃x y⦄, G o x → G o y → G x y → ∀ u, G (s u x) (s u y)
  coherent : ∀ ⦃x u v⦄, G o x → ¬ G o u → ¬ G o v → G u v →
      (G x u ∨ G (s u x) u) → (G x v ∨ G (s v x) v) → s u x = s v x

variable {s : ChoiceTable n}

open Classical in
noncomputable def route (G : Graph n) (o : Vertex n) (s : ChoiceTable n)
    (x y : Vertex n) : Vertex n :=
  if G o x ∧ ¬ G o y then s y x else x

def Switched (G : Graph n) (o : Vertex n) (s : ChoiceTable n) : Graph n :=
  fun x y => G (route G o s x y) (route G o s y x)

theorem route_inv (R : Routing G o s) (x y : Vertex n) :
    route G o s (route G o s x y) (route G o s y x) = x := by
  by_cases hx : G o x <;> by_cases hy : G o y <;>
      simp [route, hx, hy, R.stays, R.inv]

theorem switched_hub (A : Admissible 2 G) (R : Routing G o s) (x : Vertex n) :
    Switched G o s o x ↔ G o x := by
  have no := A.loopless o
  by_cases hx : G o x <;> simp [Switched, route, hx, no, R.root]

theorem switched_simple (A : Admissible 2 G) (o : Vertex n) (s : ChoiceTable n) :
    Simple (Switched G o s) :=
  ⟨fun {_ _} h => A.sym h, fun _ => A.loopless _⟩

/-- Compatibilidad de la transformación de cada arista con las otras dos
aristas de un mismo triángulo. -/
def CoherentOn (G H : Graph n) (o : Vertex n) (s : ChoiceTable n) : Prop :=
  ∀ ⦃x y z⦄, H x y → H x z → H y z →
    route G o s x y = route G o s x z

theorem routed_triangle (R : Routing G o s) (symH : Simple H)
    (meet : ∀ ⦃x y⦄, G o x → G o y → H x y → G x y)
    (outer : ∀ ⦃x y⦄, ¬ G o x → ¬ G o y → H x y → G x y)
    (leg : ∀ ⦃x y⦄, G o x → ¬ G o y → H x y → G x y ∨ G (s y x) y)
    (forced : ∀ ⦃x y z⦄, G o x → G o y → ¬ G o z →
                 G x y → H x z → H y z → z = o) :
    CoherentOn G H o s := by
  intro x y z xy xz yz
  by_cases hx : G o x
  · by_cases hy : G o y
    · by_cases hz : G o z
      · simp [route, hy, hz]
      · have eq := forced hx hy hz (meet hx hy xy) xz yz
        simp [route, hx, hy, hz, show s z x = x by rw [eq, R.root]]
    · by_cases hz : G o z
      · have eq := forced hx hz hy (meet hx hz xz) xy (symH.sym yz)
        simp [route, hx, hy, hz, show s y x = x by rw [eq, R.root]]
      · simpa [route, hx, hy, hz] using
          R.coherent hx hy hz (outer hy hz yz) (leg hx hy xy) (leg hx hz xz)
  · simp [route, hx]

theorem original_consistent (A : Admissible 2 G) (R : Routing G o s) :
    CoherentOn G G o s := by
  apply routed_triangle R A.toSimple (fun {_ _} _ _ h => h) (fun {_ _} _ _ h => h)
    (fun {_ _} _ _ h => Or.inl h)
  intro x y z hx hy _ xy xz yz
  exact unique_common A xy ⟨xz,yz⟩ ⟨A.sym hx,A.sym hy⟩

theorem switched_consistent (A : Admissible 2 G) (R : Routing G o s) :
    CoherentOn G (Switched G o s) o s := by
  apply routed_triangle R (switched_simple A o s)
  · intro x y hx hy e
    simpa [Switched, route, hx, hy] using e
  · intro x y hx hy e
    simpa [Switched, route, hx, hy] using e
  · intro x y hx hy e
    right
    simpa [Switched, route, hx, hy] using e
  · intro x y z hx hy hz xy xz yz
    have ex : G (s z x) z := by simpa [Switched, route, hx, hz] using xz
    have ey : G (s z y) z := by simpa [Switched, route, hy, hz] using yz
    exact unique_common A (R.auto hx hy xy z) ⟨ex,ey⟩
      ⟨A.sym ((R.stays z x).mpr hx), A.sym ((R.stays z y).mpr hy)⟩

theorem route_witness {F : Graph n} (simpH : Simple H)
    (coh : CoherentOn G H o s)
    (map : ∀ ⦃x y⦄, H x y → F (route G o s x y) (route G o s y x))
    {x y z : Vertex n} (e : H x y) (hz : Common H x y z) :
    Common F (route G o s x y) (route G o s y x) (route G o s z x) := by
  have ex := map hz.1
  have ey := map hz.2
  rw [coh (simpH.sym e) hz.2 hz.1]
  constructor
  · rw [coh e hz.1 hz.2]
    exact ex
  · rw [coh (simpH.sym hz.1) (simpH.sym hz.2) e]
    exact ey

theorem switched_admissible (A : Admissible 2 G) (R : Routing G o s) :
    Admissible 2 (Switched G o s) := by
  refine ⟨switched_simple A o s, ?_, ?_⟩
  · intro x y e
    have inv : ∀ ⦃u v⦄, G u v →
        Switched G o s (route G o s u v) (route G o s v u) := by
      intro u v uv
      simpa [Switched, route_inv R] using uv
    obtain ⟨z,hz⟩ := A.covered e
    have found := route_witness A.toSimple (original_consistent A R) inv e hz
    rw [route_inv R, route_inv R] at found
    exact ⟨_, found⟩
  · intro x y e a ha b hb
    have send {z : Vertex n} (hz : Common (Switched G o s) x y z) := route_witness (F := G) (switched_simple A o s)
      (switched_consistent A R) (fun {_ _} h => h) e hz
    have eq := unique_common A e (send hb.1) (send ha)
    have left := congrArg (fun v => route G o s v (route G o s x y)) eq
    have co := switched_consistent A R
    rw [co e hb.1.1 hb.1.2] at left
    rw [route_inv R] at left
    rw [← co e hb.1.1 hb.1.2, co e ha.1 ha.2, route_inv R] at left
    exact hb.2 left

theorem enough_switched {m : Nat} (R : Routing G o s) (count : Enough G m) :
    Enough (Switched G o s) m := by
  let f : Pair n → Pair n := fun p =>
    (route G o s p.1 p.2, route G o s p.2 p.1)
  have inv : ∀ p, f (f p) = p := by
    intro p
    simp [f,route_inv R]
  obtain ⟨g,inj,edge⟩ := count
  refine ⟨fun i => f (g i), ?_, ?_⟩
  · intro i j h
    apply inj
    have eq := congrArg f h
    simpa [inv] using eq
  · intro i
    simpa [f, Arc, Switched, route_inv R] using edge i

theorem gain_from_switch {m k b : Nat} (A : Admissible 2 G) (R : Routing G o s)
    (I : LocalInsert (Switched G o s) D o) (count : Enough G m)
    (more : Enough D k) (top : Maximum n 3 b) : m + k ≤ b :=
  gain_from_insert (switched_admissible A R) I (enough_switched R count) more top

end Erdos.P600
