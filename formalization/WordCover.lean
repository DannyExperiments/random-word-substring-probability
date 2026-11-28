import Std

namespace WordCover
variable {V : Type}
abbrev Edge (V : Type) := V × V

def hit (x : V → Bool) (e : Edge V) := x e.1 || x e.2

/-- With D = d+1 equally likely completions per text block, every
completion of a covered block differs from the sampled pattern. For an
uncovered edge precisely one completion matches. -/
def nonmatches (d : Nat) (x : V → Bool) : List (Edge V) → Nat
  | [] => 1
  | e :: rest => (if hit x e then d+1 else d) * nonmatches d x rest

theorem pattern_residue (d : Nat) (x : V → Bool) (edges : List (Edge V)) :
    ∃ k, nonmatches d x edges = (if edges.all (hit x) then 1 else 0) + d*k := by
  induction edges with
  | nil => exact ⟨0, by simp [nonmatches]⟩
  | cons e es ih =>
    obtain ⟨k,hk⟩ := ih
    cases he : hit x e with
    | false =>
      exact ⟨nonmatches d x es, by simp [nonmatches, he]⟩
    | true =>
      refine ⟨nonmatches d x es + k, ?_⟩
      simp only [nonmatches,he,List.all_cons,Bool.true_and,if_true]
      rw [Nat.add_mul, Nat.mul_add, Nat.one_mul]
      omega

def sumNonmatches (d : Nat) (edges : List (Edge V)) : List (V → Bool) → Nat
  | [] => 0
  | x :: xs => nonmatches d x edges + sumNonmatches d edges xs

def covers (edges : List (Edge V)) : List (V → Bool) → Nat
  | [] => 0
  | x :: xs => (if edges.all (hit x) then 1 else 0) + covers edges xs

theorem count_residue (d : Nat) (edges : List (Edge V)) (assignments : List (V → Bool)) :
    ∃ k, sumNonmatches d edges assignments = covers edges assignments + d*k := by
  induction assignments with
  | nil => exact ⟨0,by simp [sumNonmatches,covers]⟩
  | cons x xs ih =>
    obtain ⟨k₁,h₁⟩ := pattern_residue d x edges
    obtain ⟨k₂,h₂⟩ := ih
    exact ⟨k₁+k₂, by simp only [sumNonmatches,covers,h₁,h₂,Nat.mul_add]; omega⟩

theorem recover_covers (d : Nat) (edges : List (Edge V)) (xs : List (V → Bool))
    (range : covers edges xs < d) :
    sumNonmatches d edges xs % d = covers edges xs := by
  obtain ⟨k,h⟩ := count_residue d edges xs
  rw [h,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt range]

/-- Starting positions of every literal 11, including overlaps. -/
def markers : List Bool → List Nat
  | [] => []
  | b :: tail =>
      let later := (markers tail).map (· + 1)
      if b && tail.headD false then 0 :: later else later

def payload : List Bool → List Bool
  | [] => [false]
  | b :: bs => false :: b :: payload bs

def block (bs : List Bool) := true :: true :: false :: payload bs

theorem payload_head (bs tail : List Bool) :
    (payload bs ++ tail).headD false = false := by cases bs <;> rfl

theorem payload_markers (bs tail : List Bool) :
    markers (payload bs ++ tail) = (markers tail).map (· + (payload bs).length) := by
  induction bs with
  | nil => simp [payload, markers]
  | cons b bs ih =>
    simp only [payload, List.cons_append, markers, payload_head, Bool.and_false,
      Bool.false_and, Bool.false_eq_true, if_false, ih, List.map_map,
      List.length_cons, Function.comp_def]
    congr 1

/-- Putting a block in front of any stream introduces a single delimiter at
zero and shifts every old delimiter by exactly the length of the new block. -/
theorem block_markers (bs tail : List Bool) :
    markers (block bs ++ tail) = 0 :: (markers tail).map (· + (block bs).length) := by
  simp [block, markers, payload_markers, List.map_map, Function.comp_def, Nat.add_assoc]

end WordCover
#print axioms WordCover.recover_covers

#print axioms WordCover.block_markers
