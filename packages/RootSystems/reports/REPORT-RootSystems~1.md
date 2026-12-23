Triage (claude) of REPORT-RootSystems~1 at e335bcb
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/RepresentationTheory/RootSystems/README.md`, Layer 3,
§3.5 (The finite Coxeter types), in the definition of `FiniteCoxeterType.coxeterMatrix`: the type D
matrix is the native `(TauCeti.DynkinType.D n).coxeterMatrix`, "in which the nodes n−2 and n−1 are
both joined to the node n−3". `TauCetiRoadmap/RepresentationTheory/RootSystems/Suggested.lean` pins
the same definition (`| D n => (TauCeti.DynkinType.D n).coxeterMatrix`). The sentence is therefore a
claim about the entries of one fixed pinned matrix, not a choice of convention the roadmap is free
to make. The roadmap folder is unchanged between the commit the reporter read (`84200f8fc7f7`) and
main (`e335bcb`).

**What I checked myself, in the pinned libraries.**

- Tau Ceti, `TauCeti/LinearAlgebra/RootSystem/DynkinType.lean`: `(D n).rank = n` and
  `cartanMatrix_D : (D n).cartanMatrix = CartanMatrix.D n`.
- Tau Ceti, `TauCeti/LinearAlgebra/RootSystem/Coxeter/DynkinType.lean`:
  `coxeterMatrix_D_apply (n) (hij : i ≠ j) : (D n).coxeterMatrix i j = if CartanMatrix.D n i j = 0
  then 2 else 3`, with no hypothesis on n. So two distinct nodes of the native matrix are joined
  exactly when the entry of `CartanMatrix.D n` is nonzero.
- Mathlib, `Mathlib/LinearAlgebra/Matrix/Cartan/Basic.lean`: `CartanMatrix.D n` has off-diagonal
  entry −1 exactly when n ≥ 3 and the pair is {0,2}, {1,2}, or {k,k+1} with k ≥ 2, and 0 otherwise;
  its docstring says the numbering is opposite to Bourbaki's, and `CartanMatrix.D_four` displays
  the rows (2,0,−1,0), (0,2,−1,0), (−1,−1,2,−1), (0,0,−1,2).

Hence the graph of the native matrix on `Fin n` is: no edge for n ≤ 2; for n ≥ 3 the edges {0,2},
{1,2} and the chain 2 – 3 – ⋯ – (n−1). Worked against the anchor:

- n = 4: the edges are {0,2}, {1,2}, {2,3}. The anchor says nodes 2 and 3 are both joined to node 1;
  the entry at (1,3) is 2 (Cartan entry 0), so node 3 is not joined to node 1. The node of degree 3
  is 2, not 1.
- n ≥ 5: node n−1 is joined only to n−2; the entry at (n−1, n−3) is 2. The anchor is false.
- n = 3: the edges are {0,2}, {1,2}; node 1 is not joined to node 0. The anchor is false there too
  (and for n ≤ 2 there is no node n−3 or no edge).

So the anchor is false for every n; in particular for every valid n (4 ≤ n).

- The same pinned file proves `coxeterMatrix_D (hn : 4 ≤ n) : (D n).coxeterMatrix =
  (CoxeterMatrix.D n).reindex Fin.revPerm`. In the pinned Mathlib
  (`Mathlib/GroupTheory/Coxeter/Matrix.lean`) `CoxeterMatrix.D n` has entry 2 at (n−1, n−2), entry 3
  at (n−1, n−3) and entry 3 at consecutive pairs otherwise: the anchor's description is the one of
  Mathlib's `CoxeterMatrix.D n`, and the native matrix is its index reversal. The anchor attaches
  the unreversed description to the reversed matrix.

**What I take from the reporter.** Only the location of the sentence. Their account agrees with the
pinned declarations above; their D₄ check in `FiniteType/Basic.lean` is in a file newer than the pin
and I did not rely on it. Their proposed wording restricts to n ≥ 4; the fork description already
holds for n ≥ 3.

**Related items with the same defect (found while reading §3.5 in place).**

- README §3.5, **Checks**: "In D 4 the node 1 is joined to the nodes 0, 2 and 3". For the native
  matrix it is node 2 that is joined to 0, 1 and 3 (`CartanMatrix.D_four` above). The value
  det(2B)=4 is unaffected.
- `Suggested.lean`, docstring of `FiniteCoxeterType.coxeterMatrix`: "with the fork at the last three
  nodes". The fork of the native matrix is at the first three nodes 0, 1, 2. Only the docstring is
  wrong; the definition and the three headline theorems are untouched.
- README, "Exact supplier contracts", the remark that Mathlib's `CoxeterMatrix.D 4` has entry 3 at
  each of (1,2), (2,3), (1,3), that the native D 4 matrix has entry 2 at (2,3), and that
  `TauCeti.DynkinType.coxeterMatrix_D_ne_coxeterMatrix_D` records the difference. At the current
  pins all three parts are false: the pinned `CoxeterMatrix.D` has entry 2 at (n−1, n−2), so for
  n = 4 it has entry 3 exactly at (0,1), (1,2), (1,3); the native D 4 matrix has entry 3 at (2,3);
  and no declaration `coxeterMatrix_D_ne_coxeterMatrix_D` exists in the pinned Tau Ceti (source
  grep), which instead has `TauCeti.DynkinType.coxeterMatrix_D`. The nearby sentence of the Tau
  Ceti contracts, that the named-matrix lemmas cover "every type except D", is stale for the same
  reason. These are outside the reported anchor; a person should decide whether to fix them in the
  same pull request.

## Correction

Layer 3, §3.5, `TauCetiRoadmap/RepresentationTheory/RootSystems/README.md`, definition of
`FiniteCoxeterType.coxeterMatrix`, the D clause. It should say: the native
`(TauCeti.DynkinType.D n).coxeterMatrix` for D n, numbered as `CartanMatrix.D n`, the reverse of
Bourbaki's order: for n ≥ 3 the nodes 0 and 1 are both joined to the node 2, and the nodes
2, 3, …, n−1 form a chain; for 4 ≤ n it is Mathlib's `CoxeterMatrix.D n` reindexed by
`Fin.revPerm` (`TauCeti.DynkinType.coxeterMatrix_D`).

The API item of §3.5 ("D n … trees with all labels 3 and one node of degree 3"), the dictionary,
the existence and uniqueness arguments and the three theorems of `Suggested.lean` are statements up
to relabelling or about the same pinned matrix, and need no change.

If the related items are corrected with it:

- §3.5 **Checks**, same file: in D 4 the node 2 is joined to the nodes 0, 1 and 3, and det(2B)=4.
- `TauCetiRoadmap/RepresentationTheory/RootSystems/Suggested.lean`, docstring of
  `FiniteCoxeterType.coxeterMatrix`: the fork is at the first three nodes (nodes 0 and 1 joined to
  node 2).
- "Exact supplier contracts", same README: restate the D remark as: the pinned `CoxeterMatrix.D n`
  has the nodes n−2 and n−1 joined to n−3, and the native matrix is its reindexing by
  `Fin.revPerm` for 4 ≤ n by `TauCeti.DynkinType.coxeterMatrix_D`, with
  `TauCeti.DynkinType.coxeterMatrix_D_apply` giving the entries for every n; drop the reference to
  the absent `coxeterMatrix_D_ne_coxeterMatrix_D`. Type D in §3.5 stays the native matrix, so the
  `Suggested.lean` definition is unchanged.
