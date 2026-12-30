module
public import Erdos.P23Codegree

/-! Common-neighbour mass strictly above 2/17. Arithmetic and the Clebsch table. -/
@[expose] public section
namespace Erdos.P23.Sharp

theorem threshold {c e : ℝ} (he : e = 1-8*c) (hc : 2/17 < c) :
    2*e < c ∧ e < 1/17 ∧ 1 < 10*c := by
  constructor
  · linarith
  constructor <;> linarith

theorem propagation {c e r t u v a b g j : ℝ} (hc : 2*e < c)
    (ht : t+u ≤ c+e-r+a) (hv : t+v ≤ c+e-r+b)
    (hu : c-g ≤ u+v) (hdis : a+b+g+j ≤ r)
    (hl : c-j ≤ t) (hj : j ≤ r) : False := by
  linarith

theorem losses {c e d x y a b g u v : ℝ} (hc : 2*e < c) (hd : 0 ≤ d)
    (h1 : x+a+g ≤ e-d) (h2 : y+b ≤ e-d)
    (hu : c ≤ u+y+a) (hv : c ≤ v+x+b) (hw : u+v ≤ c+d+g) : False := by
  linarith

theorem residual {c e t r : ℝ} (hc : 2*e < c) (ht : 2*t ≤ c+2*e-r)
    (hs : 2*c ≤ 2*t+r) : False := by
  linarith

theorem cost {e : ℝ} (he : 0 ≤ e) (hh : e < 1/17) :
    (5/16+19*e^2)/10 < 1/25 ∧ 1/32+e^2/4 < 1/25 := by
  have h := mul_nonneg he (sub_nonneg.mpr hh.le)
  constructor <;> nlinarith

def edge (i j : ℕ) : Bool :=
  let d := (i+16-j)%8
  if i < 8 ∧ j < 8 then d == 1 || d == 4 || d == 7
  else if 8 ≤ i ∧ 8 ≤ j then d == 3 || d == 4 || d == 5
  else d == 1 || d == 7

def V := List.range 16

def successors (i : ℕ) : List ℕ :=
  V.filter fun j => decide (i < j) && i%8 != j%8 && !(edge i j)

def rows : List (List ℕ) :=
  V.flatMap fun a => (successors a).flatMap fun b =>
    ((successors b).filter (successors a).contains).flatMap fun c =>
    (((successors c).filter fun d =>
        (successors a).contains d && (successors b).contains d).map
      fun d => [a,b,c,d]).filter fun s =>
        V.all fun x => s.contains x || s.any (edge x)

def table : List (List ℕ) :=
  [[0,3,13,14], [0,5,10,11], [0,11,12,13], [1,4,14,15],
   [1,6,11,12], [1,12,13,14], [2,5,8,15], [2,7,12,13],
   [2,13,14,15], [3,6,8,9], [3,8,14,15], [4,7,9,10],
   [4,8,9,15], [5,8,9,10], [6,9,10,11], [7,10,11,12]]

def witness (s : List ℕ) : Bool :=
  s.any fun k => decide (8 ≤ k) &&
    match V.filter (fun x => !(s.contains x) && s.filter (edge x) == [k]) with
    | [u,v] => table.all fun t => s.any t.contains || !(t.contains u && t.contains v)
    | _ => false

set_option maxHeartbeats 4000000 in
theorem classification : rows = table := by decide +kernel

set_option maxHeartbeats 4000000 in
theorem allWitnesses : rows.all witness = true := by
  rw [classification]
  decide +kernel

def groEdge (i j : ℕ) : Bool :=
  if i == 10 || j == 10 then decide (5 ≤ min i j ∧ min i j < 10)
  else decide (min i j < 5) && ((i+10-j)%5 == 1 || (i+10-j)%5 == 4)

def mass (i : ℕ) : ℕ :=
  if 5 ≤ i ∧ i < 10 then 1 else 2

def groV := List.range 11

def common (i j : ℕ) : ℕ :=
  ((groV.filter fun x => groEdge i x && groEdge j x).map mass).sum

theorem grotzsch : (groV.map mass).sum = 17 ∧
    groV.all (fun i => !(groEdge i i) && groV.all (fun j =>
      (groEdge i j == groEdge j i) &&
      (i == j || ((groV.filter (groEdge i) != groV.filter (groEdge j)) &&
      (if groEdge i j then common i j == 0 else decide (2 ≤ common i j)))))) = true ∧
    common 0 10 = 2 := by decide +kernel

theorem firstCase {c e a b x r : ℝ} (hc : 2*e < c)
    (h1 : a+b+x+r ≤ 3*c+e) (h2 : c ≤ a) (h3 : c ≤ b)
    (h4 : 3*c ≤ a+b+2*(x+r-c)) : False := by linarith

end Erdos.P23.Sharp
