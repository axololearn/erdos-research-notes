module
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Finset.Union
public import Mathlib.Algebra.BigOperators.Ring.Finset

@[expose] public section
namespace Erdos.P84.Projection
open Finset

def left (P : Finset (ℕ × ℕ)) : Finset ℕ := P.image fun p => p.1 - p.2
def right (P : Finset (ℕ × ℕ)) : Finset ℕ := P.image fun p => p.1 + p.2

/-- An overestimate of activity, ignoring possible repeated L or R letters. -/
def alarm (L R : Finset ℕ) (k : ℕ) : Prop :=
  (∃ i ∈ L, i < k ∧ ∀ j ∈ R, i ≤ j → j < k → i%2 ≠ j%2) ∨
  (∃ j ∈ R, k ≤ j ∧ ∀ i ∈ L, k ≤ i → i ≤ j → i%2 ≠ j%2)

theorem crosses (P : Finset (ℕ × ℕ)) (k : ℕ) (h : ∀ p ∈ P, p.2 ≤ p.1)
    (hk : alarm (left P) (right P) k) :
    ∃ p ∈ P, p.1-p.2 < k ∧ k ≤ p.1+p.2 := by
  rcases hk with ⟨i,hi,hik,hn⟩ | ⟨j,hj,hjk,hn⟩
  · obtain ⟨⟨x,d⟩,hp,rfl⟩ := mem_image.mp hi
    have hd : d ≤ x := h _ hp
    refine ⟨(x,d),hp,hik,?_⟩
    change k ≤ x+d
    by_contra hnot
    have hr : x+d ∈ right P := mem_image_of_mem _ hp
    have ht := hn (x+d) hr (by dsimp; omega) (by omega)
    dsimp at ht
    omega
  · obtain ⟨⟨x,d⟩,hp,rfl⟩ := mem_image.mp hj
    have hd : d ≤ x := h _ hp
    refine ⟨(x,d),hp,?_,hjk⟩
    change x-d < k
    by_contra hnot
    have hl : x-d ∈ left P := mem_image_of_mem _ hp
    have ht := hn (x-d) hl (by omega) (by dsimp; omega)
    dsimp at ht
    omega


theorem alarm_count (P : Finset (ℕ × ℕ)) (m : ℕ) (H : ℕ → ℕ) (K : Finset ℕ)
    (hp : ∀ p ∈ P, p.2 ≤ p.1 ∧ p.1 < m ∧ p.2 ≤ H p.1)
    (hs : ∀ k ∈ K, alarm (left P) (right P) k) :
    K.card ≤ 2 * ∑ i ∈ range m, H i := by
  let I (i) := (range (2*H i)).image (fun j => i-H i+1+j)
  have subset : K ⊆ (range m).biUnion I := by
    intro k hk
    obtain ⟨⟨x,d⟩,hxd,h1,h2⟩ := crosses P k (fun p h => (hp p h).1) (hs k hk)
    obtain ⟨hd,hx,hH⟩ := hp _ hxd
    dsimp only at hd hx hH h1 h2
    refine mem_biUnion.mpr ⟨x,mem_range.mpr hx,?_⟩
    exact mem_image.mpr ⟨k-(x-H x+1),mem_range.mpr (by omega),by omega⟩
  rw [mul_sum]
  exact ((card_le_card subset).trans card_biUnion_le).trans
    (sum_le_sum (fun i _ => card_image_le.trans (le_of_eq (card_range _))))

/-- Large differences of projections have the correct order of centers. -/
theorem long_distance (P : Finset (ℕ × ℕ)) (H z : ℕ)
    (hp : ∀ p ∈ P, p.2 ≤ p.1 ∧ p.2 ≤ H) (hz : 2*H < z) :
    (∃ l ∈ left P, ∃ r ∈ right P, r = l+z) ↔
    ∃ p ∈ P, ∃ q ∈ P, p.1 < q.1 ∧ q.1-p.1+p.2+q.2=z := by
  constructor
  · rintro ⟨l,hl,r,hr,he⟩
    obtain ⟨p,hp',rfl⟩ := mem_image.mp hl
    obtain ⟨q,hq',rfl⟩ := mem_image.mp hr
    have := hp _ hp'
    have := hp _ hq'
    exact ⟨p,hp',q,hq',by omega,by omega⟩
  · rintro ⟨p,hp',q,hq',hlt,he⟩
    have := hp _ hp'
    exact ⟨p.1-p.2,mem_image_of_mem _ hp',q.1+q.2,mem_image_of_mem _ hq',by omega⟩

def observation (m : ℕ) (L R E : Finset ℕ) : Finset ℕ :=
  E ∪ R.image (fun r => 3*r+1) ∪ L.image (fun l => 3*(m-1-l)+2)

theorem decode (m : ℕ) (L R E : Finset ℕ)
    (hl : ∀ l ∈ L, l < m) (he : ∀ t ∈ E, t%3 = 0) :
    (∀ j, 3*j+1 ∈ observation m L R E ↔ j ∈ R) ∧
    (∀ i, i < m → (3*(m-1-i)+2 ∈ observation m L R E ↔ i ∈ L)) := by
  constructor
  · intro j
    constructor
    · simp only [observation,mem_union,mem_image]
      rintro ((h|⟨r,hr,eq⟩)|⟨l,_,eq⟩)
      · have := he _ h
        omega
      · rwa [show j=r by omega]
      · omega
    · exact fun h => mem_union.mpr (Or.inl (mem_union.mpr (Or.inr
        (mem_image_of_mem _ h))))
  · intro i hi
    constructor
    · simp only [observation,mem_union,mem_image]
      rintro ((h|⟨r,_,eq⟩)|⟨l,h,eq⟩)
      · have := he _ h
        omega
      · omega
      · have := hl _ h
        rwa [show i=l by omega]
    · exact fun h => mem_union.mpr (Or.inr (mem_image_of_mem _ h))

end Erdos.P84.Projection
