module
public import Erdos.P64PentagonLift

/-! A 5-cycle at every base vertex, with arbitrary cyclic order. -/
@[expose] public section
namespace Erdos.P64.Pentagon
variable {V : Type*} {G : Graph V} {H : Graph (V × Fin 5)} {slot : V → V → Fin 5}

def nextTo (i j : Fin 5) : Prop :=
  j.val=(i.val+1)%5 ∨ i.val=(j.val+1)%5

def kind (i j : Fin 5) : ℕ :=
  if j.val=(i.val+1)%5 ∨ i.val=(j.val+1)%5 then 0 else 1

def shift (i : Fin 5) (s n : ℕ) : Fin 5 :=
  ⟨(i.val+s*n)%5, Nat.mod_lt _ (by decide)⟩

structure Truncation (G : Graph V) (slot : V → V → Fin 5) (H : Graph (V × Fin 5)) : Prop where
  simple : Simple G
  nonempty : Nonempty V
  cover : ∀ v i, ∃ w, w ∈ G v ∧ slot v w = i
  unique : ∀ v x y, x ∈ G v → y ∈ G v → slot v x = slot v y → x=y
  rim : ∀ v i j, nextTo i j → (v,j) ∈ H (v,i)
  link : ∀ x y, y ∈ G x → (y,slot y x) ∈ H (x,slot x y)

private theorem options5 (i : Fin 5) (t : ℕ) (ht : t ≤ 1) :
    ∃ j k : Fin 5, j ≠ i ∧ k ≠ i ∧ j ≠ k ∧ kind i j=t ∧ kind i k=t := by
  rcases (show t=0 ∨ t=1 by omega) with rfl|rfl <;> revert i <;> decide

private theorem steps5 (i j : Fin 5) (ne : i ≠ j) (d : ℕ)
    (allow : Offered (kind i j) d) :
    (shift i 1 (d-1) = j ∨ shift i 4 (d-1) = j) ∧ 2 ≤ d ∧ d ≤ 5 := by
  unfold Offered at allow
  have a : 2 ≤ d ∧ d ≤ 5 := by omega
  refine ⟨?_,a⟩
  unfold kind at allow
  have val_ne : i.val ≠ j.val := fun e => ne (Fin.ext e)
  simp only [shift,Fin.ext_iff]
  split at allow <;> omega

private theorem consecutive {i : Fin 5} {s : ℕ} (hs : s=1 ∨ s=4) (n : ℕ) :
    nextTo (shift i s n) (shift i s (n+1)) := by
  rcases hs with rfl|rfl <;> unfold nextTo shift <;> simp only <;> omega

private theorem different {i : Fin 5} {s a b : ℕ} (hs : s=1 ∨ s=4)
    (ha : a < 5) (hb : b < 5) (e : shift i s a = shift i s b) : a=b := by
  have h := congrArg Fin.val e
  rcases hs with rfl|rfl <;> simp only [shift] at h <;> omega

theorem Truncation.rules (a : Truncation G slot H) :
    Rules G (fun x y z => kind (slot y x) (slot y z)) := by
  refine ⟨a.simple,?_,?_,?_⟩
  · intro x y z
    unfold kind; split <;> decide
  · obtain ⟨x⟩ := a.nonempty
    obtain ⟨y,h,_⟩ := a.cover x 0
    exact ⟨x,y,h⟩
  intro x y _ b hb
  obtain ⟨i,j,ni,nj,ij,e,f⟩ := options5 (slot y x) b hb
  obtain ⟨z,hz,ez⟩ := a.cover y i
  obtain ⟨w,hw,ew⟩ := a.cover y j
  subst i j
  exact ⟨z,w,hz,hw,fun he => ni (congrArg _ he),fun he => nj (congrArg _ he),
      fun he => ij (congrArg _ he),e,f⟩

theorem Truncation.lifts (a : Truncation G slot H) :
    Lifts G (fun x y z => kind (slot y x) (slot y z)) H Prod.fst
      (fun x y => (y,slot y x)) := by
  constructor
  intro x y z hxy hyz ne d allow
  have diff : slot y x ≠ slot y z :=
    fun e => ne (a.unique y x z (a.simple.symm _ _ hxy) hyz e)
  obtain ⟨hs,lo,hi⟩ := steps5 _ _ diff d allow
  have choose : ∃ s, (s=1 ∨ s=4) ∧ shift (slot y x) s (d-1) = slot y z := by
    rcases hs with e|e
    · exact ⟨1,.inl rfl,e⟩
    · exact ⟨4,.inr rfl,e⟩
  obtain ⟨s,step,finish⟩ := choose
  let q := fun i => if i < d then (y,shift (slot y x) s i) else (z,slot z y)
  have before (i) (h : i < d) : q i=(y,shift (slot y x) s i) := ite_eq_left h
  have after : q d=(z,slot z y) := ite_eq_right (by omega)
  refine ⟨q,?_,after,?_,?_,?_⟩
  · rw [before 0 (by omega)]
    simp [shift,Nat.mod_eq_of_lt (slot y x).isLt]
  · intro i hi'
    rw [before i hi']
    by_cases eq : i+1=d
    · rw [eq,after,show i=d-1 by omega,finish]
      exact a.link y z hyz
    rw [before _ (by omega)]
    exact a.rim y _ _ (consecutive step i)
  · intro i h; rw [before i h]
  intro i j u v e
  rw [before i u,before j v] at e
  exact different (i:=slot y x) step (by omega) (by omega) (congrArg Prod.snd e)

theorem truncation_cycle [Fintype V] (a : Truncation G slot H) :
    ∃ k : ℕ, 2 ≤ k ∧ ∃ p, Circuit H p (2^k) := expanded a.rules a.lifts

end Erdos.P64.Pentagon
