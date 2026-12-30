module
public import Erdos.P64Pentagon

/-! Lifting each selected turn to an actual simple circuit. -/
@[expose] public section
namespace Erdos.P64.Pentagon
variable {V W : Type*} {G : Graph V} {T : V → V → V → ℕ}
  {H : Graph W} {π : W → V}

structure Block (H : Graph W) (π : W → V) (v : V) (a b : W)
    (d : ℕ) (x : ℕ → W) : Prop where
  head : x 0 = a
  tail : x d = b
  edge : ∀ i, i < d → x (i+1) ∈ H (x i)
  proj : ∀ i, i < d → π (x i) = v
  inj : ∀ i j, i < d → j < d → x i = x j → i = j

def Offered (s d : ℕ) : Prop :=
  (s=0 ∧ (d=2 ∨ d=5)) ∨ (s=1 ∧ (d=3 ∨ d=4))

structure Lifts (G : Graph V) (T : V → V → V → ℕ) (H : Graph W)
    (π : W → V) (entry : V → V → W) : Prop where
  block : ∀ a b c, b ∈ G a → c ∈ G b → a ≠ c →
    ∀ d, Offered (T a b c) d →
      ∃ x, Block H π b (entry a b) (entry b c) d x

structure Chain (H : Graph W) (π : W → V) (q : ℕ → V) (n : ℕ) (a b : W)
    (d : ℕ) (x : ℕ → W) : Prop where
  head : x 0 = a
  tail : x d = b
  edge : ∀ i, i < d → x (i+1) ∈ H (x i)
  proj : ∀ i, i < d → ∃ j, j < n ∧ π (x i) = q (j+1)
  inj : ∀ i j, i < d → j < d → x i = x j → i = j

private theorem append_block {a b c : W} {n d e : ℕ} {x y : ℕ → W} {q : ℕ → V}
    (p : Chain H π q n a b d x) (r : Block H π (q (n+1)) b c e y)
    (fresh : ∀ i, i < n → q (i+1) ≠ q (n+1)) :
    ∃ z, Chain H π q (n+1) a c (d+e) z := by
  let z := fun i => if i ≤ d then x i else y (i-d)
  have left (i : ℕ) (h : i ≤ d) : z i=x i := ite_eq_left h
  have right (i : ℕ) (h : d ≤ i) : z i=y (i-d) := by
    by_cases u : i=d
    · subst i
      rw [left _ le_rfl,Nat.sub_self,p.tail,r.head]
    exact ite_eq_right (by omega)
  have different (i j : ℕ) (hi : i < d) (hj : d ≤ j) (hm : j < d+e)
      (eq : z i=z j) : False := by
    rw [left i (by omega),right j hj] at eq
    obtain ⟨k,hk,ep⟩ := p.proj i hi
    exact fresh _ hk (ep.symm.trans ((congrArg π eq).trans (r.proj _ (by omega))))
  refine ⟨z, (left 0 (by omega)).trans p.head, ?_, ?_, ?_, ?_⟩
  · rw [right _ (by omega),Nat.add_sub_cancel_left,r.tail]
  · intro i hi
    by_cases u : i < d
    · rw [left (i+1) (by omega),left i (by omega)]
      exact p.edge _ u
    rw [right (i+1) (by omega),right i (by omega),show i+1-d=i-d+1 by omega]
    exact r.edge _ (by omega)
  · intro i hi
    by_cases u : i < d
    · rw [left i (by omega)]
      obtain ⟨k,hk,ep⟩ := p.proj i u
      exact ⟨k,by omega,ep⟩
    rw [right _ (by omega)]
    exact ⟨n,by omega,r.proj _ (by omega)⟩
  · intro i j hi hj eq
    by_cases u : i < d
    · by_cases v : j < d
      · rw [left i (by omega),left j (by omega)] at eq
        exact p.inj _ _ u v eq
      exact (different i j u (by omega) hj eq).elim
    by_cases v : j < d
    · exact (different j i v (by omega) hi eq.symm).elim
    rw [right i (by omega),right j (by omega)] at eq
    have := r.inj _ _ (by omega) (by omega) eq
    omega

private theorem split_count {m b s i j : ℕ} (bs : s ≤ 1) (bc : b ≤ m)
    (hi : i ≤ m+1-(b+s)) (hj : j ≤ b+s) :
    ∃ i' j' d, i' ≤ m-b ∧ j' ≤ b ∧ Offered s d ∧
    2*(m+1)+(b+s)+3*i+j = (2*m+b+3*i'+j')+d := by
  rcases (show s=0 ∨ s=1 by omega) with rfl|rfl
  · by_cases u : i ≤ m-b
    · exact ⟨i,j,2,u,by omega,.inl ⟨rfl,.inl rfl⟩,by omega⟩
    exact ⟨i-1,j,5,by omega,by omega,.inl ⟨rfl,.inr rfl⟩,by omega⟩
  by_cases u : j ≤ b
  · exact ⟨i,j,3,by omega,u,.inr ⟨rfl,.inl rfl⟩,by omega⟩
  exact ⟨i,j-1,4,by omega,by omega,.inr ⟨rfl,.inr rfl⟩,by omega⟩

