module
public import Erdos.P64
public import Mathlib.Data.Fintype.Card

/-! The arithmetic of pentagonal turns and the four-step rule.
The order of vertices along a base cycle is part of the witness. -/
@[expose] public section
namespace Erdos.P64.Pentagon

def Target (m b : ℕ) : Prop :=
  ∃ k i j : ℕ, 2 ≤ k ∧ i ≤ m-b ∧ j ≤ b ∧ 2*m+b+3*i+j = 2^k

theorem upper (a : ℕ) (ha : 3 ≤ a) :
    ∃ k : ℕ, 2 ≤ k ∧ a ≤ 2^k ∧ 2^k ≤ 2*a-2 := by
  induction a, ha using Nat.le_induction with
  | base => exact ⟨2,by decide,by decide,by decide⟩
  | succ a ha ih =>
    obtain ⟨k,hk,h,h'⟩ := ih
    by_cases e : a = 2^k
    · refine ⟨k+1,by omega,?_⟩
      rw [Nat.pow_succ]
      omega
    exact ⟨k,hk,by omega,by omega⟩

theorem fills {m b a : ℕ} (hb : 2 ≤ b) (bm : b ≤ m)
    (lo : 2*m+b ≤ a) (hi : a+b ≤ 5*m) :
    ∃ i j : ℕ, i ≤ m-b ∧ j ≤ b ∧ 2*m+b+3*i+j = a := by
  let d := a-(2*m+b)
  by_cases e : d/3 ≤ m-b
  · exact ⟨d/3,d%3,e,by omega,by omega⟩
  · exact ⟨m-b,d-3*(m-b),le_rfl,by omega,by omega⟩

theorem middle {m b : ℕ} (hb : 2 ≤ b) (bm : b ≤ m) (h : 3*b ≤ m+2) :
    Target m b := by
  obtain ⟨k,hk,lo,hi⟩ := upper (2*m+b) (by omega)
  obtain ⟨i,j,hi,hj,e⟩ := fills hb bm lo (by omega)
  exact ⟨k,i,j,hk,hi,hj,e⟩

theorem square {b : ℕ} (h : b ≤ 4) : Target 4 b := by
  by_cases z : b=0
  · exact ⟨3,0,0,by omega,by omega,by omega,by omega⟩
  by_cases e : b=1
  · exact ⟨4,2,1,by omega,by omega,by omega,by omega⟩
  obtain ⟨i,j,hi,hj,p⟩ := fills (m:=4) (a:=16) (by omega) h (by omega) (by omega)
  exact ⟨4,i,j,by decide,hi,hj,p⟩

theorem periodic {m b : ℕ} (hm : 6 ≤ m)
    (lo : (m-1)/4 ≤ b) (hi : b ≤ (m+2)/4+1) : Target m b := by
  by_cases h : 3*b ≤ m+2 ∧ 2 ≤ b
  · exact middle h.2 (by omega) h.1
  by_cases e : b=1
  · by_cases a : m=6
    · exact ⟨4,1,0,by decide,by omega,by omega,by omega⟩
    by_cases c : m=7
    · exact ⟨4,0,1,by decide,by omega,by omega,by omega⟩
    exact ⟨5,5,0,by decide,by omega,by omega,by omega⟩
  obtain ⟨i,j,hi,hj,p⟩ := fills (m:=m) (a:=16) (b:=b) (by omega) (by omega)
    (by omega) (by omega)
  exact ⟨4,i,j,by decide,hi,hj,p⟩


variable {V : Type*} {G : Graph V} {T : V → V → V → ℕ}

def cost (T : V → V → V → ℕ) (p : ℕ → V) : ℕ → ℕ
  | 0 => 0
  | n+1 => cost T p n + T (p n) (p (n+1)) (p (n+2))

def score (T : V → V → V → ℕ) (p : ℕ → V) (m : ℕ) : ℕ :=
  cost T p (m-1) + T (p (m-1)) (p 0) (p 1)

def Found (G : Graph V) (T : V → V → V → ℕ) : Prop :=
  ∃ m p, 3 ≤ m ∧ Circuit G p m ∧ Target m (score T p m)

structure Rules (G : Graph V) (T : V → V → V → ℕ) : Prop where
  simple : Simple G
  bound : ∀ x y z, T x y z ≤ 1
  edge : ∃ x y, y ∈ G x
  options : ∀ x y, y ∈ G x → ∀ b : ℕ, b ≤ 1 →
    ∃ z w, z ∈ G y ∧ w ∈ G y ∧ z ≠ x ∧ w ≠ x ∧ z ≠ w ∧
      T x y z = b ∧ T x y w = b

structure Follows (G : Graph V) (T : V → V → V → ℕ) (p : ℕ → V) (t : ℕ) : Prop where
  edge : ∀ i, i < t → p (i+1) ∈ G (p i)
  inj : ∀ i j, i ≤ t → j ≤ t → p i = p j → i = j
  rule : ∀ i, i+1 < t →
    T (p i) (p (i+1)) (p (i+2)) = (i+1)/4 - i/4

