### 1.5 Decision trees with values in any set

Let `V` be a type of variables, each answered by a bit, and `α` a type. Define the inductive type
`ValuedDecisionTree V α`: a leaf `ValuedDecisionTree.leaf a` carrying a value `a : α`, or a node
`ValuedDecisionTree.node v t₀ t₁` that queries the variable `v` and continues with `t₀` when
`x v = false` and with `t₁` when `x v = true`. The *path* of an input `x : V → Bool` starts at the
tree and passes from a node to its subtree at the answer, until it reaches a leaf, the *leaf of*
`x`. Define the value `ValuedDecisionTree.eval`, the label of the leaf of `x`, and the cost
`ValuedDecisionTree.cost`, the number of nodes on the path of `x` (the leaf is not counted).
Define the grafting `ValuedDecisionTree.bind T k`, which replaces each leaf `a` of `T` by the tree
`k a`; the one-step run `ValuedDecisionTree.step x`, which sends a node to its subtree at the
answer of `x` and fixes a leaf; and `ValuedDecisionTree.subtreesBelow n T`, the list of the
subtrees of `T` at depth below `n`, one entry for each position, the tree itself being at depth
`0`.

- (a) *Grafting.* Prove `ValuedDecisionTree.eval_bind` and `ValuedDecisionTree.cost_bind`: if `T`
  has values in `α` and `k a` is a tree over `V` with values in a type `β` for each `a : α`, then
  at every input `x` the tree `T.bind k` has the value of `k (T.eval x)` at `x` and the cost
  `T.cost x + (k (T.eval x)).cost x`. Hence, for trees `T_i` with values `f_i`, `i` in a finite
  set, some tree has value `x ↦ (f_i x)_i` and cost `Σ_i (T_i).cost x`.
- (b) *Subtrees at bounded depth.* Prove `ValuedDecisionTree.length_subtreesBelow_lt`: a tree has
  fewer than `2^n` positions at depth below `n`. So fewer than `2^n` subtrees of a tree lie at
  depth below `n`.
- (c) *Running a tree.* Prove `ValuedDecisionTree.step_iterate_of_cost_le`: for `t ≥ T.cost x` the
  `t`-th iterate of `step x` from `T` is the leaf of `x`, labelled `T.eval x`. More generally, for
  every `t` that iterate is the subtree at depth `min t (T.cost x)` on the path of `x`. Let `Q` be
  a set of trees and `σ` a map from `Q × Bool` to `Q` with `σ (S, b) = S` for every leaf
  `S ∈ Q`, and with `σ (S, b)` the subtree of `S` at the answer `b` whenever `S ∈ Q` is a node
  and that subtree lies in `Q`. For every input `x` such that `T` and all the subtrees on the
  path of `x` lie in `Q`, the iteration from `T` that sends a node `S` querying `v` to
  `σ (S, x v)` and fixes the leaves agrees with `step x` at every step, and reaches the leaf of
  `x` after `T.cost x` steps.
- The trees of 1.1 are the case `V = Fin n` and `α = Bool`: their output is the value, and their
  depth is at least the largest cost, with equality when no path queries a variable twice (a path
  that queries one variable twice with different answers is followed by no input). The depth of
  1.1 and these costs concern one given tree; they define no new measure of a function.
- A comparison tree on `n` items, which at a node `(i, j)` asks whether item `i` is smaller than
  item `j`, is the case `V = Fin n × Fin n`: its node becomes the node querying `(i, j)` whose
  subtree `t₁` is the one followed on the answer yes, and it is run on the input whose bit at
  `(i, j)` is that answer. Its value, its cost and its grafting are then the ones defined here,
  and (a) holds for it at those inputs. On the variables `Fin n × Fin n` this correspondence is
  one to one on trees, and what differs is the inputs: an input `y : Fin n × Fin n → Bool` that
  comes from no order of the items, such as one whose bits at `(0, 1)` and at `(1, 0)` are both
  `true` (for `n ≥ 2`), is an input of the trees defined here and of no comparison tree; and a
  tree over other variables is no comparison tree.

Route: (a) by induction on `T`. (b) by induction on `n`, with the bound `2^n − 1`: the positions at
depth below `n + 1` are the root and the positions at depth below `n` of its two subtrees, at most
`1 + 2·(2^n − 1) = 2^(n+1) − 1`. (c) by induction on `t`; the iteration through `Q` agrees with
`step x` by induction on `t` as well, as each iterate lies in `Q`.

**Checks.**
- The tree that queries `v`, then on the answer `false` queries `v` again and on the second answer
  `true` queries a variable `w`, has depth `3` but largest cost `2`: the path through the answers
  `false` and then `true` at `v` is followed by no input.
- A tree with two levels of nodes on distinct variables has `1 + 2 = 3 < 4` subtrees at depth
  below `2`; a single leaf has `1 < 2` at depth below `1` and none at depth below `0`.
- A plausible wrong cost counts the leaf as well. Then a leaf has cost `1`, while
  `(leaf a).bind k` is `k a`, whose cost (a) must give as `cost (leaf a) + cost (k a)`: only the
  cost that counts the leaf as `0` makes grafting additive.

*Needs:* 1.1.
