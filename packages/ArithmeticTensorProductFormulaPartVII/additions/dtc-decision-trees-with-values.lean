/-- 1.5 A decision tree over a type `V` of variables, each answered by a bit, with values in `α`:
a leaf carrying a value, or a node that queries the variable `v` and continues with the first
subtree when the answer is `false` and with the second when it is `true`. -/
inductive TauCetiRoadmap.DecisionTreeComplexity.ValuedDecisionTree (V : Type*) (α : Type*) where
  | leaf (a : α) : ValuedDecisionTree V α
  | node (v : V) (t₀ t₁ : ValuedDecisionTree V α) : ValuedDecisionTree V α

/-- 1.5 The value of a decision tree at the input `x : V → Bool`: the label of the leaf reached by
following, at every node, the subtree of the answer. -/
def TauCetiRoadmap.DecisionTreeComplexity.ValuedDecisionTree.eval {V α : Type*} :
    ValuedDecisionTree V α → (V → Bool) → α
  | .leaf a, _ => a
  | .node v t₀ t₁, x => if x v then t₁.eval x else t₀.eval x

/-- 1.5 The cost of a decision tree at the input `x`: the number of nodes on the path of `x`, the
leaf not counted. -/
def TauCetiRoadmap.DecisionTreeComplexity.ValuedDecisionTree.cost {V α : Type*} :
    ValuedDecisionTree V α → (V → Bool) → ℕ
  | .leaf _, _ => 0
  | .node v t₀ t₁, x => (if x v then t₁.cost x else t₀.cost x) + 1

/-- 1.5 Grafting: the tree `T` with each leaf `a` replaced by the tree `k a`. -/
def TauCetiRoadmap.DecisionTreeComplexity.ValuedDecisionTree.bind {V α β : Type*} :
    ValuedDecisionTree V α → (α → ValuedDecisionTree V β) → ValuedDecisionTree V β
  | .leaf a, k => k a
  | .node v t₀ t₁, k => .node v (t₀.bind k) (t₁.bind k)

/-- 1.5 One step of the run of a tree on the input `x`: a node moves to its subtree at the answer
of `x`, and a leaf stays where it is. -/
def TauCetiRoadmap.DecisionTreeComplexity.ValuedDecisionTree.step {V α : Type*} (x : V → Bool) :
    ValuedDecisionTree V α → ValuedDecisionTree V α
  | .leaf a => .leaf a
  | .node v t₀ t₁ => if x v then t₁ else t₀

/-- 1.5 The subtrees of a tree at depth below `n`, one entry for each position, the tree itself
being at depth `0`. -/
def TauCetiRoadmap.DecisionTreeComplexity.ValuedDecisionTree.subtreesBelow {V α : Type*} :
    ℕ → ValuedDecisionTree V α → List (ValuedDecisionTree V α)
  | 0, _ => []
  | _ + 1, .leaf a => [.leaf a]
  | n + 1, .node v t₀ t₁ => .node v t₀ t₁ :: (t₀.subtreesBelow n ++ t₁.subtreesBelow n)

/-- 1.5 (a) Grafting composes values: at every input `x` the grafted tree has the value of
`k (T.eval x)` at `x`. -/
theorem TauCetiRoadmap.DecisionTreeComplexity.ValuedDecisionTree.eval_bind {V α β : Type*}
    (T : ValuedDecisionTree V α) (k : α → ValuedDecisionTree V β) (x : V → Bool) :
    (T.bind k).eval x = (k (T.eval x)).eval x := by
  sorry

/-- 1.5 (a) Grafting adds costs: at every input `x` the grafted tree costs the cost of `T` plus
the cost of the tree grafted at the leaf of `x`. -/
theorem TauCetiRoadmap.DecisionTreeComplexity.ValuedDecisionTree.cost_bind {V α β : Type*}
    (T : ValuedDecisionTree V α) (k : α → ValuedDecisionTree V β) (x : V → Bool) :
    (T.bind k).cost x = T.cost x + (k (T.eval x)).cost x := by
  sorry

/-- 1.5 (b) A decision tree has fewer than `2 ^ n` positions at depth below `n`. -/
theorem TauCetiRoadmap.DecisionTreeComplexity.ValuedDecisionTree.length_subtreesBelow_lt
    {V α : Type*} (n : ℕ) (T : ValuedDecisionTree V α) :
    (T.subtreesBelow n).length < 2 ^ n := by
  sorry

/-- 1.5 (c) Running a tree: from `T.cost x` steps on, the run of `T` on the input `x` stays at the
leaf of `x`, which carries the value of `T` at `x`. -/
theorem TauCetiRoadmap.DecisionTreeComplexity.ValuedDecisionTree.step_iterate_of_cost_le
    {V α : Type*} (T : ValuedDecisionTree V α) (x : V → Bool) {t : ℕ} (ht : T.cost x ≤ t) :
    (ValuedDecisionTree.step x)^[t] T = .leaf (T.eval x) := by
  sorry
