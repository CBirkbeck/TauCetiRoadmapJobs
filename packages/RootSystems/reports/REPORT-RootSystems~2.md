Triage (claude) of REPORT-RootSystems~2 at 1b3a0e3
Verdict: confirmed

## Evidence

What the roadmap asserts. In `TauCetiRoadmap/RepresentationTheory/RootSystems/Suggested.lean`
(Layer 3, docstring of `FiniteCoxeterType.coxeterMatrix`, unchanged on main) the D case is
`(TauCeti.DynkinType.D n).coxeterMatrix`, described as having "the fork at the last three nodes".
`TauCetiRoadmap/RepresentationTheory/RootSystems/README.md` §3.5 says the same more precisely: in
that native matrix "the nodes n−2 and n−1 are both joined to the node n−3". Both describe the
numbering of the native matrix, not a choice of convention: the definition is fixed by the pinned
Tau Ceti declaration.

What I checked myself, in the pinned libraries.

- Pinned Tau Ceti, `TauCeti/LinearAlgebra/RootSystem/Coxeter/DynkinType.lean`:
  `DynkinType.coxeterMatrix t` is `coxeterMatrixOfGeneralizedCartanMatrix t.cartanMatrix`, and
  `coxeterMatrix_D_apply` gives, for i ≠ j, the entry 2 when `CartanMatrix.D n i j = 0` and 3
  otherwise. So the native D matrix has the node numbering of Mathlib's `CartanMatrix.D n`.
- Pinned Mathlib, `Mathlib/LinearAlgebra/Matrix/Cartan/Basic.lean`: `CartanMatrix.D n` has, for
  n > 2, off-diagonal entry −1 exactly at the pairs {2, j} with j < 2 and at the pairs {i, i+1}
  with i ≥ 2. Its docstring says the ordering is opposite to Bourbaki's, the first three nodes
  being the non-linear part. `CartanMatrix.D_four` is the matrix with rows
  (2,0,−1,0), (0,2,−1,0), (−1,−1,2,−1), (0,0,−1,2).
- Hence, for n ≥ 4, the native graph is: nodes 0 and 1 each joined to node 2, then the chain
  2 − 3 − ⋯ − (n−1); nodes 0 and 1 are not joined. The node of degree 3 is node 2 and the fork
  is at the first three nodes. By hand for n = 4: entry 3 at (0,2), (1,2), (2,3); entry 2 at
  (0,1), (0,3), (1,3). For n = 5 the README's sentence would need node 3 joined to node 4 and
  node 2 the branch node; in fact node 4 is joined only to node 3, node 3 has degree 2, and the
  branch node is 2. So the anchor and the §3.5 sentence are false for every n ≥ 5, and false for
  n = 4 as well (node 1, which is n−3, has degree 1 in the native matrix; "the last three nodes"
  1, 2, 3 contain only one of the two edges at 0 and 1).
- Pinned Tau Ceti also proves `DynkinType.coxeterMatrix_D` (for 4 ≤ n):
  `(D n).coxeterMatrix = (CoxeterMatrix.D n).reindex Fin.revPerm`, and its docstring states both
  numberings as above. Pinned Mathlib's `CoxeterMatrix.D n`
  (`Mathlib/GroupTheory/Coxeter/Matrix.lean`) has entry 2 at {n−1, n−2}, entry 3 at {n−1, n−3}
  and entry 3 at consecutive nodes otherwise: the fork at the last three nodes is Mathlib's
  matrix, not the native one. The roadmap's wording describes the wrong one of the two.

What I take from the reporter: only the pointer to the sentence in §3.5. The entries it quotes
for native D₄ (3 at (2,3), 2 at (1,3)) agree with my computation. I did not need the linked pull
request; every declaration used is in the pins.

Further statements of the same README that the same check contradicts (not in the anchor; they
are the same error or depend on it, and a correction that fixes only the anchor would leave the
README inconsistent):

