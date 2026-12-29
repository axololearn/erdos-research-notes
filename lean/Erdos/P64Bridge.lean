module
public import Erdos.P64Defects
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Data.Fintype.Card

/-! Duplicating a deficient graph and adding a bridge between the defects. -/
@[expose] public section
namespace Erdos.P64
open Finset

variable {V : Type*} [DecidableEq V]

def copies (G : Graph V) : Graph (V × Bool) :=
  fun x => (G x.1).image (fun a => (a,x.2))

theorem mem_copies {G : Graph V} {x y : V × Bool} :
    y ∈ copies G x ↔ y.1 ∈ G x.1 ∧ y.2 = x.2 := by
  rcases x with ⟨a,b⟩
  rcases y with ⟨c,d⟩
  simp [copies, eq_comm]

theorem card_copies (G : Graph V) (x : V × Bool) : #(copies G x) = #(G x.1) := by
  exact card_image_of_injective _ (fun a b h => congrArg Prod.fst h)

theorem simple_copy {G : Graph V} (g : Simple G) : Simple (copies G) where
  loop v h := g.loop v.1 ((mem_copies.mp h).1)
  symm _v _w h := mem_copies.mpr ⟨g.symm _ _ (mem_copies.mp h).1, (mem_copies.mp h).2.symm⟩

def bridge (G : Graph V) (a : V) := join (copies G) (a,false) (a,true)

theorem safe_bridge {G : Graph V} (s : Safe G) (a : V) : Safe (bridge G a) := by
  have ne : (a,false) ≠ (a,true) := by simp
  intro k hk p h
  have big : 3 ≤ 2^k := by
    have : 2^2 ≤ 2^k := Nat.pow_le_pow_right (by decide) hk
    omega
  have run (u v : ℕ) (uv : u ≤ v)
      (old : ∀ i, u ≤ i → i < v → p (i+1) ∈ copies G (p i)) :
      (p u).2 = (p v).2 := by
    induction v, uv using Nat.le_induction with
    | base => rfl
    | succ b ab ih =>
      exact (ih (fun i l r => old i l (by omega))).trans
        (mem_copies.mp (old b ab (by omega))).2.symm
  have plain (i : ℕ) (hi : i < 2^k) : p (i+1) ∈ copies G (p i) := by
    rcases (mem_join ne).mp (h.edges i hi) with old | fresh
    · exact old
    have others : ∀ j, j < 2^k → j ≠ i → p (j+1) ∈ copies G (p j) := by
      intro j hj ji
      rcases (mem_join ne).mp (h.edges j hj) with old | e
      · exact old
      exact (ji (h.edge_once big hj hi e fresh)).elim
    have l := run 0 i (by omega) (fun j _ jh => others j (by omega) (by omega))
    have r := run (i+1) (2^k) hi (fun j jh jn => others j jn (by omega))
    rw [h.close] at r
    have d := r.trans l
    rcases fresh with ⟨u,v⟩|⟨u,v⟩ <;> simp [u,v] at d
  apply s k hk (fun i => (p i).1)
  refine ⟨congrArg Prod.fst h.close, fun i hi => (mem_copies.mp (plain i hi)).1, ?_⟩
  intro i j hi hj e
  have side (b : ℕ) (hb : b < 2^k) : (p 0).2 = (p b).2 :=
    run 0 b (by omega) (fun i _ l => plain i (by omega))
  exact h.inj i j hi hj (Prod.ext e ((side i hi).symm.trans (side j hj)))


def Below (n : ℕ) : Prop :=
  ∀ (W : Type) [Fintype W] [Nonempty W], Fintype.card W < n →
    ∀ G : Graph W, Simple G → (∀ v, 3 ≤ #(G v)) → ¬Safe G

theorem small_of_twice {W : Type} [Fintype W] [Nonempty W] [DecidableEq W]
    {n : ℕ} (below : Below n) (half : 2 * Fintype.card W < n) : Small W := by
  intro G g s mind
  by_contra bad
  have thin : #(defects G) ≤ 1 := by omega
  have pick : ∃ a, ∀ z ∈ defects G, z = a := by
    by_cases e : (defects G).Nonempty
    · obtain ⟨a,ha⟩ := e
      exact ⟨a,fun z hz => card_le_one.mp thin z hz a ha⟩
    obtain ⟨a⟩ := (inferInstance : Nonempty W)
    exact ⟨a,fun z hz => (e ⟨z,hz⟩).elim⟩
  obtain ⟨a,ha⟩ := pick
  have ne : (a,false) ≠ (a,true) := by simp
  have order : Fintype.card (W × Bool) < n := by
    rw [Fintype.card_prod, Fintype.card_bool]; omega
  apply below _ order (bridge G a) (simple_join (simple_copy g) ne) _ (safe_bridge s a)
  rintro ⟨w,b⟩
  have d := mind w
  by_cases wa : w = a
  · subst w
    have l : (a,true) ∉ copies G (a,false) := by simp [mem_copies]
    have r : (a,false) ∉ copies G (a,true) := by simp [mem_copies]
    cases b <;> simp [bridge, join, card_insert_of_notMem l, card_insert_of_notMem r,
      card_copies] <;> omega
  have dif : #(G w) ≠ 2 := fun e => wa (ha _ (mem_filter.mpr ⟨mem_univ _, e⟩))
  simp [bridge, join, wa, card_copies]
  omega

theorem four_of_twice {W : Type} [Fintype W] [Nonempty W] [DecidableEq W]
    {n : ℕ} (below : Below n) (half : 2 * Fintype.card W < n)
    {G : Graph W} (g : Simple G) (s : Safe G)
    (mind : ∀ u, 2 ≤ #(G u)) {c : W → Bool} (col : Paint G c) :
    4 ≤ #(defects G) :=
  four (small_of_twice below half) g s mind col

end Erdos.P64
