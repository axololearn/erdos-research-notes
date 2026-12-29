module
public import Erdos.P153

@[expose] public section
/-! A finite, degree-based form of the deterministic assembly of maximo §5.
The outputs are represented by an explicit list of distinct integers. -/
namespace Erdos.P153

def marks (l : List Int) : Int → Prop := fun x => x ∈ l

def Conflict (B : Int → Prop) (x y : Int) : Prop :=
  x ≠ y ∧ ∃ u v, B u ∧ B v ∧ x - y = u - v

theorem conflict_symm {B : Int → Prop} {x y : Int} :
    Conflict B x y → Conflict B y x := by
  rintro ⟨hne, u, v, hu, hv, he⟩
  exact ⟨hne.symm, v, u, hv, hu, by omega⟩

/-- A finite list of at most d neighbours covers every conflict. -/
def DegreeAtMost (H B : Int → Prop) (d : Nat) : Prop :=
  ∀ x, H x → ∃ L : List Int, L.length ≤ d ∧ ∀ y, H y → Conflict B x y → y ∈ L

private theorem spare_colour {L : List Int} {d : Nat}
    (h : L.length ≤ d) (c : Int → Int) :
    ∃ i : Nat, i ≤ d ∧ ∀ y, y ∈ L → (i : Int) ≠ c y := by
  let bad := L.map (fun x => (c x).toNat)
  have there : ∃ i, i ∈ List.range (d+1) ∧ i ∉ bad := by
    by_cases t : List.range (d+1) ⊆ bad
    · have cnt := List.nodup_range.length_le_of_subset t
      simp [bad] at cnt
      omega
    · exact Classical.byContradiction fun hn =>
        t fun i hi => Classical.byContradiction fun hb => hn ⟨i, hi, hb⟩
  obtain ⟨i, hi, hv⟩ := there
  refine ⟨i, ?_, ?_⟩
  · have := List.mem_range.mp hi
    omega
  · intro y hy he
    exact hv (List.mem_map.mpr ⟨y, hy, by simp [← he]⟩)

theorem greedy {l : List Int} {B : Int → Prop} {d : Nat}
    (deg : DegreeAtMost (marks l) B d) :
    ∃ c : Int → Int, (∀ x, x ∈ l → 0 ≤ c x ∧ c x ≤ d) ∧ Proper (marks l) B c := by
  induction l with
  | nil =>
    refine ⟨fun _ => 0, ?_, ?_⟩
    · simp
    · intro x y u v hx; simp [marks] at hx
  | cons a l ih =>
    have ds : DegreeAtMost (marks l) B d := by
      intro x hx
      obtain ⟨L, he, hn⟩ := deg x (List.mem_cons_of_mem _ hx)
      exact ⟨L, he, fun y hy => hn y (List.mem_cons_of_mem _ hy)⟩
    obtain ⟨c, hc, hp⟩ := ih ds
    obtain ⟨L, he, hn⟩ := deg a (by simp [marks])
    obtain ⟨i, hi, hv⟩ := spare_colour he c
    let f := fun x : Int => if x = a then (i : Int) else c x
    refine ⟨f, ?_, ?_⟩
    · intro x hx
      by_cases h : x = a
      · simp [f, h, hi]
      · simpa [f, h] using hc x ((List.mem_cons.mp hx).resolve_left h)
    · intro x y u v hx hy hu hw heq hf
      by_cases h : x = y
      · exact h
      have hxy : Conflict B x y := ⟨h,u,v,hu,hw,heq⟩
      by_cases xa : x = a
      · subst x
        exact False.elim (hv y (hn y hy hxy) (by simpa [f, Ne.symm h] using hf))
      by_cases ya : y = a
      · subst y
        exact False.elim (hv x (hn x hx (conflict_symm hxy)) (by simpa [f, xa] using hf.symm))
      exact hp ((List.mem_cons.mp hx).resolve_left xa) ((List.mem_cons.mp hy).resolve_left ya)
        hu hw heq (by simpa [f, xa, ya] using hf)

