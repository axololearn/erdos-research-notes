module
public import Erdos.P600Owners

/-!
Combining independently solvable formulas at disjoint pairs of partners.
-/
@[expose] public section
namespace Erdos.P600

variable {n : Nat} {G D : Graph n} {o x y : Vertex n}
    {p : Vertex n → Vertex n} {b : Bits n}

def Good (G : Graph n) (o : Vertex n) (p : Vertex n → Vertex n) (b : Bits n)
    (x y : Vertex n) : Prop :=
  ∀ u v, Failed G o p b x y u → Failed G o p b x y v → u = v

theorem Good.symm (h : Good G o p b x y) : Good G o p b y x := by
  intro u v hu hv
  apply h u v
  · exact ⟨hu.1,hu.2.1,hu.2.2.2,hu.2.2.1⟩
  · exact ⟨hv.1,hv.2.1,hv.2.2.2,hv.2.2.1⟩

def Feasible (G : Graph n) (o : Vertex n) (p : Vertex n → Vertex n)
    (x y : Vertex n) : Prop :=
  ∃ b : Bits n, Hard G o p b ∧ Good G o p b x y

theorem Feasible.symm (h : Feasible G o p x y) : Feasible G o p y x := by
  obtain ⟨b,hb,hg⟩ := h
  exact ⟨b,hb,hg.symm⟩

theorem combine_feasible (M : Partners G o p) (T : Targets G D o)
    (E : Exclusive D p) (F : ∀ ⦃x y⦄, D x y → Feasible G o p x y) :
    ∃ b, Hard G o p b ∧ Soft G D o p b := by
  classical
  have all : ∀ x y, ∃ b, Hard G o p b ∧ (D x y → Good G o p b x y) := by
    intro x y
    by_cases d : D x y
    · obtain ⟨b,hb,hg⟩ := F d
      exact ⟨b,hb,fun _ => hg⟩
    · exact ⟨fun _ _ => false, ⟨fun _ => rfl, fun _ _ => rfl,
        fun {_ _ _} _ _ _ _ _ _ => rfl⟩,fun h => False.elim (d h)⟩
  let table := fun x y => Classical.choose (all x y)
  have spec := fun x y => Classical.choose_spec (all x y)
  let head := fun x => if Active D x then x else if Active D (p x) then p x else o
  have stable (x) : head (p x) = head x := by
    by_cases h : Active D x
    · simp [head,M.inv,h,E h]
    · by_cases hp : Active D (p x) <;> simp [head,M.inv,h,hp]
  let next := fun x => if h : Active D x then Classical.choose h else o
  have next_d {x y} (e : D x y) : next x = y := by
    have ax : Active D x := ⟨y,e⟩
    simp only [next,dite_eq_left ax]
    exact T.matching (Classical.choose_spec ax) e
  let canon := fun x y : Vertex n => if x.val ≤ y.val then table x y else table y x
  have canon_sym (x y) : canon y x = canon x y := by
    unfold canon
    split <;> split
    · have eq : x = y := Fin.ext (by omega)
      rw [eq]
    · rfl
    · rfl
    · omega
  let block := fun x => canon x (next x)
  have hard (x) : Hard G o p (block x) := by
    unfold block canon
    split <;> exact (spec _ _).1
  let bits := fun x u => block (head x) x u
  have row {x y} (e : D x y) (u) : bits x u = canon x y x u := by
    have ax : Active D x := ⟨y,e⟩
    simp [bits,head,ax,block,next_d e]
  refine ⟨bits, ⟨fun x => (hard _).root x, ?_, ?_⟩, ?_⟩
  · intro x u
    simp only [bits,stable]
    exact (hard _).paired x u
  · intro x u v hx hu hv uv tu tv
    exact (hard _).component hx hu hv uv tu tv
  intro x y e u v hu hv
  have good : Good G o p (canon x y) x y := by
    unfold canon
    split
    · exact (spec x y).2 e
    · exact ((spec y x).2 (T.sym e)).symm
  apply good u v
  · simpa only [Failed,select,row e,row (T.sym e),canon_sym x y] using hu
  · simpa only [Failed,select,row e,row (T.sym e),canon_sym x y] using hv

