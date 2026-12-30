module
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.Algebra.Algebra.Operations

/-! Growth of powers in finite commutative algebras. -/
@[expose] public section
namespace Erdos.P312.Powers
open Module Submodule

variable {K A : Type*} [Field K] [CommRing A] [Algebra K A] [FiniteDimensional K A]

theorem cut (U : Submodule K A) (f : A →ₗ[K] A) :
    finrank K (U.map f) + finrank K (U ⊓ LinearMap.ker f : Submodule K A) =
      finrank K U := by
  have h := (f.domRestrict U).finrank_range_add_finrank_ker
  rw [← finrank_map_subtype_eq U] at h
  have eq₁ : LinearMap.range (f.domRestrict U) = U.map f := by
    ext y
    rw [LinearMap.mem_range, mem_map]
    constructor
    · rintro ⟨x,rfl⟩
      exact ⟨x,x.property,rfl⟩
    · rintro ⟨x,hx,rfl⟩
      exact ⟨⟨x,hx⟩,rfl⟩
  have eq₂ : (LinearMap.ker (f.domRestrict U)).map U.subtype = U ⊓ LinearMap.ker f := by
    ext y
    rw [mem_map, mem_inf]
    constructor
    · rintro ⟨x,hx,rfl⟩
      exact ⟨x.property,hx⟩
    · rintro ⟨hx,hy⟩
      exact ⟨⟨y,hx⟩,hy,rfl⟩
  rwa [eq₁,eq₂] at h

def overlap (U Y : Submodule K A) (z : A) : Submodule K A :=
  U ⊓ (U * Y).comap (LinearMap.mul K A z)

theorem increment (U Y : Submodule K A) (z : A) :
    finrank K (U * (K ∙ z ⊔ Y)) + finrank K (overlap U Y z) =
      finrank K U + finrank K (U * Y) := by
  let g := LinearMap.mul K A z
  have eq : U * (K ∙ z) = U.map g := by
    ext x
    rw [mem_mul_span_singleton, mem_map]
    simp only [g, LinearMap.mul_apply', mul_comm z]
  have infEq : U.map g ⊓ U * Y = (overlap U Y z).map g := by
    exact map_inf_eq_map_inf_comap
  have kerEq : overlap U Y z ⊓ LinearMap.ker g = U ⊓ LinearMap.ker g := by
    apply le_antisymm
    · exact inf_le_inf_right _ inf_le_left
    · refine le_inf (le_inf inf_le_left ?_) inf_le_right
      intro x hx
      show g x ∈ U * Y
      rw [LinearMap.mem_ker.mp hx.2]
      exact zero_mem _
  have c := cut (overlap U Y z) g
  rw [kerEq] at c
  have d := cut U g
  have e := finrank_sup_add_finrank_inf_eq (U.map g) (U*Y)
  rw [infEq] at e
  rw [Submodule.mul_sup, eq]
  omega



omit [FiniteDimensional K A] in
theorem transports (U V Y : Submodule K A) (z : A) :
    overlap U Y z * V ≤ overlap (U * V) Y z := by
  rw [Submodule.mul_le]
  intro u hu v hv
  refine ⟨mul_mem_mul hu.1 hv, ?_⟩
  have h : z * u ∈ U * Y := hu.2
  show z * (u*v) ∈ (U * V) * Y
  rw [← mul_assoc, mul_right_comm U V Y]
  exact mul_mem_mul h hv

def Minimal (U V : Submodule K A) (m : ℕ) : Prop :=
  ∀ W : Submodule K A, W ≤ U →
    finrank K (U * V) + m * finrank K W ≤ finrank K (W * V) + m * finrank K U

theorem growth {U V : Submodule K A} {m : ℕ} (h : Minimal U V m) (Z : Submodule K A) :
    finrank K (U * V * Z) ≤ m * finrank K (U * Z) := by
  obtain ⟨s,hs,rfl⟩ := fg_def.mp (Module.Finite.iff_fg.mp
    (inferInstance : Module.Finite K Z))
  induction s, hs using Set.Finite.induction_on with
  | empty => rw [span_empty, mul_bot, mul_bot]
             simp
  | @insert z s _ _ ih =>
    rw [span_insert]
    let Y := span K s
    have a := increment (U*V) Y z
    have b := congrArg (fun x : ℕ => m*x) (increment U Y z)
    simp only [Nat.mul_add] at b
    have c := h (overlap U Y z) inf_le_left
    have d := finrank_mono (transports U V Y z)
    unfold Y at *
    omega

theorem powers {U V : Submodule K A} {m : ℕ} (h : Minimal U V m) (k : ℕ) :
    finrank K (U * V^k) ≤ m^k * finrank K U := by
  induction k with
  | zero => rw [pow_zero, mul_one, pow_zero, one_mul]
  | succ k ih =>
    rw [pow_succ', ← mul_assoc, pow_succ', mul_assoc m]
    exact (growth h (V^k)).trans (Nat.mul_le_mul_left _ ih)


theorem select (V : Submodule K A) (m : ℕ) :
    ∃ U : Submodule K A, U ≤ V ∧
       m * (finrank K V - finrank K U) ≤ finrank K (V*V) ∧
       ∀ k : ℕ, finrank K (U * V^k) ≤ m^k * finrank K V := by
  classical
  let cost (W : Submodule K A) :=
    finrank K (W*V) + m * (finrank K V - finrank K W)
  let P (n : ℕ) := ∃ W : Submodule K A, W ≤ V ∧ cost W = n
  have good : ∃ n, P n := ⟨cost V,V,le_rfl,rfl⟩
  obtain ⟨U,hu,e⟩ := Nat.find_spec good
  have opt (W : Submodule K A) (hw : W ≤ V) : cost U ≤ cost W := by
    rw [e]
    exact Nat.find_min' good ⟨W,hw,rfl⟩
  have bd := opt V le_rfl
  unfold cost at bd
  rw [Nat.sub_self, Nat.mul_zero, Nat.add_zero] at bd
  refine ⟨U,hu,Nat.le_of_add_left_le bd,fun k => ?_⟩
  have a := finrank_mono hu
  have minU : Minimal U V m := by
    intro W hw
    have o := opt W (hw.trans hu)
    unfold cost at o
    rw [Nat.mul_sub, Nat.mul_sub] at o
    have b := Nat.mul_le_mul_left m a
    have c := Nat.mul_le_mul_left m (finrank_mono hw)
    omega
  exact (powers minU k).trans (Nat.mul_le_mul_left _ a)

end Erdos.P312.Powers