theorem cost_le (r : Rules G T) (p : ℕ → V) (n : ℕ) : cost T p n ≤ n := by
  induction n with
  | zero => simp [cost]
  | succ n ih => exact Nat.add_le_add ih (r.bound _ _ _)

theorem score_le (r : Rules G T) (p : ℕ → V) {n : ℕ} (hn : 1 ≤ n) :
    score T p n ≤ n := by
  have := Nat.add_le_add (cost_le r p (n-1)) (r.bound (p (n-1)) (p 0) (p 1))
  unfold score
  omega

theorem pattern {q : ℕ → V} {t : ℕ}
    (a : ∀ i, i < t → T (q i) (q (i+1)) (q (i+2)) = (i+1)/4-i/4)
    (s n : ℕ) (h : s+n ≤ t) : cost T (fun i => q (s+i)) n = (s+n)/4-s/4 := by
  induction n with
  | zero => simp [cost]
  | succ n ih =>
    rw [cost,ih (by omega),← Nat.add_assoc s n 1,← Nat.add_assoc s n 2,
      a (s+n) (by omega)]
    omega

theorem no_square (r : Rules G T) (h : ¬Found G T)
    {a b c d : V} (ab : b ∈ G a) (bc : c ∈ G b) (cd : d ∈ G c) (da : a ∈ G d)
    (ac : a ≠ c) (bd : b ≠ d) : False := by
  let q := fun i : ℕ => if i=1 then b else if i=2 then c else if i=3 then d else a
  apply h
  refine ⟨4,q,by decide,?_,square (score_le r q (by decide))⟩
  have h1 : a ≠ b := fun e => r.simple.loop a (e ▸ ab)
  have h2 : b ≠ c := fun e => r.simple.loop b (e ▸ bc)
  have h3 : c ≠ d := fun e => r.simple.loop c (e ▸ cd)
  have h4 : d ≠ a := fun e => r.simple.loop d (e ▸ da)
  constructor
  · rfl
  · intro i hi
    have : i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by omega
    rcases this with rfl|rfl|rfl|rfl
    · exact ab
    · exact bc
    · exact cd
    · exact da
  · intro i j hi hj eq
    have hi' : i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by omega
    have hj' : j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by omega
    rcases hi' with rfl|rfl|rfl|rfl <;>
      rcases hj' with rfl|rfl|rfl|rfl <;>
      simp [q,h1,h2,h3,h4,ac,bd,h1.symm,h2.symm,h3.symm,h4.symm,ac.symm,bd.symm] at eq ⊢


private theorem returns {q : ℕ → V} {t s : ℕ} (r : Rules G T) (h : ¬Found G T)
    (edges : ∀ i, i ≤ t → q (i+1) ∈ G (q i))
    (inj : ∀ i j, i ≤ t → j ≤ t → q i = q j → i = j)
    (turn : ∀ i, i < t → T (q i) (q (i+1)) (q (i+2)) = (i+1)/4-i/4)
    (hs : s ≤ t) (back : q (t+1) ≠ q (t-1)) (closure : q (t+1) = q s) :
    t = s+2 ∨ t = s+4 := by
  have st : s+2 ≤ t := by
    have a : s ≠ t-1 := by intro e; rw [e] at closure; exact back closure
    have b : s ≠ t := by
      intro e
      rw [e] at closure
      exact r.simple.loop _ (closure ▸ edges t le_rfl)
    omega
  let m := t-s+1
  let p := fun i => q (s+i)
  have hm : m ≥ 3 := by unfold m; omega
  have C : Circuit G p m := by
    constructor
    · simp only [p,show s+m=t+1 by unfold m; omega,Nat.add_zero]
      exact closure
    · intro i hi
      simp only [p,←Nat.add_assoc]
      apply edges
      unfold m at hi
      omega
    · intro i j hi hj e
      unfold m at hi hj
      have := inj (s+i) (s+j) (by omega) (by omega) e
      omega
  by_cases e : m=4
  · apply False.elim
    apply h
    refine ⟨m,p,hm,C,?_⟩
    have g := score_le r p (n:=m) (by omega)
    rw [e] at g ⊢
    exact square g
  by_cases large : m ≥ 6
  · apply False.elim
    apply h
    refine ⟨m,p,hm,C,periodic large ?_ ?_⟩
    · unfold score
      have cp : cost T p (m-1) = (s+(m-1))/4-s/4 :=
        pattern turn s (m-1) (by unfold m; omega)
      omega
    · unfold score
      have cp : cost T p (m-1) = (s+(m-1))/4-s/4 :=
        pattern turn s (m-1) (by unfold m; omega)
      have := r.bound (p (m-1)) (p 0) (p 1)
      omega
  unfold m at *
  omega

