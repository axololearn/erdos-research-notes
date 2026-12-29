module
public import Erdos.P644Product
public import Mathlib.Data.Finset.Powerset

/-! Each item has a list identifier. Choose 2q-1 items in distinct lists
    bounding the normalized weight of every option in an unchosen list. -/
@[expose] public section
namespace Erdos.P644.Reserve
open Finset
variable {J I B : Type*} [Fintype J] [Nonempty J]

def separate (g : I → B) (s : Finset I) : Prop :=
  ∀ x ∈ s, ∀ y ∈ s, g x = g y → x = y

def totals (ε : ℝ) (v : I → J → ℝ) (s : Finset I) (j : J) :=
  ε + ∑ i ∈ s, v i j

theorem normal_bound [DecidableEq I] (ε : ℝ) (e : 0 < ε)
    (v : I → J → ℝ) (hv : ∀ i j, 0 ≤ v i j)
    (S : Finset I) (sz : S.card + 1 = 2 * Fintype.card J)
    (x : I) (out : x ∉ S)
    (best : ∀ i ∈ insert x S, (∏ j, totals ε v ((insert x S).erase i) j) ≤
      ∏ j, totals ε v S j) : (∑ j, v x j / totals ε v S j) < 1 := by
  by_contra! high
  let T := insert x S
  let b := totals ε v T
  have ht : 2*Fintype.card J ≤ T.card := by
    unfold T
    rw [card_insert_of_notMem out,sz]
  obtain ⟨i,hi,win⟩ := leave_half T v b (fun i _ j => hv i j)
    (fun j => lt_add_of_pos_left _ e) ht
  have pos (j) : 0 < totals ε v S j :=
    add_pos_of_pos_of_nonneg e (sum_nonneg (fun i _ => hv i j))
  have big := gain_half _ _ pos (hv x) high
  have eq (j) : totals ε v S j + v x j = b j := by
    unfold b T totals
    rw [sum_insert out]
    ring
  have reduce (j) : b j - v i j = totals ε v (T.erase i) j := by
    unfold b totals
    rw [←sum_erase_add T (fun y => v y j) hi]
    ring
  simp_rw [eq] at big
  simp_rw [reduce] at win
  exact (not_lt_of_ge ((mul_le_mul_of_nonneg_left (best i hi) (by norm_num : (0:ℝ) ≤ 2)).trans big)) win

omit [Fintype J] [Nonempty J] in
theorem extend {g : I → B} {S : Finset I} (free : separate g S)
    {x : I} (ext : ∀ y ∈ S, g x ≠ g y) [DecidableEq I] : separate g (insert x S) := by
  intro y hy z hz eq
  rcases mem_insert.mp hy with rfl|hY
  · rcases mem_insert.mp hz with rfl|hZ
    · rfl
    · exact (ext _ hZ eq).elim
  · rcases mem_insert.mp hz with rfl|hZ
    · exact (ext _ hY eq.symm).elim
    · exact free _ hY _ hZ eq

theorem keep [Fintype I] (ε : ℝ) (e : 0 < ε) (g : I → B)
    (v : I → J → ℝ) (hv : ∀ i j, 0 ≤ v i j)
    (available : ∃ S : Finset I, separate g S ∧ S.card + 1 = 2*Fintype.card J) :
    ∃ S : Finset I, separate g S ∧ S.card + 1 = 2*Fintype.card J ∧
      ∀ x, (∀ y ∈ S, g x ≠ g y) → (∑ j, v x j / totals ε v S j) < 1 := by
  classical
  let candidates := (univ : Finset (Finset I)).filter fun s =>
    separate g s ∧ s.card + 1 = 2 * Fintype.card J
  obtain ⟨s,sep,sz⟩ := available
  have elt : s ∈ candidates := mem_filter.mpr ⟨mem_univ _,sep,sz⟩
  obtain ⟨S,hS,opt⟩ := exists_max_image candidates (fun R => ∏ j, totals ε v R j) ⟨s,elt⟩
  obtain ⟨free,size⟩ := (mem_filter.mp hS).2
  refine ⟨S,free,size,fun x ext => ?_⟩
  have hx : x ∉ S := fun h => ext x h rfl
  apply normal_bound ε e v hv S size x hx
  intro i hi
  apply opt
  apply mem_filter.mpr
  refine ⟨mem_univ _,?_,?_⟩
  · intro a ha b hb eq
    exact extend free ext a (mem_of_mem_erase ha) b (mem_of_mem_erase hb) eq
  · rw [card_erase_add_one hi, card_insert_of_notMem hx,size]

end Erdos.P644.Reserve
