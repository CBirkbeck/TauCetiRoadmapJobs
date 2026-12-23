Triage (claude) of REPORT-HamiltonianCycles~1 at 98fe295
Verdict: confirmed

## Evidence

What the roadmap asserts. The first check of section 4.1 of `TauCetiRoadmap/HamiltonianCycles/README.md`
(lines 463–465) reads: the bound is sharp, `K_(m, m + 1)` has connectivity `m` and independence
number `m + 1` and is not Hamiltonian; `K_(m, m + 2)` has connectivity `m`, independence number
`m + 2` and no Hamiltonian path. No range of `m` is given in the item or anywhere in section 4.1, so
the check is read for every natural `m`. The same family is stated with its range elsewhere in the
file: the first check of 1.1 says "`K_(m, m + 1)` with `m ≥ 1`" (line 108) and the sharpness check
of 3.1 says "for `n = 2m + 1` with `m ≥ 1`" (line 278). The README is unchanged between the commit
the reporter read (`8936d770708f`) and main: the only difference in the roadmap folder is one line
of `metadata.toml`.

What I checked myself.

- The roadmap's own convention (Summary, line 6; Conventions, lines 59–62) is that the graph on one
  vertex is Hamiltonian. This is the pinned Mathlib definition, read in
  `Mathlib/Combinatorics/SimpleGraph/Hamiltonian.lean`: `SimpleGraph.IsHamiltonian G` is
  `Fintype.card α ≠ 1 → ∃ a, ∃ p : G.Walk a a, p.IsHamiltonianCycle`, and
  `SimpleGraph.IsHamiltonian.of_card_eq_one (h : Fintype.card α = 1) : G.IsHamiltonian` is in the
  pin (line 354).
- At `m = 0` the graph `K_(0, 1)` has parts of sizes `0` and `1`: one vertex, no edge. By the
  convention above it is Hamiltonian. So "is not Hamiltonian" is false at `m = 0`.
- The other parts of the item hold at `m = 0`, worked by hand against the pinned definitions.
  Tau Ceti's `SimpleGraph.vertexConnectivity`
  (`TauCeti/Combinatorics/SimpleGraph/Connectivity/VertexConnectivity.lean`, line 488) is the
  supremum of the `k` with `G.IsVertexConnected k`, and `IsVertexConnected.add_one_le_card` gives
  `k + 1 ≤ ENat.card V`; on one vertex this forces `k = 0`, so the connectivity of `K_(0, 1)` is
  `0 = m`. Its independence number is `1 = m + 1`. `K_(0, 2)` is two isolated vertices:
  connectivity `0` (disconnected), independence number `2`, and no Hamiltonian path, since a walk
  between two distinct vertices needs an edge. For `m ≥ 1` the item is right: deleting the side of
  size `m` from `K_(m, m + 1)` leaves `m + 1` components, more than `m`, which is the check of 1.1.
- The item is a sharpness witness for `isHamiltonian_of_indepNum_le_vertexConnectivity`, whose
  hypothesis is `3 ≤ n`. `K_(0, 1)` has `n = 1`, so it is not a witness of sharpness in any case;
  the witnesses in range are `K_(m, m + 1)` with `m ≥ 1` (`n = 2m + 1 ≥ 3`).
- `TauCetiRoadmap/HamiltonianCycles/Suggested.lean` pins no statement about `K_(m, m + 1)`; the
  only pinned declarations of Layer 4 are the two theorems of 4.1, which are not affected.
- The same unquantified wording occurs once more, in the second check of 2.1 (lines 190–191): "In
  `K_(m, m + 1)` two vertices of the larger side have degree sum `2m = n − 1`; the lemma does not
  apply, and the graph is not Hamiltonian (1.1)". At `m = 0` the larger side has one vertex, so
  there are no two such vertices, and the graph is Hamiltonian; the reference to 1.1 already
  carries `m ≥ 1`, but the item itself does not.

What I take from the reporter. Only that a worker met the item when proving the check and proved it
with `1 ≤ m`; I did not read the linked pull request and the verdict does not depend on it.

The statement is right in substance and imprecise: it is false exactly at `m = 0`, a case the same
README excludes in 1.1 and 3.1.

## Correction

Layer 4, section 4.1, first check, in `TauCetiRoadmap/HamiltonianCycles/README.md`: state the range
of `m` for the non-Hamiltonicity claim. The item should say that for `m ≥ 1` the graph
`K_(m, m + 1)` has connectivity `m` and independence number `m + 1` and is not Hamiltonian (by 1.1),
so the hypothesis of the first statement cannot be weakened to `α ≤ κ + 1`; and that `K_(m, m + 2)`
has connectivity `m`, independence number `m + 2` and no Hamiltonian path, for every `m`. If the
item keeps the connectivity and independence numbers for all `m`, it should add that `K_(0, 1)` is
the graph on one vertex, which is Hamiltonian by the convention, so the first half needs `m ≥ 1`.

Layer 2, section 2.1, second check, in the same file: the same restriction. The item should read
"In `K_(m, m + 1)` with `m ≥ 1` two vertices of the larger side have degree sum `2m = n − 1`; the
lemma does not apply, and the graph is not Hamiltonian (1.1)".

No target statement, no route and nothing in `TauCetiRoadmap/HamiltonianCycles/Suggested.lean`
changes.
