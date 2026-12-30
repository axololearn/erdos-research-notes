module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith

/-! An empty interval for discrepancies on short products gives a well-defined
local multiplication on equivalence classes. Bounds are localized to L. -/
@[expose] public section
namespace Erdos.P810.Gap

variable {G : Type} [Group G]

structure Data (D : G → G → ℝ) (L : Set G) (r : ℝ) : Prop where
  nn : 0 ≤ r
  diag (x : G) : D x x = 0
  sym (x y : G) : D x y = D y x
  tri (x y z : G) : D x z ≤ D x y + D y z
  left (a x y : G) : D (a*x) (a*y) = D x y
  right (a x y : G) : D (x*a) (y*a) = D x y
  pair : ∀ {a b}, a ∈ L → b ∈ L → D a b ≤ 100*r → D a b ≤ r
  triple : ∀ {a b c}, a ∈ L → b ∈ L → c ∈ L →
    D (a*b) c ≤ 100*r → D (a*b) c ≤ r

variable {D : G → G → ℝ} {L : Set G} {r : ℝ}

theorem from_band
    (nn : 0 ≤ r)
    (diag : ∀ x : G, D x x = 0)
    (sym : ∀ x y, D x y = D y x)
    (tri : ∀ x y z, D x z ≤ D x y + D y z)
    (left : ∀ a x y, D (a*x) (a*y) = D x y)
    (right : ∀ a x y, D (x*a) (y*a) = D x y)
    (one : (1 : G) ∈ L)
    (band : ∀ a ∈ L, ∀ b ∈ L, ∀ c ∈ L,
      D 1 ((a*b)⁻¹*c) ≤ 100*r → D 1 ((a*b)⁻¹*c) ≤ r) : Data D L r := by
  have t : ∀ a ∈ L, ∀ b ∈ L, ∀ c ∈ L, D (a*b) c ≤ 100*r → D (a*b) c ≤ r := by
    intro a ha b hb c hc
    have e := left (a*b)⁻¹ (a*b) c
    rw [inv_mul_cancel] at e
    rw [← e]
    exact band a ha b hb c hc
  refine ⟨nn,diag,sym,tri,left,right,?_,?_⟩
  · intro a b ha hb
    simpa only [mul_one] using t a ha 1 one b hb
  · intro a b c ha hb hc
    exact t a ha b hb c hc

theorem equiv (h : Data D L r) :
    Equivalence (fun x y : L => D x.val y.val ≤ r) := by
  constructor
  · intro x
    exact (h.diag x.val).le.trans h.nn
  · intro x y hxy
    rwa [h.sym]
  · intro x y z hxy hyz
    apply h.pair x.property z.property
    change D x.val y.val ≤ r at hxy
    change D y.val z.val ≤ r at hyz
    linarith only [h.nn, h.tri x.val y.val z.val, hxy, hyz]

theorem coherent (h : Data D L r) {a b c a' b' c' : G}
    (ha : a' ∈ L) (hb : b' ∈ L) (hc : c' ∈ L)
    (p : D (a*b) c ≤ r)
    (ea : D a' a ≤ r) (eb : D b' b ≤ r) (ec : D c c' ≤ r) :
    D (a'*b') c' ≤ r := by
  apply h.triple ha hb hc
  have k := h.tri (a'*b') (a*b') (a*b)
  rw [h.right, h.left] at k
  linarith only [k, h.tri (a'*b') (a*b) c', h.tri (a*b) c c',
    h.nn, p, ea, eb, ec]

theorem unique (h : Data D L r) {a b x y : G} (hx : x ∈ L) (hy : y ∈ L)
    (ex : D (a*b) x ≤ r) (ey : D (a*b) y ≤ r) : D x y ≤ r := by
  apply h.pair hx hy
  rw [h.sym] at ex
  linarith only [ex,ey,h.nn,h.tri x (a*b) y]

theorem local_assoc (h : Data D L r) {a b c u v x y : G}
    (hx : x ∈ L) (hy : y ∈ L)
    (eu : D (a*b) u ≤ r) (ex : D (u*c) x ≤ r)
    (ev : D (b*c) v ≤ r) (ey : D (a*v) y ≤ r) : D x y ≤ r := by
  apply h.pair hx hy
  have p := h.tri (a*b*c) (u*c) x
  have q := h.tri (a*(b*c)) (a*v) y
  rw [h.right, mul_assoc] at p
  rw [h.left] at q
  linarith only [p,q,eu,ex,ev,ey,h.nn,h.tri x (a*(b*c)) y,h.sym x (a*(b*c))]

theorem cancel (h : Data D L r) {a b c x y : G} (hb : b ∈ L) (hc : c ∈ L)
    (ex : D (a*b) x ≤ r) (ey : D (a*c) y ≤ r) (e : D x y ≤ r) :
    D b c ≤ r := by
  apply h.pair hb hc
  have t := h.tri (a*b) x (a*c)
  rw [h.left] at t
  linarith only [h.nn,t,e,ex,ey,h.sym y (a*c),h.tri x y (a*c)]

end Erdos.P810.Gap
