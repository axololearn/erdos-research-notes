module
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Data.Finset.Sigma
public import Mathlib.Tactic.Linarith

/-! Transfer along an edge of a triangle in a quadrilateral-free graph. -/
@[expose] public section
namespace Erdos.P85Triangles
open Finset
variable {V : Type*} [DecidableEq V] [Fintype V] {q : ℕ}

structure Regular (N : V → Finset V) (q : ℕ) : Prop where
  order : Fintype.card V = q*q
  size : ∀ x, (N x).card = q
  simple : ∀ x, x ∉ N x
  flip : ∀ {x y}, x ∈ N y → y ∈ N x
  unique : ∀ {x y r s}, x ≠ y → r ∈ N x → s ∈ N x → r ∈ N y → s ∈ N y → r = s

variable {N : V → Finset V} {x y z : V}

def leave (N : V → Finset V) (x : V) : Finset V :=
  univ.filter fun w => w ≠ x ∧ N x ∩ N w = ∅

def bad (N : V → Finset V) (x : V) := leave N x ∩ N x

theorem card_leave (G : Regular N q) (x : V) :
    (leave N x).card + 1 ≤ q := by
  let P := (N x).sigma fun v => (N v).erase x
  have val {u : Σ _ : V, V} (h : u ∈ P) :
      u.1 ∈ N x ∧ u.2 ≠ x ∧ u.2 ∈ N u.1 := by
    simpa only [P,mem_sigma,mem_erase] using h
  have pinj : Set.InjOn (fun p : Σ _ : V, V => p.2) ↑P := by
    rintro ⟨a,b⟩ h ⟨c,d⟩ k (e : b = d)
    subst d
    have h1 := val h
    have k1 := val k
    have ha : a = c := G.unique h1.2.1.symm h1.1 k1.1 (G.flip h1.2.2) (G.flip k1.2.2)
    subst c
    rfl
  have into : Set.MapsTo (fun p : Σ _ : V, V => p.2) ↑P
      ↑((univ.erase x) \ leave N x) := by
    intro p h
    have v := val h
    refine mem_sdiff.mpr ⟨mem_erase.mpr ⟨v.2.1,mem_univ _⟩, fun he => ?_⟩
    have hm : p.1 ∈ N x ∩ N p.2 := mem_inter.mpr ⟨v.1,G.flip v.2.2⟩
    rw [(mem_filter.mp he).2.2] at hm
    exact notMem_empty _ hm
  have lo := card_le_card_of_injOn _ into pinj
  have pe : P.card = q*(q-1) := by
    unfold P
    rw [card_sigma]
    calc
      _ = ∑ _ ∈ N x, (q-1) := by
          apply sum_congr rfl
          intro v hv
          rw [card_erase_of_mem (G.flip hv), G.size]
      _ = _ := by simp [G.size]
  have sub : leave N x ⊆ univ.erase x := fun v hv =>
    mem_erase.mpr ⟨(mem_filter.mp hv).2.1,mem_univ _⟩
  have count := card_sdiff_add_card_eq_card sub
  rw [card_erase_of_mem (mem_univ _), card_univ, G.order] at count
  have pos : 0 < q*q := G.order ▸ Fintype.card_pos_iff.mpr ⟨x⟩
  rw [pe, Nat.mul_sub, mul_one] at lo
  omega

