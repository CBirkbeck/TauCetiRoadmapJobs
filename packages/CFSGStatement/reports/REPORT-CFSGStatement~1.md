Triage (claude) of REPORT-CFSGStatement~1 at dce219a
Verdict: confirmed

## Evidence

What the roadmap asserts. In `TauCetiRoadmap/CFSGStatement/README.md`, section Conventions, the
anchor fixes one numbering for every type: simple roots are indexed by `Fin t.rank`, Bourbaki's
printed node i + 1 at index i. The next sentence takes all roots and coroots from
`TauCeti.DynkinType.simplyConnectedRootDatum`, and section 2.1 says the diagram permutations are
the native ones and that no second permutation table is defined. So the numbering is not a free
convention of the roadmap: it is a description of the pinned declarations, and it must agree with
them. The D₄ lines of the same README (the Checks of Conventions, section 2.1, the D₄ check after
it, the Examples, and the opening overview) are computed from the anchor's numbering: centre at
index 1, outer nodes 0, 2, 3.

What I checked myself, at the pins of `lake-manifest.json`.

- Mathlib, `Mathlib/LinearAlgebra/Matrix/Cartan/Basic.lean`: `CartanMatrix.D n` has entry −1
  exactly for the pairs {2, 0}, {2, 1} and {i, i + 1} with i ≥ 2 (for n > 2). So index 2 is the
  branch node, joined to 0, 1 and 3; indices 0 and 1 are the two fork ends; the chain is
  2 – 3 – … – (n − 1). `CartanMatrix.D_four` prints the matrix with rows (2,0,−1,0), (0,2,−1,0),
  (−1,−1,2,−1), (0,0,−1,2): centre at index 2. In Bourbaki's D_n the chain is 1 – 2 – … – (n − 2)
  and node n − 2 is joined to n − 1 and n. Hence the anchor's numbering (centre of D₄ at index 1,
  chain starting at index 0) is not the numbering of `CartanMatrix.D`; the docstring of
  `CartanMatrix.D` says the same (opposite ordering to Bourbaki).
- Tau Ceti, `TauCeti/LinearAlgebra/RootSystem/DynkinType.lean`: `TauCeti.DynkinType.cartanMatrix`
  sends `.D n` to `CartanMatrix.D n` unchanged (the other types go to `CartanMatrix.A`, `B`, `C`,
  `E`, `F₄`, and the transpose of `G₂`).
- Tau Ceti, `TauCeti/LinearAlgebra/RootSystem/ClassicalTypeD/Basic.lean`: `typeDSimpleRoot n hn i`
  is by definition `typeDBourbakiSimpleRoot n hn i.rev`; `typeDSimpleRoot_zero` gives
  e_{n−2} + e_{n−1} (zero-based coordinates) at index 0, which is Bourbaki's α_n, and
  `typeDSimpleRoot_of_pos` gives e_{n−1−i} − e_{n−i} at index i > 0, which is Bourbaki's α_{n−i}.
  So index i carries Bourbaki's printed node n − i, exactly, not only up to the fork symmetry.
- Tau Ceti, `TauCeti/LinearAlgebra/RootSystem/SimplyConnectedRootDatum/Assembly.lean`:
  `TauCeti.DynkinType.simpleIndex` is `Fin.castLE`, with `val_simpleIndex` saying the value is
  unchanged; it applies no renumbering, so the simple roots of the datum are in the order above.
- Tau Ceti, `TauCeti/LinearAlgebra/RootSystem/DiagramPermutations/Basic.lean`:
  `graphPermD n hn` is `Equiv.swap 0 1`, and `trialityPermD4` is `Equiv.swap 3 0 * Equiv.swap 3 1`.
  Worked by hand (rightmost first): 0 ↦ 3, 3 ↦ 1, 1 ↦ 0, 2 ↦ 2. So the native triality is the
  cycle 0 → 3 → 1 → 0 fixing 2, and the native fork swap is (0 1). The README's (0 2 3) fixing 1
  and fork swap (2 3) are not these permutations; (0 2 3) is not even a symmetry of
  `CartanMatrix.D 4`, since it moves the centre 2.

  (One docstring at the pin, on `typeDTrialityAut` in
  `TauCeti/RepresentationTheory/Spin/Polarization/TypeD/Serre/Equiv.lean`, still says
  0 → 2 → 3 → 0 fixing 1; it contradicts the definition it cites and is not evidence for the
  README.)

For the other types I found no disagreement with the anchor: the README's E₆ swaps (0 5)(2 4) are
the pinned `graphPermE6`, described there as Bourbaki 1 ↔ 6, 3 ↔ 5. I did not re-derive the E, F,
G numberings entry by entry; the correction below is limited to type D.

What I take from the reporter: only the pointer to the declarations. The compiled D₆ pairings
they quote were not re-run; they agree with the definition of `CartanMatrix.D` read above
(index 2 joined to 0, 1, 3; indices 3 and 5 not joined). The reporter's corrected D₄ data
(σ = (0 3 1) fixing 2, fork swap (0 1)) agree with my hand computation. Their remarks on two
other roadmaps (`RepresentationTheory/RootSystems`, `RepresentationTheory/SpinRepresentations`)
are outside this job and were not triaged here.

The pull request linked in the report (TauCeti #71469) changes docstrings only, by its own
description; the declarations that decide this were all read at the pin.

## Correction

All in `TauCetiRoadmap/CFSGStatement/README.md`. Every item is restated; none is deleted.

1. Conventions, the anchor sentence. It should say: simple roots are numbered by `Fin t.rank` as
   in `TauCeti.DynkinType.cartanMatrix`. This is Bourbaki's order, printed node i + 1 at index i,
   in every type except Dₙ; in type Dₙ the order is that of Mathlib's `CartanMatrix.D`, the
   reverse of Bourbaki's: printed node n − i is at index i, so the fork ends are indices 0 and 1,
   the branch node is index 2, and the chain runs 2, 3, …, n − 1.

2. Conventions, Checks, the D₄ item. With the native σ = `TauCeti.trialityPermD4`,
   0 → 3 → 1 → 0 fixing node 2: σ sends node 0 to 3; its pullback sends the simple-root character
   α₀ to α₁ (index σ⁻¹(0) = 1). At q = 2 the character Steinberg map sends α₀ to 2α₁ and its cube
   sends α₀ to 8α₀. Using σ rather than σ⁻¹ would give 2α₃.

3. Opening overview, the triality example: for D₄ with q = 2 the pullback sends α₀ to 2α₁ (not
   2α₃); the cube still sends α₀ to 8α₀.

4. Section 2.1, the list of native permutations: the D-fork swap is (0 1) and the D₄ cycle is
   0 → 3 → 1 → 0, i.e. (0 3 1); the A-chain reversal and the E₆ swaps (0 5)(2 4) stand.

5. Section 2.1, the D₄ check with q = 2 (successive nodes): the successive source nodes are
   0, 3, 1, returning to 0, with exponents 2, 4, 8 and F³(x₀(u)) = x₀(u⁸); on characters the
   successive nodes are 0, 1, 3, 0.

6. Examples, the D₄ permutation identities. The outer nodes are 0, 1, 3. Restated: the raw
   symmetry (0 3) is not literally the selected fork swap (0 1); conjugating it by (1 3) gives
   (0 1). Likewise (0 3 1) and (0 1 3) are distinct permutations, conjugate by (0 1).

The B₂, G₂, F₄ root-length sentences, the A₂ check and the B₂-to-C₂ adapter lines do not involve
type D and are unchanged by this correction. `Suggested.lean` names no D-specific node index and
needs no change for it.
