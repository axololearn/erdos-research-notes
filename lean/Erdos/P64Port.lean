module
public import Erdos.P64Defects

/-! Deleting a degree-two terminal and inserting an edge from its prescribed
first neighbour forces a simple dyadic path. The omitted vertex is represented
by an isolated point. -/
@[expose] public section

namespace Erdos.P64.Port
open Finset
variable {V : Type*} {G : Graph V} {a b : V}

structure Path (G : Graph V) (a b : V) (n : ℕ) (p : ℕ → V) : Prop where
  start : p 0 = a
  finish : p n = b
  edge : ∀ i, i < n → p (i+1) ∈ G (p i)
  inj : ∀ i j, i ≤ n → j ≤ n → p i = p j → i = j

theorem Path.rev {n : ℕ} {p : ℕ → V} (h : Path G a b n p) (g : Simple G) :
    Path G b a n (fun i => p (n-i)) where
  start := by simp [h.finish]
  finish := by simp [h.start]
  edge i hi := by
    have e := h.edge (n-(i+1)) (by omega)
    rw [show n-(i+1)+1=n-i by omega] at e
    exact g.symm _ _ e
  inj i j hi hj e := by
    have := h.inj _ _ (Nat.sub_le _ _) (Nat.sub_le _ _) e
    omega

variable [DecidableEq V]