- Layer 3, the **Checks** after §3.5: "In D 4 the node 1 is joined to the nodes 0, 2 and 3". For
  the native matrix of §3.5 the centre is node 2, joined to 0, 1 and 3. (Node 1 is the centre of
  Mathlib's `CoxeterMatrix.D 4`.)
- "Exact supplier contracts", "From Tau Ceti", **Checks of the supplied conventions**: it says
  Mathlib's `CoxeterMatrix.D 4` has entry 3 at (1,2), (2,3) and (1,3) with a degenerate form, and
  that the native D 4 matrix has entry 2 at (2,3). At the pinned Mathlib, `CoxeterMatrix.D 4`
  has entry 3 at (0,1), (1,2), (1,3) and entry 2 at (2,3) (a tree, positive definite); the native
  matrix has entry 3 at (2,3). The name `TauCeti.DynkinType.coxeterMatrix_D_ne_coxeterMatrix_D`
  cited there does not occur in the pinned Tau Ceti; the pin has `coxeterMatrix_D` (the
  `Fin.revPerm` identification) and `coxeterMatrix_D_apply`. The two matrices do differ for
  n ≥ 4 as labelled matrices (native (0,1) is 2, Mathlib's (0,1) is 3), so using the native one
  in §3.5 remains a legitimate choice; only the stated reason and the stated entries are wrong.
- The same contracts section says the named identifications hold "in every type except D, where
  `TauCeti.DynkinType.coxeterMatrix_D_apply` gives the entries"; at the pin
  `TauCeti.DynkinType.coxeterMatrix_D` also identifies type D, for 4 ≤ n, up to `Fin.revPerm`.
  The dictionary bullet of §3.5 omits it likewise.

The Lean definition `FiniteCoxeterType.coxeterMatrix` itself is unaffected: the headline
theorems quantify over a relabelling `e`, so only the prose is wrong.

## Correction

1. `TauCetiRoadmap/RepresentationTheory/RootSystems/Suggested.lean`, Layer 3, docstring of
   `FiniteCoxeterType.coxeterMatrix`: replace "with the fork at the last three nodes" by a
   statement of the native numbering: type Dₙ uses the Coxeter matrix of the native Dynkin type,
   whose fork, for n ≥ 4, is at the first three nodes (nodes 0 and 1 each joined to node 2,
   followed by the chain from node 2 to node n−1); this is Mathlib's `CoxeterMatrix.D n` with
   the node order reversed. No Lean term changes.
2. `TauCetiRoadmap/RepresentationTheory/RootSystems/README.md`, Layer 3, §3.5, the
   `FiniteCoxeterType.coxeterMatrix` item: for D n say that in the native matrix, for n ≥ 4, the
   nodes 0 and 1 are both joined to the node 2, which continues in the chain 2, 3, …, n−1, and
   that by `TauCeti.DynkinType.coxeterMatrix_D` it is `CoxeterMatrix.D n` reindexed by
   `Fin.revPerm`.
3. Same file, Layer 3, **Checks** after §3.5: in D 4 (native numbering) the node 2 is joined to
   the nodes 0, 1 and 3; det(2B)=4 is unchanged.
4. Same file, "Exact supplier contracts", "From Tau Ceti", **Checks of the supplied
   conventions**: restate the D 4 check as: Mathlib's `CoxeterMatrix.D 4` has entry 3 at (0,1),
   (1,2), (1,3) and entry 2 at (2,3); the native `(TauCeti.DynkinType.D 4).coxeterMatrix` has
   entry 3 at (0,2), (1,2), (2,3) and entry 2 at (0,1); both are positive definite and they are
   related by `TauCeti.DynkinType.coxeterMatrix_D`. Replace the citation of
   `TauCeti.DynkinType.coxeterMatrix_D_ne_coxeterMatrix_D` (absent from the pin) by
   `TauCeti.DynkinType.coxeterMatrix_D`, and in the contract sentence and the §3.5 dictionary
   bullet add that type D is identified with Mathlib's matrix up to `Fin.revPerm` for 4 ≤ n,
   with `TauCeti.DynkinType.coxeterMatrix_D_apply` giving the entries for all n.
