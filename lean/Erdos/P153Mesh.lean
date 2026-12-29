module
public import Erdos.P153Finite

@[expose] public section
/-! Linear-scale packets at opposite endpoints. Mixed sums cover the
whole interval. The final bound is for actual adjacent sums, including
doubles, after the colouring and the change of integer scale. -/
namespace Erdos.P153

def BelowMesh (S : Int → Prop) (R g : Int) :=
  ∀ x, 0 ≤ x → x ≤ R → ∃ y, S y ∧ y ≤ x ∧ x ≤ y+g

def Reflected (S : Int → Prop) (W x : Int) := S (W-x)

def Within (S : Int → Prop) (W : Int) :=
  ∀ x, S x → 0 ≤ x ∧ x ≤ W

def sumAt (S : Int → Prop) (x : Int) :=
  ∃ u v, S u ∧ S v ∧ x = u+v

def MaxGap (S : Int → Prop) (g : Int) :=
  ∀ x y, S x → S y → x < y → (∀ z, S z → x < z → z < y → False) → y-x ≤ g

variable {H E F : Int → Prop} {W T R g P : Int}

theorem mixed_mesh
    (left : BelowMesh H W R) (right : BelowMesh (Reflected H W) W R)
    (he : BelowMesh E R g) (hf : BelowMesh F R g)
    (z : Int) (lo : 0 ≤ z) (hi : z ≤ 2*W) :
    ∃ x u, H x ∧ Tips E F W u ∧ z-g ≤ x+u ∧ x+u ≤ z+g := by
  by_cases l : z ≤ W
  · obtain ⟨x,hx,a,b⟩ := left z lo l
    obtain ⟨u,hu,c,d⟩ := he (z-x) (by omega) (by omega)
    exact ⟨x,u,hx,Or.inl hu,by omega,by omega⟩
  · obtain ⟨x,hx,a,b⟩ := right (2*W-z) (by omega) (by omega)
    obtain ⟨u,hu,c,d⟩ := hf (2*W-z-x) (by omega) (by omega)
    exact ⟨W-x,W-u,hx,Or.inr (show F (W-(W-u)) by
      rw [show W-(W-u)=u by omega]; exact hu),by omega,by omega⟩

def LocalCap (H : Int → Prop) (L : Int) (d : Nat) :=
  ∀ s, ∃ l : List Int, l.length ≤ d ∧ ∀ x, H x → s ≤ x → x ≤ s+L → x ∈ l

theorem tips_cap {d : Nat} (wh : Within H W) (we : Within E T) (wf : Within F T)
    (cap : LocalCap H (2*T) d) : DegreeAtMost H (Tips E F W) (3*d) := by
  intro x hx
  obtain ⟨a,ha,ca⟩ := cap (x-T)
  obtain ⟨b,hb,cb⟩ := cap 0
  obtain ⟨c,hc,cc⟩ := cap (W-2*T)
  refine ⟨a ++ (b ++ c), by simp only [List.length_append]; omega, ?_⟩
  intro y hy hxy
  obtain ⟨_,u,v,hu,hv,e⟩ := hxy
  have xx := wh x hx
  have yy := wh y hy
  simp only [List.mem_append]
  rcases hu with u₁|u₁ <;> rcases hv with v₁|v₁
  · have := we _ u₁
    have := we _ v₁
    exact Or.inl (ca _ hy (by omega) (by omega))
  · have := we _ u₁
    have := wf _ v₁
    exact Or.inr (Or.inr (cc _ hy (by omega) (by omega)))
  · have := wf _ u₁
    have := we _ v₁
    exact Or.inr (Or.inl (cb _ hy (by omega) (by omega)))
  · have := wf _ u₁
    have := wf _ v₁
    exact Or.inl (ca _ hy (by omega) (by omega))


theorem tag_order {x y a b : Int} (hp : 0 < P) (xy : x < y)
    (ha : a < P) (hb : 0 ≤ b) : P*x+a < P*y+b := by
  have step := Int.mul_le_mul_of_nonneg_left (show x+1 ≤ y by omega)
    (show 0 ≤ P by omega)
  rw [Int.mul_add,Int.mul_one] at step
  omega

theorem mesh_max {S : Int → Prop} (hp : 0 < P)
    (span : ∀ s, S s → ∃ x t, 0 ≤ x ∧ x ≤ 2*W ∧ 0 ≤ t ∧ t < P ∧ s=P*x+t)
    (mesh : ∀ z, 0 ≤ z → z ≤ 2*W → ∃ u t, z-g ≤ u ∧ u ≤ z+g ∧
      0 ≤ t ∧ t < P ∧ S (P*u+t)) (hg : 0 ≤ g) : MaxGap S (P*(2*g+2)) := by
  intro s t hs ht st adj
  obtain ⟨x,a,xl,xu,al,au,rfl⟩ := span s hs
  obtain ⟨y,b,yl,yu,bl,bu,rfl⟩ := span t ht
  have len : y ≤ x + (2*g+1) := by
    apply Classical.byContradiction
    intro big
    obtain ⟨u,r,ul,uu,rl,ru,mid⟩ := mesh (x+g+1) (by omega) (by omega)
    exact adj _ mid (tag_order hp (by omega) au rl) (tag_order hp (by omega) ru bl)
  have hu := Int.mul_le_mul_of_nonneg_left len (show 0 ≤ P by omega)
  rw [Int.mul_add P x] at hu
  rw [show 2*g+2=(2*g+1)+1 by omega,Int.mul_add P (2*g+1),Int.mul_one]
  omega

