module
public import Mathlib.Data.Fintype.Fin

/-! Five classes on the forced 21 vertices, and the pentagon edge colouring. -/
@[expose] public section
namespace Erdos.P151.Wagner

def x (i : ℕ) : Fin 21 := ⟨1+i%8,by omega⟩
def a (i : ℕ) : Fin 21 := ⟨9+i%4,by omega⟩
def y (i : ℕ) : Fin 21 := ⟨13+i%8,by omega⟩

def cls (v : Fin 21) : Fin 5 :=
  [0, 1,2,1,2,3,1,2,3, 0,4,0,4, 0,4,3,1,0,3,1,2][v.val]?.getD 0

def red (i j : Fin 5) : Bool := ((i.val+1)%5 == j.val) || ((j.val+1)%5 == i.val)

theorem sym : ∀ i j, red i j = red j i := by decide +kernel

set_option maxHeartbeats 1000000 in
theorem pentagon : ∀ i j k, i ≠ j → j ≠ k → i ≠ k →
    red i j ≠ red j k ∨ red j k ≠ red i k := by decide +kernel

def edgesAt (i : ℕ) : List (Fin 21 × Fin 21) :=
  [(x i,0),(x i,x (i+1)),(x i,x (i+4)),(x i,a i),(x i,a (i+3)),
   (x i,y i),(x i,y (i+7)),(y i,a (i+3)),(y i,a (i+1)),(y i,y (i+1)),(y i,y (i+2))]

def separates (e : Fin 21 × Fin 21) : Bool := cls e.1 != cls e.2

set_option maxRecDepth 5000 in
set_option maxHeartbeats 4000000 in
theorem labels : ∀ i : Fin 8, (edgesAt i.val).all separates = true := by decide +kernel

def edge (u v : Fin 21) : Prop :=
  ∃ i : Fin 8, (u,v) ∈ edgesAt i.val ∨ (v,u) ∈ edgesAt i.val

theorem proper {u v} (h : edge u v) : cls u ≠ cls v := by
  obtain ⟨i,h|h⟩ := h
  · have k := List.all_eq_true.mp (labels i) (u,v) h
    simpa [separates] using k
  · have k := List.all_eq_true.mp (labels i) (v,u) h
    exact Ne.symm (by simpa [separates] using k)

theorem avoids {u v w} (huv : edge u v) (hvw : edge v w) (huw : edge u w) :
    red (cls u) (cls v) ≠ red (cls v) (cls w) ∨
    red (cls v) (cls w) ≠ red (cls u) (cls w) :=
  pentagon _ _ _ (proper huv) (proper hvw) (proper huw)

end Erdos.P151.Wagner