private theorem reach {p : ℕ → V} {t : ℕ} (r : Rules G T) (h : ¬Found G T)
    (f : Follows G T p t) (ht : 1 ≤ t) (z : V) (hz : z ∈ G (p t))
    (ne : z ≠ p (t-1)) (step : T (p (t-1)) (p t) z = t/4-(t-1)/4) :
    (∃ q : ℕ → V, Follows G T q (t+1)) ∨
      (∃ s, z = p s ∧ (t = s+2 ∨ t = s+4)) := by
  let q := fun i => if i=t+1 then z else p i
  have small (i : ℕ) (a : i ≤ t) : q i = p i := ite_eq_right (by omega)
  have last : q (t+1) = z := ite_eq_left rfl
  have edges (i : ℕ) (a : i ≤ t) : q (i+1) ∈ G (q i) := by
    rw [small i a]
    by_cases b : i=t
    · rw [b,last]; exact hz
    rw [small _ (by omega)]
    exact f.edge i (by omega)
  have inj (i j : ℕ) (a : i ≤ t) (b : j ≤ t) (e : q i=q j) : i=j :=
    f.inj i j a b (by rwa [small i a,small j b] at e)
  have turn (i : ℕ) (a : i < t) :
      T (q i) (q (i+1)) (q (i+2)) = (i+1)/4-i/4 := by
    rw [small i (by omega), small (i+1) (by omega)]
    by_cases b : i+1=t
    · rw [show i+2=t+1 by omega,last,b,show i=t-1 by omega]
      exact step
    rw [small _ (by omega)]
    exact f.rule i (by omega)
  by_cases b : ∃ i, i ≤ t ∧ z = p i
  · obtain ⟨i,hi,e⟩ := b
    exact .inr ⟨i,e,returns r h edges inj turn hi
      (by rw [last,small (t-1) (by omega)]; exact ne)
      (by rw [last,small i hi]; exact e)⟩
  left
  refine ⟨q,fun i hi => edges i (by omega),?_,fun i hi => turn i (by omega)⟩
  intro i j hi hj e
  by_cases a : i ≤ t
  · by_cases c : j ≤ t
    · exact inj i j a c e
    rw [small i a, show j=t+1 by omega,last] at e
    exact (b ⟨i,a,e.symm⟩).elim
  by_cases c : j ≤ t
  · rw [small j c, show i=t+1 by omega,last] at e
    exact (b ⟨j,c,e⟩).elim
  omega

theorem four_step [Fintype V] (r : Rules G T) : Found G T := by
  by_contra h
  have extend : ∀ t, 1 ≤ t → ∃ p : ℕ → V, Follows G T p t := by
    intro t ht
    induction t, ht using Nat.le_induction with
    | base =>
      obtain ⟨x,y,e⟩ := r.edge
      have ne : x ≠ y := fun eq => r.simple.loop x (eq ▸ e)
      refine ⟨fun i => if i=0 then x else y,?_,?_,?_⟩
      · intro i hi; rw [show i=0 by omega]; exact e
      · intro i j hi hj
        rcases (show i=0 ∨ i=1 by omega) with rfl|rfl <;>
          rcases (show j=0 ∨ j=1 by omega) with rfl|rfl <;> simp [ne,ne.symm]
      · intro i hi; omega
    | succ t ht ih =>
      obtain ⟨p,f⟩ := ih
      have e : p t ∈ G (p (t-1)) := by
        simpa only [show t-1+1=t by omega] using f.edge (t-1) (by omega)
      obtain ⟨z,w,hz,hw,nz,nw,d,sz,sw⟩ :=
        r.options _ _ e (t/4-(t-1)/4) (by omega)
      rcases reach r h f ht z hz nz sz with ans|⟨i,rfl,hi⟩
      · exact ans
      rcases reach r h f ht w hw nw sw with ans|⟨j,rfl,hj⟩
      · exact ans
      have neq : i ≠ j := fun a => d (congrArg p a)
      have sq (a b : ℕ) (ha : p a ∈ G (p t)) (hb : p b ∈ G (p t))
          (ab : b=a+2) (bt : t=b+2) : False := by
        subst b
        exact no_square r h ha (f.edge a (by omega)) (f.edge (a+1) (by omega))
          (r.simple.symm _ _ hb)
          (fun eq => by have := f.inj t (a+1) le_rfl (by omega) eq; omega)
          (fun eq => by have := f.inj a (a+2) (by omega) (by omega) eq; omega)
      rcases Nat.lt_or_gt_of_ne neq with a|a
      · exact (sq i j hz hw (by omega) (by omega)).elim
      exact (sq j i hw hz (by omega) (by omega)).elim
  obtain ⟨p,f⟩ := extend (Fintype.card V+1) (by omega)
  have inj : Function.Injective (fun i : Fin (Fintype.card V+1) => p i.val) :=
    fun a b e => Fin.ext (f.inj a.val b.val a.isLt.le b.isLt.le e)
  have := Fintype.card_le_of_injective _ inj
  rw [Fintype.card_fin] at this
  omega

end Erdos.P64.Pentagon
