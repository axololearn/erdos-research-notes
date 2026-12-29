module
public import Erdos.P475
public import Mathlib.Data.ZMod.Basic

/-! From valid zero-total lists to arbitrary sets in odd prime fields. -/
@[expose] public section
namespace Erdos.P475
open Finset

def HasOrder {G : Type} [AddCommGroup G] [DecidableEq G] (S : Finset G) : Prop :=
  ∃ l : List G, l.Nodup ∧ l.toFinset = S ∧ Valid l

private theorem start {G : Type} [AddCommGroup G] [DecidableEq G]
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

variable {p : ℕ}

private theorem escape (hp : p.Prime) (ho : 2 < p)
    (T : Finset (ZMod p)) (hn : 0 ∉ T) (ht : (∑ x ∈ T, x) ≠ 0) :
    ∃ a ∈ insert 0 T, a - (∑ x ∈ T, x) ∉ insert 0 T := by
  have : NeZero p := ⟨hp.ne_zero⟩
  let s := ∑ x ∈ T, x
  by_contra! fail
  have gen (n : ℕ) : (n : ZMod p)*(-s) ∈ insert 0 T := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Nat.cast_succ,add_mul,one_mul,← sub_eq_add_neg]
      exact fail _ ih
  have full (x : ZMod p) : x ∈ insert 0 T := by
    have h : -s ≠ 0 := neg_ne_zero.mpr ht
    have hv : (-s).val ≠ 0 := by
      intro eq
      apply h
      rw [← ZMod.natCast_zmod_val (-s),eq,Nat.cast_zero]
    have hu : IsUnit (-s) := by
      rw [← ZMod.natCast_zmod_val (-s),ZMod.isUnit_iff_coprime,Nat.coprime_comm,
          hp.coprime_iff_not_dvd]
      exact Nat.not_dvd_of_pos_of_lt (Nat.pos_of_ne_zero hv) (ZMod.val_lt _)
    have := gen (x*(-s)⁻¹).val
    rwa [ZMod.natCast_zmod_val,mul_assoc,mul_comm (-s)⁻¹,
      ZMod.mul_inv_of_unit _ hu,mul_one] at this
  have hu : IsUnit (2 : ZMod p) := by
    have h := (ZMod.isUnit_iff_coprime 2 p).mpr
      (Nat.coprime_comm.mp (hp.coprime_iff_not_dvd.mpr (Nat.not_dvd_of_pos_of_lt (by decide) ho)))
    simpa using h
  have negmem (x : ZMod p) (hx : x ∈ T) : -x ∈ T := by
    rcases mem_insert.mp (full (-x)) with e|e
    · have hz := neg_eq_zero.mp e
      exact (hn (hz ▸ hx)).elim
    · exact e
  have ne : s = -s := by
    unfold s
    rw [← sum_neg_distrib]
    exact sum_bij' (fun x _ => -x) (fun x _ => -x) negmem negmem
      (by simp) (by simp) (by simp)
  apply ht
  change s = 0
  apply hu.mul_left_cancel
  rw [two_mul,mul_zero]
  exact add_eq_zero_iff_eq_neg.mpr ne

theorem from_zero (hp : p.Prime) (ho : 2 < p)
    (hz : ∀ S : Finset (ZMod p), 0 ∉ S → (∑ x ∈ S, x) = 0 → HasOrder S)
    (T : Finset (ZMod p)) (hn : 0 ∉ T) : HasOrder T := by
  by_cases ht : (∑ x ∈ T, x) = 0
  · exact hz T hn ht
  obtain ⟨a,ha,hb⟩ := escape hp ho T hn ht
  let b := a-(∑ x ∈ T, x)
  have hout : b ≠ 0 ∧ b ∉ T := by simpa [b] using hb
  rcases mem_insert.mp ha with e|e
  · subst a
    have h : b+∑ x ∈ T, x = 0 := sub_add_cancel _ _
    obtain ⟨l,nd,hs,hv⟩ := start hout.2 h
      (hz _ (by simp [Ne.symm hout.1,hn]) (by rw [sum_insert hout.2]; exact h))
    exact ⟨l,nd,hs,remove_first hv⟩
  have hb' : b ∉ T.erase a := fun hx => hout.2 (mem_of_mem_erase hx)
  have h : b+∑ x ∈ T.erase a, x = 0 := by
    unfold b
    rw [← sum_erase_add T (fun x => x) e,add_comm (∑ x ∈ T.erase a, x),
        ← sub_sub,sub_self,zero_sub,neg_add_cancel]
  obtain ⟨l,nd,hs,hv⟩ := start hb' h
    (hz _ (by simp [Ne.symm hout.1,hn]) (by rw [sum_insert hb']; exact h))
  exact ⟨a::l,List.nodup_cons.mpr ⟨by rw [← List.mem_toFinset,hs]; simp,nd⟩,
    by rw [List.toFinset_cons,hs,insert_erase e],replace_first hv a⟩

end Erdos.P475
