Triage (claude) of REPORT-RootSystems~3 at dce219a
Verdict: confirmed

## Evidence

What the roadmap asserts. The anchor is in the Conventions section of
`TauCetiRoadmap/RepresentationTheory/RootSystems/README.md` (second paragraph, unchanged on main).
The sentences before it fix the object: "the numbered simply connected model", in which "the simple
root i is row i of the Cartan matrix". The anchor then says, for every type and without exception,
that Bourbaki's label k sits at zero-based index k−1. The model is not the roadmap's to choose: the
Layer 6 row of the Downstream consumers table, the consumer list (CFSGStatement Layer 1) and the inventory name it
as the native `TauCeti.DynkinType.simplyConnectedRootDatum`, `TauCeti.DynkinType.simplyConnectedBase`
and `TauCeti.DynkinType.simpleIndex`, and §4.3 calls it "the native Bourbaki-numbered data". So the
sentence is a description of pinned declarations, not a convention the roadmap may set.

What I checked myself, in the pinned libraries.

- Pinned Tau Ceti, `TauCeti/LinearAlgebra/RootSystem/DynkinType.lean`: `DynkinType.cartanMatrix`
  has the case `.D n => CartanMatrix.D n`, and `cartanMatrix_D` states it by `rfl`. The module
  docstring and the docstring of `cartanMatrix` both say that type D keeps Mathlib's numbering,
  Bourbaki node i being at index n − i.
- Pinned Tau Ceti, `TauCeti/LinearAlgebra/RootSystem/SimplyConnectedRootDatum/Assembly.lean`:
  `DynkinType.root_simpleIndex` states that the root at `t.simpleIndex ht i` is the function
  `fun k => t.cartanMatrix i k`, and `DynkinType.pairing_simpleIndex` that the pairing of
  `simpleIndex i` with `simpleIndex j` is `t.cartanMatrix i j`. So in type D the simple root i of
  the numbered model is row i of `CartanMatrix.D n`.
- Pinned Mathlib, `Mathlib/LinearAlgebra/Matrix/Cartan/Basic.lean`: for n > 2, `CartanMatrix.D n`
  has off-diagonal entry −1 exactly at the pairs {2, j} with j < 2 and at the pairs {i, i+1} with
  i ≥ 2, and 0 elsewhere. Its docstring says the ordering is opposite to Bourbaki's.
- By hand, for n ≥ 4. The graph of the native matrix is: 0 and 1 each joined to 2, then the chain
  2 − 3 − ⋯ − (n−1). The node of degree 3 is index 2; the two leaves adjacent to it are 0 and 1;
  the far end of the chain is n−1. Bourbaki's Dₙ (Chapter VI §4, Planche IV) is the chain
  1 − 2 − ⋯ − (n−2) with n−1 and n both joined to n−2: branch node n−2, fork leaves n−1 and n,
  far end 1. Under the anchor's rule k ↦ k−1 the branch node would be index n−3, which has degree
  3 in the native graph only if n−3 = 2, that is n = 5; and for n = 5 the rule puts the far end
  (label 1) at index 0, which is a fork leaf adjacent to the branch node, whereas Bourbaki's
  node 1 is joined to node 2 of degree 2. For n = 4 the rule puts the branch node (label 2) at
  index 1, which has degree 1. So k ↦ k−1 is not a graph isomorphism for any n ≥ 4. The rule
  k ↦ n−k is one: it sends the edges {k, k+1}, 1 ≤ k ≤ n−2, to {n−k−1, n−k}, which are the native
  edges {i, i+1} for 2 ≤ i ≤ n−2 together with {1, 2}; and it sends {n−2, n} to {0, 2}.
- D₆ instance, from the definition of `CartanMatrix.D 6`: entry −1 at (2,0), (2,1), (2,3), and 0 at
  (3,5). Bourbaki's nodes 4 and 6 are joined, and k ↦ k−1 would put them at 3 and 5. This agrees
  with the entries the reporter gives.
- The pinned `TauCeti/LinearAlgebra/RootSystem/DiagramPermutations/Basic.lean` follows the same
  numbering: `graphPermD` is the swap of 0 and 1, and `trialityPermD4` is
  `Equiv.swap 3 0 * Equiv.swap 3 1`, that is 0 ↦ 3 ↦ 1 ↦ 0 fixing 2, with docstring "in the
  numbering of `CartanMatrix.D`".

For the types other than D the anchor is right: the pinned docstring of `cartanMatrix` gives node
i + 1 at index i for A, B, C, E, F, and G₂ is `CartanMatrix.G₂ᵀ`, short root first, matching the
matrix the same paragraph of the roadmap quotes.

The relabelling k ↦ n−k is not the only isomorphism onto the native graph (the two fork leaves can
be exchanged, and D₄ has six), but it is the one the pinned library documents, so the correction
below names it.

What I take from the reporter: only the pointer to the sentence. The declarations are in the pin,
so nothing rests on the linked pull request. The parts of the account about
`CFSGStatement/README.md` and `SpinRepresentations/README.md` concern other roadmaps and are not
decided here.

Related sentences in the same README that describe the native type D numbering (not the anchor;
listed so the correcting pull request can treat them together; the first is the subject of
REPORT-RootSystems~2):

- §3.5, item `FiniteCoxeterType.coxeterMatrix`: "the nodes n−2 and n−1 are both joined to the node
  n−3". In the native matrix the nodes 0 and 1 are both joined to the node 2.
- §3.5, Checks: "In D 4 the node 1 is joined to the nodes 0, 2 and 3". In the
  native matrix it is node 2 that is joined to 0, 1 and 3 (det(2B) = 4 is unaffected).
- Exact supplier contracts, From Tau Ceti, last paragraph before References: "The native `(TauCeti.DynkinType.D 4).coxeterMatrix`
  has entry 2 at (2,3)". `CartanMatrix.D 4` has entry −1 at (2,3), so the native Coxeter entry
  there is 3; the entry 2 is at (0,1), (0,3) and (1,3).

## Correction

`TauCetiRoadmap/RepresentationTheory/RootSystems/README.md`, Conventions, second paragraph: restate
the anchor sentence as

> Bourbaki label k is at zero-based index k−1, except in type Dₙ, where the numbered model follows
> Mathlib's `CartanMatrix.D n` and Bourbaki label k is at index n−k: the fork nodes are at indices
> 0 and 1, the branch node at index 2, and the chain runs 2, 3, …, n−1.

Consequences in the same file, to be stated with the same exception:

- Layer 6 row of the Downstream consumers table and §4.3 ("native Bourbaki-numbered data"): the native data are
  Bourbaki-numbered except in type D; any D coefficient vector compared in §4.3 is read through
  k ↦ n−k.
- §5.2 checks on D₄: they name no D₄ node indices today and stay true; if indices are added, triality in
  the native numbering is 0 ↦ 3 ↦ 1 ↦ 0 fixing 2 (`TauCeti.trialityPermD4`) and the fork swap is
  (0 1) (`TauCeti.graphPermD`).
- The three related sentences listed in Evidence (§3.5 item, §3.5 D 4 check, the supplier-contract
  remark on `(TauCeti.DynkinType.D 4).coxeterMatrix`) should be restated in the native numbering:
  nodes 0 and 1 joined to node 2; in D 4 node 2 joined to 0, 1 and 3; native entry 2 at (0,1),
  (0,3), (1,3) and entry 3 at (0,2), (1,2), (2,3).

No item is deleted; `Suggested.lean` pins no statement that depends on the anchor sentence beyond
the docstring addressed by REPORT-RootSystems~2.
