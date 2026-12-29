module
public import Erdos.P600Blocks

/-!
For any bound on triangle counts the switch preserves the entire induced
graph on the neighbours of each exterior vertex, up to relabelling.
-/
@[expose] public section
namespace Erdos.P600

variable {n r : Nat} {G : Graph n} {o x y z : Vertex n} {s : ChoiceTable n}

theorem atMost_map {α : Type} {P Q : α → Prop} (b : AtMost r P)
    (f : α → α) (inj : ∀ x y, f x = f y → x=y)
    (send : ∀ x, Q x → P (f x)) : AtMost r Q := by
  induction r generalizing P Q with
  | zero => intro x hx; exact b _ (send x hx)
  | succ r ih =>
    intro x hx
    exact ih (b _ (send x hx)) (fun y hy => ⟨send y hy.1,fun eq => hy.2 (inj y x eq)⟩)

theorem atMost_add_point {α : Type} {P Q : α → Prop} (b : AtMost r P)
    (z : α) (inc : ∀ x, Q x → P x ∨ x = z) : AtMost (r+1) Q := by
  induction r generalizing P Q with
  | zero =>
    intro x hx y hy
    have eq : ∀ u, Q u → u = z := fun u h => (inc u h).resolve_left (b u)
    exact hy.2 ((eq y hy.1).trans (eq x hx).symm)
  | succ r ih =>
    intro x hx
    by_cases e : x=z
    · subst x
      exact atMost_map b id (fun _ _ h => h) (fun u hu => (inc u hu.1).resolve_right hu.2)
    · apply ih (b x ((inc x hx).resolve_right e))
      intro u hu
      exact (inc u hu.1).imp_left (fun h => ⟨h,hu.2⟩)

theorem atMost_extra {α : Type} {P Q : α → Prop} (b : AtMost r P)
    (one : ∀ x y, Q x → Q y → ¬P x → ¬P y → x = y) : AtMost (r+1) Q := by
  classical
  by_cases extra : ∃ x, Q x ∧ ¬P x
  · obtain ⟨x,hx,nx⟩ := extra
    apply atMost_add_point b x
    intro y hy
    by_cases h : P y
    · exact Or.inl h
    · exact Or.inr (one y x hy hx h nx)
  · apply atMost_succ
    exact atMost_map b id (fun _ _ h => h)
      (fun x hx => Classical.byContradiction fun nx => extra ⟨x,hx,nx⟩)

theorem sw_sym (A : Simple G) (o : Vertex n) (s : ChoiceTable n) :
    Simple (Switched G o s) :=
  ⟨fun {_ _} h => A.sym h, fun _ => A.loopless _⟩

open Classical in
noncomputable def localMap (G : Graph n) (o : Vertex n) (s : ChoiceTable n)
    (y x : Vertex n) := if G o x then s y x else x

theorem local_inv (R : Routing G o s) (y x : Vertex n) :
    localMap G o s y (localMap G o s y x) = x := by
  by_cases hx : G o x <;> simp [localMap,hx,R.inv,R.stays]

theorem local_edge (hy : ¬G o y) :
    Switched G o s x y ↔ G (localMap G o s y x) y := by
  by_cases hx : G o x <;> simp [Switched,route,hx,hy,localMap]

theorem local_leg (A : Simple G) (R : Routing G o s)
    (hy : ¬G o y) (hx : G o x) (hz : ¬G o z)
    (xy : Switched G o s x y) (zy : Switched G o s z y) :
    Switched G o s x z ↔ G (s y x) z := by
  have xy' : G (s y x) y := by simpa [Switched,route,hx,hy] using xy
  have zy' : G z y := by simpa [Switched,route,hz,hy] using zy
  have sy := (R.stays y x).mpr hx
  simp only [Switched,route,hx,hz]
  simp
  constructor
  · intro ex
    have eq := R.coherent hx hy hz (A.sym zy') (Or.inr xy') (Or.inr ex)
    rw [eq]
    exact ex
  · intro ex
    have eq := R.coherent sy hy hz (A.sym zy') (Or.inl xy') (Or.inl ex)
    rw [R.inv] at eq
    rw [eq,R.inv]
    exact ex

theorem local_iso (A : Simple G) (R : Routing G o s)
    (hy : ¬ G o y) (xy : Switched G o s x y) (zy : Switched G o s z y) :
    Switched G o s x z ↔ G (localMap G o s y x) (localMap G o s y z) := by
  by_cases hx : G o x
  · by_cases hz : G o z
    · simp [Switched,route,localMap,hx,hz]
      exact ⟨fun e => R.auto hx hz e y,fun e => by
        have := R.auto ((R.stays y x).mpr hx) ((R.stays y z).mpr hz) e y
        simpa [R.inv] using this⟩
    · simpa [localMap,hx,hz] using local_leg A R hy hx hz xy zy
  · by_cases hz : G o z
    · simp [localMap,hx,hz]
      have rev := local_leg A R hy hz hx zy xy
      exact ⟨fun e => A.sym (rev.mp ((sw_sym A o s).sym e)),fun e =>
        (sw_sym A o s).sym (rev.mpr (A.sym e))⟩
    · simp [Switched,route,localMap,hx,hz]

theorem local_transport (A : Admissible r G) (R : Routing G o s)
    (hy : ¬ G o y) (xy : Switched G o s x y) :
    (∃ z, Common (Switched G o s) x y z) ∧
    AtMost (r-1) (Common (Switched G o s) x y) := by
  have H := sw_sym A.toSimple o s
  have e := (local_edge hy).mp xy
  constructor
  · obtain ⟨w,hw⟩ := A.covered e
    let u := localMap G o s y w
    have uy : Switched G o s u y := (local_edge hy).mpr (by
      simp only [u,local_inv R]; exact A.sym hw.2)
    exact ⟨u,(local_iso A.toSimple R hy xy uy).mpr (by
      simp only [u,local_inv R]; exact hw.1), H.sym uy⟩
  · apply atMost_map (A.bound e) (localMap G o s y)
    · intro u v eq
      simpa only [local_inv R] using congrArg (localMap G o s y) eq
    · intro u hu
      have uy := H.sym hu.2
      exact ⟨(local_iso A.toSimple R hy xy uy).mp hu.1, A.sym ((local_edge hy).mp uy)⟩

end Erdos.P600
