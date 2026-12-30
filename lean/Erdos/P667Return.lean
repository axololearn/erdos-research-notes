module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Group.List.Basic
public import Mathlib.Tactic.Linarith

/-! Ordered accounting for the two-level walk in #667. -/
@[expose] public section
namespace Erdos.P667.Return

/-- One entry per vertex, after charging the edges credited with that vertex. -/
def Cost (xs : List ℝ) (total peak : ℝ) : Prop :=
  xs.sum ≤ total ∧ ∀ n : ℕ, (xs.take n).sum ≤ peak

variable {x y : List ℝ} {a b c d : ℝ}

theorem Cost.relax (hx : Cost x a b) (h1 : a ≤ c) (h2 : b ≤ d) : Cost x c d :=
  ⟨hx.1.trans h1, fun n => (hx.2 n).trans h2⟩

theorem Cost.join {t s : ℝ} (hx : Cost x a b) (hy : Cost y c d)
    (h1 : a + c ≤ t) (h2 : b ≤ s) (h3 : a + d ≤ s) :
    Cost (x ++ y) t s := by
  constructor
  · rw [List.sum_append]
    exact (add_le_add hx.1 hy.1).trans h1
  intro n
  rcases le_total n x.length with h | h
  · rw [List.take_append_of_le_length h]
    exact (hx.2 n).trans h2
  rw [List.take_append, List.take_of_length_le h, List.sum_append]
  exact (add_le_add hx.1 (hy.2 _)).trans h3

theorem Cost.empty {t s : ℝ} (ht : 0 ≤ t) (hs : 0 ≤ s) :
    Cost [] t s := by simp [Cost, ht, hs]

/-- Concatenation of suffix letters. Each letter has already been
charged its own edge to the parent at its final vertex. -/
inductive Path (i : ℝ) : ℝ → List ℝ → Prop
| nil : Path i 0 []
| cons {w u : ℝ} {xs ys : List ℝ}
    (hw : 0 ≤ w) (hc : Cost xs w (2*i+2)) (rest : Path i u ys) :
    Path i (w + u) (xs ++ ys)

theorem Path.cost {i w : ℝ} (hi : 0 ≤ i) (h : Path i w x) :
    0 ≤ w ∧ Cost x w (w+2*i+2) := by
  induction h with
  | nil => exact ⟨le_rfl, Cost.empty le_rfl (by linarith)⟩
  | @cons w u xs ys hw hc rest ih =>
    exact ⟨add_nonneg hw ih.1,
      hc.join ih.2 le_rfl (by linarith [ih.1]) (by linarith)⟩

/-- Credit an additional edge when the final vertex enters. -/
theorem Cost.last {z : ℝ} (h : Cost (x ++ [z]) a b) :
    Cost (x ++ [z-1]) (a-1) b := by
  constructor
  · have hs := h.1
    simp only [List.sum_append, List.sum_cons, List.sum_nil] at hs ⊢
    linarith
  intro n
  have hs := h.2 n
  rw [List.take_append, List.sum_append] at hs ⊢
  cases eq : n - x.length <;> simp [eq] at hs ⊢ <;> linarith

def Start (i : ℝ) (xs : List ℝ) : Prop := Cost xs (2*i) (4*i+2)
def Ask (i r : ℝ) (xs : List ℝ) : Prop := Cost xs (1+r) (2*i+2)

variable {i r w : ℝ}

theorem start_next (hs : Start i x) (hr : Ask i r y) (r1 : r ≤ 1) :
    Start (i+1) (x ++ y) :=
  Cost.join hs hr (by linarith) (by linarith) (by linarith)

theorem ask_next (hi : 0 ≤ i) (hp : Path i w x)
    (hw : w ≤ 1+r) (r1 : r ≤ 1) :
    Ask (i+1) r x :=
  (hp.cost hi).2.relax hw (by linarith)

theorem ask_reserve (ha : Ask i r x) : Ask (i+1) r x :=
  Cost.relax ha le_rfl (by linarith)

/-- Every suffix ending at a new parent of the common point. -/
theorem suffix {z : ℝ} (hi : 0 ≤ i) (hp : Path i w (x ++ [z])) (hw : w ≤ 1) :
    Cost (x ++ [z-1]) 0 (2*i+3) :=
  (hp.cost hi).2.last.relax (by linarith) (by linarith)

theorem all_suffixes (hi : 0 ≤ i) (blocks : List (List ℝ))
    (hb : ∀ v ∈ blocks, Cost v 0 (2*i+3)) :
    Cost blocks.flatten 0 (2*i+3) := by
  induction blocks with
  | nil => exact Cost.empty le_rfl (by linarith)
  | cons u us ih =>
    simp only [List.flatten_cons]
    exact Cost.join (hb u (by simp))
      (ih fun v hv => hb v (by simp [hv])) (by linarith) le_rfl (by linarith)

theorem collision {z : List ℝ} {s k : ℝ}
    (hi : 0 ≤ i) (hk : i ≤ k) (hs : Start i x) (hy : Ask i r y)
    (hz : Ask i s z) (hr : r ≤ 1) (hu : s ≤ 1)
    (blocks : List (List ℝ)) (hb : ∀ v ∈ blocks, Cost v 0 (2*i+3))
    (p : ℕ) :
    (((x ++ y ++ z ++ blocks.flatten).take p).sum) ≤ 4*k+8 := by
  have root : Cost (x ++ y) (2*i+2) (4*i+2) :=
    Cost.join hs hy (by linarith) le_rfl (by linarith)
  have both : Cost (x ++ y ++ z) (2*i+4) (4*i+4) :=
    root.join hz (by linarith) (by linarith) (by linarith)
  exact (both.join (all_suffixes hi blocks hb) (t := 2*i+4) (s := 4*k+8)
    (by linarith) (by linarith) (by linarith)).2 p

theorem star {leaves : List ℝ} (hi : 0 ≤ i)
    (hs : Start i x) (hy : Ask i r y) (hr : r ≤ 1)
    (hp : Path i w leaves) (hw : w ≤ 2) (p : ℕ) :
    ((x ++ y ++ leaves).take p).sum ≤ 4*i+8 := by
  have root : Cost (x ++ y) (2*i+2) (4*i+2) :=
    Cost.join hs hy (by linarith) le_rfl (by linarith)
  exact (root.join (hp.cost hi).2 (t := 2*i+4) (s := 4*i+8)
    (by linarith) (by linarith) (by linarith)).2 p

end Erdos.P667.Return