theorem gain_from_feasible {m k a : Nat} (A : Admissible 2 G) (M : Partners G o p)
    (T : Targets G D o) (E : Exclusive D p)
    (F : ∀ ⦃x y⦄, D x y → Feasible G o p x y)
    (count : Enough G m) (more : Enough D k) (top : Maximum n 3 a) : m + k ≤ a := by
  obtain ⟨_,B,S⟩ := combine_feasible M T E F
  exact gain_from_clauses A M T B S count more top

end Erdos.P600

namespace Erdos.P600
variable {n : Nat} {G D : Graph n} {o x y : Vertex n}
    {p : Vertex n → Vertex n}

def Single (x y : Vertex n) : Graph n := fun u v => (u=x ∧ v=y) ∨ (u=y ∧ v=x)

theorem enough_single (ne : x ≠ y) : Enough (Single x y) 1 := by
  refine ⟨fun i => if i.val = 0 then (x,y) else (y,x), ?_, ?_⟩
  · intro i j eq
    apply Fin.ext
    dsimp only at eq
    split at eq <;> split at eq
    · omega
    · exact False.elim (ne (congrArg Prod.fst eq))
    · exact False.elim (ne (congrArg Prod.snd eq))
    · omega
  · intro i
    dsimp only
    split
    · exact Or.inl ⟨rfl,rfl⟩
    · exact Or.inr ⟨rfl,rfl⟩

structure Candidate (G : Graph n) (o : Vertex n) (p : Vertex n → Vertex n)
    (x y : Vertex n) : Prop where
  left : G o x
  right : G o y
  ne : x ≠ y
  fresh : ¬ G x y
  feasible : Feasible G o p x y

structure Pack (G D : Graph n) (o : Vertex n) (p : Vertex n → Vertex n)
    (L : List (Vertex n)) (k : Nat) : Prop where
  targets : Targets G D o
  excl : Exclusive D p
  feasible : ∀ ⦃x y⦄, D x y → Feasible G o p x y
  count : Enough D k
  len : L.length = 2*k
  listed : ∀ ⦃x⦄, Active D x → x ∈ L

def Off (L : List (Vertex n)) (p : Vertex n → Vertex n) (x : Vertex n) : Prop :=
  x ∉ L ∧ p x ∉ L

def Cover (G : Graph n) (o : Vertex n) (p : Vertex n → Vertex n)
    (L : List (Vertex n)) : Prop :=
  ∀ ⦃x y⦄, Candidate G o p x y → Off L p x → Off L p y → False

variable {L : List (Vertex n)} {k : Nat}

