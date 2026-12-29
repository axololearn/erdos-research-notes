import Erdos.P195Prefix

/-!
Listing version of the mixed-prefix theorem.
A listing of the integers is represented by its two mutually inverse maps.
Natural positions start at zero.  All sufficiently late prefixes have
incompatible demands, even when the binary choices vary with the prefix.
-/
namespace Erdos.P195

structure Listing where
  label : Nat → Int
  time : Int → Nat
  pos : ∀ i, time (label i) = i
  val : ∀ x, label (time x) = x

def Listing.before (a : Listing) : Before := fun x y => a.time x < a.time y

def Listing.seen (a : Listing) (n : Nat) : Sites := fun x => a.time x < n

/-- Ordered progressions in either direction, as in the integer listing problem. -/
def Listing.hasAP (a : Listing) : Prop :=
  ∃ i j k l : Nat, i < j ∧ j < k ∧ k < l ∧
    ∃ x d : Int, d ≠ 0 ∧ a.label i = x ∧ a.label j = x+d ∧
       a.label k = x+2*d ∧ a.label l = x+3*d

theorem Listing.ap_iff (a : Listing) : a.hasAP ↔ Fours a.before := by
  constructor
  · rintro ⟨i,j,k,l,hij,hjk,hkl,x,d,hd,hi,hj,hk,hl⟩
    refine ⟨x,d,hd,?_⟩
    unfold before
    rw [← hl,← hk,← hj,← hi,a.pos,a.pos,a.pos,a.pos]
    exact ⟨hij,hjk,hkl⟩
  · rintro ⟨x,d,hd,h1,h2,h3⟩
    exact ⟨a.time x,a.time (x+d),a.time (x+2*d),a.time (x+3*d),
      h1,h2,h3,x,d,hd,a.val _,a.val _,a.val _,a.val _⟩

theorem Listing.initial (a : Listing) (n : Nat) : Initial (a.seen n) a.before := by
  intro x y hx hy
  unfold seen at hx hy
  unfold before
  omega

theorem Listing.comparable (a : Listing) (n : Nat) :
    Comparable (a.seen n) a.before := by
  intro x y _ _ hxy
  have ne : a.time x ≠ a.time y := fun heq => hxy (by rw [← a.val x,heq,a.val])
  unfold before
  omega

theorem Listing.bounded (a : Listing) (n : Nat) :
    ∃ M : Int, Below (a.seen n) (M+1) ∧ Above (a.seen n) M := by
  suffices ∃ M : Int, ∀ i : Nat, i < n → -M-1 ≤ a.label i ∧ a.label i ≤ M by
    obtain ⟨M,hM⟩ := this
    refine ⟨M,?_,?_⟩
    · intro x hx
      have h := (hM (a.time x) hx).1
      rw [a.val] at h
      omega
    · intro x hx
      have h := (hM (a.time x) hx).2
      rw [a.val] at h
      exact h
  induction n with
  | zero =>
    exact ⟨0,fun i hi => False.elim (by omega)⟩
  | succ n ih =>
    obtain ⟨M,hM⟩ := ih
    refine ⟨max M (max (a.label n) (-a.label n)),?_⟩
    intro i hi
    by_cases h : i<n
    · have := hM i h
      omega
    · have eq : i=n := by omega
      rw [eq]
      omega

theorem Listing.cover (a : Listing) (l : Nat) :
    ∃ n : Nat, ∀ m ≥ n, Filled (a.seen m) l ∧ Filled (rev (a.seen m)) l := by
  induction l with
  | zero =>
    exact ⟨0,fun _ _ => ⟨fun x hx h => False.elim (by omega),
      fun x hx h => False.elim (by omega)⟩⟩
  | succ l ih =>
    obtain ⟨n,hn⟩ := ih
    refine ⟨max n (max (a.time l+1) (a.time (-1-(l:Int))+1)),?_⟩
    intro m hm
    obtain ⟨p,q⟩ := hn m (by omega)
    constructor
    · intro x hx hx'
      by_cases h : x < (l:Int)
      · exact p x hx h
      · rw [show x=(l:Int) by omega]
        unfold seen
        omega
    · intro x hx hx'
      by_cases h : x < (l:Int)
      · exact q x hx h
      · rw [show x=(l:Int) by omega]
        unfold rev seen
        omega

/-- The obstruction is unconditional; the order of the prefix is arbitrary. -/
theorem Listing.eventual_demands (a : Listing) :
    ∃ n : Nat, ∀ m ≥ n, ∃ f : Int → Int, Node f ∧
       Demand (a.seen m) a.before f 0 ∧ Demand (a.seen m) a.before f 1 := by
  obtain ⟨n,h⟩ := a.cover 2056
  refine ⟨n,?_⟩
  intro m hm
  obtain ⟨right,left⟩ := h m hm
  obtain ⟨M,lo,up⟩ := a.bounded m
  exact mixed_prefix lo up right left (a.comparable m)

/-- A four-free listing cannot have the two opposite binary restrictions
    outside arbitrarily late prefixes, even allowing arbitrary interleaving. -/
theorem Listing.eventual_break (a : Listing) (avoid : ¬ a.hasAP) :
    ∃ n : Nat, ∀ m ≥ n, ¬ Opposite (a.seen m) a.before := by
  obtain ⟨n,h⟩ := a.cover 2056
  refine ⟨n,?_⟩
  intro m hm ht
  obtain ⟨right,left⟩ := h m hm
  obtain ⟨M,lo,up⟩ := a.bounded m
  exact avoid (a.ap_iff.mpr (prefix_four lo up right left
    (a.comparable m) (a.initial m) ht))

end Erdos.P195