theorem witness (G : Regular N q) (xy : y ∈ N x) (xz : z ∈ N x) (yz : z ∈ N y)
    {r : V} (hr : r ∈ bad N y) : ∃ w ∈ leave N x \ N x, w ∈ N r := by
  have yr := (mem_inter.mp hr).2
  have no {s : V} (hy : s ∈ N y) (h : s ∈ N r) : False := by
    have hn : s ∈ N y ∩ N r := mem_inter.mpr ⟨hy,h⟩
    rw [(mem_filter.mp (mem_inter.mp hr).1).2.2] at hn
    exact notMem_empty _ hn
  have xr : x ≠ r := fun e => no yz (by rw [← e]; exact xz)
  have nr : r ∉ N x := fun h => no (G.flip xy) (G.flip h)
  have rz : r ≠ z := fun e => nr (e.symm ▸ xz)
  have zy : z ≠ y := fun e => G.simple y (e ▸ yz)
  let U := (N r).erase y
  let W := ((N x).erase y).erase z
  by_contra! badw
  have aux (w : V) : ∃ u, w ∈ U → u ∈ W ∧ u ∈ N w := by
    by_cases he : w ∈ U
    · have hh := mem_erase.mp he
      have wx : w ≠ x := fun e => no (G.flip xy) (e ▸ hh.2)
      have hw : w ∉ N x := fun h => hh.1 (G.unique xr.symm hh.2 (G.flip yr) h xy)
      have hne : N x ∩ N w ≠ ∅ := fun h =>
        badw w (mem_sdiff.mpr ⟨mem_filter.mpr ⟨mem_univ _,wx,h⟩,hw⟩) hh.2
      obtain ⟨u,hu⟩ := ne_empty_iff_nonempty.mp hne
      have a := mem_inter.mp hu
      have uy : u ≠ y := fun e => no (G.flip (show y ∈ N w from e ▸ a.2)) hh.2
      have uz : u ≠ z := fun e =>
        hh.1 (G.unique rz hh.2 (G.flip yr) (G.flip (show z ∈ N w from e ▸ a.2)) (G.flip yz))
      exact ⟨u,fun _ => ⟨mem_erase.mpr ⟨uz,mem_erase.mpr ⟨uy,a.1⟩⟩,a.2⟩⟩
    · exact ⟨x,fun h => (he h).elim⟩
  let f := fun w => (aux w).choose
  have ok (w : V) (hw : w ∈ U) : f w ∈ W ∧ f w ∈ N w := (aux w).choose_spec hw
  have inj : Set.InjOn f ↑U := by
    intro w hw u hu e
    have a := ok w hw
    have b := ok u hu
    have v : f w ∈ N x := (mem_erase.mp (mem_erase.mp a.1).2).2
    have vr : r ≠ f w := fun he => nr (he.symm ▸ v)
    exact G.unique vr (mem_erase.mp hw).2 (mem_erase.mp hu).2 (G.flip a.2)
      (G.flip (show f w ∈ N u from e.symm ▸ b.2))
  have cnt : U.card ≤ W.card := card_le_card_of_injOn f (fun w h => (ok w h).1) inj
  have zp : z ∈ (N x).erase y := mem_erase.mpr ⟨zy,xz⟩
  have po := card_pos.mpr (show ((N x).erase y).Nonempty from ⟨z,zp⟩)
  unfold U W at cnt
  rw [card_erase_of_mem (G.flip yr),card_erase_of_mem zp,card_erase_of_mem xy,G.size,G.size] at cnt
  rw [card_erase_of_mem xy,G.size] at po
  omega

theorem transfer (G : Regular N q) (xy : y ∈ N x) (xz : z ∈ N x) (yz : z ∈ N y) :
    (bad N x).card + (bad N y).card + 1 ≤ q := by
  have ex (r : V) : ∃ w, r ∈ bad N y → w ∈ leave N x \ N x ∧ w ∈ N r := by
    by_cases h : r ∈ bad N y
    · obtain ⟨w,a,b⟩ := witness G xy xz yz h
      exact ⟨w, fun _ => ⟨a,b⟩⟩
    · exact ⟨x,fun h' => (h h').elim⟩
  let f := fun r => (ex r).choose
  have ok (r) (h : r ∈ bad N y) : f r ∈ leave N x \ N x ∧ f r ∈ N r :=
    (ex r).choose_spec h
  have inj : Set.InjOn f ↑(bad N y) := by
    intro r hr s hs e
    have ne : f r ≠ y := fun a => (mem_sdiff.mp (ok r hr).1).2 (a.symm ▸ xy)
    exact G.unique ne (G.flip (ok r hr).2)
      (G.flip (show f r ∈ N s from e.symm ▸ (ok s hs).2))
      (mem_inter.mp hr).2 (mem_inter.mp hs).2
  have le : (bad N y).card ≤ (leave N x \ N x).card :=
    card_le_card_of_injOn f (fun r h => (ok r h).1) inj
  have a := card_sdiff_add_card_inter (leave N x) (N x)
  have b := card_leave G x
  unfold bad at *
  omega