theorem interlaced_cap {h b : List Int} {d : Nat} {c : Int → Int}
    (wh : Within (marks h) W) (we : Within E T) (wf : Within F T) (w : 4*T < W)
    (ht : ∀ x, x ∈ b ↔ Tips E F W x)
    (left : BelowMesh (marks h) W R)
    (right : BelowMesh (Reflected (marks h) W) W R)
    (he : BelowMesh E R g) (hf : BelowMesh F R g) (hg : 0 ≤ g)
    (hc : ∀ x, x ∈ h → 0 ≤ c x ∧ c x ≤ d) :
    let P := 10*((d:Int)+1)
    MaxGap (sumAt (marks (assembled h b c P))) (P*(2*g+2)) := by
  let P := 10*((d:Int)+1)
  have pos : 0 < P := by unfold P; omega
  have core (x : Int) (hx : marks h x) :
      marks (assembled h b c P) (P*x+(1+3*c x)) := by
    apply List.mem_append.mpr
    exact Or.inl (List.mem_map.mpr ⟨x,hx,rfl⟩)
  have tip (x : Int) (hx : Tips E F W x) : marks (assembled h b c P) (P*x) := by
    apply List.mem_append.mpr
    exact Or.inr (List.mem_map.mpr ⟨x,(ht x).mpr hx,rfl⟩)
  have lift (s : Int) (hs : marks (assembled h b c P) s) :
      ∃ x t, 0 ≤ x ∧ x ≤ W ∧ 0 ≤ t ∧ 2*t < P ∧ s=P*x+t := by
    rcases List.mem_append.mp hs with m|m
    · obtain ⟨x,hx,rfl⟩ := List.mem_map.mp m
      have bnd := wh _ hx
      have co := hc _ hx
      refine ⟨x,1+3*c x,by omega,by omega,by omega,?_,rfl⟩
      unfold P
      omega
    · obtain ⟨x,hx,rfl⟩ := List.mem_map.mp m
      have bnd : 0 ≤ x ∧ x ≤ W := by
        rcases (ht x).mp hx with hx|hx
        · have := we _ hx
          omega
        · have := wf _ hx
          omega
      exact ⟨x,0,bnd.1,bnd.2,by omega,by omega,by simp⟩
  change MaxGap (sumAt (marks (assembled h b c P))) (P*(2*g+2))
  refine mesh_max (P:=P) (W:=W) pos ?_ ?_ hg
  · rintro s ⟨u,v,hu,hv,rfl⟩
    obtain ⟨x,t,xl,xu,tl,tu,rfl⟩ := lift _ hu
    obtain ⟨y,r,yl,yu,rl,ru,rfl⟩ := lift _ hv
    exact ⟨x+y,t+r,by omega,by omega,by omega,by omega,by rw [Int.mul_add]; omega⟩
  · intro z zl zu
    obtain ⟨x,u,hx,hu,a,b'⟩ := mixed_mesh left right he hf z zl zu
    have cc := hc _ hx
    refine ⟨x+u,1+3*c x,a,b',by omega,by unfold P; omega,
      _,_,core _ hx,tip _ hu,?_⟩
    rw [Int.mul_add]
    omega


theorem interlaced {h b : List Int} {d : Nat}
    (hn : h.Nodup) (bn : b.Nodup) (sh : Sidon (marks h))
    (se : Sidon E) (sf : Sidon F) (apart : Apart E F)
    (wh : Within (marks h) W) (we : Within E T) (wf : Within F T) (w : 4*T < W)
    (ht : ∀ x, x ∈ b ↔ Tips E F W x) (cap : LocalCap (marks h) (2*T) d)
    (left : BelowMesh (marks h) W R)
    (right : BelowMesh (Reflected (marks h) W) W R)
    (he : BelowMesh E R g) (hf : BelowMesh F R g) (hg : 0 ≤ g) :
    ∃ A : List Int, A.Nodup ∧ A.length = h.length + b.length ∧ Sidon (marks A) ∧
      MaxGap (sumAt (marks A)) (10*(((3*d : Nat) : Int)+1)*(2*g+2)) := by
  have eq : marks b = Tips E F W := funext fun x => propext (ht x)
  have sb : Sidon (marks b) := by
    rw [eq]
    exact tips_sidon se sf apart we wf w
  have deg : DegreeAtMost (marks h) (marks b) (3*d) := by
    rw [eq]
    exact tips_cap wh we wf cap
  obtain ⟨c,hc,nd,sz,sa⟩ := bounded_assembly hn bn sh sb deg
  exact ⟨_,nd,sz,sa,interlaced_cap wh we wf w ht left right he hf hg hc⟩

end Erdos.P153