theorem nodup_image {α β : Type} {l : List α} {f : α → β} (h : l.Nodup)
    (inj : ∀ x, x ∈ l → ∀ y, y ∈ l → f x = f y → x = y) :
    (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := List.nodup_cons.mp h
    rw [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih ha.2 (fun x hx y hy =>
      inj x (List.mem_cons_of_mem _ hx) y (List.mem_cons_of_mem _ hy))⟩
    intro hm
    obtain ⟨y, hy, hy'⟩ := List.mem_map.mp hm
    have en := inj y (List.mem_cons_of_mem _ hy) a (by simp) hy'
    exact ha.1 (en ▸ hy)

def assembled (h b : List Int) (c : Int → Int) (P : Int) : List Int :=
  h.map (fun x => P*x+(1+3*c x)) ++ b.map (fun x => P*x)

private theorem mem_assembled {h b : List Int} {c : Int → Int} {P z : Int} :
    z ∈ assembled h b c P ↔ Joined (marks h) (marks b) c P z := by
  simp only [assembled, List.mem_append, List.mem_map]
  constructor
  · rintro (⟨x, hx, rfl⟩ | ⟨x, hx, rfl⟩)
    · exact ⟨x, _, Or.inl ⟨hx, rfl⟩, rfl⟩
    · exact ⟨x, _, Or.inr ⟨hx, rfl⟩, by simp⟩
  · rintro ⟨x, t, (⟨hx, rfl⟩ | ⟨hx, rfl⟩), rfl⟩
    · exact Or.inl ⟨x,hx,rfl⟩
    · exact Or.inr ⟨x,hx,by simp⟩

private theorem nodup_assembled {h b : List Int} {c : Int → Int} {d : Nat}
    (hn : h.Nodup) (bn : b.Nodup) (hc : ∀ x, x ∈ h → 0 ≤ c x ∧ c x ≤ d) :
    (assembled h b c (10*((d : Int)+1))).Nodup := by
  let P := 10*((d : Int)+1)
  have hp : 0 < P := by unfold P; omega
  have hz : 0 ≤ (0:Int) ∧ 0 < P := by omega
  have hb (x) (hx : x ∈ h) : 0 ≤ 1+3*c x ∧ 1+3*c x < P := by
    have := hc x hx
    unfold P
    omega
  apply List.nodup_append.mpr
  refine ⟨nodup_image hn ?_, nodup_image bn ?_, ?_⟩
  · intro x hx y hy he
    exact (noCarry hp (hb x hx) (hb y hy) he).1
  · intro x _ y _ he
    exact (noCarry hp hz hz (a:=x) (b:=y) (by simpa using he)).1
  · intro z hz' w hw he
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hz'
    obtain ⟨y, _, rfl⟩ := List.mem_map.mp hw
    have eq := (noCarry hp (hb x hx) hz (a:=x) (b:=y) (by simpa using he)).2
    have := hc x hx
    omega

/-- No assumption that a proper colouring is already given. -/
theorem bounded_assembly {h b : List Int} {d : Nat}
    (hn : h.Nodup) (bn : b.Nodup) (sh : Sidon (marks h)) (sb : Sidon (marks b))
    (hd : DegreeAtMost (marks h) (marks b) d) :
    ∃ c : Int → Int, let A := assembled h b c (10*((d:Int)+1));
                      (∀ x, x ∈ h → 0 ≤ c x ∧ c x ≤ d) ∧
                      A.Nodup ∧ A.length = h.length+b.length ∧ Sidon (marks A) := by
  obtain ⟨c, hc, hp⟩ := greedy hd
  refine ⟨c, hc, nodup_assembled hn bn hc, by simp [assembled], ?_⟩
  intro x y u v hx hy hu hv
  exact joined_sidon sh sb hp (by omega : 0 ≤ (d : Int)) hc
    (mem_assembled.mp hx) (mem_assembled.mp hy) (mem_assembled.mp hu) (mem_assembled.mp hv)

end Erdos.P153
