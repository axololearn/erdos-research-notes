module
public import Erdos.P475Reduction
public import Mathlib.Tactic.Ring

/-! Size-preserving reduction via the first two moments of a finite set. -/
@[expose] public section
namespace Erdos.P475
open Finset
variable {p : ℕ}

/-- If translation by minus the sum stays within the old set and zero,
then the first two moments force a quadratic identity. -/
theorem moments {R : Type} [CommRing R] [DecidableEq R]
    (A : Finset R) (ha : 0 ∉ A) (s : R) (hs : s = ∑ x ∈ A, x)
    (closed : ∀ x ∈ A, x-s ∈ insert 0 A) :
    ((A.card : R)-1) * ((A.card : R)+2) * s^2 = 0 := by
  let f : R → R := fun x => x-s
  have inj : Function.Injective f := fun _ _ h => sub_left_inj.mp h
  have sub : A.image f ⊆ insert 0 A := by
    intro x hx
    obtain ⟨y,hy,rfl⟩ := mem_image.mp hx
    exact closed y hy
  have one : ((insert 0 A) \ (A.image f)).card = 1 := by
    rw [card_sdiff_of_subset sub,card_insert_of_notMem ha,card_image_of_injective _ inj]
    omega
  obtain ⟨w,hw⟩ := card_eq_one.mp one
  have h := sum_sdiff (f:=fun x => x) sub
  rw [hw,sum_singleton,sum_image inj.injOn,sum_insert ha,zero_add] at h
  change w + ∑ x ∈ A, (x-s) = ∑ x ∈ A, x at h
  rw [sum_sub_distrib,sum_const,nsmul_eq_mul,← hs] at h
  have we : w = (A.card : R)*s := by
    calc
      w = w+(s-A.card*s)-(s-A.card*s) := by ring
      _ = _ := by rw [h]; ring
  have hh := sum_sdiff (f:=fun x => x^2) sub
  rw [hw,sum_singleton,sum_image inj.injOn,sum_insert ha,zero_pow (by decide),zero_add,we] at hh
  change (A.card*s)^2 + ∑ x ∈ A, (x-s)^2 = ∑ x ∈ A, x^2 at hh
  have ee : ∀ x : R, (x-s)^2 = x^2 - (2*s)*x + s^2 := by intro x; ring
  simp only [ee,sum_add_distrib,sum_sub_distrib,sum_const,nsmul_eq_mul] at hh
  rw [← Finset.mul_sum A (fun x => x) (2*s),← hs] at hh
  calc
    _ = (A.card*s)^2 + ((∑ x ∈ A, x^2) - (2*s)*s + A.card*s^2) -
            (∑ x ∈ A, x^2) := by ring
    _ = 0 := sub_eq_zero.mpr hh

private theorem unit_of_ne (hp : p.Prime) {z : ZMod p} (h : z ≠ 0) : IsUnit z := by
  have : NeZero p := ⟨hp.ne_zero⟩
  have hv : z.val ≠ 0 := by
    intro eq
    apply h
    rw [← ZMod.natCast_zmod_val z,eq,Nat.cast_zero]
  rw [← ZMod.natCast_zmod_val z,ZMod.isUnit_iff_coprime,Nat.coprime_comm,
    hp.coprime_iff_not_dvd]
  exact Nat.not_dvd_of_pos_of_lt (Nat.pos_of_ne_zero hv) (ZMod.val_lt _)

