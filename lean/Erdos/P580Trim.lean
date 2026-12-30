module
public import Erdos.P580Cycle

/-! Prescribed positions and a two-edge star in notes/580/recorte.md. -/
@[expose] public section
namespace Erdos.P580
open Finset
variable {α : Type} [DecidableEq α]

/-- One more star can be realised, avoiding the j already used centres
and their 2j endpoints. N lists the available row neighbours of a centre. -/
theorem next_two_star (R O : Finset α) (N : α → Finset α)
    {k r j : ℕ} (small : 4*r ≤ k) (step : j+3 ≤ r)
    (rows : k ≤ #R+r+2*j) (cols : #O+j ≤ k+r)
    (ext : ∀ x ∈ R, r+1 ≤ #(O.filter fun y => x ∈ N y) + j) :
    ∃ y ∈ O, 2 ≤ #(R ∩ N y) := by
  by_contra h
  have lo : ∀ x ∈ R, 4 ≤ #(O.filter fun y => x ∈ N y) := by
    intro x hx
    have := ext x hx
    omega
  have hi : ∀ y ∈ O, #(R ∩ N y) ≤ 1 := by
    intro y hy
    exact Nat.le_of_not_gt (fun v => h ⟨y,hy,v⟩)
  have sw : (∑ x ∈ R, #(O.filter fun y => x ∈ N y)) =
      ∑ y ∈ O, #(R ∩ N y) := by
    have eq (y : α) : #(R ∩ N y) = #(R.filter fun x => x ∈ N y) := by
      congr 1
    simp only [eq,card_filter]
    rw [sum_comm]
  have a := (sum_le_sum lo).trans (sw.le.trans (sum_le_sum hi))
  simp only [sum_const,nsmul_eq_mul,Nat.cast_id,mul_one] at a
  omega

/-- T gives required contacts and F gives host absences, including
the diagonal. M is the set of mobile occupants. -/
theorem trim_switch (M : Finset α) (T F : α → Finset α) (x : α)
    {D l : ℕ} (hx : x ∈ M)
    (ts : ∀ u v, v ∈ T u → u ∈ T v)
    (ti : ∀ u, u ∉ T u)
    (fs : ∀ u v, v ∈ F u → u ∈ F v)
    (diag : ∀ u, u ∈ F u)
    (prior : ∀ u v, u ≠ x → v ≠ x → v ∈ T u → v ∉ F u)
    (conflict : ∃ v ∈ T x, v ∈ F x)
    (low : #(T x) ≤ 2)
    (miss : ∀ v ∈ T x, #(F v) ≤ D)
    (loss : (∑ v ∈ F x, #(T v))+2 ≤ 2*D+l)
    (room : 4*D+l < #M+2) :
    ∃ y ∈ M, y ≠ x ∧ Function.Injective (flipAt x y) ∧
      (∀ v ∉ M, flipAt x y v = v) ∧
      ∀ u v, v ∈ T u → flipAt x y v ∉ F (flipAt x y u) := by
  have few : #((T x).biUnion F) ≤ 2*D := by
    apply card_biUnion_le.trans
    have h := sum_le_sum miss
    simp only [sum_const,nsmul_eq_mul,Nat.cast_id] at h
    exact h.trans (Nat.mul_le_mul_right D low)
  have few' : #((F x).biUnion T)+2 ≤ 2*D+l :=
    (Nat.add_le_add_right card_biUnion_le 2).trans loss
  have ns : ¬ M ⊆ (T x).biUnion F ∪ (F x).biUnion T := by
    intro sub
    have := (card_le_card sub).trans (card_union_le _ _)
    omega
  obtain ⟨y,hy,hn⟩ := not_subset.mp ns
  have goodx (v) (hv : v ∈ T x) : v ∉ F y := by
    intro no
    exact hn (mem_union_left _ (mem_biUnion.mpr ⟨v,hv,fs _ _ no⟩))
  have goody (v) (hv : v ∈ T y) : v ∉ F x := by
    intro no
    exact hn (mem_union_right _ (mem_biUnion.mpr ⟨v,no,ts _ _ hv⟩))
  have yx : y ≠ x := by
    intro eq
    subst y
    obtain ⟨v,hv,bad⟩ := conflict
    exact goodx v hv bad
  have sep : y ∉ T x := fun e => goodx y e (diag y)
  have left (v) (hv : v ∈ T x) : flipAt x y v ∉ F (flipAt x y x) := by
    have vx : v ≠ x := by intro e; subst v; exact ti x hv
    have vy : v ≠ y := by intro e; subst v; exact sep hv
    simpa [flipAt,vx,vy] using goodx v hv
  have right (v) (hv : v ∈ T y) : flipAt x y v ∉ F (flipAt x y y) := by
    have vx : v ≠ x := by intro e; subst v; exact sep (ts _ _ hv)
    have vy : v ≠ y := by intro e; subst v; exact ti y hv
    simpa [flipAt,vx,vy,yx] using goody v hv
  refine ⟨y,hy,yx,flip_inj _ _,?_,?_⟩
  · intro v hv
    have vx : v ≠ x := by intro e; subst v; exact hv hx
    have vy : v ≠ y := by intro e; subst v; exact hv hy
    simp [flipAt,vx,vy]
  intro u v huv
  by_cases ux : u = x
  · subst u; exact left _ huv
  by_cases uy : u = y
  · subst u; exact right _ huv
  by_cases vx : v = x
  · subst v; exact fun h => left _ (ts _ _ huv) (fs _ _ h)
  by_cases vy : v = y
  · subst v; exact fun h => right _ (ts _ _ huv) (fs _ _ h)
  simpa [flipAt,ux,uy,vx,vy] using prior _ _ ux vx huv

end Erdos.P580