theorem paired (G : Regular N q) (x : V) :
    2 ∣ (N x \ leave N x).card := by
  suffices aux : ∀ (k : ℕ) (S : Finset V), S.card = k → S ⊆ N x →
      (∀ r ∈ S, ∃ s ∈ S, s ∈ N r) → 2 ∣ k by
    apply aux _ _ rfl (fun r h => (mem_sdiff.mp h).1)
    intro r hr
    have rne : r ≠ x := fun e => G.simple x (e ▸ (mem_sdiff.mp hr).1)
    have ni : N x ∩ N r ≠ ∅ := fun e =>
      (mem_sdiff.mp hr).2 (mem_filter.mpr ⟨mem_univ _,rne,e⟩)
    obtain ⟨s,hs⟩ := ne_empty_iff_nonempty.mp ni
    have a := mem_inter.mp hs
    refine ⟨s,mem_sdiff.mpr ⟨a.1,fun h => ?_⟩,a.2⟩
    have b : r ∈ N x ∩ N s := mem_inter.mpr ⟨(mem_sdiff.mp hr).1,G.flip a.2⟩
    rw [(mem_filter.mp h).2.2] at b
    exact notMem_empty _ b
  intro k
  induction k using Nat.strong_induction_on with
  | ind k ih =>
    intro S c sub existsN
    by_cases e : S = ∅
    · simp [e] at c
      omega
    obtain ⟨r,hr⟩ := ne_empty_iff_nonempty.mp e
    obtain ⟨s,hs,a⟩ := existsN r hr
    have sr : s ≠ r := fun h => G.simple r (h ▸ a)
    let T := (S.erase r).erase s
    have ht : s ∈ S.erase r := mem_erase.mpr ⟨sr,hs⟩
    have hc : T.card = k - 2 := by
      unfold T
      rw [card_erase_of_mem ht, card_erase_of_mem hr,c,Nat.sub_sub]
    have hk := card_pos.mpr (show (S.erase r).Nonempty from ⟨s,ht⟩)
    rw [card_erase_of_mem hr,c] at hk
    have sub' : T ⊆ S := fun u h => (mem_erase.mp (mem_erase.mp h).2).2
    have d : 2 ∣ k-2 := by
      apply ih (k-2) (by omega) T hc (fun u h => sub (sub' h))
      intro u hu
      obtain ⟨v,hv,b⟩ := existsN u (sub' hu)
      have vx : x ≠ v := fun h => G.simple x (h.symm ▸ sub hv)
      have vr : v ≠ r := by
        intro ev
        subst v
        exact (mem_erase.mp hu).1 (G.unique vx (sub (sub' hu)) (sub hs) (G.flip b) a)
      have vs : v ≠ s := by
        intro ev
        subst v
        exact (mem_erase.mp (mem_erase.mp hu).2).1
          (G.unique vx (sub (sub' hu)) (sub hr) (G.flip b) (G.flip a))
      exact ⟨v,mem_erase.mpr ⟨vs,mem_erase.mpr ⟨vr,hv⟩⟩,b⟩
    omega

theorem triangle_load (G : Regular N q) (h : 2 ∣ q)
    (xy : y ∈ N x) (xz : z ∈ N x) (yz : z ∈ N y) :
    q + 2 ≤ (N x \ leave N x).card + (N y \ leave N y).card := by
  have split (v : V) : (N v \ leave N v).card + (bad N v).card = q := by
    unfold bad
    rw [inter_comm,card_sdiff_add_card_inter,G.size]
  have h1 := split x
  have h2 := split y
  have u := transfer G xy xz yz
  have v := paired G x
  have w := paired G y
  omega

end Erdos.P85Triangles