private theorem build {entry : V → V → W} {q : ℕ → V} (r : Rules G T)
    (l : Lifts G T H π entry) (n : ℕ)
    (vertices : ∀ i j, i < n → j < n → q (i+1) = q (j+1) → i=j)
    (edges : ∀ i, i ≤ n → q (i+1) ∈ G (q i))
    (distinct : ∀ i, i < n → q i ≠ q (i+2))
    (i j : ℕ) (hi : i ≤ n-cost T q n) (hj : j ≤ cost T q n) :
    ∃ z, Chain H π q n (entry (q 0) (q 1)) (entry (q n) (q (n+1)))
      (2*n+cost T q n+3*i+j) z := by
  induction n generalizing i j with
  | zero =>
    simp [cost] at hi hj
    subst i j
    exact ⟨fun _ => entry (q 0) (q 1),rfl,rfl,
      fun _ h => (Nat.not_lt_zero _ h).elim, fun _ h => (Nat.not_lt_zero _ h).elim,
      fun _ _ h => (Nat.not_lt_zero _ h).elim⟩
  | succ n ih =>
    rw [cost] at hi hj ⊢
    obtain ⟨a,b,d,ha,hb,hd,eq⟩ := split_count
      (r.bound (q n) (q (n+1)) (q (n+2))) (cost_le r q n) hi hj
    obtain ⟨x,hx⟩ := ih (fun i j u v => vertices i j (by omega) (by omega))
      (fun i h => edges i (by omega)) (fun i h => distinct i (by omega)) a b ha hb
    obtain ⟨y,hy⟩ := l.block _ _ _ (edges n (by omega)) (edges (n+1) le_rfl)
      (distinct n (by omega)) d hd
    rw [eq]
    apply append_block hx hy
    intro i u v
    have := vertices i n (by omega) (by omega) v
    omega


private theorem same_cost {p q : ℕ → V} (n : ℕ)
    (same : ∀ i, i ≤ n+1 → q i=p i) : cost T q n = cost T p n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [cost,cost,ih (fun i h => same i (by omega)),same n (by omega),
        same (n+1) (by omega),same (n+2) (by omega)]

theorem expanded [Fintype V] {entry : V → V → W} (r : Rules G T)
    (l : Lifts G T H π entry) : ∃ k : ℕ, 2 ≤ k ∧ ∃ p, Circuit H p (2^k) := by
  obtain ⟨m,p,hm,c,k,i,j,hk,hi,hj,hk'⟩ := four_step r
  let q := fun i => if i=m+1 then p 1 else p i
  have init_eq (i : ℕ) (h : i ≤ m) : q i=p i := ite_eq_right (by omega)
  have last : q (m+1)=p 1 := ite_eq_left rfl
  have cost_eq : cost T q m = score T p m := by
    have e : cost T q (m-1) = cost T p (m-1) :=
      same_cost _ (fun i h => init_eq _ (by omega))
    calc
      _ = cost T q (m-1) + T (q (m-1)) (q m) (q (m+1)) := by
        have step : cost T q (m-1+1) = cost T q (m-1) + T (q (m-1)) (q (m-1+1)) (q (m-1+2)) := rfl
        rw [show m-1+1=m by omega,show m-1+2=m+1 by omega] at step
        exact step
      _ = _ := by
        unfold score
        rw [e,init_eq _ (by omega),init_eq m le_rfl,c.close,last]
  let index := fun i => if i=m then 0 else if i=m+1 then 1 else i
  have repr (a : ℕ) (ha : a ≤ m+1) : q a = p (index a) := by
    unfold index
    split
    · next e => rw [e,init_eq _ le_rfl,c.close]
    split
    · next e => rw [e,last]
    exact init_eq _ (by omega)
  have small (a : ℕ) (ha : a ≤ m+1) : index a < m := by
    unfold index
    split <;> try omega
    split <;> omega
  have inject (a b : ℕ) (ha : a ≤ m+1) (hb : b ≤ m+1) (e : q a = q b) :
      index a = index b :=
    c.inj _ _ (small _ ha) (small _ hb) (by rwa [repr _ ha,repr _ hb] at e)
  have v (a b : ℕ) (ha : a < m) (hb : b < m) (e : q (a+1)=q (b+1)) : a=b := by
    have h := inject _ _ (by omega) (by omega) e
    unfold index at h
    repeat split at h <;> try omega
  have edges (a : ℕ) (ha : a ≤ m) : q (a+1) ∈ G (q a) := by
    rw [init_eq _ ha]
    by_cases h : a=m
    · rw [h,last,c.close]; exact c.edges 0 (by omega)
    rw [init_eq _ (by omega)]; exact c.edges a (by omega)
  have ne (a : ℕ) (ha : a < m) (e : q a=q (a+2)) : False := by
    have h := inject _ _ (by omega) (by omega) e
    unfold index at h
    repeat split at h <;> try omega
  rw [← cost_eq] at hi hj hk'
  obtain ⟨z,hz⟩ := build r l m v edges ne i j hi hj
  refine ⟨k,hk,z,?_⟩
  rw [← hk']
  refine ⟨?_,hz.edge,hz.inj⟩
  rw [hz.head,hz.tail,last,init_eq m le_rfl,init_eq 0 (by omega),
     init_eq 1 (by omega),c.close]

end Erdos.P64.Pentagon