private theorem cut {n : ℕ} {p : ℕ → V} (h : Circuit (join G a b) p n)
    (ab : a ≠ b) (hn : 3 ≤ n) {j : ℕ} (hj : j < n)
    (e : (p j=a ∧ p (j+1)=b) ∨ (p j=b ∧ p (j+1)=a)) :
    ∃ q, Path G (p (j+1)) (p j) (n-1) q := by
  let r := fun i : ℕ => if j+1+i < n then j+1+i else j+1+i-n
  have small (i : ℕ) (hi : i < n) : r i < n := by unfold r; split <;> omega
  refine ⟨fun i => p (r i), ?_, ?_, ?_, ?_⟩
  · by_cases hj' : j+1=n
    · simp [r, hj', h.close]
    simp [r, show j+1<n by omega]
  · congr 1
    unfold r
    split <;> omega
  · intro i hi
    have hn' := small i (by omega)
    have diff : r i ≠ j := by unfold r; split <;> omega
    have he : p (r i+1) ∈ G (p (r i)) := by
      rcases (mem_join ab).mp (h.edges _ hn') with old | fresh
      · exact old
      exact (diff (h.edge_once hn hn' hj fresh e)).elim
    have step : r (i+1)=r i+1 ∨ r (i+1)=0 ∧ r i+1=n := by
      unfold r
      split <;> split <;> omega
    change p (r (i+1)) ∈ G (p (r i))
    rcases step with hit | ⟨zero,last⟩
    · rwa [hit]
    rw [last,h.close] at he
    rwa [zero]
  · intro i l hi hl he
    have eq := h.inj _ _ (small i (by omega)) (small l (by omega)) he
    unfold r at eq
    split at eq <;> split at eq <;> omega

theorem puncture (g : Simple G) (safe : Safe G) (ab : a ≠ b)
    (bad : ¬Safe (join G a b)) :
    ∃ k, 2 ≤ k ∧ ∃ p, Path G a b (2^k-1) p := by
  classical
  unfold Safe at bad
  push Not at bad
  obtain ⟨k,hk,p,h⟩ := bad
  have big : 3 ≤ 2^k := by
    have : 2^2 ≤ 2^k := Nat.pow_le_pow_right (by decide) hk
    omega
  have news : ∃ j, j < 2^k ∧ ¬p (j+1) ∈ G (p j) := by
    by_contra no
    exact safe k hk p ⟨h.close, fun j hj => by by_contra q; exact no ⟨j,hj,q⟩, h.inj⟩
  obtain ⟨j,hj,nj⟩ := news
  have e := ((mem_join ab).mp (h.edges j hj)).resolve_left nj
  obtain ⟨q,hq⟩ := cut h ab big hj e
  refine ⟨k,hk,?_⟩
  rcases e with ⟨hj1,hj2⟩ | ⟨hj1,hj2⟩ <;> rw [hj1,hj2] at hq
  · exact ⟨_,hq.rev g⟩
  exact ⟨_,hq⟩



/-- A graph on the same ground set with vertex s removed (isolated). -/
def drop (G : Graph V) (s : V) : Graph V :=
  fun w => if w=s then ∅ else (G w).erase s

theorem mem_drop {s u v : V} :
    v ∈ drop G s u ↔ u ≠ s ∧ v ≠ s ∧ v ∈ G u := by
  by_cases h : u=s <;> simp [drop,h]

theorem simple_drop (g : Simple G) (s : V) : Simple (drop G s) where
  loop v h := g.loop _ (mem_drop.mp h).2.2
  symm u v h := by
    obtain ⟨a,b,e⟩ := mem_drop.mp h
    exact mem_drop.mpr ⟨b,a,g.symm _ _ e⟩

theorem safe_drop (safe : Safe G) (s : V) : Safe (drop G s) := by
  intro k hk p c
  exact safe k hk p ⟨c.close,fun i hi => (mem_drop.mp (c.edges _ hi)).2.2,c.inj⟩

/-- Consequence of order minimality among graphs with at most two defects,
needed only on the fixed ground set with s isolated. -/
def NoSmaller (s : V) : Prop :=
  ∀ J : Graph V, Simple J → J s = ∅ →
  (∀ v, v ≠ s → 2 ≤ #(J v)) →
  (∃ y t, ∀ v, v ≠ s → v ≠ y → v ≠ t → 3 ≤ #(J v)) →
  ¬Safe J

theorem prescribed {s t x y v : V} (g : Simple G) (safe : Safe G)
    (minimal : NoSmaller s) (sto : s ≠ t) (xt : x ≠ t) (yt : y ≠ t)
    (ns : G s = {x,y}) (mind : 2 ≤ #(G t))
    (deg : ∀ w, w ≠ s → w ≠ t → 3 ≤ #(G w))
    (vs : v ≠ s) (xv : x ≠ v) :
    ∃ k, 1 ≤ k ∧ ∃ p, Path G s v (2^k) p ∧ p 1 = x := by
  have sx : x ∈ G s := by simp [ns]
  have xs : x ≠ s := by intro h; subst x; exact g.loop s sx
  by_cases hit : v ∈ G x
  · let p := fun i : ℕ => if i=0 then s else if i=1 then x else v
    refine ⟨1,le_rfl,p,⟨rfl, rfl, ?_, ?_⟩,rfl⟩
    · intro i hi
      rcases (show i=0 ∨ i=1 by omega) with rfl|rfl
      · exact sx
      exact hit
    · intro i j hi hj h
      unfold p at h
      split_ifs at h <;> first | omega | contradiction | exact (vs h.symm).elim |
        exact (xs h.symm).elim | exact (xv h.symm).elim
  let J := join (drop G s) x v
  have plus (w : V) : #(drop G s w) ≤ #(J w) := by
    apply card_le_card
    exact fun z hz => (mem_join xv).mpr (Or.inl hz)
  have lone : J s = ∅ := by simp [J,join,Ne.symm xs,Ne.symm vs,drop]
  have reduced (w : V) (ws : w ≠ s) : #(G w) ≤ #(drop G s w)+1 := by
    simp only [drop,ite_eq_right ws]
    by_cases h : s ∈ G w
    · rw [card_erase_of_mem h]
      have := card_pos.mpr ⟨s,h⟩
      omega
    simp [erase_eq_of_notMem h]
  have keep (w : V) (ws : w ≠ s) (wx : w ≠ x) (wy : w ≠ y) :
      #(G w) ≤ #(J w) := by
    have out : s ∉ G w := by
      intro h
      have := g.symm _ _ h
      simp [ns,wx,wy] at this
    exact le_trans (by simp [drop,ws,erase_eq_of_notMem out]) (plus w)
  have two (w : V) (ws : w ≠ s) : 2 ≤ #(J w) := by
    by_cases wt : w=t
    · subst w
      exact le_trans mind (keep _ (Ne.symm sto) (Ne.symm xt) (Ne.symm yt))
    have := deg w ws wt
    have := reduced w ws
    have := plus w
    omega
  have three (w : V) (ws : w ≠ s) (wy : w ≠ y) (wt : w ≠ t) :
      3 ≤ #(J w) := by
    by_cases wx : w=x
    · subst w
      have out : v ∉ drop G s x := fun h => hit (mem_drop.mp h).2.2
      have up : #(J x) = #(drop G s x)+1 := by simp [J,join,card_insert_of_notMem out]
      have := deg x xs xt
      have := reduced x xs
      omega
    exact le_trans (deg w ws wt) (keep _ ws wx wy)
  have bad := minimal J (simple_join (simple_drop g s) xv) lone two ⟨y,t,three⟩
  obtain ⟨k,hk,p,hp⟩ := puncture (simple_drop g s) (safe_drop safe s) xv bad
  have big : 1 < 2^k := by
    have : 2^2 ≤ 2^k := Nat.pow_le_pow_right (by decide) hk
    omega
  let q := fun i : ℕ => if i=0 then s else p (i-1)
  have no (i : ℕ) (hi : i ≤ 2^k-1) : p i ≠ s := by
    rcases hi.eq_or_lt with eq|lt
    · rw [eq,hp.finish]
      exact vs
    exact (mem_drop.mp (hp.edge i lt)).1
  refine ⟨k,by omega,q,⟨rfl, ?_, ?_, ?_⟩, by simpa [q] using hp.start⟩
  · simpa [q, show 2^k ≠ 0 by omega] using hp.finish
  · intro i hi
    cases i with
    | zero => simpa [q,hp.start] using sx
    | succ j => simpa [q] using (mem_drop.mp (hp.edge j (by omega))).2.2
  · intro i j hi hj h
    unfold q at h
    split at h <;> split at h
    · omega
    · exact (no _ (by omega) h.symm).elim
    · exact (no _ (by omega) h).elim
    · have := hp.inj _ _ (by omega) (by omega) h
      omega

end Erdos.P64.Port