theorem Pack.step (A : Admissible 2 G) (M : Partners G o p) (P : Pack G D o p L k)
    (C : Candidate G o p x y) (hx : Off L p x) (hy : Off L p y) :
    Pack G (Join D (Single x y)) o p (x::y::L) (k+1) := by
  have left : ∀ ⦃u v⦄, Single x y u v → Off L p u := by
    rintro u v (⟨rfl,rfl⟩|⟨rfl,rfl⟩)
    · exact hx
    · exact hy
  have sep : ∀ ⦃u v w⦄, Single x y u v → ¬D u w := by
    intro u v w uv uw
    exact (left uv).1 (P.listed ⟨w,uw⟩)
  have sep' : ∀ ⦃u v w⦄, Single x y u v → ¬D (p u) w := by
    intro u v w uv uw
    exact (left uv).2 (P.listed ⟨w,uw⟩)
  have lone : ∀ ⦃u v w⦄, Single x y u v → ¬ Single x y (p u) w := by
    intro u v w uv uw
    have e : G u (p u) := M.linked (by
      rcases uv with ⟨rfl,_⟩|⟨rfl,_⟩
      · exact C.left
      · exact C.right)
    rcases uw with ⟨eq,_⟩|⟨eq,_⟩ <;> rw [eq] at e <;> rcases uv with ⟨rfl,_⟩|⟨rfl,_⟩
    · exact A.loopless _ e
    · exact C.fresh (A.sym e)
    · exact C.fresh e
    · exact A.loopless _ e
  have T := P.targets
  refine ⟨⟨⟨?_,?_⟩,?_,?_,?_⟩,?_,?_,enough_join P.count (enough_single C.ne)
    (fun {_ _} h => sep h),by simp [P.len,Nat.mul_add],?_⟩
  · rintro u v (e|e)
    · exact Or.inl (T.sym e)
    · exact Or.inr (e.elim (fun h => Or.inr h.symm) (fun h => Or.inl h.symm))
  · rintro u (e|⟨eq,eq'⟩|⟨eq,eq'⟩)
    · exact T.loopless _ e
    · exact C.ne (eq.symm.trans eq')
    · exact C.ne (eq'.symm.trans eq)
  · rintro u v w (e|e) (f|f)
    · exact T.matching e f
    · exact False.elim (sep f e)
    · exact False.elim (sep e f)
    · rcases e with ⟨h,h'⟩|⟨h,h'⟩ <;> rcases f with ⟨g,g'⟩|⟨g,g'⟩
      · exact h'.trans g'.symm
      · exact False.elim (C.ne (h.symm.trans g))
      · exact False.elim (C.ne (g.symm.trans h))
      · exact h'.trans g'.symm
  · rintro u v (e|⟨rfl,_⟩|⟨rfl,_⟩)
    · exact T.inside e
    · exact C.left
    · exact C.right
  · rintro u v (e|⟨rfl,rfl⟩|⟨rfl,rfl⟩)
    · exact T.fresh e
    · exact C.fresh
    · exact fun h => C.fresh (A.sym h)
  · rintro u ⟨v,e|e⟩ ⟨w,f|f⟩
    · exact P.excl ⟨v,e⟩ ⟨w,f⟩
    · exact sep' f (by rw [M.inv]; exact e)
    · exact sep' e f
    · exact lone e f
  · rintro u v (e|⟨rfl,rfl⟩|⟨rfl,rfl⟩)
    · exact P.feasible e
    · exact C.feasible
    · exact C.feasible.symm
  · rintro u ⟨v,e|⟨h,_⟩|⟨h,_⟩⟩
    · simp [P.listed (x:=u) ⟨v,e⟩]
    · simp [h]
    · simp [h]

end Erdos.P600

namespace Erdos.P600

variable {n m a : Nat} {G : Graph n} {o : Vertex n} {p : Vertex n → Vertex n}

/-- If the gap is small, all but twice the gap many pairs of partners
    resist every individual binary formula. The list names one representative
    of each excluded pair and need not be given in advance. -/
theorem obstruction_cover (A : Admissible 2 G) (M : Partners G o p)
    (count : Enough G m) (top : Maximum n 3 a) :
    ∃ L, Cover G o p L ∧ 2*m + L.length ≤ 2*a := by
  classical
  let possible := fun k => ∃ D L, Pack G D o p L k
  have zero : possible 0 := by
    refine ⟨fun _ _ => False, [], ⟨⟨⟨?_,?_⟩,?_,?_,?_⟩,?_,?_,?_,rfl,?_⟩⟩
    · intro _ _ h; contradiction
    · intro _ h; contradiction
    · intro _ _ _ h; contradiction
    · intro _ _ h; contradiction
    · intro _ _ h; contradiction
    · rintro _ ⟨_,h⟩; contradiction
    · intro _ _ h; contradiction
    · exact ⟨fun i => Fin.elim0 i, fun i => Fin.elim0 i, fun i => Fin.elim0 i⟩
    · rintro _ ⟨_,h⟩; contradiction
  have bound : ∀ {D L k}, Pack G D o p L k → m+k ≤ a := by
    intro D L k P
    exact gain_from_feasible A M P.targets P.excl P.feasible count P.count top
  obtain ⟨k,⟨D,L,P⟩,best⟩ := bounded_max possible zero a
  refine ⟨L,?_,by have := bound P; rw [P.len]; omega⟩
  intro x y C hx hy
  have Q := P.step A M C hx hy
  have imp := best _ ⟨_,_,Q⟩ (by have := bound Q; omega)
  omega

end Erdos.P600