theorem same_size_escape (hp : p.Prime) (A : Finset (ZMod p)) (ha : 0 ∉ A)
    (lo : 1 < A.card) (hi : A.card+2 < p) (ne : (∑ x ∈ A, x) ≠ 0) :
    ∃ x ∈ A, x-(∑ y ∈ A, y) ∉ insert 0 A := by
  by_contra! h
  have eq := moments A ha _ rfl h
  have left : IsUnit ((A.card : ZMod p)-1) := by
    apply unit_of_ne hp
    rw [← Nat.cast_one (R:=ZMod p),← Nat.cast_sub (show 1 ≤ A.card by omega)]
    exact mt (ZMod.natCast_eq_zero_iff _ _).mp
      (Nat.not_dvd_of_pos_of_lt (by omega) (by omega))
  have right : IsUnit ((A.card : ZMod p)+2) := by
    apply unit_of_ne hp
    rw [← Nat.cast_ofNat (R:=ZMod p) (n:=2),← Nat.cast_add]
    exact mt (ZMod.natCast_eq_zero_iff _ _).mp
      (Nat.not_dvd_of_pos_of_lt (by omega) hi)
  have us := (left.mul right).mul (unit_of_ne hp ne)
  apply ne
  apply us.mul_left_cancel
  rw [mul_zero,mul_assoc,← pow_two]
  exact eq

private theorem sizeStart {G : Type} [AddCommGroup G] [DecidableEq G]
    {S : Finset G} {b : G} (hb : b ∉ S) (hzero : b+∑ x ∈ S, x = 0)
    (h : HasOrder (insert b S)) :
    ∃ l : List G, l.Nodup ∧ l.toFinset = S ∧ Valid (b :: l) := by
  obtain ⟨l,nd,hs,hv⟩ := h
  have hsum : l.sum = 0 := by
    have hh := List.sum_toFinset (fun x : G => x) nd
    rw [hs,sum_insert hb] at hh
    simpa using hh.symm.trans hzero
  have hl : b ∈ l := by rw [← List.mem_toFinset,hs]; exact mem_insert_self _ _
  obtain ⟨a,c,rfl⟩ := List.append_of_mem hl
  have perm : (a++b::c).Perm (b::(c++a)) := List.perm_append_comm
  have he := List.nodup_cons.mp (perm.nodup nd)
  refine ⟨c++a,he.2,?_,rotate hsum hv⟩
  have hi : insert b (c++a).toFinset = insert b S := by
    rw [← List.toFinset_cons, ← hs]
    ext x
    simp only [List.mem_toFinset]
    exact perm.symm.mem_iff
  have hn : b ∉ (c++a).toFinset := by simpa using he.1
  rw [← erase_insert hn,hi,erase_insert hb]


theorem from_zero_size (hp : p.Prime) (n : ℕ) (lo : 1 < n) (hi : n+2 < p)
    (hz : ∀ S : Finset (ZMod p), 0 ∉ S → S.card = n → (∑ x ∈ S, x) = 0 → HasOrder S)
    (T : Finset (ZMod p)) (hn : 0 ∉ T) (htc : T.card = n) : HasOrder T := by
  subst n
  by_cases ht : (∑ x ∈ T, x) = 0
  · exact hz T hn rfl ht
  obtain ⟨a,e,hb⟩ := same_size_escape hp T hn lo hi ht
  let b := a-(∑ x ∈ T, x)
  have hout : b ≠ 0 ∧ b ∉ T := by simpa [b] using hb
  have hb' : b ∉ T.erase a := fun hx => hout.2 (mem_of_mem_erase hx)
  have h : b+∑ x ∈ T.erase a, x = 0 := by
    unfold b
    rw [← sum_erase_add T (fun x => x) e,add_comm (∑ x ∈ T.erase a, x),
        ← sub_sub,sub_self,zero_sub,neg_add_cancel]
  obtain ⟨l,nd,hs,hv⟩ := sizeStart hb' h
    (hz _ (by simp [Ne.symm hout.1,hn]) (by rw [card_insert_of_notMem hb',card_erase_of_mem e]; omega)
      (by rw [sum_insert hb']; exact h))
  exact ⟨a::l,List.nodup_cons.mpr ⟨by rw [← List.mem_toFinset,hs]; simp,nd⟩,
    by rw [List.toFinset_cons,hs,insert_erase e],replace_first hv a⟩

end Erdos.P475
